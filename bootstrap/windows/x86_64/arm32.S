    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_arm32_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_arm32_register             # -- Begin function asmx_arm32_register
    .p2align	4
asmx_arm32_register:                    # @asmx_arm32_register
.seh_proc asmx_arm32_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rdi
    leaq	arm32_names(%rip), %rsi
    .p2align	4
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_4
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 4(%rsi)
    leaq	4(%rsi), %rsi
    jne	.LBB0_1
# %bb.3:                                # %bb.alias
    leaq	arm32_ip(%rip), %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    leaq	arm32_r12(%rip), %rsi
    cmoveq	%rax, %rsi
.LBB0_4:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_arm32_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm32_operand              # -- Begin function asmx_arm32_operand
    .p2align	4
asmx_arm32_operand:                     # @asmx_arm32_operand
.seh_proc asmx_arm32_operand
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rsi
    cmpb	$35, (%rcx)
    jne	.LBB1_1
# %bb.6:                                # %bb.number
    incq	%rsi
    movq	%rsi, %rcx
    callq	asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rsi
    movq	%rsi, %rdi
    jmp	.LBB1_5
.LBB1_1:                                # %next.5.i.preheader
    leaq	arm32_names(%rip), %rdi
    .p2align	4
.LBB1_2:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_5
# %bb.3:                                # %next.12.i
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 4(%rdi)
    leaq	4(%rdi), %rdi
    jne	.LBB1_2
# %bb.4:                                # %bb.alias.i
    leaq	arm32_ip(%rip), %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    leaq	arm32_r12(%rip), %rdi
    cmoveq	%rax, %rdi
.LBB1_5:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm32;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm32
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
    .globl	asmx_lower_arm32
    .p2align	4
asmx_lower_arm32:                       # @asmx_lower_arm32
.seh_proc asmx_lower_arm32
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
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rdx
    cmpq	$2, %r9
    jne	.LBB2_1
# %bb.30:                               # %bb.return_instruction
    leaq	arm32_bx(%rip), %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_23
# %bb.31:                               # %next.168
    movq	8(%r14), %rbx
    leaq	arm32_lr(%rip), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    movl	$2, %r15d
    leaq	arm32_return(%rip), %r14
    testq	%rax, %rax
    jne	.LBB2_20
# %bb.32:                               # %next.178
    leaq	arm32_r14(%rip), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_20
    jmp	.LBB2_23
.LBB2_1:                                # %next.61
    movq	%r9, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB2_23
# %bb.2:                                # %next.70
    movq	%r9, %rbp
    leaq	arm32_codes(%rip), %rcx
    callq	asmx_risc_table
    testq	%rax, %rax
    je	.LBB2_23
# %bb.3:                                # %next.78
    movq	%rax, %rcx
    addq	$8, %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movzbl	16(%rcx), %r13d
    movq	8(%r14), %r15
    leaq	arm32_names(%rip), %rbx
    .p2align	4
.LBB2_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_22
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB2_4 Depth=1
    cmpb	$0, 4(%rbx)
    leaq	4(%rbx), %rbx
    jne	.LBB2_4
# %bb.6:                                # %bb.alias.i
    leaq	arm32_ip(%rip), %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_23
# %bb.7:
    leaq	arm32_r12(%rip), %rbx
    jmp	.LBB2_8
.LBB2_22:                               # %asmx_arm32_register.exit
    testq	%rbx, %rbx
    je	.LBB2_23
.LBB2_8:                                # %next.89
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.9:                                # %next.97
    movq	24(%r14), %r12
    cmpb	$35, (%r12)
    jne	.LBB2_10
# %bb.24:                               # %bb.number.i
    incq	%r12
    movq	%r12, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    movq	%r12, %r15
    testq	%rax, %rax
    je	.LBB2_23
.LBB2_25:                               # %asmx_arm32_operand.exit
    testq	%r15, %r15
    je	.LBB2_23
# %bb.15:                               # %next.106
    cmpb	$109, %r13b
    jne	.LBB2_16
.LBB2_28:                               # %bb.one_operand
    cmpq	$4, %rbp
    movq	40(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_23
# %bb.29:
    leaq	arm32_move(%rip), %r14
    jmp	.LBB2_19
.LBB2_10:                               # %next.5.i.i.preheader
    leaq	arm32_names(%rip), %r15
    .p2align	4
.LBB2_11:                               # %next.5.i.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_25
# %bb.12:                               # %next.12.i.i
                                        #   in Loop: Header=BB2_11 Depth=1
    cmpb	$0, 4(%r15)
    leaq	4(%r15), %r15
    jne	.LBB2_11
# %bb.13:                               # %bb.alias.i.i
    leaq	arm32_ip(%rip), %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_23
# %bb.14:
    leaq	arm32_r12(%rip), %r15
    cmpb	$109, %r13b
    je	.LBB2_28
.LBB2_16:                               # %next.110
    cmpq	$4, %rbp
    movq	40(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_26
# %bb.17:
    movq	%rbx, %rdx
    jmp	.LBB2_18
.LBB2_26:                               # %next.114
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.27:                               # %next.122
    movq	40(%r14), %rcx
    movq	%rsi, %rdx
    callq	asmx_arm32_operand
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%r15, %rdx
    testq	%rax, %rax
    movq	%rax, %r15
    je	.LBB2_23
.LBB2_18:                               # %bb.two_operands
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 24(%rsi)
    leaq	arm32_binary(%rip), %r14
    movq	%rdx, %r15
.LBB2_19:                               # %bb.render
    movd	%ecx, %xmm1
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    movdqu	%xmm1, (%rsi)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rsi)
    movl	$1, %r15d
.LBB2_20:                               # %common.ret.sink.split
    movq	%rdi, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rax
    jmp	.LBB2_21
.LBB2_23:
    xorl	%eax, %eax
.LBB2_21:                               # %common.ret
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
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	arm32_codes                     # @arm32_codes
arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	arm32_names                     # @arm32_names
arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"

    .globl	arm32_ip                        # @arm32_ip
arm32_ip:
    .asciz	"ip"

    .globl	arm32_r12                       # @arm32_r12
arm32_r12:
    .asciz	"r12"

    .globl	arm32_bx                        # @arm32_bx
arm32_bx:
    .asciz	"bx"

    .globl	arm32_lr                        # @arm32_lr
arm32_lr:
    .asciz	"lr"

    .globl	arm32_r14                       # @arm32_r14
arm32_r14:
    .asciz	"r14"

    .globl	arm32_return                    # @arm32_return
arm32_return:
    .asciz	"    ret r0\n"

    .globl	arm32_move                      # @arm32_move
arm32_move:
    .asciz	"    #a #b, #c\n"

    .globl	arm32_binary                    # @arm32_binary
arm32_binary:
    .asciz	"    #a #b, #c, #d\n"

