    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_arm_register               # -- Begin function asmx_arm_register
    .type	asmx_arm_register,@function
asmx_arm_register:                      # @asmx_arm_register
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
    movzbl	(%rdi), %eax
    cmpq	%rax, %rsi
    jne	.LBB0_5
# %bb.1:                                # %next.9
    movq	%rdx, %rbx
    incq	%rdi
    movq	risc_zr@GOTPCREL(%rip), %rsi
    movq	%rdi, %r14
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_3
# %bb.2:
    movq	risc_zero@GOTPCREL(%rip), %rax
    jmp	.LBB0_6
.LBB0_3:                                # %next.19
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_5
# %bb.4:                                # %next.26
    movq	(%rbx), %rax
    cmpq	$30, %rax
    setb	%cl
    cmpq	$18, %rax
    setne	%dl
    testb	%dl, %cl
    jne	.LBB0_7
.LBB0_5:
    xorl	%eax, %eax
.LBB0_6:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.LBB0_7:                                # %next.37
    .cfi_def_cfa_offset 32
    shlq	$2, %rax
    addq	risc_register_names@GOTPCREL(%rip), %rax
    jmp	.LBB0_6
.Lfunc_end0:
    .size	asmx_arm_register, .Lfunc_end0-asmx_arm_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_preserved_index        # -- Begin function asmx_arm_preserved_index
    .type	asmx_arm_preserved_index,@function
asmx_arm_preserved_index:               # @asmx_arm_preserved_index
# %bb.0:                                # %entry
    subq	risc_register_names@GOTPCREL(%rip), %rdi
    addq	$-76, %rdi
    movq	%rdi, %rcx
    shrq	$2, %rcx
    cmpq	$41, %rdi
    movq	$-1, %rax
    cmovbq	%rcx, %rax
    retq
.Lfunc_end1:
    .size	asmx_arm_preserved_index, .Lfunc_end1-asmx_arm_preserved_index
                                        # -- End function
    .globl	asmx_rv_register                # -- Begin function asmx_rv_register
    .type	asmx_rv_register,@function
asmx_rv_register:                       # @asmx_rv_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    movq	rv_register_aliases@GOTPCREL(%rip), %r15
    xorl	%ebx, %ebx
    movq	risc_register_names@GOTPCREL(%rip), %r13
    xorl	%r12d, %r12d
    jmp	.LBB2_1
    .p2align	4
.LBB2_4:                                # %bb.advance
                                        #   in Loop: Header=BB2_1 Depth=1
    addq	$5, %r15
    addq	$4, %r12
    cmpq	$128, %r12
    je	.LBB2_5
.LBB2_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	.LBB2_4
# %bb.2:                                # %next.72
                                        #   in Loop: Header=BB2_1 Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_6
# %bb.3:                                # %next.79
                                        #   in Loop: Header=BB2_1 Depth=1
    leaq	(%r12,%r13), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_6:                                # %bb.known
    testq	%r12, %r12
    jne	.LBB2_7
# %bb.8:                                # %bb.known
    movq	risc_zero@GOTPCREL(%rip), %rbx
    jmp	.LBB2_5
.LBB2_7:
    addq	risc_register_names@GOTPCREL(%rip), %r12
    movq	%r12, %rbx
.LBB2_5:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_rv_register, .Lfunc_end2-asmx_rv_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_preserved_index         # -- Begin function asmx_rv_preserved_index
    .type	asmx_rv_preserved_index,@function
asmx_rv_preserved_index:                # @asmx_rv_preserved_index
# %bb.0:                                # %entry
    subq	risc_register_names@GOTPCREL(%rip), %rdi
    shrq	$2, %rdi
    leaq	-8(%rdi), %rcx
    leaq	-28(%rdi), %rax
    leaq	-16(%rdi), %rdx
    cmpq	$-10, %rax
    movq	$-1, %rax
    cmovaeq	%rdx, %rax
    cmpq	$2, %rcx
    cmovbq	%rcx, %rax
    retq
.Lfunc_end3:
    .size	asmx_rv_preserved_index, .Lfunc_end3-asmx_rv_preserved_index
                                        # -- End function
    .globl	asmx_risc_operand               # -- Begin function asmx_risc_operand
    .type	asmx_risc_operand,@function
asmx_risc_operand:                      # @asmx_risc_operand
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r14
    movq	%rdi, %rbx
    cmpq	$2, %rcx
    jne	.LBB4_1
# %bb.6:                                # %next.138
    movzbl	(%rbx), %eax
    cmpb	$35, %al
    jne	.LBB4_8
# %bb.7:                                # %next.144
    incq	%rbx
    jmp	.LBB4_13
.LBB4_1:                                # %bb.next.i.preheader
    movq	rv_register_aliases@GOTPCREL(%rip), %r12
    xorl	%r15d, %r15d
    movq	risc_register_names@GOTPCREL(%rip), %r13
    jmp	.LBB4_2
    .p2align	4
.LBB4_5:                                # %bb.advance.i
                                        #   in Loop: Header=BB4_2 Depth=1
    addq	$5, %r12
    addq	$4, %r15
    cmpq	$128, %r15
    je	.LBB4_13
.LBB4_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r12)
    je	.LBB4_5
# %bb.3:                                # %next.72.i
                                        #   in Loop: Header=BB4_2 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_14
# %bb.4:                                # %next.79.i
                                        #   in Loop: Header=BB4_2 Depth=1
    leaq	(%r15,%r13), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_5
.LBB4_14:                               # %bb.known.i
    testq	%r15, %r15
    je	.LBB4_16
# %bb.15:
    addq	risc_register_names@GOTPCREL(%rip), %r15
    jmp	.LBB4_17
.LBB4_8:                                # %bb.arm_register
    movzbl	%al, %eax
    cmpq	%rax, %rsi
    jne	.LBB4_13
# %bb.9:                                # %next.9.i
    leaq	1(%rbx), %r15
    movq	risc_zr@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_10
.LBB4_16:                               # %bb.known.i
    movq	risc_zero@GOTPCREL(%rip), %r15
    jmp	.LBB4_17
.LBB4_10:                               # %next.19.i
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.11:                               # %next.26.i
    movq	(%r14), %r15
    cmpq	$30, %r15
    setae	%al
    cmpq	$18, %r15
    sete	%cl
    orb	%al, %cl
    jne	.LBB4_13
# %bb.12:                               # %asmx_arm_register.exit
    shlq	$2, %r15
    addq	risc_register_names@GOTPCREL(%rip), %r15
    jne	.LBB4_17
.LBB4_13:                               # %bb.number
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %r15
.LBB4_17:                               # %common.ret
    movq	%r15, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	asmx_risc_operand, .Lfunc_end4-asmx_risc_operand
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_risc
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
    .globl	asmx_lower_risc
    .type	asmx_lower_risc,@function
asmx_lower_risc:                        # @asmx_lower_risc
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
    movq	%rsi, %rbp
    movq	(%rdx), %r13
    cmpq	$1, %rcx
    jne	.LBB5_4
# %bb.1:                                # %bb.possible_return
    movq	%rdi, %rbx
    movq	risc_ret@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.2:                                # %next.346
    cmpq	$2, %r15
    jne	.LBB5_11
# %bb.3:                                # %next.346
    movq	arm_return_text@GOTPCREL(%rip), %rsi
    jmp	.LBB5_12
.LBB5_4:                                # %next.185
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_9
# %bb.5:                                # %next.194
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_9
# %bb.6:                                # %next.202
    cmpq	$11, %r15
    jne	.LBB5_15
# %bb.7:                                # %next.202
    movq	rv32_opcodes@GOTPCREL(%rip), %r12
    jmp	.LBB5_16
.LBB5_11:
    movq	rv_return_text@GOTPCREL(%rip), %rsi
.LBB5_12:                               # %next.346
    movq	%rbx, %rdi
    movl	$2, %r14d
.LBB5_13:                               # %common.ret.sink.split
    movq	%rbp, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB5_14
.LBB5_15:
    movq	rv_opcodes@GOTPCREL(%rip), %r12
.LBB5_16:                               # %next.202
    xorl	%esi, %esi
    cmpq	$2, %r15
    sete	%al
    jne	.LBB5_18
# %bb.17:                               # %next.202
    movq	arm_opcodes@GOTPCREL(%rip), %r12
.LBB5_18:                               # %next.202
    cmpb	$0, (%r12)
    je	.LBB5_9
# %bb.19:                               # %next.215.preheader
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    movq	%rdx, (%rsp)                    # 8-byte Spill
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
    movb	%al, %sil
    shll	$3, %esi
    leaq	24(%rsi), %rbx
    orq	$16, %rsi
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    xorl	%r14d, %r14d
    .p2align	4
.LBB5_20:                               # %next.215
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_23
# %bb.21:                               # %next.222
                                        #   in Loop: Header=BB5_20 Depth=1
    cmpb	$0, (%r12,%rbx)
    leaq	(%r12,%rbx), %r12
    jne	.LBB5_20
    jmp	.LBB5_14
.LBB5_23:                               # %bb.destination
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	8(%rax), %r13
    cmpq	$2, %r15
    jne	.LBB5_26
# %bb.24:                               # %next.229
    movzbl	(%r13), %r14d
    leal	-121(%r14), %eax
    cmpb	$-2, %al
    jb	.LBB5_9
# %bb.33:                               # %next.9.i
    incq	%r13
    movq	risc_zr@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_43
# %bb.34:
    movq	risc_zero@GOTPCREL(%rip), %rbx
    movq	(%rsp), %rax                    # 8-byte Reload
    jmp	.LBB5_37
.LBB5_26:                               # %bb.next.i.preheader
    movq	%rbp, 16(%rsp)                  # 8-byte Spill
    movq	rv_register_aliases@GOTPCREL(%rip), %rbp
    xorl	%r14d, %r14d
    xorl	%ebx, %ebx
    jmp	.LBB5_28
    .p2align	4
.LBB5_27:                               # %bb.advance.i
                                        #   in Loop: Header=BB5_28 Depth=1
    addq	$5, %rbp
    addq	$4, %rbx
    cmpq	$128, %rbx
    je	.LBB5_14
.LBB5_28:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbp)
    je	.LBB5_27
# %bb.29:                               # %next.72.i
                                        #   in Loop: Header=BB5_28 Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_31
# %bb.30:                               # %next.79.i
                                        #   in Loop: Header=BB5_28 Depth=1
    movq	risc_register_names@GOTPCREL(%rip), %rax
    leaq	(%rbx,%rax), %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_27
.LBB5_31:                               # %bb.known.i
    testq	%rbx, %rbx
    jne	.LBB5_35
# %bb.32:                               # %bb.known.i
    movq	risc_zero@GOTPCREL(%rip), %rbx
    jmp	.LBB5_36
.LBB5_35:
    addq	risc_register_names@GOTPCREL(%rip), %rbx
.LBB5_36:                               # %bb.known.i
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	16(%rsp), %rbp                  # 8-byte Reload
    xorl	%r14d, %r14d
.LBB5_37:                               # %next.252
    cmpb	$48, (%rbx)
    je	.LBB5_9
# %bb.39:                               # %next.258
    movzbl	%r14b, %r13d
    movq	24(%rax), %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r15, %rcx
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.40:                               # %next.271
    movq	8(%rsp), %rcx                   # 8-byte Reload
    cmpb	$109, (%rcx,%r12)
    jne	.LBB5_47
# %bb.41:                               # %bb.move_shape
    xorl	%r14d, %r14d
    cmpq	$4, 32(%rsp)                    # 8-byte Folded Reload
    movq	24(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB5_14
# %bb.42:
    movq	risc_move_text@GOTPCREL(%rip), %rsi
    jmp	.LBB5_51
.LBB5_43:                               # %next.19.i
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.44:                               # %next.26.i
    movq	(%rbp), %rbx
    cmpq	$30, %rbx
    setae	%al
    cmpq	$18, %rbx
    sete	%cl
    orb	%al, %cl
    jne	.LBB5_9
# %bb.54:                               # %bb.check_destination
    shlq	$2, %rbx
    addq	risc_register_names@GOTPCREL(%rip), %rbx
    movq	(%rsp), %rax                    # 8-byte Reload
    jne	.LBB5_37
    jmp	.LBB5_9
.LBB5_47:                               # %next.278
    cmpq	$6, 32(%rsp)                    # 8-byte Folded Reload
    jne	.LBB5_9
# %bb.48:                               # %next.282
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	32(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_9
# %bb.49:                               # %next.290
    movq	%rbp, %rdx
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	40(%rcx), %rdi
    movq	%r13, %rsi
    movq	%r15, %rcx
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.50:
    movq	%rax, %r14
    movq	risc_binary_text@GOTPCREL(%rip), %rsi
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rax                   # 8-byte Reload
.LBB5_51:                               # %bb.render
    xorl	%ecx, %ecx
    cmpl	$119, %r13d
    sete	%cl
    leaq	8(%r12,%rcx,8), %rcx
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
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm1, (%rbp)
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 16(%rbp)
    movl	$1, %r14d
    jmp	.LBB5_13
.LBB5_9:
    xorl	%r14d, %r14d
.LBB5_14:                               # %common.ret
    movq	%r14, %rax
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
.Lfunc_end5:
    .size	asmx_lower_risc, .Lfunc_end5-asmx_lower_risc
    .cfi_endproc
                                        # -- End function
    .type	arm_opcodes,@object             # @arm_opcodes
    .section	.rodata,"a",@progbits
    .globl	arm_opcodes
arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_opcodes, 352

    .type	rv_opcodes,@object              # @rv_opcodes
    .globl	rv_opcodes
rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_opcodes, 720

    .type	rv32_opcodes,@object            # @rv32_opcodes
    .globl	rv32_opcodes
rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv32_opcodes, 456

    .type	risc_register_names,@object     # @risc_register_names
    .globl	risc_register_names
risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"
    .size	risc_register_names, 128

    .type	rv_register_aliases,@object     # @rv_register_aliases
    .globl	rv_register_aliases
rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"
    .size	rv_register_aliases, 160

    .type	risc_zero,@object               # @risc_zero
    .globl	risc_zero
risc_zero:
    .asciz	"0"
    .size	risc_zero, 2

    .type	risc_zr,@object                 # @risc_zr
    .globl	risc_zr
risc_zr:
    .asciz	"zr"
    .size	risc_zr, 3

    .type	risc_ret,@object                # @risc_ret
    .globl	risc_ret
risc_ret:
    .asciz	"ret"
    .size	risc_ret, 4

    .type	arm_return_text,@object         # @arm_return_text
    .globl	arm_return_text
arm_return_text:
    .asciz	"    ret x0\n"
    .size	arm_return_text, 12

    .type	rv_return_text,@object          # @rv_return_text
    .globl	rv_return_text
rv_return_text:
    .asciz	"    ret x10\n"
    .size	rv_return_text, 13

    .type	risc_move_text,@object          # @risc_move_text
    .globl	risc_move_text
risc_move_text:
    .asciz	"    #a #b, #c\n"
    .size	risc_move_text, 15

    .type	risc_binary_text,@object        # @risc_binary_text
    .globl	risc_binary_text
risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"
    .size	risc_binary_text, 19

    .section	".note.GNU-stack","",@progbits
