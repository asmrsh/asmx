    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_arm32_register             # -- Begin function asmx_arm32_register
    .p2align 4
    .type	asmx_arm32_register,@function
asmx_arm32_register:                    # @asmx_arm32_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %r14
    movq	arm32_names@GOTPCREL(%rip), %rbx
    .p2align	4
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 4(%rbx)
    leaq	4(%rbx), %rbx
    jne	.LBB0_1
# %bb.3:                                # %bb.alias
    movq	arm32_ip@GOTPCREL(%rip), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    je	.LBB0_5
# %bb.4:                                # %bb.alias
    movq	arm32_r12@GOTPCREL(%rip), %rbx
.LBB0_5:                                # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_arm32_register, .Lfunc_end0-asmx_arm32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm32_operand              # -- Begin function asmx_arm32_operand
    .p2align 4
    .type	asmx_arm32_operand,@function
asmx_arm32_operand:                     # @asmx_arm32_operand
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rbx
    cmpb	$35, (%rdi)
    jne	.LBB1_1
# %bb.6:                                # %bb.number
    incq	%rbx
    movq	%rbx, %rdi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %r14
.LBB1_7:                                # %common.ret
    movq	%r14, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.LBB1_1:                                # %next.5.i.preheader
    .cfi_def_cfa_offset 32
    movq	arm32_names@GOTPCREL(%rip), %r14
    .p2align	4
.LBB1_2:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_7
# %bb.3:                                # %next.12.i
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 4(%r14)
    leaq	4(%r14), %r14
    jne	.LBB1_2
# %bb.4:                                # %bb.alias.i
    movq	arm32_ip@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %r14
    testq	%rax, %rax
    je	.LBB1_7
# %bb.5:                                # %bb.alias.i
    movq	arm32_r12@GOTPCREL(%rip), %r14
    jmp	.LBB1_7
.Lfunc_end1:
    .size	asmx_arm32_operand, .Lfunc_end1-asmx_arm32_operand
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .p2align 4
    .type	asmx_lower_arm32,@function
asmx_lower_arm32:                       # @asmx_lower_arm32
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rsi
    cmpq	$2, %rcx
    jne	.LBB2_1
# %bb.30:                               # %bb.return_instruction
    movq	arm32_bx@GOTPCREL(%rip), %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_23
# %bb.31:                               # %next.168
    movq	8(%r12), %r15
    movq	arm32_lr@GOTPCREL(%rip), %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    movl	$2, %r13d
    movq	arm32_return@GOTPCREL(%rip), %r12
    testq	%rax, %rax
    jne	.LBB2_20
# %bb.32:                               # %next.178
    movq	arm32_r14@GOTPCREL(%rip), %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_20
    jmp	.LBB2_23
.LBB2_1:                                # %next.61
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB2_23
# %bb.2:                                # %next.70
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	arm32_codes@GOTPCREL(%rip), %rdi
    callq	asmx_risc_table@PLT
    testq	%rax, %rax
    je	.LBB2_23
# %bb.3:                                # %next.78
    movq	%rax, %rcx
    addq	$8, %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movzbl	16(%rcx), %ebp
    movq	8(%r12), %r13
    movq	arm32_names@GOTPCREL(%rip), %r15
    .p2align	4
.LBB2_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_22
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB2_4 Depth=1
    cmpb	$0, 4(%r15)
    leaq	4(%r15), %r15
    jne	.LBB2_4
# %bb.6:                                # %bb.alias.i
    movq	arm32_ip@GOTPCREL(%rip), %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_23
# %bb.7:
    movq	arm32_r12@GOTPCREL(%rip), %r15
    jmp	.LBB2_8
.LBB2_22:                               # %asmx_arm32_register.exit
    testq	%r15, %r15
    je	.LBB2_23
.LBB2_8:                                # %next.89
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.9:                                # %next.97
    movb	%bpl, 7(%rsp)                   # 1-byte Spill
    movq	24(%r12), %rbp
    cmpb	$35, (%rbp)
    jne	.LBB2_10
# %bb.24:                               # %bb.number.i
    incq	%rbp
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    movq	%rbp, %r13
    testq	%rax, %rax
    je	.LBB2_23
.LBB2_25:                               # %asmx_arm32_operand.exit
    testq	%r13, %r13
    je	.LBB2_23
# %bb.15:                               # %next.106
    cmpb	$109, 7(%rsp)                   # 1-byte Folded Reload
    jne	.LBB2_16
.LBB2_28:                               # %bb.one_operand
    cmpq	$4, 16(%rsp)                    # 8-byte Folded Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jne	.LBB2_23
# %bb.29:
    movq	arm32_move@GOTPCREL(%rip), %r12
    jmp	.LBB2_19
.LBB2_10:                               # %next.5.i.i.preheader
    movq	arm32_names@GOTPCREL(%rip), %r13
    .p2align	4
.LBB2_11:                               # %next.5.i.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_25
# %bb.12:                               # %next.12.i.i
                                        #   in Loop: Header=BB2_11 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	.LBB2_11
# %bb.13:                               # %bb.alias.i.i
    movq	arm32_ip@GOTPCREL(%rip), %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_23
# %bb.14:
    movq	arm32_r12@GOTPCREL(%rip), %r13
    cmpb	$109, 7(%rsp)                   # 1-byte Folded Reload
    je	.LBB2_28
.LBB2_16:                               # %next.110
    cmpq	$4, 16(%rsp)                    # 8-byte Folded Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jne	.LBB2_26
# %bb.17:
    movq	%r15, %rdx
    jmp	.LBB2_18
.LBB2_26:                               # %next.114
    movq	32(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.27:                               # %next.122
    movq	40(%r12), %rdi
    movq	%rbx, %rsi
    callq	asmx_arm32_operand@PLT
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	%r13, %rdx
    testq	%rax, %rax
    movq	%rax, %r13
    je	.LBB2_23
.LBB2_18:                               # %bb.two_operands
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
    movq	%xmm0, 24(%rbx)
    movq	arm32_binary@GOTPCREL(%rip), %r12
    movq	%rdx, %r13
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rbx)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rbx)
    movl	$1, %r13d
.LBB2_20:                               # %common.ret.sink.split
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r13, %rax
    jmp	.LBB2_21
.LBB2_23:
    xorl	%eax, %eax
.LBB2_21:                               # %common.ret
    addq	$24, %rsp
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
.Lfunc_end2:
    .size	asmx_lower_arm32, .Lfunc_end2-asmx_lower_arm32
    .cfi_endproc
                                        # -- End function
    .type	arm32_codes,@object             # @arm32_codes
    .section	.rodata,"a",@progbits
    .globl	arm32_codes
arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm32_codes, 320

    .type	arm32_names,@object             # @arm32_names
    .globl	arm32_names
arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"
    .size	arm32_names, 24

    .type	arm32_ip,@object                # @arm32_ip
    .globl	arm32_ip
arm32_ip:
    .asciz	"ip"
    .size	arm32_ip, 3

    .type	arm32_r12,@object               # @arm32_r12
    .globl	arm32_r12
arm32_r12:
    .asciz	"r12"
    .size	arm32_r12, 4

    .type	arm32_bx,@object                # @arm32_bx
    .globl	arm32_bx
arm32_bx:
    .asciz	"bx"
    .size	arm32_bx, 3

    .type	arm32_lr,@object                # @arm32_lr
    .globl	arm32_lr
arm32_lr:
    .asciz	"lr"
    .size	arm32_lr, 3

    .type	arm32_r14,@object               # @arm32_r14
    .globl	arm32_r14
arm32_r14:
    .asciz	"r14"
    .size	arm32_r14, 4

    .type	arm32_return,@object            # @arm32_return
    .globl	arm32_return
arm32_return:
    .asciz	"    ret r0\n"
    .size	arm32_return, 12

    .type	arm32_move,@object              # @arm32_move
    .globl	arm32_move
arm32_move:
    .asciz	"    #a #b, #c\n"
    .size	arm32_move, 15

    .type	arm32_binary,@object            # @arm32_binary
    .globl	arm32_binary
arm32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	arm32_binary, 19

    .section	".note.GNU-stack","",@progbits
