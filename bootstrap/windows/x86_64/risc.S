    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_arm_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_arm_register               # -- Begin function asmx_arm_register
    .p2align	4
asmx_arm_register:                      # @asmx_arm_register
.seh_proc asmx_arm_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movzbl	(%rcx), %eax
    cmpq	%rax, %rdx
    jne	.LBB0_5
# %bb.1:                                # %next.9
    movq	%r8, %rsi
    incq	%rcx
    leaq	risc_zr(%rip), %rdx
    movq	%rcx, %rdi
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_3
# %bb.2:
    leaq	risc_zero(%rip), %rax
    jmp	.LBB0_6
.LBB0_3:                                # %next.19
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_5
# %bb.4:                                # %next.26
    movq	(%rsi), %rax
    cmpq	$30, %rax
    setb	%cl
    cmpq	$18, %rax
    setne	%dl
    testb	%dl, %cl
    jne	.LBB0_7
.LBB0_5:
    xorl	%eax, %eax
.LBB0_6:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB0_7:                                # %next.37
    leaq	risc_register_names(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    jmp	.LBB0_6
    .seh_endproc
                                        # -- End function
    .def	asmx_arm_preserved_index;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_preserved_index        # -- Begin function asmx_arm_preserved_index
    .p2align	4
asmx_arm_preserved_index:               # @asmx_arm_preserved_index
# %bb.0:                                # %entry
    leaq	risc_register_names(%rip), %rax
    subq	%rax, %rcx
    addq	$-76, %rcx
    movq	%rcx, %rdx
    shrq	$2, %rdx
    cmpq	$41, %rcx
    movq	$-1, %rax
    cmovbq	%rdx, %rax
    retq
                                        # -- End function
    .def	asmx_rv_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_register                # -- Begin function asmx_rv_register
    .p2align	4
asmx_rv_register:                       # @asmx_rv_register
.seh_proc asmx_rv_register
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
    movq	%rcx, %rsi
    leaq	rv_register_aliases(%rip), %rdi
    xorl	%r14d, %r14d
    leaq	risc_register_names(%rip), %r15
    jmp	.LBB2_1
    .p2align	4
.LBB2_4:                                # %bb.advance
                                        #   in Loop: Header=BB2_1 Depth=1
    addq	$5, %rdi
    addq	$4, %r14
    cmpq	$128, %r14
    je	.LBB2_5
.LBB2_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rdi)
    je	.LBB2_4
# %bb.2:                                # %next.72
                                        #   in Loop: Header=BB2_1 Depth=1
    leaq	(%r14,%r15), %rbx
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.3:                                # %next.79
                                        #   in Loop: Header=BB2_1 Depth=1
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_7:                                # %bb.known
    testq	%r14, %r14
    leaq	risc_zero(%rip), %rax
    cmoveq	%rax, %rbx
    jmp	.LBB2_6
.LBB2_5:
    xorl	%ebx, %ebx
.LBB2_6:                                # %common.ret
    movq	%rbx, %rax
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
    .def	asmx_rv_preserved_index;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_preserved_index         # -- Begin function asmx_rv_preserved_index
    .p2align	4
asmx_rv_preserved_index:                # @asmx_rv_preserved_index
# %bb.0:                                # %entry
    leaq	risc_register_names(%rip), %rax
    subq	%rax, %rcx
    shrq	$2, %rcx
    leaq	-8(%rcx), %rdx
    leaq	-28(%rcx), %rax
    addq	$-16, %rcx
    cmpq	$-10, %rax
    movq	$-1, %rax
    cmovaeq	%rcx, %rax
    cmpq	$2, %rdx
    cmovbq	%rdx, %rax
    retq
                                        # -- End function
    .def	asmx_risc_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_risc_operand               # -- Begin function asmx_risc_operand
    .p2align	4
asmx_risc_operand:                      # @asmx_risc_operand
.seh_proc asmx_risc_operand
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
    movq	%r8, %rdi
    movq	%rcx, %rsi
    cmpq	$2, %r9
    jne	.LBB4_1
# %bb.6:                                # %next.138
    movzbl	(%rsi), %eax
    cmpb	$35, %al
    jne	.LBB4_8
# %bb.7:                                # %next.144
    incq	%rsi
    jmp	.LBB4_14
.LBB4_1:                                # %bb.next.i.preheader
    leaq	rv_register_aliases(%rip), %rbx
    xorl	%r15d, %r15d
    leaq	risc_register_names(%rip), %r12
    jmp	.LBB4_2
    .p2align	4
.LBB4_5:                                # %bb.advance.i
                                        #   in Loop: Header=BB4_2 Depth=1
    addq	$5, %rbx
    addq	$4, %r15
    cmpq	$128, %r15
    je	.LBB4_14
.LBB4_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	.LBB4_5
# %bb.3:                                # %next.72.i
                                        #   in Loop: Header=BB4_2 Depth=1
    leaq	(%r15,%r12), %r14
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_16
# %bb.4:                                # %next.79.i
                                        #   in Loop: Header=BB4_2 Depth=1
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_5
.LBB4_16:                               # %bb.known.i
    testq	%r15, %r15
    leaq	risc_zero(%rip), %rax
    cmoveq	%rax, %r14
    jmp	.LBB4_15
.LBB4_8:                                # %bb.arm_register
    movzbl	%al, %eax
    cmpq	%rax, %rdx
    jne	.LBB4_14
# %bb.9:                                # %next.9.i
    leaq	1(%rsi), %rbx
    leaq	risc_zr(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_11
# %bb.10:
    leaq	risc_zero(%rip), %r14
    jmp	.LBB4_15
.LBB4_11:                               # %next.19.i
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB4_14
# %bb.12:                               # %next.26.i
    movq	(%rdi), %rax
    cmpq	$30, %rax
    setae	%cl
    cmpq	$18, %rax
    sete	%dl
    orb	%cl, %dl
    jne	.LBB4_14
# %bb.13:                               # %asmx_arm_register.exit
    shlq	$2, %rax
    leaq	risc_register_names(%rip), %r14
    addq	%rax, %r14
    jne	.LBB4_15
.LBB4_14:                               # %bb.number
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rsi
    movq	%rsi, %r14
.LBB4_15:                               # %common.ret
    movq	%r14, %rax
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
    .def	asmx_lower_risc;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_risc:                        # @asmx_lower_risc
.seh_proc asmx_lower_risc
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
    subq	$88, %rsp
    .seh_stackalloc 88
    movaps	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%rdx, %r13
    movq	192(%rsp), %rbx
    movq	(%r8), %r15
    cmpq	$1, %r9
    jne	.LBB5_4
# %bb.1:                                # %bb.possible_return
    movq	%rcx, %rsi
    leaq	risc_ret(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_13
# %bb.2:                                # %next.346
    cmpq	$2, %rbx
    leaq	arm_return_text(%rip), %rax
    leaq	rv_return_text(%rip), %rdx
    cmoveq	%rax, %rdx
    movl	$2, %edi
    movq	%rsi, %rcx
.LBB5_3:                                # %common.ret.sink.split
    movq	%r13, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB5_14
.LBB5_4:                                # %next.185
    movq	%r9, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_13
# %bb.5:                                # %next.194
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_13
# %bb.6:                                # %next.202
    cmpq	$11, %rbx
    leaq	rv32_opcodes(%rip), %rax
    leaq	rv_opcodes(%rip), %rdx
    cmoveq	%rax, %rdx
    xorl	%ebp, %ebp
    cmpq	$2, %rbx
    sete	%al
    leaq	arm_opcodes(%rip), %r14
    cmovneq	%rdx, %r14
    cmpb	$0, (%r14)
    je	.LBB5_13
# %bb.7:                                # %next.215.preheader
    movq	%r9, 48(%rsp)                   # 8-byte Spill
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	%rcx, 40(%rsp)                  # 8-byte Spill
    movb	%al, %bpl
    shll	$3, %ebp
    leaq	24(%rbp), %rsi
    orq	$16, %rbp
    xorl	%edi, %edi
    .p2align	4
.LBB5_8:                                # %next.215
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_15
# %bb.9:                                # %next.222
                                        #   in Loop: Header=BB5_8 Depth=1
    cmpb	$0, (%r14,%rsi)
    leaq	(%r14,%rsi), %r14
    jne	.LBB5_8
    jmp	.LBB5_14
.LBB5_15:                               # %bb.destination
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %r12
    cmpq	$2, %rbx
    jne	.LBB5_18
# %bb.16:                               # %next.229
    movzbl	(%r12), %edi
    leal	-121(%rdi), %eax
    cmpb	$-2, %al
    jb	.LBB5_13
# %bb.24:                               # %next.9.i
    incq	%r12
    leaq	risc_zr(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_32
# %bb.25:
    leaq	risc_zero(%rip), %r15
    jmp	.LBB5_26
.LBB5_18:                               # %bb.next.i.preheader
    movq	%r13, 56(%rsp)                  # 8-byte Spill
    leaq	rv_register_aliases(%rip), %r13
    xorl	%edi, %edi
    xorl	%esi, %esi
    jmp	.LBB5_20
    .p2align	4
.LBB5_19:                               # %bb.advance.i
                                        #   in Loop: Header=BB5_20 Depth=1
    addq	$5, %r13
    addq	$4, %rsi
    cmpq	$128, %rsi
    je	.LBB5_14
.LBB5_20:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r13)
    je	.LBB5_19
# %bb.21:                               # %next.72.i
                                        #   in Loop: Header=BB5_20 Depth=1
    leaq	risc_register_names(%rip), %rax
    leaq	(%rsi,%rax), %r15
    movq	%r13, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_23
# %bb.22:                               # %next.79.i
                                        #   in Loop: Header=BB5_20 Depth=1
    movq	%r15, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_19
.LBB5_23:                               # %bb.known.i
    testq	%rsi, %rsi
    leaq	risc_zero(%rip), %rax
    cmoveq	%rax, %r15
    xorl	%edi, %edi
    movq	56(%rsp), %r13                  # 8-byte Reload
.LBB5_26:                               # %next.252
    cmpb	$48, (%r15)
    je	.LBB5_13
# %bb.28:                               # %next.258
    movzbl	%dil, %r12d
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	24(%rax), %rcx
    movq	%r12, %rdx
    movq	%r13, %r8
    movq	%rbx, %r9
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB5_13
# %bb.29:                               # %next.271
    cmpb	$109, (%rbp,%r14)
    jne	.LBB5_36
# %bb.30:                               # %bb.move_shape
    xorl	%edi, %edi
    cmpq	$4, 48(%rsp)                    # 8-byte Folded Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB5_14
# %bb.31:
    leaq	risc_move_text(%rip), %rdx
    jmp	.LBB5_40
.LBB5_32:                               # %next.19.i
    movq	%r12, %rcx
    movq	%r13, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_13
# %bb.33:                               # %next.26.i
    movq	(%r13), %rax
    cmpq	$30, %rax
    setae	%cl
    cmpq	$18, %rax
    sete	%dl
    orb	%cl, %dl
    jne	.LBB5_13
# %bb.43:                               # %bb.check_destination
    shlq	$2, %rax
    leaq	risc_register_names(%rip), %r15
    addq	%rax, %r15
    jne	.LBB5_26
    jmp	.LBB5_13
.LBB5_36:                               # %next.278
    cmpq	$6, 48(%rsp)                    # 8-byte Folded Reload
    jne	.LBB5_13
# %bb.37:                               # %next.282
    movq	32(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_13
# %bb.38:                               # %next.290
    movq	%rax, %rsi
    movq	40(%rcx), %rcx
    movq	%r12, %rdx
    movq	%r13, %r8
    movq	%rbx, %r9
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB5_13
# %bb.39:
    movq	%rax, %rdi
    leaq	risc_binary_text(%rip), %rdx
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %rax
.LBB5_40:                               # %bb.render
    xorl	%r8d, %r8d
    cmpl	$119, %r12d
    sete	%r8b
    leaq	8(%r14,%r8,8), %r8
    movd	%r8d, %xmm1
    movq	%r8, %xmm0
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
    movdqu	%xmm1, (%r13)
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 16(%r13)
    movl	$1, %edi
    jmp	.LBB5_3
.LBB5_13:
    xorl	%edi, %edi
.LBB5_14:                               # %common.ret
    movq	%rdi, %rax
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$88, %rsp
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
    .globl	arm_opcodes                     # @arm_opcodes
arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	rv_opcodes                      # @rv_opcodes
rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	rv32_opcodes                    # @rv32_opcodes
rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	risc_register_names             # @risc_register_names
risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"

    .globl	rv_register_aliases             # @rv_register_aliases
rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"

    .globl	risc_zero                       # @risc_zero
risc_zero:
    .asciz	"0"

    .globl	risc_zr                         # @risc_zr
risc_zr:
    .asciz	"zr"

    .globl	risc_ret                        # @risc_ret
risc_ret:
    .asciz	"ret"

    .globl	arm_return_text                 # @arm_return_text
arm_return_text:
    .asciz	"    ret x0\n"

    .globl	rv_return_text                  # @rv_return_text
rv_return_text:
    .asciz	"    ret x10\n"

    .globl	risc_move_text                  # @risc_move_text
risc_move_text:
    .asciz	"    #a #b, #c\n"

    .globl	risc_binary_text                # @risc_binary_text
risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"

