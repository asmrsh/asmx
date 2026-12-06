    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_x86_find;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_x86_find                   # -- Begin function asmx_x86_find
    .p2align	4
asmx_x86_find:                          # @asmx_x86_find
.seh_proc asmx_x86_find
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
    cmpb	$0, (%rdx)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%r8, %rdi
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rsi, %rdx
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
    .def	asmx_x86_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_operand                # -- Begin function asmx_x86_operand
    .p2align	4
asmx_x86_operand:                       # @asmx_x86_operand
.seh_proc asmx_x86_operand
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$36, (%rcx)
    jne	.LBB1_2
# %bb.1:                                # %bb.constant
    incq	%rcx
    movq	%rcx, %rsi
    movq	%r8, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    cmovneq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB1_2:                                # %next.28
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_x86_register               # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_control;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_x86_control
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
    .globl	asmx_x86_control
    .p2align	4
asmx_x86_control:                       # @asmx_x86_control
.seh_proc asmx_x86_control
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %r13
    movq	%r8, %r12
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	160(%rsp), %rbx
    movq	(%r8), %r15
    leaq	x86_compare_codes(%rip), %r14
    .p2align	4
.LBB2_1:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_3
# %bb.2:                                # %next.13.i
                                        #   in Loop: Header=BB2_1 Depth=1
    cmpb	$0, 20(%r14)
    leaq	20(%r14), %r14
    jne	.LBB2_1
    jmp	.LBB2_10
.LBB2_3:                                # %asmx_x86_find.exit
    testq	%r14, %r14
    je	.LBB2_10
# %bb.4:                                # %next.63
    cmpq	$4, %r13
    jne	.LBB2_27
# %bb.5:                                # %next.67
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_27
# %bb.6:                                # %next.77
    movzbl	16(%r14), %ebp
    movzbl	%bpl, %r15d
    movq	24(%r12), %rcx
    movq	%r15, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB2_27
# %bb.7:                                # %next.86
    movq	%rax, %r13
    movq	8(%r12), %r12
    cmpb	$36, (%r12)
    jne	.LBB2_23
# %bb.8:                                # %bb.constant.i
    incq	%r12
    movq	%r12, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    jne	.LBB2_24
    jmp	.LBB2_27
.LBB2_10:                               # %bb.branch
    cmpq	$2, %r13
    jne	.LBB2_16
# %bb.11:                               # %next.126
    movq	8(%r12), %rcx
    callq	asmx_native_label
    testq	%rax, %rax
    je	.LBB2_27
# %bb.12:                               # %next.133
    movq	%rax, %r14
    leaq	x86_jmp(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_14
# %bb.13:                               # %next.141
    leaq	x86_jmpq(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_20
.LBB2_14:                               # %bb.unconditional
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    movb	$0, (%rbx)
    leaq	x86_branch_jump(%rip), %rdx
.LBB2_15:                               # %bb.emit
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB2_28
.LBB2_16:                               # %bb.conditional_move
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r12, %r8
    movq	%r13, %r9
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	x86_lift_cmov                   # TAILCALL
.LBB2_20:                               # %next.149
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	x86_read_condition
    testq	%rax, %rax
    je	.LBB2_27
# %bb.21:                               # %next.160
    movq	%rax, %rdi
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    leaq	x86_branch(%rip), %rdx
    jmp	.LBB2_15
.LBB2_23:                               # %next.28.i
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	asmx_x86_register
    movq	%rax, %r12
.LBB2_24:                               # %asmx_x86_operand.exit
    testq	%r12, %r12
    je	.LBB2_27
# %bb.25:                               # %next.97
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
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
    movd	%r12d, %xmm2
    movq	%r12, %xmm3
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
    cmpl	$52, %r15d
    leaq	x86_compare_word(%rip), %rax
    leaq	x86_compare_wide(%rip), %rcx
    cmoveq	%rax, %rcx
    movdqu	%xmm0, (%rsi)
    cmpq	$52, %r15
    leaq	x86_test_word(%rip), %rax
    leaq	x86_test_wide(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpb	$116, 8(%r14)
    cmovneq	%rcx, %rdx
    movb	%bpl, (%rbx)
    jmp	.LBB2_15
.LBB2_27:
    xorl	%eax, %eax
.LBB2_28:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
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
    .def	x86_read_condition;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_read_condition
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
    .globl	x86_read_condition
    .p2align	4
x86_read_condition:                     # @x86_read_condition
.seh_proc x86_read_condition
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
    movzbl	(%r9), %eax
    testq	%rax, %rax
    je	.LBB3_8
# %bb.1:                                # %entry
    movq	%r8, %rsi
    cmpl	$1, %eax
    jne	.LBB3_2
# %bb.9:                                # %bb.float
    movq	%rsi, %r8
    callq	asmx_x86_float_condition
    jmp	.LBB3_8
.LBB3_2:                                # %next.6.i.preheader
    movq	%rcx, %rdi
    movq	%rdx, %rbx
    movq	%rax, %r14
    leaq	x86_branch_codes+20(%rip), %r12
    xorl	%r15d, %r15d
    .p2align	4
.LBB3_3:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r12), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_5
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB3_3 Depth=1
    addq	$-20, %r15
    cmpb	$0, (%r12)
    leaq	20(%r12), %r12
    jne	.LBB3_3
    jmp	.LBB3_7
.LBB3_5:                                # %asmx_x86_find.exit
    leaq	x86_branch_codes(%rip), %rdx
    cmpq	%rdx, %r15
    je	.LBB3_7
# %bb.6:                                # %next.214
    subq	%r15, %rdx
    cmpb	$106, 8(%rdx)
    jne	.LBB3_10
.LBB3_7:
    xorl	%eax, %eax
.LBB3_8:                                # %common.ret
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
.LBB3_10:                               # %next.222
    movq	%r14, %rax
    movq	%rbx, %r8
    movq	%rdi, %rcx
    leaq	8(%rdx), %r9
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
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
    movq	%xmm0, (%rbx)
    movzbl	16(%rdx), %r9d
    xorb	$115, %r9b
    xorb	$52, %al
    leaq	x86_condition(%rip), %r10
    leaq	x86_condition_sign(%rip), %rdx
    orb	%r9b, %al
    cmovneq	%r10, %rdx
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	x86_condition_name;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_condition_name              # -- Begin function x86_condition_name
    .p2align	4
x86_condition_name:                     # @x86_condition_name
# %bb.0:                                # %entry
    movb	$106, (%rdx)
    movzbl	(%rcx), %eax
    testb	%al, %al
    je	.LBB4_10
# %bb.1:                                # %next.266.preheader
    movb	%al, 1(%rdx)
    movzbl	1(%rcx), %eax
    testb	%al, %al
    je	.LBB4_2
# %bb.4:                                # %next.266.1
    movb	%al, 2(%rdx)
    movzbl	2(%rcx), %eax
    testb	%al, %al
    je	.LBB4_5
# %bb.6:                                # %next.266.2
    movb	%al, 3(%rdx)
    movzbl	3(%rcx), %eax
    testb	%al, %al
    je	.LBB4_7
# %bb.8:                                # %next.266.3
    movb	%al, 4(%rdx)
    cmpb	$0, 4(%rcx)
    je	.LBB4_9
.LBB4_10:
    xorl	%eax, %eax
    retq
.LBB4_2:
    movl	$2, %eax
    movb	$0, (%rax,%rdx)
    retq
.LBB4_5:
    movl	$3, %eax
    movb	$0, (%rax,%rdx)
    retq
.LBB4_7:
    movl	$4, %eax
    movb	$0, (%rax,%rdx)
    retq
.LBB4_9:
    movl	$5, %eax
    movb	$0, (%rax,%rdx)
    retq
                                        # -- End function
    .def	x86_lift_cmov;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_lift_cmov
.LCPI5_0:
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
    .globl	x86_lift_cmov
    .p2align	4
x86_lift_cmov:                          # @x86_lift_cmov
.seh_proc x86_lift_cmov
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
    movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    cmpq	$4, %r9
    jne	.LBB5_50
# %bb.1:                                # %next.297
    movq	(%r8), %rax
    movd	(%rax), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r9d
    cmpl	$1987013987, %r9d               # imm = 0x766F6D63
    jne	.LBB5_50
# %bb.2:                                # %next.305
    movb	$106, 80(%rdx)
    movzbl	4(%rax), %r9d
    testb	%r9b, %r9b
    je	.LBB5_50
# %bb.3:                                # %next.266.preheader.i
    movb	%r9b, 81(%rdx)
    movzbl	5(%rax), %r9d
    testb	%r9b, %r9b
    je	.LBB5_11
# %bb.4:                                # %next.266.1.i
    movb	%r9b, 82(%rdx)
    movzbl	6(%rax), %r9d
    testb	%r9b, %r9b
    je	.LBB5_12
# %bb.5:                                # %next.266.2.i
    movb	%r9b, 83(%rdx)
    movzbl	7(%rax), %r9d
    testb	%r9b, %r9b
    je	.LBB5_13
# %bb.6:                                # %next.266.3.i
    movb	%r9b, 84(%rdx)
    cmpb	$0, 8(%rax)
    jne	.LBB5_50
# %bb.7:
    movq	%rcx, %rdi
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movl	$5, %r15d
    jmp	.LBB5_14
.LBB5_11:
    movq	%rcx, %rdi
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movl	$2, %r15d
    jmp	.LBB5_14
.LBB5_12:
    movq	%rcx, %rdi
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movl	$3, %r15d
    jmp	.LBB5_14
.LBB5_13:
    movq	%rcx, %rdi
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movl	$4, %r15d
.LBB5_14:                               # %next.316
    movq	176(%rsp), %r12
    movq	%rdx, %rsi
    leaq	80(%rdx), %rbx
    movb	$0, (%r15,%rbx)
    movzbl	(%r12), %ebp
    testl	%ebp, %ebp
    je	.LBB5_24
# %bb.15:                               # %next.316
    cmpl	$1, %ebp
    jne	.LBB5_18
# %bb.16:                               # %bb.float.i
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    callq	asmx_x86_float_condition
    testq	%rax, %rax
    je	.LBB5_24
.LBB5_17:
    xorl	%edi, %edi
    movq	40(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB5_31
.LBB5_18:                               # %next.6.i.i.preheader
    leaq	x86_branch_codes+20(%rip), %r14
    xorl	%r13d, %r13d
    .p2align	4
.LBB5_19:                               # %next.6.i.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r14), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_21
# %bb.20:                               # %next.13.i.i
                                        #   in Loop: Header=BB5_19 Depth=1
    addq	$-20, %r13
    cmpb	$0, (%r14)
    leaq	20(%r14), %r14
    jne	.LBB5_19
    jmp	.LBB5_24
.LBB5_21:                               # %asmx_x86_find.exit.i
    leaq	x86_branch_codes(%rip), %rax
    cmpq	%rax, %r13
    je	.LBB5_24
# %bb.22:                               # %next.214.i
    subq	%r13, %rax
    cmpb	$106, 8(%rax)
    je	.LBB5_24
# %bb.23:                               # %next.222.i
    leaq	8(%rax), %rcx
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rsi, %r8
    movq	%xmm0, (%rsi)
    movzbl	16(%rax), %eax
    xorb	$115, %al
    xorb	$52, %bpl
    leaq	x86_condition(%rip), %rcx
    leaq	x86_condition_sign(%rip), %rdx
    orb	%al, %bpl
    cmovneq	%rcx, %rdx
    movq	%rdi, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    testq	%rax, %rax
    jne	.LBB5_17
.LBB5_24:                               # %next.327
    movq	%rsi, %rdx
    movzbl	79(%rsi,%r15), %eax
    cmpl	$113, %eax
    je	.LBB5_26
# %bb.25:                               # %next.327
    cmpl	$108, %eax
    jne	.LBB5_50
.LBB5_26:                               # %next.341
    xorl	%r13d, %r13d
    cmpb	$108, %al
    setne	%r14b
    movb	$0, 79(%rdx,%r15)
    movzbl	(%r12), %r15d
    testq	%r15, %r15
    je	.LBB5_41
# %bb.27:                               # %next.341
    cmpl	$1, %r15d
    jne	.LBB5_42
# %bb.28:                               # %bb.float.i49
    movq	%rdi, %rcx
    movq	%rbx, %r8
    callq	asmx_x86_float_condition
.LBB5_29:                               # %x86_read_condition.exit105
    testq	%rax, %rax
    movq	40(%rsp), %rcx                  # 8-byte Reload
    je	.LBB5_50
# %bb.30:
    movb	%r14b, %r13b
    leaq	52(,%r13,4), %rdi
.LBB5_31:                               # %bb.operands
    movq	16(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_50
# %bb.32:                               # %next.365
    movq	%rax, %rbx
    movq	%rcx, %r15
    movq	24(%rcx), %rcx
    testq	%rdi, %rdi
    jne	.LBB5_34
# %bb.33:                               # %next.369
    movl	$52, %edx
    movq	%rcx, %rdi
    callq	asmx_x86_register
    movq	%rdi, %rcx
    xorl	%edx, %edx
    testq	%rax, %rax
    sete	%dl
    leaq	52(,%rdx,4), %rdi
.LBB5_34:                               # %bb.explicit
    movq	%rdi, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB5_50
# %bb.35:                               # %next.382
    movq	%rax, %r14
    movq	8(%r15), %rcx
    movq	%rdi, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB5_50
# %bb.36:                               # %next.391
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm2
    movq	%rax, %xmm3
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
    movq	%rsi, %r8
    movdqu	%xmm0, 8(%rsi)
    leaq	x86_cmov(%rip), %rdx
    movq	%rbx, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpl	$52, %edi
    jne	.LBB5_51
# %bb.37:                               # %next.410
    leaq	x86_load_trunc(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB5_51
.LBB5_41:
    movq	%r15, %rax
    jmp	.LBB5_51
.LBB5_42:                               # %next.6.i.i53.preheader
    leaq	x86_branch_codes+20(%rip), %rbp
    xorl	%r12d, %r12d
    .p2align	4
.LBB5_43:                               # %next.6.i.i53
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%rbp), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_45
# %bb.44:                               # %next.13.i.i99
                                        #   in Loop: Header=BB5_43 Depth=1
    addq	$-20, %r12
    cmpb	$0, (%rbp)
    leaq	20(%rbp), %rbp
    movl	$0, %eax
    jne	.LBB5_43
    jmp	.LBB5_51
.LBB5_45:                               # %asmx_x86_find.exit.i57
    leaq	x86_branch_codes(%rip), %rax
    cmpq	%rax, %r12
    je	.LBB5_50
# %bb.46:                               # %next.214.i59
    subq	%r12, %rax
    cmpb	$106, 8(%rax)
    jne	.LBB5_52
.LBB5_50:
    xorl	%eax, %eax
.LBB5_51:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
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
.LBB5_52:                               # %next.222.i65
    movq	%rsi, %r8
    leaq	8(%rax), %rdx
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rsi)
    movzbl	16(%rax), %eax
    xorb	$115, %al
    xorb	$52, %r15b
    leaq	x86_condition(%rip), %r9
    leaq	x86_condition_sign(%rip), %rdx
    orb	%al, %r15b
    cmovneq	%r9, %rdx
    movq	%rdi, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB5_29
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_setcc;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_setcc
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
    .globl	asmx_lower_x86_setcc
    .p2align	4
asmx_lower_x86_setcc:                   # @asmx_lower_x86_setcc
.seh_proc asmx_lower_x86_setcc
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
    movq	%r8, %rsi
    movq	136(%rsp), %r13
    movq	168(%r13), %rdi
    movq	(%r8), %r14
    testq	%rdi, %rdi
    je	.LBB6_8
# %bb.1:                                # %bb.extend
    movq	$-1, %rax
    cmpq	$4, %r9
    jne	.LBB6_32
# %bb.2:                                # %next.487
    movq	%rcx, %r15
    movq	%rdx, %rbx
    leaq	x86_movzbl(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$52, %r12d
    testq	%rax, %rax
    jne	.LBB6_4
# %bb.3:                                # %next.495
    leaq	x86_movzbq(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$56, %r12d
    testq	%rax, %rax
    je	.LBB6_22
.LBB6_4:                                # %bb.decode
    movq	16(%rsi), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_22
# %bb.5:                                # %next.513
    movq	8(%rsi), %rcx
    movl	$49, %edx
    callq	asmx_x86_register
    cmpq	%rdi, %rax
    jne	.LBB6_22
# %bb.6:                                # %next.524
    movq	24(%rsi), %rcx
    movq	%r12, %rdx
    callq	asmx_x86_register
    cmpq	%rdi, %rax
    movq	$-1, %rax
    jne	.LBB6_32
# %bb.7:                                # %next.536
    leaq	x86_set_value(%rip), %rdx
    movq	%r15, %rcx
    movq	%rbx, %r8
    movq	%rdi, %r9
    callq	asmx_render
    pxor	%xmm0, %xmm0
    jmp	.LBB6_31
.LBB6_8:                                # %next.433
    cmpq	$2, %r9
    jne	.LBB6_17
# %bb.9:                                # %next.437
    movzwl	(%r14), %eax
    cmpl	$25971, %eax                    # imm = 0x6573
    jne	.LBB6_17
# %bb.10:                               # %next.443
    cmpb	$116, 2(%r14)
    jne	.LBB6_17
# %bb.11:                               # %next.449
    movb	$106, 80(%rdx)
    movzbl	3(%r14), %eax
    testb	%al, %al
    je	.LBB6_17
# %bb.12:                               # %next.266.preheader.i
    movb	%al, 81(%rdx)
    movzbl	4(%r14), %eax
    testb	%al, %al
    je	.LBB6_24
# %bb.13:                               # %next.266.1.i
    movb	%al, 82(%rdx)
    movzbl	5(%r14), %eax
    testb	%al, %al
    je	.LBB6_25
# %bb.14:                               # %next.266.2.i
    movb	%al, 83(%rdx)
    movzbl	6(%r14), %eax
    testb	%al, %al
    je	.LBB6_26
# %bb.15:                               # %next.266.3.i
    movb	%al, 84(%rdx)
    cmpb	$0, 7(%r14)
    jne	.LBB6_17
# %bb.27:
    movq	%rcx, %rdi
    movl	$5, %eax
    jmp	.LBB6_28
.LBB6_22:
    movq	$-1, %rax
    jmp	.LBB6_32
.LBB6_24:
    movq	%rcx, %rdi
    movl	$2, %eax
    jmp	.LBB6_28
.LBB6_25:
    movq	%rcx, %rdi
    movl	$3, %eax
    jmp	.LBB6_28
.LBB6_26:
    movq	%rcx, %rdi
    movl	$4, %eax
.LBB6_28:                               # %next.460
    movq	%rdx, %rbx
    leaq	80(%rdx), %r14
    movb	$0, (%rax,%r14)
    movq	8(%rsi), %rcx
    movl	$49, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB6_17
# %bb.29:                               # %next.468
    movq	%rax, %rsi
    movq	128(%rsp), %r9
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r14, %r8
    callq	x86_read_condition
    testq	%rax, %rax
    je	.LBB6_17
# %bb.30:                               # %next.479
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
.LBB6_31:                               # %common.ret.sink.split
    movq	%xmm0, 168(%r13)
    movl	$1, %eax
    jmp	.LBB6_32
.LBB6_17:
    xorl	%eax, %eax
.LBB6_32:                               # %common.ret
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
    .def	asmx_x86_mark_initial_tls;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_x86_mark_initial_tls
.LCPI7_0:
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
    .globl	asmx_x86_mark_initial_tls
    .p2align	4
asmx_x86_mark_initial_tls:              # @asmx_x86_mark_initial_tls
# %bb.0:                                # %entry
    leaq	x86_fs_name(%rip), %rax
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, (%rdx,%rcx)
    retq
                                        # -- End function
    .def	asmx_x86_initial_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_initial_symbol         # -- Begin function asmx_x86_initial_symbol
    .p2align	4
asmx_x86_initial_symbol:                # @asmx_x86_initial_symbol
.seh_proc asmx_x86_initial_symbol
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    .p2align	4
.LBB8_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi), %eax
    testl	%eax, %eax
    je	.LBB8_6
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB8_1 Depth=1
    cmpl	$64, %eax
    je	.LBB8_4
# %bb.3:                                # %next.568
                                        #   in Loop: Header=BB8_1 Depth=1
    incq	%rsi
    jmp	.LBB8_1
.LBB8_4:                                # %bb.model
    leaq	x86_initial_relocation(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_7
# %bb.5:                                # %next.578
    leaq	x86_initial_relocation_lower(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_7
.LBB8_6:                                # %bb.invalid
    xorl	%esi, %esi
.LBB8_7:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_module_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_module_symbol          # -- Begin function asmx_x86_module_symbol
    .p2align	4
asmx_x86_module_symbol:                 # @asmx_x86_module_symbol
# %bb.0:                                # %entry
    movq	%rcx, %rax
    .p2align	4
.LBB9_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    testl	%ecx, %ecx
    je	.LBB9_6
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB9_1 Depth=1
    cmpl	$64, %ecx
    je	.LBB9_4
# %bb.3:                                # %next.599
                                        #   in Loop: Header=BB9_1 Depth=1
    incq	%rax
    jmp	.LBB9_1
.LBB9_4:                                # %bb.model
    movd	1(%rax), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    andl	$-538976289, %ecx               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %ecx               # imm = 0x4F505444
    jne	.LBB9_6
# %bb.5:                                # %next.609
    movzwl	5(%rax), %ecx
    andl	$57311, %ecx                    # imm = 0xDFDF
    cmpl	$17990, %ecx                    # imm = 0x4646
    je	.LBB9_7
.LBB9_6:                                # %bb.invalid
    xorl	%eax, %eax
.LBB9_7:                                # %common.ret
    retq
                                        # -- End function
    .def	asmx_x86_initial_tls;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_x86_initial_tls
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
    .globl	asmx_x86_initial_tls
    .p2align	4
asmx_x86_initial_tls:                   # @asmx_x86_initial_tls
.seh_proc asmx_x86_initial_tls
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%r8, %rsi
    .p2align	4
.LBB10_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi), %eax
    testl	%eax, %eax
    je	.LBB10_8
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB10_1 Depth=1
    cmpl	$64, %eax
    je	.LBB10_4
# %bb.3:                                # %next.568.i
                                        #   in Loop: Header=BB10_1 Depth=1
    incq	%rsi
    jmp	.LBB10_1
.LBB10_4:                               # %bb.model.i
    movq	%rcx, %r14
    leaq	x86_initial_relocation(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.5:                                # %next.578.i
    leaq	x86_initial_relocation_lower(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_8
.LBB10_6:                               # %next.629
    movb	$0, (%rsi)
    movq	%rdi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB10_9
# %bb.7:                                # %next.636
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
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
    movq	%xmm0, 8(%rbx)
    leaq	x86_tls_address(%rip), %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
    movq	%rdi, %r9
    callq	asmx_render
    jmp	.LBB10_10
.LBB10_8:                               # %common.ret.loopexit
    xorl	%eax, %eax
    jmp	.LBB10_11
.LBB10_9:
    xorl	%eax, %eax
.LBB10_10:                              # %common.ret
    movb	$64, (%rsi)
.LBB10_11:                              # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_x86_address
.LCPI11_0:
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
.LCPI11_1:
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
.LCPI11_2:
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
.LCPI11_3:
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
.LCPI11_4:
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
    .globl	asmx_x86_address
    .p2align	4
asmx_x86_address:                       # @asmx_x86_address
.seh_proc asmx_x86_address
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%rcx, %rax
    movq	(%rdx), %rsi
    cmpq	%rsi, 32(%r9)
    jne	.LBB11_5
# %bb.1:
    movq	%rsi, %r15
    .p2align	4
.LBB11_2:                               # %bb.scan.i.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r15), %ecx
    testl	%ecx, %ecx
    je	.LBB11_52
# %bb.3:                                # %bb.scan.i.i
                                        #   in Loop: Header=BB11_2 Depth=1
    cmpl	$64, %ecx
    je	.LBB11_42
# %bb.4:                                # %next.599.i.i
                                        #   in Loop: Header=BB11_2 Depth=1
    incq	%r15
    jmp	.LBB11_2
.LBB11_5:                               # %next.670
    leaq	x86_fs_name(%rip), %rcx
    cmpq	%rcx, %rsi
    jne	.LBB11_6
# %bb.55:                               # %bb.initial_pointer
    leaq	x86_initial_tls_slot(%rip), %r14
    cmpq	$5, %r8
    je	.LBB11_56
# %bb.57:                               # %bb.initial_pointer
    cmpq	$6, %r8
    jne	.LBB11_52
# %bb.58:                               # %next.809
    movq	16(%rdx), %rsi
    jmp	.LBB11_59
.LBB11_42:                              # %bb.model.i.i
    movd	1(%r15), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    andl	$-538976289, %ecx               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %ecx               # imm = 0x4F505444
    jne	.LBB11_52
# %bb.43:                               # %next.609.i.i
    movzwl	5(%r15), %ecx
    andl	$57311, %ecx                    # imm = 0xDFDF
    cmpl	$17990, %ecx                    # imm = 0x4646
    jne	.LBB11_52
# %bb.44:                               # %next.996.i
    movzbl	7(%r15), %ecx
    testl	%ecx, %ecx
    je	.LBB11_45
# %bb.46:                               # %next.996.i
    cmpl	$45, %ecx
    je	.LBB11_48
# %bb.47:                               # %next.996.i
    cmpl	$43, %ecx
    jne	.LBB11_52
.LBB11_48:                              # %next.1012.i
    movq	%rax, %rdi
    leaq	7(%r15), %rcx
    movq	%r9, %r12
    movq	%r9, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB11_52
# %bb.49:
    leaq	x86_tls_displaced(%rip), %rbx
    jmp	.LBB11_50
.LBB11_6:                               # %next.676
    movq	%r8, %r15
    movq	%rdx, %r14
    movq	%r9, %rdi
    movq	%rax, %rbx
    leaq	x86_fs_name(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB11_7
# %bb.23:                               # %bb.thread_pointer
    cmpq	$3, %r15
    jne	.LBB11_52
# %bb.24:                               # %next.931.i
    movq	8(%r14), %rax
    cmpb	$58, (%rax)
    jne	.LBB11_52
# %bb.25:                               # %next.939.i
    movq	16(%r14), %rsi
    movq	%rsi, %r12
    movq	%rdi, %rdx
    .p2align	4
.LBB11_26:                              # %bb.modifier.i.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	.LBB11_52
# %bb.27:                               # %bb.modifier.i.i
                                        #   in Loop: Header=BB11_26 Depth=1
    cmpl	$64, %eax
    je	.LBB11_29
# %bb.28:                               # %next.971.i.i
                                        #   in Loop: Header=BB11_26 Depth=1
    incq	%r12
    jmp	.LBB11_26
.LBB11_7:                               # %next.683
    cmpb	$40, (%rsi)
    movq	%rdi, %rdx
    movq	%r15, %r9
    jne	.LBB11_9
# %bb.8:
    movq	%r14, %r8
    leaq	x86_zero_offset(%rip), %rsi
    xorl	%r14d, %r14d
    jmp	.LBB11_11
.LBB11_56:
    leaq	x86_zero_offset(%rip), %rsi
.LBB11_59:                              # %bb.ready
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rsi, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI11_1(%rip), %xmm5          # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm3, %xmm5
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm2
    movsd	%xmm4, %xmm2                    # xmm2 = xmm4[0],xmm2[1]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rsi, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI11_2(%rip), %xmm1          # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%rsi, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI11_3(%rip), %xmm2          # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rsi
    pand	.LCPI11_4(%rip), %xmm2
    movd	%esi, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%r9)
    jmp	.LBB11_53
.LBB11_9:                               # %next.689
    cmpq	$4, %r9
    jb	.LBB11_52
# %bb.10:                               # %next.693
    movq	%rsi, %rcx
    callq	asmx_literal
    movq	%r15, %r9
    movq	%r14, %r8
    movq	%rdi, %rdx
    xorl	%r14d, %r14d
    testq	%rax, %rax
    cmoveq	%rsi, %r14
    addq	$8, %r8
    decq	%r9
.LBB11_11:                              # %bb.base
    movq	(%r8), %rax
    cmpb	$40, (%rax)
    jne	.LBB11_52
# %bb.12:                               # %next.715
    cmpq	$3, %r9
    jne	.LBB11_17
# %bb.13:                               # %next.719
    movq	16(%r8), %rax
    cmpb	$41, (%rax)
    jne	.LBB11_52
# %bb.14:                               # %next.727
    movq	8(%r8), %r15
    leaq	x86_rip_name(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB11_15
# %bb.20:                               # %bb.pc_relative
    testq	%r14, %r14
    je	.LBB11_52
# %bb.21:                               # %next.761
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
    callq	x86_rip_relative
    testq	%rax, %rax
    je	.LBB11_52
# %bb.22:
    leaq	x86_rip_slot(%rip), %r14
    jmp	.LBB11_41
.LBB11_29:                              # %bb.suffix.i.i
    movd	1(%r12), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB11_52
# %bb.30:                               # %next.981.i.i
    movzbl	5(%r12), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB11_52
# %bb.31:                               # %bb.address.i.i
    movzbl	6(%r12), %eax
    testl	%eax, %eax
    je	.LBB11_32
# %bb.33:                               # %bb.address.i.i
    cmpl	$45, %eax
    je	.LBB11_35
# %bb.34:                               # %bb.address.i.i
    cmpl	$43, %eax
    jne	.LBB11_52
.LBB11_35:                              # %next.1012.i.i
    leaq	6(%r12), %rcx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB11_52
# %bb.36:
    leaq	x86_tls_displaced(%rip), %r15
    jmp	.LBB11_37
.LBB11_17:                              # %bb.indexed
    testq	%r14, %r14
    jne	.LBB11_52
# %bb.18:                               # %next.747
    movq	%rbx, %rcx
    callq	x86_indexed_address
    testq	%rax, %rax
    je	.LBB11_52
# %bb.19:
    leaq	x86_index_slot(%rip), %r14
    movq	%rdi, %r9
    jmp	.LBB11_59
.LBB11_45:
    movq	%r9, %r12
    movq	%rax, %rdi
    leaq	x86_tls_address(%rip), %rbx
.LBB11_50:                              # %bb.named.i
    movb	$0, (%r15)
    movq	%rsi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB11_51
# %bb.54:                               # %x86_tls_symbol.exit
    leaq	x86_tls_slot(%rip), %r14
    movq	%r14, %xmm0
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%r12, %r8
    movq	%xmm0, 8(%r12)
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r12, %rdi
    movq	%rsi, %r9
    callq	asmx_render
    movb	$64, (%r15)
    testq	%rax, %rax
    je	.LBB11_52
.LBB11_41:
    leaq	x86_zero_offset(%rip), %rsi
    movq	%rdi, %r9
    jmp	.LBB11_59
.LBB11_51:                              # %x86_tls_symbol.exit.thread66
    movb	$64, (%r15)
.LBB11_52:                              # %common.ret.loopexit102
    xorl	%eax, %eax
.LBB11_53:                              # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB11_15:                              # %next.737
    testq	%r14, %r14
    jne	.LBB11_52
# %bb.16:                               # %next.739
    movl	$56, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    movq	%rax, %r14
    testq	%rax, %rax
    movq	%rbx, %rax
    movq	%rdi, %r9
    jne	.LBB11_59
    jmp	.LBB11_52
.LBB11_32:
    leaq	x86_tls_address(%rip), %r15
.LBB11_37:                              # %bb.named.i.i
    movb	$0, (%r12)
    movq	%rsi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB11_38
# %bb.39:                               # %x86_fs_address.exit
    leaq	x86_tls_slot(%rip), %r14
    movq	%r14, %xmm0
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%rdi, %r8
    movq	%xmm0, 8(%rdi)
    movq	%rbx, %rcx
    movq	%r15, %rdx
    movq	%rsi, %r9
    callq	asmx_render
    movb	$64, (%r12)
    testq	%rax, %rax
    jne	.LBB11_41
    jmp	.LBB11_52
.LBB11_38:                              # %x86_fs_address.exit.thread61
    movb	$64, (%r12)
    jmp	.LBB11_52
    .seh_endproc
                                        # -- End function
    .def	x86_indexed_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_indexed_address
.LCPI12_0:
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
    .globl	x86_indexed_address
    .p2align	4
x86_indexed_address:                    # @x86_indexed_address
.seh_proc x86_indexed_address
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpq	$4, %r9
    jb	.LBB12_16
# %bb.1:                                # %next.828
    movq	%r9, %r15
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	8(%r8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB12_3
# %bb.2:
    leaq	x86_zero_offset(%rip), %rbx
    jmp	.LBB12_5
.LBB12_3:                               # %next.836
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB12_16
# %bb.4:                                # %next.842
    movq	%rax, %rbx
    addq	$8, %r14
    decq	%r15
.LBB12_5:                               # %bb.punctuation
    movq	%r15, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB12_16
# %bb.6:                                # %next.856
    movq	8(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_16
# %bb.7:                                # %next.864
    movq	16(%r14), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB12_16
# %bb.8:                                # %next.872
    movq	24(%r14), %rdx
    cmpq	$4, %r15
    jne	.LBB12_10
# %bb.9:
    xorl	%ecx, %ecx
    cmpb	$41, (%rdx)
    jne	.LBB12_16
.LBB12_17:                              # %next.902
    movzbl	%cl, %ecx
    movd	%ecx, %xmm1
    movd	%ebx, %xmm2
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	.LCPI12_0(%rip), %xmm0          # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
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
    movq	%xmm1, 16(%rsi)
    leaq	x86_index_address(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
.LBB12_10:                              # %next.876
    cmpb	$44, (%rdx)
    jne	.LBB12_16
# %bb.11:                               # %next.882
    movq	32(%r14), %rcx
    movq	%rsi, %rdx
    movq	%rax, %r15
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB12_16
# %bb.12:                               # %next.891
    movq	(%rsi), %rcx
    leaq	-1(%rcx), %rdx
    movq	%rcx, %r8
    xorq	%rdx, %r8
    cmpq	%rdx, %r8
    jbe	.LBB12_16
# %bb.13:                               # %next.891.split
    rep		bsfq	%rcx, %rcx
    cmpq	$3, %rcx
    ja	.LBB12_16
# %bb.14:                               # %bb.end_scale
    movq	%r15, %rax
    movq	40(%r14), %rdx
    cmpb	$41, (%rdx)
    je	.LBB12_17
.LBB12_16:                              # %common.ret
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	x86_fs_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_fs_address
.LCPI13_0:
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
    .globl	x86_fs_address
    .p2align	4
x86_fs_address:                         # @x86_fs_address
.seh_proc x86_fs_address
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpq	$3, %r9
    jne	.LBB13_2
# %bb.1:                                # %next.931
    movq	8(%r8), %rax
    cmpb	$58, (%rax)
    jne	.LBB13_2
# %bb.4:                                # %next.939
    movq	16(%r8), %rsi
    movq	%rsi, %r14
    .p2align	4
.LBB13_5:                               # %bb.modifier.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB13_2
# %bb.6:                                # %bb.modifier.i
                                        #   in Loop: Header=BB13_5 Depth=1
    cmpl	$64, %eax
    je	.LBB13_8
# %bb.7:                                # %next.971.i
                                        #   in Loop: Header=BB13_5 Depth=1
    incq	%r14
    jmp	.LBB13_5
.LBB13_8:                               # %bb.suffix.i
    movd	1(%r14), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB13_2
# %bb.9:                                # %next.981.i
    movzbl	5(%r14), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB13_2
# %bb.10:                               # %bb.address.i
    movzbl	6(%r14), %eax
    testl	%eax, %eax
    je	.LBB13_11
# %bb.12:                               # %bb.address.i
    cmpl	$45, %eax
    je	.LBB13_14
# %bb.13:                               # %bb.address.i
    cmpl	$43, %eax
    jne	.LBB13_2
.LBB13_14:                              # %next.1012.i
    movq	%rcx, %rdi
    leaq	6(%r14), %rcx
    movq	%rdx, %r15
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB13_2
# %bb.15:
    leaq	x86_tls_displaced(%rip), %rbx
    jmp	.LBB13_16
.LBB13_2:                               # %common.ret.loopexit
    xorl	%eax, %eax
.LBB13_3:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB13_11:
    movq	%rcx, %rdi
    movq	%rdx, %r15
    leaq	x86_tls_address(%rip), %rbx
.LBB13_16:                              # %bb.named.i
    movb	$0, (%r14)
    movq	%rsi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB13_17
# %bb.18:                               # %next.1027.i
    leaq	x86_tls_slot(%rip), %rax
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
    movapd	.LCPI13_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%r15, %r8
    movq	%xmm0, 8(%r15)
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r9
    callq	asmx_render
    movb	$64, (%r14)
    jmp	.LBB13_3
.LBB13_17:
    xorl	%eax, %eax
    movb	$64, (%r14)
    jmp	.LBB13_3
    .seh_endproc
                                        # -- End function
    .def	x86_tls_symbol;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_tls_symbol
.LCPI14_0:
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
    .globl	x86_tls_symbol
    .p2align	4
x86_tls_symbol:                         # @x86_tls_symbol
.seh_proc x86_tls_symbol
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
    movq	%r8, %r14
    cmpq	$0, 128(%rsp)
    je	.LBB14_4
    .p2align	4
.LBB14_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB14_21
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB14_1 Depth=1
    cmpl	$64, %eax
    je	.LBB14_10
# %bb.3:                                # %next.599.i
                                        #   in Loop: Header=BB14_1 Depth=1
    incq	%r14
    jmp	.LBB14_1
    .p2align	4
.LBB14_6:                               # %next.971
                                        #   in Loop: Header=BB14_4 Depth=1
    incq	%r14
.LBB14_4:                               # %bb.modifier
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB14_21
# %bb.5:                                # %bb.modifier
                                        #   in Loop: Header=BB14_4 Depth=1
    cmpl	$64, %eax
    jne	.LBB14_6
# %bb.7:                                # %bb.suffix
    movd	1(%r14), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB14_21
# %bb.8:                                # %next.981
    movzbl	5(%r14), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB14_21
# %bb.9:                                # %bb.address
    movq	%r14, %rax
    addq	$6, %rax
    jmp	.LBB14_13
.LBB14_10:                              # %bb.model.i
    movd	1(%r14), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %eax               # imm = 0x4F505444
    jne	.LBB14_21
# %bb.11:                               # %next.609.i
    movzwl	5(%r14), %eax
    andl	$57311, %eax                    # imm = 0xDFDF
    cmpl	$17990, %eax                    # imm = 0x4646
    jne	.LBB14_21
# %bb.12:                               # %next.996
    movq	%r14, %rax
    addq	$7, %rax
.LBB14_13:                              # %bb.addend
    movzbl	(%rax), %r10d
    testl	%r10d, %r10d
    je	.LBB14_14
# %bb.15:                               # %bb.addend
    cmpl	$45, %r10d
    je	.LBB14_17
# %bb.16:                               # %bb.addend
    cmpl	$43, %r10d
    jne	.LBB14_21
.LBB14_17:                              # %next.1012
    movq	%r9, %r12
    movq	%rcx, %rsi
    movq	%r8, %rbx
    movq	%rax, %rcx
    movq	%rdx, %r15
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_21
# %bb.18:
    leaq	x86_tls_displaced(%rip), %rdi
    movq	%rbx, %r8
    jmp	.LBB14_19
.LBB14_21:                              # %common.ret.loopexit58
    xorl	%eax, %eax
.LBB14_22:                              # %common.ret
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
.LBB14_14:
    movq	%r9, %r12
    movq	%rcx, %rsi
    movq	%rdx, %r15
    leaq	x86_tls_address(%rip), %rdi
.LBB14_19:                              # %bb.named
    movb	$0, (%r14)
    movq	%r8, %rbx
    movq	%r8, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB14_20
# %bb.23:                               # %next.1027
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
    movapd	.LCPI14_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r15, %r8
    movq	%xmm0, 8(%r15)
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%rbx, %r9
    callq	asmx_render
    movb	$64, (%r14)
    jmp	.LBB14_22
.LBB14_20:
    xorl	%eax, %eax
    movb	$64, (%r14)
    jmp	.LBB14_22
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_tls_pointer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_pointer
.LCPI15_0:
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
    .globl	asmx_lower_x86_tls_pointer
    .p2align	4
asmx_lower_x86_tls_pointer:             # @asmx_lower_x86_tls_pointer
.seh_proc asmx_lower_x86_tls_pointer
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
    .seh_endprologue
    movq	%r8, %rsi
    movq	144(%rsp), %r12
    movq	160(%r12), %rdi
    movq	(%r8), %r15
    testq	%rdi, %rdi
    je	.LBB15_6
# %bb.1:                                # %bb.complete_pointer
    movq	$-1, %rax
    cmpq	$7, %r9
    jne	.LBB15_37
# %bb.2:                                # %next.1132
    movq	%rcx, %r14
    movq	%rdx, %rbx
    leaq	x86_lea_q(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_15
# %bb.3:                                # %bb.complete_address.thread
    movq	16(%rsi), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB15_26
# %bb.4:                                # %next.1162
    movq	%rax, %r13
    movq	24(%rsi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    cmpq	%rdi, %rax
    je	.LBB15_18
    jmp	.LBB15_26
.LBB15_6:                               # %next.1058
    cmpq	$6, %r9
    jne	.LBB15_14
# %bb.7:                                # %next.1062
    movq	%rcx, %rbx
    movq	%rdx, %rdi
    leaq	x86_move_q(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_14
# %bb.8:                                # %next.1070
    movq	8(%rsi), %rcx
    leaq	x86_fs_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_14
# %bb.9:                                # %next.1080
    movq	16(%rsi), %rax
    cmpb	$58, (%rax)
    jne	.LBB15_14
# %bb.10:                               # %next.1088
    movq	24(%rsi), %rcx
    leaq	x86_zero_offset(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_14
# %bb.11:                               # %next.1098
    movq	32(%rsi), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB15_37
# %bb.12:                               # %next.1106
    movq	40(%rsi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    movq	%rax, %r9
    movq	$-1, %rax
    testq	%r9, %r9
    je	.LBB15_37
# %bb.13:                               # %next.1114
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 160(%r12)
    leaq	x86_tls_kill_base(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    callq	asmx_render
    jmp	.LBB15_36
.LBB15_14:
    xorl	%eax, %eax
    jmp	.LBB15_37
.LBB15_15:                              # %next.1140
    movq	%rax, %r13
    leaq	x86_add_q(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_26
# %bb.16:                               # %bb.complete_address
    movq	16(%rsi), %rax
    cmpb	$40, (%rax)
    jne	.LBB15_26
# %bb.17:                               # %bb.initial_rip
    movq	24(%rsi), %rcx
    leaq	x86_rip_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB15_26
.LBB15_18:                              # %bb.closing_paren
    movq	32(%rsi), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB15_37
# %bb.19:                               # %next.1187
    movq	40(%rsi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB15_37
# %bb.20:                               # %next.1195
    movq	48(%rsi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB15_26
# %bb.21:                               # %next.1203
    movq	8(%rsi), %r8
    testq	%r13, %r13
    je	.LBB15_32
# %bb.22:                               # %next.1207
    movq	$0, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r9
    callq	x86_tls_symbol
    jmp	.LBB15_34
.LBB15_32:                              # %bb.initial_tls
    cmpq	%rdi, %rax
    jne	.LBB15_26
# %bb.33:                               # %next.1222
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r9
    callq	asmx_x86_initial_tls
    movq	$0, 40(%r12)
.LBB15_34:                              # %bb.validated
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB15_37
# %bb.35:                               # %next.1235
    movq	$0, 160(%r12)
.LBB15_36:                              # %common.ret
    movl	$1, %eax
    jmp	.LBB15_37
.LBB15_26:
    movq	$-1, %rax
.LBB15_37:                              # %common.ret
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
    .def	x86_rip_relative;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_rip_relative                # -- Begin function x86_rip_relative
    .p2align	4
x86_rip_relative:                       # @x86_rip_relative
.seh_proc x86_rip_relative
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %rbx
    movq	%r8, %r14
    .p2align	4
.LBB16_1:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %ebp
    testl	%ebp, %ebp
    je	.LBB16_5
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cmpl	$43, %ebp
    je	.LBB16_9
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cmpl	$45, %ebp
    je	.LBB16_9
# %bb.4:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    incq	%r14
    jmp	.LBB16_1
.LBB16_9:                               # %bb.displaced
    movq	%r14, %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB16_6
# %bb.10:                               # %next.1283
    movb	$0, (%r14)
    movq	%rsi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB16_12
# %bb.11:                               # %next.1290
    leaq	x86_rip_displaced(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_render
    movb	%bpl, (%r14)
    jmp	.LBB16_7
.LBB16_5:                               # %bb.direct
    movq	%rsi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB16_6
# %bb.8:                                # %next.1264
    leaq	x86_rip_address(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%rsi, %r9
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
.LBB16_12:                              # %bb.bad_name
    movb	%bpl, (%r14)
.LBB16_6:                               # %common.ret
    xorl	%eax, %eax
.LBB16_7:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	x86_lea;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_lea
.LCPI17_0:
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
    .globl	x86_lea
    .p2align	4
x86_lea:                                # @x86_lea
.seh_proc x86_lea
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
    leaq	-12(%r9), %rax
    cmpq	$-6, %rax
    jb	.LBB17_14
# %bb.2:                                # %next.1319
    movq	%r9, %rbx
    movq	%r8, %r15
    movq	%rcx, %r14
    movq	%rdx, %rsi
    movq	(%r8), %r12
    leaq	x86_lea_q(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %rdi
    testq	%rax, %rax
    jne	.LBB17_4
# %bb.3:                                # %next.1329
    leaq	x86_lea_l(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB17_14
.LBB17_4:                               # %bb.operands
    movq	8(%r15), %rcx
    leaq	x86_fs_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB17_14
# %bb.6:                                # %next.1347
    leaq	8(%r15), %r12
    movq	-24(%r12,%rbx,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB17_14
# %bb.7:                                # %next.1362
    xorl	%eax, %eax
    testq	%rdi, %rdi
    setne	%al
    movq	-8(%r15,%rbx,8), %rcx
    leaq	52(,%rax,4), %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB17_14
# %bb.8:                                # %next.1376
    movq	%rax, %r15
    addq	$-3, %rbx
    movq	%r14, %rcx
    movq	%r12, %rdx
    movq	%rbx, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB17_14
# %bb.9:                                # %next.1389
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI17_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rsi, %r8
    movq	%xmm0, 8(%rsi)
    leaq	x86_lea_address(%rip), %rdx
    movq	%rax, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rdi, %rdi
    jne	.LBB17_15
# %bb.10:                               # %next.1403
    leaq	x86_load_trunc(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB17_15
.LBB17_14:
    xorl	%eax, %eax
.LBB17_15:                              # %common.ret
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
    .def	x86_got;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_got
.LCPI18_0:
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
    .globl	x86_got
    .p2align	4
x86_got:                                # @x86_got
.seh_proc x86_got
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpq	$7, %r9
    jne	.LBB18_16
# %bb.1:                                # %next.1422
    movq	%r8, %rdi
    movq	%rcx, %rsi
    movq	%rdx, %r14
    movq	(%r8), %rcx
    leaq	x86_move_q(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB18_16
# %bb.2:                                # %next.1432
    movq	24(%rdi), %rcx
    leaq	x86_rip_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB18_16
# %bb.3:                                # %next.1442
    movq	16(%rdi), %rax
    cmpb	$40, (%rax)
    jne	.LBB18_16
# %bb.4:                                # %next.1450
    movq	32(%rdi), %rax
    cmpb	$41, (%rax)
    jne	.LBB18_16
# %bb.5:                                # %next.1458
    movq	40(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB18_16
# %bb.6:                                # %next.1466
    movq	48(%rdi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB18_16
# %bb.7:                                # %next.1474
    movq	8(%rdi), %rbx
    movq	%rbx, %rdi
    .p2align	4
.LBB18_8:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %ecx
    testl	%ecx, %ecx
    je	.LBB18_16
# %bb.9:                                # %bb.scan
                                        #   in Loop: Header=BB18_8 Depth=1
    cmpl	$64, %ecx
    je	.LBB18_11
# %bb.10:                               # %next.1485
                                        #   in Loop: Header=BB18_8 Depth=1
    incq	%rdi
    jmp	.LBB18_8
.LBB18_11:                              # %bb.suffix
    movq	%rax, %r15
    leaq	x86_got_suffix(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB18_13
# %bb.12:                               # %next.1495
    leaq	x86_got_suffix_lower(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB18_16
.LBB18_13:                              # %bb.address
    movb	$0, (%rdi)
    movq	%rbx, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB18_15
# %bb.14:                               # %next.1510
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI18_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r14, %r8
    movq	%xmm0, 8(%r14)
    leaq	x86_got_address(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r9
    movq	%rax, %rsi
    callq	asmx_render
    movq	%rsi, %rax
.LBB18_15:                              # %bb.restore
    movb	$64, (%rdi)
    jmp	.LBB18_17
.LBB18_16:                              # %common.ret.loopexit
    xorl	%eax, %eax
.LBB18_17:                              # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_x86_memory
.LCPI19_0:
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
    .globl	asmx_x86_memory
    .p2align	4
asmx_x86_memory:                        # @asmx_x86_memory
.seh_proc asmx_x86_memory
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
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    leaq	-12(%r9), %rax
    cmpq	$-6, %rax
    jb	.LBB19_28
# %bb.2:                                # %next.1540
    movq	%r8, %r14
    movq	%rcx, %rbx
    movq	%r9, %r13
    movq	%rdx, %rsi
    movq	(%r8), %r15
    leaq	x86_memory_codes+16(%rip), %r12
    xorl	%edi, %edi
    .p2align	4
.LBB19_3:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-16(%r12), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB19_5
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB19_3 Depth=1
    cmpb	$0, 16(%r12)
    leaq	32(%r12), %r12
    jne	.LBB19_3
    jmp	.LBB19_29
.LBB19_5:                               # %asmx_x86_find.exit
    cmpq	$16, %r12
    je	.LBB19_28
# %bb.7:                                # %next.1551
    movzbl	8(%r12), %edi
    movq	8(%r14), %r15
    cmpb	$37, (%r15)
    jne	.LBB19_9
# %bb.8:                                # %next.1561
    leaq	x86_fs_name(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB19_18
.LBB19_9:                               # %bb.load_instruction
    cmpb	$0, -8(%r12)
    je	.LBB19_28
# %bb.10:                               # %next.1573
    leaq	8(%r14), %r15
    movq	-24(%r15,%r13,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB19_28
# %bb.11:                               # %next.1588
    movq	-8(%r14,%r13,8), %rcx
    movq	%rdi, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB19_28
# %bb.12:                               # %next.1600
    movq	%rax, %rdi
    movq	%r13, %r8
    addq	$-3, %r8
    movq	%rbx, %rcx
    movq	%r15, %rdx
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB19_28
# %bb.13:                               # %next.1613
    cmpb	$116, 9(%r12)
    leaq	-8(%r12), %r12
    setne	%bl
    leaq	x86_load(%rip), %rdx
.LBB19_14:                              # %bb.render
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
    movapd	.LCPI19_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%edi, %xmm2
    movq	%rdi, %xmm3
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
    movq	%rsi, %r8
    movdqu	%xmm0, (%rsi)
    movq	%rax, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %edi
    testb	%bl, %bl
    jne	.LBB19_29
# %bb.15:                               # %next.1673
    leaq	x86_load_trunc(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB19_29
.LBB19_18:                              # %bb.store_instruction
    cmpb	$0, (%r12)
    je	.LBB19_28
# %bb.19:                               # %next.1624
    movq	%r15, %rcx
    movq	%rdi, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB19_28
# %bb.20:                               # %next.1631
    movq	%rax, %rdi
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB19_28
# %bb.21:                               # %next.1639
    movq	%r13, %r8
    addq	$-3, %r8
    addq	$24, %r14
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB19_28
# %bb.22:
    leaq	x86_store(%rip), %rdx
    movb	$1, %bl
    jmp	.LBB19_14
.LBB19_28:
    xorl	%edi, %edi
.LBB19_29:                              # %common.ret
    movq	%rdi, %rax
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
    .def	x86_memory_alu;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_memory_alu
.LCPI20_0:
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
    .globl	x86_memory_alu
    .p2align	4
x86_memory_alu:                         # @x86_memory_alu
.seh_proc x86_memory_alu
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    leaq	-12(%r9), %rax
    cmpq	$-6, %rax
    jb	.LBB20_8
# %bb.1:                                # %next.1695
    movq	%r9, %rdi
    movq	%r8, %rbx
    movq	%rcx, %r14
    movq	%rdx, %rsi
    movq	160(%rsp), %r12
    movq	(%r8), %r15
    leaq	x86_memory_alu_codes+17(%rip), %r13
    xorl	%ebp, %ebp
    .p2align	4
.LBB20_2:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-17(%r13), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB20_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB20_2 Depth=1
    addq	$-17, %rbp
    cmpb	$0, (%r13)
    leaq	17(%r13), %r13
    jne	.LBB20_2
    jmp	.LBB20_8
.LBB20_4:                               # %asmx_x86_find.exit
    leaq	x86_memory_alu_codes(%rip), %r13
    cmpq	%r13, %rbp
    je	.LBB20_8
# %bb.5:                                # %next.1706
    movq	-16(%rbx,%rdi,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB20_8
# %bb.6:                                # %next.1723
    subq	%rbp, %r13
    movzbl	16(%r13), %ebp
    movzbl	%bpl, %edx
    movq	-8(%rbx,%rdi,8), %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB20_8
# %bb.7:                                # %next.1735
    movq	%rax, %r15
    addq	$-3, %rdi
    addq	$8, %rbx
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB20_8
# %bb.10:                               # %next.1748
    addq	$8, %r13
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI20_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r15d, %xmm2
    movq	%r15, %xmm3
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
    cmpb	$56, %bpl
    leaq	x86_memory_alu_wide(%rip), %rcx
    leaq	x86_memory_alu_word(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movb	$0, (%r12)
    movl	$1, %eax
    jmp	.LBB20_9
.LBB20_8:
    xorl	%eax, %eax
.LBB20_9:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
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
    .def	asmx_lower_x86_full;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_x86_full             # -- Begin function asmx_lower_x86_full
    .p2align	4
asmx_lower_x86_full:                    # @asmx_lower_x86_full
.seh_proc asmx_lower_x86_full
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rsi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	128(%rsp), %r15
    movq	%r15, 32(%rsp)
    callq	asmx_x86_control
    testq	%rax, %rax
    je	.LBB21_2
.LBB21_1:
    movl	$1, %eax
    jmp	.LBB21_14
.LBB21_2:                               # %next.1794
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	x86_got
    testq	%rax, %rax
    je	.LBB21_3
.LBB21_14:                              # %bb.done
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB21_3:                               # %next.1805
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_x86_memory
    testq	%rax, %rax
    jne	.LBB21_1
# %bb.5:                                # %next.1816
    movq	%r15, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	x86_memory_alu
    testq	%rax, %rax
    jne	.LBB21_1
# %bb.7:                                # %next.1829
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	x86_lea
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB21_14
# %bb.8:                                # %next.1840
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_lower_x86
    testq	%rax, %rax
    je	.LBB21_13
# %bb.9:                                # %next.1851
    movq	(%rsi), %rcx
    cmpb	$109, (%rcx)
    jne	.LBB21_12
# %bb.10:                               # %next.1859
    cmpb	$111, 1(%rcx)
    jne	.LBB21_12
# %bb.11:                               # %next.1865
    cmpb	$118, 2(%rcx)
    je	.LBB21_14
.LBB21_12:                              # %bb.clobber
    movb	$0, (%r15)
    jmp	.LBB21_14
.LBB21_13:
    xorl	%eax, %eax
    jmp	.LBB21_14
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	x86_compare_codes               # @x86_compare_codes
x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_branch_codes                # @x86_branch_codes
x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_memory_codes                # @x86_memory_codes
x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_compare_wide                # @x86_compare_wide
x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"

    .globl	x86_compare_word                # @x86_compare_word
x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"

    .globl	x86_test_wide                   # @x86_test_wide
x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	x86_test_word                   # @x86_test_word
x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	x86_condition                   # @x86_condition
x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"

    .globl	x86_condition_sign              # @x86_condition_sign
x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"

    .globl	x86_branch                      # @x86_branch
x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"

    .globl	x86_branch_jump                 # @x86_branch_jump
x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"

    .globl	x86_jmp                         # @x86_jmp
x86_jmp:
    .asciz	"jmp"

    .globl	x86_jmpq                        # @x86_jmpq
x86_jmpq:
    .asciz	"jmpq"

    .globl	x86_cmov                        # @x86_cmov
x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"

    .globl	x86_set_value                   # @x86_set_value
x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"

    .globl	x86_movzbl                      # @x86_movzbl
x86_movzbl:
    .asciz	"movzbl"

    .globl	x86_movzbq                      # @x86_movzbq
x86_movzbq:
    .asciz	"movzbq"

    .globl	x86_load                        # @x86_load
x86_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	x86_store                       # @x86_store
x86_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	x86_load_trunc                  # @x86_load_trunc
x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"

    .globl	x86_zero_offset                 # @x86_zero_offset
x86_zero_offset:
    .asciz	"0"

    .globl	x86_rip_name                    # @x86_rip_name
x86_rip_name:
    .asciz	"%rip"

    .globl	x86_rip_slot                    # @x86_rip_slot
x86_rip_slot:
    .asciz	"__asmx_rip_address"

    .globl	x86_index_slot                  # @x86_index_slot
x86_index_slot:
    .asciz	"__asmx_x86_indexed"

    .globl	x86_index_address               # @x86_index_address
x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"

    .globl	x86_fs_name                     # @x86_fs_name
x86_fs_name:
    .asciz	"%fs"

    .globl	x86_tls_slot                    # @x86_tls_slot
x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"

    .globl	x86_tls_address                 # @x86_tls_address
x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	x86_tls_displaced               # @x86_tls_displaced
x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"

    .globl	x86_tls_kill_base               # @x86_tls_kill_base
x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"

    .globl	x86_initial_tls_slot            # @x86_initial_tls_slot
x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"

    .globl	x86_initial_relocation          # @x86_initial_relocation
x86_initial_relocation:
    .asciz	"@GOTTPOFF"

    .globl	x86_initial_relocation_lower    # @x86_initial_relocation_lower
x86_initial_relocation_lower:
    .asciz	"@gottpoff"

    .globl	x86_add_q                       # @x86_add_q
x86_add_q:
    .asciz	"addq"

    .globl	x86_rip_address                 # @x86_rip_address
x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"

    .globl	x86_rip_displaced               # @x86_rip_displaced
x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"

    .globl	x86_lea_address                 # @x86_lea_address
x86_lea_address:
    .asciz	"    add #b, #c, #d\n"

    .globl	x86_lea_q                       # @x86_lea_q
x86_lea_q:
    .asciz	"leaq"

    .globl	x86_lea_l                       # @x86_lea_l
x86_lea_l:
    .asciz	"leal"

    .globl	x86_move_q                      # @x86_move_q
x86_move_q:
    .asciz	"movq"

    .globl	x86_got_suffix                  # @x86_got_suffix
x86_got_suffix:
    .asciz	"@GOTPCREL"

    .globl	x86_got_suffix_lower            # @x86_got_suffix_lower
x86_got_suffix_lower:
    .asciz	"@gotpcrel"

    .globl	x86_got_address                 # @x86_got_address
x86_got_address:
    .asciz	"    addr #b, #s\n"

    .globl	x86_memory_alu_codes            # @x86_memory_alu_codes
x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"

    .globl	x86_memory_alu_wide             # @x86_memory_alu_wide
x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

    .globl	x86_memory_alu_word             # @x86_memory_alu_word
x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

