    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_rv32_pointer_mask;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_rv32_pointer_mask          # -- Begin function asmx_rv32_pointer_mask
    .p2align	4
asmx_rv32_pointer_mask:                 # @asmx_rv32_pointer_mask
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    testq	%rcx, %rcx
    je	.LBB0_5
# %bb.1:                                # %next.2
    movq	(%rcx), %r8
    testq	%r8, %r8
    je	.LBB0_5
# %bb.2:                                # %next.9.lr.ph
    cmpq	$1, %r8
    jne	.LBB0_6
# %bb.3:
    movq	%rcx, %r9
    xorl	%eax, %eax
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    jmp	.LBB0_9
.LBB0_5:
    xorl	%eax, %eax
    jmp	.LBB0_10
.LBB0_6:                                # %next.9.lr.ph.new
    movq	%r8, %r10
    andq	$-2, %r10
    movq	%rcx, %r9
    leaq	25(%rcx), %r11
    xorl	%eax, %eax
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    .p2align	4
.LBB0_7:                                # %next.9
                                        # =>This Inner Loop Header: Depth=1
    movzbl	-1(%r11), %ebx
    xorl	%esi, %esi
    cmpb	$3, %bl
    sete	%sil
    shlq	%cl, %rsi
    movzbl	(%r11), %edi
    movq	%rax, %r14
    orq	%rsi, %r14
    xorl	%eax, %eax
    cmpb	$1, %bl
    sete	%al
    leaq	(%rcx,%rax), %rsi
    addq	%rax, %rcx
    incq	%rcx
    xorl	%eax, %eax
    cmpb	$3, %dil
    sete	%al
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rax
    orq	%r14, %rax
    xorl	%ecx, %ecx
    cmpb	$1, %dil
    sete	%cl
    addq	%rsi, %rcx
    addq	$2, %rcx
    addq	$2, %rdx
    addq	$2, %r11
    cmpq	%rdx, %r10
    jne	.LBB0_7
# %bb.8:                                # %bb.done.loopexit.unr-lcssa
    testb	$1, %r8b
    je	.LBB0_10
.LBB0_9:                                # %next.9.epil.preheader
    movq	%rax, %r8
    xorl	%eax, %eax
    cmpb	$3, 24(%r9,%rdx)
    sete	%al
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rax
    orq	%r8, %rax
.LBB0_10:                               # %bb.done
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    retq
                                        # -- End function
    .def	rv32_typed_pointer;
    .scl	2;
    .type	32;
    .endef
    .globl	rv32_typed_pointer              # -- Begin function rv32_typed_pointer
    .p2align	4
rv32_typed_pointer:                     # @rv32_typed_pointer
.seh_proc rv32_typed_pointer
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rdx, %rsi
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.40
    movzwl	(%rax), %ecx
    cmpl	$12664, %ecx                    # imm = 0x3178
    jne	.LBB1_3
# %bb.2:                                # %next.46
    movzbl	2(%rax), %ecx
    addq	$-48, %rcx
    cmpq	$8, %rcx
    jb	.LBB1_5
.LBB1_3:
    xorl	%eax, %eax
.LBB1_4:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB1_5:                                # %next.54
    xorl	%edx, %edx
    btq	%rcx, %rsi
    cmovaeq	%rdx, %rax
    jmp	.LBB1_4
    .seh_endproc
                                        # -- End function
    .def	rv32_pointer_operation;
    .scl	2;
    .type	32;
    .endef
    .globl	rv32_pointer_operation          # -- Begin function rv32_pointer_operation
    .p2align	4
rv32_pointer_operation:                 # @rv32_pointer_operation
.seh_proc rv32_pointer_operation
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpb	$0, (%rdx)
    je	.LBB2_1
# %bb.2:                                # %next.71.preheader
    movq	%rdx, %rbx
    movq	%rcx, %rdi
    xorl	%esi, %esi
    movq	%rdx, %r14
    .p2align	4
.LBB2_3:                                # %next.71
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_4
# %bb.5:                                # %next.78
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	%r14, %rcx
    callq	strlen
    leaq	(%rbx,%rax), %r14
    incq	%r14
    cmpb	$0, 1(%rbx,%rax)
    movq	%r14, %rbx
    jne	.LBB2_3
    jmp	.LBB2_6
.LBB2_1:
    xorl	%esi, %esi
    jmp	.LBB2_6
.LBB2_4:
    movl	$1, %esi
.LBB2_6:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_rv32_pointer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_rv32_pointer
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
    .text
    .globl	asmx_lower_rv32_pointer
    .p2align	4
asmx_lower_rv32_pointer:                # @asmx_lower_rv32_pointer
.seh_proc asmx_lower_rv32_pointer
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
    movq	176(%rsp), %rbp
    testq	%rbp, %rbp
    je	.LBB3_37
# %bb.1:                                # %next.96
    movq	%r9, %r15
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	184(%rsp), %r13
    movq	(%r8), %r14
    leaq	rv32_pointer_ret(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movq	168(%r13), %rcx
    testq	%rax, %rax
    je	.LBB3_2
# %bb.32:                               # %bb.returning
    cmpq	$1, %r15
    jne	.LBB3_17
# %bb.33:                               # %next.267
    testq	%rcx, %rcx
    je	.LBB3_34
.LBB3_36:                               # %bb.finished
    movq	$0, 168(%r13)
    jmp	.LBB3_37
.LBB3_2:                                # %next.108
    movq	%rdi, 40(%rsp)                  # 8-byte Spill
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    testq	%rcx, %rcx
    je	.LBB3_3
.LBB3_17:                               # %bb.invalid
    movq	$-1, %r12
    jmp	.LBB3_38
.LBB3_3:                                # %bb.next.preheader
    cmpq	$2, %r15
    jb	.LBB3_37
# %bb.4:                                # %next.115.preheader
    leaq	8(%rbx), %rsi
    movl	$1, %edi
    xorl	%r12d, %r12d
    jmp	.LBB3_5
    .p2align	4
.LBB3_11:                               # %bb.advance
                                        #   in Loop: Header=BB3_5 Depth=1
    incq	%rdi
    addq	$8, %rsi
    cmpq	%rdi, %r15
    je	.LBB3_12
.LBB3_5:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_11
# %bb.6:                                # %next.40.i
                                        #   in Loop: Header=BB3_5 Depth=1
    movzwl	(%rax), %ecx
    cmpl	$12664, %ecx                    # imm = 0x3178
    jne	.LBB3_11
# %bb.7:                                # %next.46.i
                                        #   in Loop: Header=BB3_5 Depth=1
    movzbl	2(%rax), %eax
    addq	$-48, %rax
    cmpq	$7, %rax
    ja	.LBB3_11
# %bb.8:                                # %next.54.i
                                        #   in Loop: Header=BB3_5 Depth=1
    btq	%rax, %rbp
    jae	.LBB3_11
# %bb.9:                                # %next.127
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpq	$63, %rdi
    ja	.LBB3_17
# %bb.10:                               # %next.131
                                        #   in Loop: Header=BB3_5 Depth=1
    btsq	%rdi, %r12
    jmp	.LBB3_11
.LBB3_34:                               # %next.269
    movq	152(%r13), %rax
    cmpq	$6, %rax
    jne	.LBB3_35
.LBB3_37:                               # %common.ret
    xorl	%r12d, %r12d
.LBB3_38:                               # %common.ret
    movq	%r12, %rax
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
.LBB3_12:                               # %bb.classify
    cmpq	$34, %r12
    ja	.LBB3_17
# %bb.13:                               # %bb.classify
    leaq	.LJTI3_0(%rip), %rax
    movslq	(%rax,%r12,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB3_18:                               # %bb.check_move
    cmpq	$4, %r15
    jne	.LBB3_17
# %bb.19:                               # %next.163
    leaq	rv32_pointer_mov(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    jmp	.LBB3_22
.LBB3_35:                               # %next.275
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    sete	%cl
    leal	1(,%rcx,2), %eax
    testl	%ebp, %eax
    jne	.LBB3_17
    jmp	.LBB3_36
.LBB3_27:                               # %bb.advance_pointer
    cmpq	$6, %r15
    jne	.LBB3_17
# %bb.28:                               # %next.209
    leaq	rv32_pointer_addi(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB3_17
# %bb.29:                               # %next.217
    movq	8(%rbx), %rcx
    callq	asmx_rv_register
    movq	%rax, %r14
    movq	24(%rbx), %rcx
    callq	asmx_rv_register
    cmpq	%r14, %rax
    jne	.LBB3_17
# %bb.30:                               # %next.232
    movq	40(%rbx), %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_17
# %bb.31:                               # %next.241
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	(%r8), %rax
    movq	%rax, %xmm1
    shlq	$52, %rax
    sarq	$52, %rax
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$24, %xmm0
    psrlq	$32, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI3_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%ecx, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm1
    por	%xmm2, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	.LCPI3_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    movdqu	%xmm1, (%r8)
    leaq	rv32_pointer_add(%rip), %rdx
    movq	40(%rsp), %rcx                  # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %r12d
    jmp	.LBB3_38
.LBB3_14:                               # %bb.memory
    cmpq	$7, %r15
    jne	.LBB3_17
# %bb.15:                               # %next.143
    leaq	rv32_pointer_loads(%rip), %rdx
    movq	%r14, %rcx
    callq	rv32_pointer_operation
    testq	%rax, %rax
    jne	.LBB3_37
# %bb.16:                               # %next.151
    leaq	rv32_pointer_stores(%rip), %rdx
    movq	%r14, %rcx
    callq	rv32_pointer_operation
    testq	%rax, %rax
    jne	.LBB3_37
    jmp	.LBB3_17
.LBB3_20:                               # %bb.check_load
    cmpq	$7, %r15
    jne	.LBB3_17
# %bb.21:                               # %next.175
    leaq	rv32_pointer_loads(%rip), %rdx
    movq	%r14, %rcx
    callq	rv32_pointer_operation
.LBB3_22:                               # %next.175
    testq	%rax, %rax
    je	.LBB3_17
# %bb.23:                               # %bb.finish_scalar
    cmpq	$2, 152(%r13)
    jne	.LBB3_17
# %bb.24:                               # %next.189
    movq	8(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_17
# %bb.25:                               # %next.196
    movd	(%rax), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$3158392, %eax                  # imm = 0x303178
    jne	.LBB3_17
# %bb.26:                               # %next.202
    movq	$1, 168(%r13)
    jmp	.LBB3_37
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_38-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_18-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_27-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_14-.LJTI3_0
    .long	.LBB3_17-.LJTI3_0
    .long	.LBB3_20-.LJTI3_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	rv32_pointer_addi               # @rv32_pointer_addi
rv32_pointer_addi:
    .asciz	"addi"

    .globl	rv32_pointer_mov                # @rv32_pointer_mov
rv32_pointer_mov:
    .asciz	"mv"

    .globl	rv32_pointer_ret                # @rv32_pointer_ret
rv32_pointer_ret:
    .asciz	"ret"

    .globl	rv32_pointer_add                # @rv32_pointer_add
rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"

    .globl	rv32_pointer_loads              # @rv32_pointer_loads
rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"

    .globl	rv32_pointer_stores             # @rv32_pointer_stores
rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"

