    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_native_indirect_name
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
    .globl	asmx_native_indirect_name
    .type	asmx_native_indirect_name,@function
asmx_native_indirect_name:              # @asmx_native_indirect_name
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    movd	%eax, %xmm0
    movq	%rax, %xmm1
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
    movq	%xmm0, (%rsi)
    movq	native_indirect_name@GOTPCREL(%rip), %rsi
    xorl	%ecx, %ecx
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end0:
    .size	asmx_native_indirect_name, .Lfunc_end0-asmx_native_indirect_name
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_register_native_indirect
.LCPI1_0:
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
    .globl	asmx_register_native_indirect
    .type	asmx_register_native_indirect,@function
asmx_register_native_indirect:          # @asmx_register_native_indirect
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
    movq	%rdi, %r14
    .p2align	4
.LBB1_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB1_9
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB1_1 Depth=1
    cmpl	$61, %eax
    je	.LBB1_4
# %bb.3:                                # %next.28
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%r14
    jmp	.LBB1_1
.LBB1_4:                                # %bb.parse
    movq	%rsi, %rbx
    movq	%rdx, %r12
    leaq	4096(%rdx), %r15
    movb	$0, (%r14)
    movq	%r15, %rsi
    callq	asmx_literal@PLT
    movb	$61, (%r14)
    movl	$1, %ebp
    testq	%rax, %rax
    je	.LBB1_10
# %bb.5:                                # %next.43
    movq	(%r15), %r13
    testq	%r13, %r13
    jle	.LBB1_10
# %bb.6:                                # %next.49
    incq	%r14
    movq	%r14, %rdi
    callq	strlen@PLT
    cmpq	$3999, %rax                     # imm = 0xF9F
    ja	.LBB1_10
# %bb.7:                                # %next.58
    incq	%rax
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, (%rsp)
    movzwl	%r13w, %ecx
    movzbl	(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	8(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 4096(%r12)
    movq	native_indirect_name@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    movq	%rax, %r13
    callq	asmx_render@PLT
    movb	$61, (%rax)
    leaq	1(%rax), %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    callq	memcpy@PLT
    movl	$1, %ebp
    movq	%r12, %rdi
    movl	$1, %esi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	asmx_register_native_signature@PLT
    testl	%eax, %eax
    jne	.LBB1_10
# %bb.8:                                # %next.88
    movq	16(%rbx), %rax
    movq	$3, 8(%rax)
    xorl	%ebp, %ebp
    jmp	.LBB1_10
.LBB1_9:                                # %common.ret.loopexit
    movl	$1, %ebp
.LBB1_10:                               # %common.ret
    movl	%ebp, %eax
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
.Lfunc_end1:
    .size	asmx_register_native_indirect, .Lfunc_end1-asmx_register_native_indirect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_find_native_external_data  # -- Begin function asmx_find_native_external_data
    .type	asmx_find_native_external_data,@function
asmx_find_native_external_data:         # @asmx_find_native_external_data
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %r14
    movq	%rdi, %r15
    addq	$56, %r14
    xorl	%ebx, %ebx
    .p2align	4
.LBB2_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %r14
    testq	%r14, %r14
    je	.LBB2_4
# %bb.2:                                # %next.100
                                        #   in Loop: Header=BB2_1 Depth=1
    movq	8(%r14), %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_1
# %bb.3:                                # %bb.found
    movq	%r14, %rbx
.LBB2_4:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_find_native_external_data, .Lfunc_end2-asmx_find_native_external_data
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_register_native_external_data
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
.LCPI3_3:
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
    .globl	asmx_register_native_external_data
    .type	asmx_register_native_external_data,@function
asmx_register_native_external_data:     # @asmx_register_native_external_data
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %rbx
    movq	%rdi, %r14
    callq	asmx_is_identifier@PLT
    movl	$1, %ebp
    testq	%rax, %rax
    je	.LBB3_6
# %bb.1:                                # %next.121
    addq	$56, %rbx
    movq	%rbx, %r15
    .p2align	4
.LBB3_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r15), %r15
    testq	%r15, %r15
    je	.LBB3_4
# %bb.3:                                # %next.100.i
                                        #   in Loop: Header=BB3_2 Depth=1
    movq	8(%r15), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB3_2
    jmp	.LBB3_6
.LBB3_4:                                # %next.128
    movl	$24, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.5:                                # %next.132
    movq	(%rbx), %rcx
    movq	%rcx, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm3, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI3_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    shrq	$56, %rcx
    pand	.LCPI3_3(%rip), %xmm2
    movd	%ecx, %xmm1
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
    movdqu	%xmm1, (%rax)
    movq	$0, 16(%rax)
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
    movq	%xmm1, (%rbx)
    xorl	%ebp, %ebp
.LBB3_6:                                # %common.ret
    movl	%ebp, %eax
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	asmx_register_native_external_data, .Lfunc_end3-asmx_register_native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	asmx_get_native_signature       # -- Begin function asmx_get_native_signature
    .type	asmx_get_native_signature,@function
asmx_get_native_signature:              # @asmx_get_native_signature
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB4_1
# %bb.3:                                # %next.156
    movq	(%rax), %rax
    addq	$-40, %rax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.LBB4_1:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	asmx_get_native_signature, .Lfunc_end4-asmx_get_native_signature
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_register_native_signature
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
.LCPI5_1:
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
.LCPI5_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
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
.LCPI5_3:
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
.LCPI5_4:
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
.LCPI5_5:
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
    .text
    .globl	asmx_register_native_signature
    .type	asmx_register_native_signature,@function
asmx_register_native_signature:         # @asmx_register_native_signature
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
    xorl	%r15d, %r15d
    movl	$1, %ebp
    .p2align	4
.LBB5_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi,%r15), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_8
# %bb.3:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    movzbl	1(%rdi,%r15), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.4:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_9
# %bb.5:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    movzbl	2(%rdi,%r15), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.6:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_10
# %bb.7:                                # %next.176.2
                                        #   in Loop: Header=BB5_1 Depth=1
    addq	$3, %r15
    cmpq	$3801, %r15                     # imm = 0xED9
    jne	.LBB5_1
    jmp	.LBB5_24
.LBB5_8:                                # %bb.allocatesplitsplit
    movq	%rdx, %r13
    movq	%rcx, %r12
    movl	%esi, 12(%rsp)                  # 4-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    leaq	(%rdi,%r15), %rbx
    jmp	.LBB5_11
.LBB5_9:                                # %next.176.bb.allocatesplit_crit_edge
    movq	%rdx, %r13
    movq	%rcx, %r12
    movl	%esi, 12(%rsp)                  # 4-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    leaq	(%rdi,%r15), %rbx
    incq	%rbx
    incq	%r15
    jmp	.LBB5_11
.LBB5_10:                               # %next.176.1.bb.allocate_crit_edge
    movq	%rdx, %r13
    movq	%rcx, %r12
    movl	%esi, 12(%rsp)                  # 4-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    leaq	(%r15,%rdi), %rbx
    addq	$2, %rbx
    addq	$2, %r15
.LBB5_11:                               # %bb.allocate
    leaq	41(%r15), %rsi
    movl	$1, %edi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB5_24
# %bb.12:                               # %next.190
    movq	%rax, %r14
    incq	%rbx
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_15
# %bb.13:                               # %next.202
    cmpq	$8, (%r14)
    jbe	.LBB5_16
    jmp	.LBB5_14
.LBB5_15:                               # %bb.typed
    movq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	asmx_parse_native_contract@PLT
    testq	%rax, %rax
    je	.LBB5_14
.LBB5_16:                               # %bb.name
    leaq	40(%r14), %rbx
    movq	%rbx, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r15, %rdx
    callq	memcpy@PLT
    movq	%rbx, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB5_14
# %bb.17:                               # %next.231
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB5_19
# %bb.18:                               # %asmx_get_native_signature.exit
    cmpq	$40, (%rax)
    jne	.LBB5_14
.LBB5_19:                               # %next.238
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB5_14
# %bb.20:                               # %next.245
    cmpl	$0, 12(%rsp)                    # 4-byte Folded Reload
    je	.LBB5_21
# %bb.22:                               # %bb.declaration
    movq	$2, 8(%r14)
    movq	16(%r13), %rax
    movq	%rax, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI5_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm3, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI5_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    pand	.LCPI5_3(%rip), %xmm2
    shrq	$56, %rax
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 32(%r14)
    movd	%r14d, %xmm1
    movq	%r14, %xmm2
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
    movq	%xmm1, 16(%r13)
    jmp	.LBB5_23
.LBB5_14:                               # %bb.release
    movq	%r14, %rdi
    callq	free@PLT
.LBB5_24:                               # %common.ret
    movl	%ebp, %eax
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
.LBB5_21:                               # %next.247
    .cfi_def_cfa_offset 80
    movq	8(%r13), %rax
    incq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI5_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI5_4(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI5_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI5_3(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%r13)
.LBB5_23:                               # %common.ret
    xorl	%ebp, %ebp
    jmp	.LBB5_24
.Lfunc_end5:
    .size	asmx_register_native_signature, .Lfunc_end5-asmx_register_native_signature
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_call_symbol         # -- Begin function asmx_native_call_symbol
    .type	asmx_native_call_symbol,@function
asmx_native_call_symbol:                # @asmx_native_call_symbol
# %bb.0:                                # %entry
    movq	%rdi, %rax
    movq	%rdi, %rcx
    .p2align	4
.LBB6_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %edx
    testl	%edx, %edx
    je	.LBB6_13
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB6_1 Depth=1
    cmpl	$64, %edx
    je	.LBB6_4
# %bb.3:                                # %next.279
                                        #   in Loop: Header=BB6_1 Depth=1
    incq	%rcx
    jmp	.LBB6_1
.LBB6_4:                                # %bb.check_p
    movzbl	1(%rcx), %edx
    andb	$-33, %dl
    cmpb	$80, %dl
    jne	.LBB6_9
# %bb.5:                                # %next.289
    movzbl	2(%rcx), %edx
    andb	$-33, %dl
    cmpb	$76, %dl
    jne	.LBB6_9
# %bb.6:                                # %next.297
    movzbl	3(%rcx), %edx
    andb	$-33, %dl
    cmpb	$84, %dl
    jne	.LBB6_9
# %bb.7:                                # %next.305
    cmpb	$0, 4(%rcx)
    je	.LBB6_12
.LBB6_9:
    xorl	%eax, %eax
    retq
.LBB6_12:                               # %next.309
    movb	$0, (%rcx)
.LBB6_13:                               # %common.ret
    retq
.Lfunc_end6:
    .size	asmx_native_call_symbol, .Lfunc_end6-asmx_native_call_symbol
                                        # -- End function
    .globl	asmx_get_native_call_signature  # -- Begin function asmx_get_native_call_signature
    .type	asmx_get_native_call_signature,@function
asmx_get_native_call_signature:         # @asmx_get_native_call_signature
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rdi, %rax
    .p2align	4
.LBB7_1:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    testl	%ecx, %ecx
    je	.LBB7_9
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB7_1 Depth=1
    cmpl	$64, %ecx
    je	.LBB7_4
# %bb.3:                                # %next.279.i
                                        #   in Loop: Header=BB7_1 Depth=1
    incq	%rax
    jmp	.LBB7_1
.LBB7_4:                                # %bb.check_p.i
    movzbl	1(%rax), %ecx
    andb	$-33, %cl
    cmpb	$80, %cl
    jne	.LBB7_10
# %bb.5:                                # %next.289.i
    movzbl	2(%rax), %ecx
    andb	$-33, %cl
    cmpb	$76, %cl
    jne	.LBB7_10
# %bb.6:                                # %next.297.i
    movzbl	3(%rax), %ecx
    andb	$-33, %cl
    cmpb	$84, %cl
    jne	.LBB7_10
# %bb.7:                                # %next.305.i
    cmpb	$0, 4(%rax)
    jne	.LBB7_10
# %bb.8:                                # %next.309.i
    movb	$0, (%rax)
.LBB7_9:                                # %asmx_native_call_symbol.exit
    testq	%rdi, %rdi
    je	.LBB7_10
# %bb.12:                               # %next.321
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB7_10
# %bb.13:                               # %next.156.i
    movq	(%rax), %rax
    addq	$-40, %rax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.LBB7_10:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end7:
    .size	asmx_get_native_call_signature, .Lfunc_end7-asmx_get_native_call_signature
    .cfi_endproc
                                        # -- End function
    .type	native_indirect_name,@object    # @native_indirect_name
    .section	.rodata,"a",@progbits
    .globl	native_indirect_name
native_indirect_name:
    .asciz	"__asmx_indirect_#0"
    .size	native_indirect_name, 19

    .section	".note.GNU-stack","",@progbits
