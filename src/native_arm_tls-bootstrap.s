    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm_tls_pointer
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
    .globl	asmx_lower_arm_tls_pointer
    .type	asmx_lower_arm_tls_pointer,@function
asmx_lower_arm_tls_pointer:             # @asmx_lower_arm_tls_pointer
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r12
    movq	%rdi, %rbx
    movq	160(%r8), %r13
    movq	(%rdx), %rdi
    testq	%r13, %r13
    je	.LBB0_16
# %bb.1:                                # %bb.add_offset
    movq	$-1, %rax
    cmpq	$9, %rcx
    jne	.LBB0_31
# %bb.2:                                # %next.78
    movq	%r8, %r15
    movq	%rsi, %r14
    movq	arm_tls_add@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_35
# %bb.3:                                # %next.86
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    movq	$-1, %rax
    jne	.LBB0_31
# %bb.4:                                # %next.94
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB0_31
# %bb.5:                                # %next.102
    movq	40(%r12), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB0_31
# %bb.6:                                # %next.110
    movq	56(%r12), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB0_31
# %bb.7:                                # %next.118
    movq	24(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    cmpq	%r13, %rax
    jne	.LBB0_35
# %bb.8:                                # %next.131
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB0_35
# %bb.9:                                # %next.141
    cmpb	$120, (%rax)
    jne	.LBB0_35
# %bb.10:                               # %next.147
    movq	%rax, (%rsp)                    # 8-byte Spill
    movq	48(%r12), %rbp
    movq	64(%r12), %r12
    movq	%r12, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB0_35
# %bb.11:                               # %next.156
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	asmx_address_register@PLT
    testq	%rax, %rax
    je	.LBB0_37
# %bb.12:                               # %bb.low_half
    movq	%rax, %r13
    movq	arm_tls_low@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_14
# %bb.13:                               # %next.203
    movq	arm_tls_low_nc@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_35
.LBB0_14:                               # %bb.match_symbol
    movq	(%r13), %rax
    movq	16(%rax), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	$-1, %rax
    movq	(%rsp), %rcx                    # 8-byte Reload
    je	.LBB0_31
# %bb.15:                               # %next.222
    movq	%r13, %rdi
    movq	%rcx, %r13
    callq	asmx_discard_address@PLT
    movq	$0, 160(%r15)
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r14)
    movq	arm_tls_address@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
    jmp	.LBB0_27
.LBB0_16:                               # %next.10
    cmpq	$4, %rcx
    jne	.LBB0_30
# %bb.17:                               # %next.14
    movq	%r8, %r15
    movq	%rsi, %r14
    movq	arm_tls_mrs@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_30
# %bb.18:                               # %next.22
    movq	16(%r12), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB0_31
# %bb.19:                               # %next.30
    movq	24(%r12), %rcx
    movzbl	(%rcx), %esi
    movq	arm_tls_tpidr@GOTPCREL(%rip), %rdx
    incq	%rdx
    incq	%rcx
    movb	$116, %r8b
    movq	%r15, %rdi
    .p2align	4
.LBB0_20:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    xorb	%sil, %r8b
    testb	$-33, %r8b
    jne	.LBB0_31
# %bb.21:                               # %next.48
                                        #   in Loop: Header=BB0_20 Depth=1
    movzbl	(%rcx), %esi
    movzbl	(%rdx), %r8d
    incq	%rdx
    incq	%rcx
    testb	%r8b, %r8b
    jne	.LBB0_20
# %bb.22:                               # %bb.started
    testb	%sil, %sil
    jne	.LBB0_31
# %bb.23:                               # %next.54
    cmpq	$0, 64(%rdi)
    jne	.LBB0_31
# %bb.24:                               # %next.58
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB0_35
# %bb.25:                               # %next.68
    movq	%rax, %rcx
    cmpb	$120, (%rax)
    movq	$-1, %rax
    jne	.LBB0_31
.LBB0_26:                               # %bb.defer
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
    movq	%xmm0, 160(%r15)
    movq	arm_tls_kill@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
.LBB0_27:                               # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB0_31
.LBB0_30:
    xorl	%eax, %eax
    jmp	.LBB0_31
.LBB0_37:                               # %next.163
    movq	arm_tls_high@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_35
# %bb.38:                               # %next.171
    movl	$4, %ecx
    movq	%r15, %rdi
    movq	(%rsp), %r13                    # 8-byte Reload
    movq	%r13, %rsi
    movq	%r12, %rdx
    callq	asmx_remember_address@PLT
    movq	%r13, %rcx
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB0_26
    jmp	.LBB0_31
.LBB0_35:
    movq	$-1, %rax
.LBB0_31:                               # %common.ret
    addq	$8, %rsp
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
.Lfunc_end0:
    .size	asmx_lower_arm_tls_pointer, .Lfunc_end0-asmx_lower_arm_tls_pointer
    .cfi_endproc
                                        # -- End function
    .type	arm_tls_mrs,@object             # @arm_tls_mrs
    .section	.rodata,"a",@progbits
    .globl	arm_tls_mrs
arm_tls_mrs:
    .asciz	"mrs"
    .size	arm_tls_mrs, 4

    .type	arm_tls_tpidr,@object           # @arm_tls_tpidr
    .globl	arm_tls_tpidr
arm_tls_tpidr:
    .asciz	"tpidr_el0"
    .size	arm_tls_tpidr, 10

    .type	arm_tls_add,@object             # @arm_tls_add
    .globl	arm_tls_add
arm_tls_add:
    .asciz	"add"
    .size	arm_tls_add, 4

    .type	arm_tls_high,@object            # @arm_tls_high
    .globl	arm_tls_high
arm_tls_high:
    .asciz	"tprel_hi12"
    .size	arm_tls_high, 11

    .type	arm_tls_low,@object             # @arm_tls_low
    .globl	arm_tls_low
arm_tls_low:
    .asciz	"tprel_lo12"
    .size	arm_tls_low, 11

    .type	arm_tls_low_nc,@object          # @arm_tls_low_nc
    .globl	arm_tls_low_nc
arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"
    .size	arm_tls_low_nc, 14

    .type	arm_tls_kill,@object            # @arm_tls_kill
    .globl	arm_tls_kill
arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	arm_tls_kill, 19

    .type	arm_tls_address,@object         # @arm_tls_address
    .globl	arm_tls_address
arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	arm_tls_address, 27

    .section	".note.GNU-stack","",@progbits
