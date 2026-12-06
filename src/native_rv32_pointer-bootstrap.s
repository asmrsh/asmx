    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_rv32_pointer_mask          # -- Begin function asmx_rv32_pointer_mask
    .type	asmx_rv32_pointer_mask,@function
asmx_rv32_pointer_mask:                 # @asmx_rv32_pointer_mask
# %bb.0:                                # %entry
    testq	%rdi, %rdi
    je	.LBB0_1
# %bb.3:                                # %next.2
    pushq	%r14
    pushq	%rbx
    movq	(%rdi), %rsi
    testq	%rsi, %rsi
    je	.LBB0_4
# %bb.5:                                # %next.9.lr.ph
    cmpq	$1, %rsi
    jne	.LBB0_7
# %bb.6:
    xorl	%eax, %eax
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    jmp	.LBB0_10
.LBB0_1:
    xorl	%eax, %eax
    retq
.LBB0_4:
    xorl	%eax, %eax
    jmp	.LBB0_11
.LBB0_7:                                # %next.9.lr.ph.new
    movq	%rsi, %r8
    andq	$-2, %r8
    leaq	25(%rdi), %r9
    xorl	%eax, %eax
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    .p2align	4
.LBB0_8:                                # %next.9
                                        # =>This Inner Loop Header: Depth=1
    movzbl	-1(%r9), %r10d
    xorl	%r11d, %r11d
    cmpb	$3, %r10b
    sete	%r11b
    shlq	%cl, %r11
    movzbl	(%r9), %ebx
    movq	%rax, %r14
    orq	%r11, %r14
    xorl	%eax, %eax
    cmpb	$1, %r10b
    sete	%al
    leaq	(%rcx,%rax), %r10
    addq	%rax, %rcx
    incq	%rcx
    xorl	%eax, %eax
    cmpb	$3, %bl
    sete	%al
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rax
    orq	%r14, %rax
    xorl	%ecx, %ecx
    cmpb	$1, %bl
    sete	%cl
    addq	%r10, %rcx
    addq	$2, %rcx
    addq	$2, %rdx
    addq	$2, %r9
    cmpq	%rdx, %r8
    jne	.LBB0_8
# %bb.9:                                # %bb.done.loopexit.unr-lcssa
    testb	$1, %sil
    je	.LBB0_11
.LBB0_10:                               # %next.9.epil.preheader
    movq	%rax, %rsi
    xorl	%eax, %eax
    cmpb	$3, 24(%rdi,%rdx)
    sete	%al
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rax
    orq	%rsi, %rax
.LBB0_11:
    popq	%rbx
    popq	%r14
    retq
.Lfunc_end0:
    .size	asmx_rv32_pointer_mask, .Lfunc_end0-asmx_rv32_pointer_mask
                                        # -- End function
    .globl	rv32_typed_pointer              # -- Begin function rv32_typed_pointer
    .type	rv32_typed_pointer,@function
rv32_typed_pointer:                     # @rv32_typed_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rsi, %rbx
    callq	asmx_rv_register@PLT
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
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB1_5:                                # %next.54
    .cfi_def_cfa_offset 16
    xorl	%edx, %edx
    btq	%rcx, %rbx
    cmovaeq	%rdx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	rv32_typed_pointer, .Lfunc_end1-rv32_typed_pointer
    .cfi_endproc
                                        # -- End function
    .globl	rv32_pointer_operation          # -- Begin function rv32_pointer_operation
    .type	rv32_pointer_operation,@function
rv32_pointer_operation:                 # @rv32_pointer_operation
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpb	$0, (%rsi)
    je	.LBB2_1
# %bb.2:                                # %next.71.preheader
    movq	%rsi, %r15
    movq	%rdi, %r14
    xorl	%ebx, %ebx
    movq	%rsi, %r12
    .p2align	4
.LBB2_3:                                # %next.71
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_4
# %bb.5:                                # %next.78
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	%r12, %rdi
    callq	strlen@PLT
    leaq	(%r15,%rax), %r12
    incq	%r12
    cmpb	$0, 1(%r15,%rax)
    movq	%r12, %r15
    jne	.LBB2_3
    jmp	.LBB2_6
.LBB2_1:
    xorl	%ebx, %ebx
    jmp	.LBB2_6
.LBB2_4:
    movl	$1, %ebx
.LBB2_6:                                # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	rv32_pointer_operation, .Lfunc_end2-rv32_pointer_operation
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_rv32_pointer,@function
asmx_lower_rv32_pointer:                # @asmx_lower_rv32_pointer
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    testq	%r8, %r8
    je	.LBB3_37
# %bb.1:                                # %next.96
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	(%rdx), %r15
    movq	rv32_pointer_ret@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r9, %rbp
    callq	asmx_streq@PLT
    movq	%rbp, 24(%rsp)                  # 8-byte Spill
    movq	168(%rbp), %rcx
    testq	%rax, %rax
    je	.LBB3_2
# %bb.32:                               # %bb.returning
    cmpq	$1, %r14
    jne	.LBB3_17
# %bb.33:                               # %next.267
    testq	%rcx, %rcx
    je	.LBB3_34
.LBB3_36:                               # %bb.finished
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	$0, 168(%rax)
    jmp	.LBB3_37
.LBB3_2:                                # %next.108
    movq	%r15, 8(%rsp)                   # 8-byte Spill
    movq	%r13, 16(%rsp)                  # 8-byte Spill
    movq	%r12, 48(%rsp)                  # 8-byte Spill
    movq	%rbx, 40(%rsp)                  # 8-byte Spill
    testq	%rcx, %rcx
    je	.LBB3_3
.LBB3_17:                               # %bb.invalid
    movq	$-1, %rbx
    jmp	.LBB3_38
.LBB3_3:                                # %bb.next.preheader
    cmpq	$2, %r14
    jb	.LBB3_37
# %bb.4:                                # %next.115.preheader
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	8(%rax), %r13
    movl	$1, %r12d
    xorl	%ebx, %ebx
    movq	32(%rsp), %r15                  # 8-byte Reload
    jmp	.LBB3_5
    .p2align	4
.LBB3_11:                               # %bb.advance
                                        #   in Loop: Header=BB3_5 Depth=1
    incq	%r12
    addq	$8, %r13
    cmpq	%r12, %r14
    je	.LBB3_12
.LBB3_5:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r13), %rdi
    callq	asmx_rv_register@PLT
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
    btq	%rax, %r15
    jae	.LBB3_11
# %bb.9:                                # %next.127
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpq	$63, %r12
    ja	.LBB3_17
# %bb.10:                               # %next.131
                                        #   in Loop: Header=BB3_5 Depth=1
    btsq	%r12, %rbx
    movq	32(%rsp), %r15                  # 8-byte Reload
    jmp	.LBB3_11
.LBB3_34:                               # %next.269
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	152(%rax), %rax
    cmpq	$6, %rax
    jne	.LBB3_35
.LBB3_37:                               # %common.ret
    xorl	%ebx, %ebx
.LBB3_38:                               # %common.ret
    movq	%rbx, %rax
    addq	$56, %rsp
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
.LBB3_12:                               # %bb.classify
    .cfi_def_cfa_offset 112
    cmpq	$34, %rbx
    ja	.LBB3_17
# %bb.13:                               # %bb.classify
    leaq	.LJTI3_0(%rip), %rax
    movslq	(%rax,%rbx,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB3_18:                               # %bb.check_move
    cmpq	$4, %r14
    jne	.LBB3_17
# %bb.19:                               # %next.163
    movq	rv32_pointer_mov@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    jmp	.LBB3_22
.LBB3_35:                               # %next.275
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    sete	%cl
    leal	1(,%rcx,2), %eax
    testl	%eax, 32(%rsp)                  # 4-byte Folded Reload
    jne	.LBB3_17
    jmp	.LBB3_36
.LBB3_27:                               # %bb.advance_pointer
    cmpq	$6, %r14
    jne	.LBB3_17
# %bb.28:                               # %next.209
    movq	rv32_pointer_addi@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB3_17
# %bb.29:                               # %next.217
    movq	16(%rsp), %r14                  # 8-byte Reload
    movq	8(%r14), %rdi
    callq	asmx_rv_register@PLT
    movq	%rax, %rbx
    movq	24(%r14), %rdi
    callq	asmx_rv_register@PLT
    cmpq	%rbx, %rax
    jne	.LBB3_17
# %bb.30:                               # %next.232
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	40(%rax), %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_17
# %bb.31:                               # %next.241
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	(%rdx), %rax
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
    movdqu	%xmm1, (%rdx)
    movq	rv32_pointer_add@GOTPCREL(%rip), %rsi
    movq	48(%rsp), %rdi                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %ebx
    jmp	.LBB3_38
.LBB3_14:                               # %bb.memory
    cmpq	$7, %r14
    jne	.LBB3_17
# %bb.15:                               # %next.143
    movq	rv32_pointer_loads@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movq	%rbx, %rdi
    callq	rv32_pointer_operation@PLT
    testq	%rax, %rax
    jne	.LBB3_37
# %bb.16:                               # %next.151
    movq	rv32_pointer_stores@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	rv32_pointer_operation@PLT
    testq	%rax, %rax
    jne	.LBB3_37
    jmp	.LBB3_17
.LBB3_20:                               # %bb.check_load
    cmpq	$7, %r14
    jne	.LBB3_17
# %bb.21:                               # %next.175
    movq	rv32_pointer_loads@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	rv32_pointer_operation@PLT
.LBB3_22:                               # %next.175
    testq	%rax, %rax
    je	.LBB3_17
# %bb.23:                               # %bb.finish_scalar
    movq	24(%rsp), %rax                  # 8-byte Reload
    cmpq	$2, 152(%rax)
    jne	.LBB3_17
# %bb.24:                               # %next.189
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_17
# %bb.25:                               # %next.196
    movd	(%rax), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$3158392, %eax                  # imm = 0x303178
    jne	.LBB3_17
# %bb.26:                               # %next.202
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	$1, 168(%rax)
    jmp	.LBB3_37
.Lfunc_end3:
    .size	asmx_lower_rv32_pointer, .Lfunc_end3-asmx_lower_rv32_pointer
    .cfi_endproc
    .section	.rodata,"a",@progbits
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
                                        # -- End function
    .type	rv32_pointer_addi,@object       # @rv32_pointer_addi
    .globl	rv32_pointer_addi
rv32_pointer_addi:
    .asciz	"addi"
    .size	rv32_pointer_addi, 5

    .type	rv32_pointer_mov,@object        # @rv32_pointer_mov
    .globl	rv32_pointer_mov
rv32_pointer_mov:
    .asciz	"mv"
    .size	rv32_pointer_mov, 3

    .type	rv32_pointer_ret,@object        # @rv32_pointer_ret
    .globl	rv32_pointer_ret
rv32_pointer_ret:
    .asciz	"ret"
    .size	rv32_pointer_ret, 4

    .type	rv32_pointer_add,@object        # @rv32_pointer_add
    .globl	rv32_pointer_add
rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"
    .size	rv32_pointer_add, 20

    .type	rv32_pointer_loads,@object      # @rv32_pointer_loads
    .globl	rv32_pointer_loads
rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"
    .size	rv32_pointer_loads, 18

    .type	rv32_pointer_stores,@object     # @rv32_pointer_stores
    .globl	rv32_pointer_stores
rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"
    .size	rv32_pointer_stores, 10

    .section	".note.GNU-stack","",@progbits
