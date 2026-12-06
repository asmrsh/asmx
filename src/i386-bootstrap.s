    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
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
    .p2align 4
    .type	asmx_i386_argument,@function
asmx_i386_argument:                     # @asmx_i386_argument
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$7, %rcx
    jne	.LBB0_9
# %bb.1:                                # %next.8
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
    movq	%r8, %r13
    movq	%rdi, %r15
    movq	%rsi, %rbx
    movq	(%rdx), %rdi
    movq	i386_move_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.2:                                # %next.18
    movq	24(%r14), %rdi
    movq	i386_stack_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.3:                                # %next.28
    movq	16(%r14), %rax
    cmpb	$40, (%rax)
    jne	.LBB0_24
# %bb.4:                                # %next.36
    movq	32(%r14), %rax
    cmpb	$41, (%rax)
    jne	.LBB0_24
# %bb.5:                                # %next.44
    movq	40(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_24
# %bb.6:                                # %next.52
    movq	8(%r14), %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.7:                                # %next.61
    movq	(%rbx), %r12
    testb	$3, %r12b
    jne	.LBB0_24
# %bb.16:                               # %next.67
    shrq	$2, %r12
    decq	%r12
    cmpq	%r13, %r12
    jae	.LBB0_24
# %bb.17:                               # %next.76
    movq	48(%r14), %rdi
    movl	$52, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.18:                               # %next.84
    cmpb	$120, 2(%rax)
    jne	.LBB0_24
# %bb.19:                               # %next.90
    movq	%rax, %rcx
    movzbl	1(%rax), %edx
    xorl	%eax, %eax
    addl	$-97, %edx
    cmpl	$3, %edx
    ja	.LBB0_25
# %bb.20:                               # %next.90
    cmpl	$1, %edx
    je	.LBB0_25
# %bb.21:                               # %next.106
    movq	%r15, %rdi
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, (%rbx)
    movq	i386_stack_load@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB0_25
.LBB0_9:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB0_24:
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    xorl	%eax, %eax
.LBB0_25:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.Lfunc_end0:
    .size	asmx_i386_argument, .Lfunc_end0-asmx_i386_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_i386                 # -- Begin function asmx_lower_i386
    .p2align 4
    .type	asmx_lower_i386,@function
asmx_lower_i386:                        # @asmx_lower_i386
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
    movq	%r9, %rbx
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	asmx_i386_argument@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB1_1
.LBB1_9:                                # %common.ret
    movq	%rcx, %rax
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
.LBB1_1:                                # %bb.check.preheader
    .cfi_def_cfa_offset 80
    movq	%r12, 8(%rsp)                   # 8-byte Spill
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    cmpq	$2, %r14
    jb	.LBB1_11
# %bb.2:                                # %next.147.preheader
    leaq	8(%r15), %rbp
    leaq	-1(%r14), %r12
    jmp	.LBB1_3
    .p2align	4
.LBB1_10:                               # %bb.next
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$8, %rbp
    decq	%r12
    je	.LBB1_11
.LBB1_3:                                # %next.147
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rbx
    cmpb	$37, (%rbx)
    jne	.LBB1_10
# %bb.4:                                # %next.158
                                        #   in Loop: Header=BB1_3 Depth=1
    movq	i386_eax@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_10
# %bb.5:                                # %next.166
                                        #   in Loop: Header=BB1_3 Depth=1
    movq	i386_ecx@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_10
# %bb.6:                                # %next.174
                                        #   in Loop: Header=BB1_3 Depth=1
    movq	i386_edx@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_10
# %bb.7:                                # %next.182
                                        #   in Loop: Header=BB1_3 Depth=1
    movq	i386_cl@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_10
# %bb.8:
    xorl	%ecx, %ecx
    jmp	.LBB1_9
.LBB1_11:                               # %bb.lower
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	16(%rsp), %r8                   # 8-byte Reload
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
    jmp	asmx_lower_x86_full@PLT         # TAILCALL
.Lfunc_end1:
    .size	asmx_lower_i386, .Lfunc_end1-asmx_lower_i386
    .cfi_endproc
                                        # -- End function
    .type	i386_move_name,@object          # @i386_move_name
    .section	.rodata,"a",@progbits
    .globl	i386_move_name
i386_move_name:
    .asciz	"movl"
    .size	i386_move_name, 5

    .type	i386_stack_name,@object         # @i386_stack_name
    .globl	i386_stack_name
i386_stack_name:
    .asciz	"%esp"
    .size	i386_stack_name, 5

    .type	i386_stack_load,@object         # @i386_stack_load
    .globl	i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"
    .size	i386_stack_load, 20

    .type	i386_eax,@object                # @i386_eax
    .globl	i386_eax
i386_eax:
    .asciz	"%eax"
    .size	i386_eax, 5

    .type	i386_ecx,@object                # @i386_ecx
    .globl	i386_ecx
i386_ecx:
    .asciz	"%ecx"
    .size	i386_ecx, 5

    .type	i386_edx,@object                # @i386_edx
    .globl	i386_edx
i386_edx:
    .asciz	"%edx"
    .size	i386_edx, 5

    .type	i386_cl,@object                 # @i386_cl
    .globl	i386_cl
i386_cl:
    .asciz	"%cl"
    .size	i386_cl, 4

    .section	".note.GNU-stack","",@progbits
