    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function n64_convert_word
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
    .globl	n64_convert_word
    .type	n64_convert_word,@function
n64_convert_word:                       # @n64_convert_word
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    movq	n64_plain_word@GOTPCREL(%rip), %rsi
    testq	%r8, %r8
    je	asmx_render@PLT                 # TAILCALL
# %bb.1:                                # %next.6
    addq	$-7, %rax
    cmpq	$4, %rax
    ja	asmx_render@PLT                 # TAILCALL
# %bb.2:                                # %next.6
    leaq	.LJTI0_0(%rip), %r8
    movslq	(%r8,%rax,4), %rax
    addq	%r8, %rax
    jmpq	*%rax
.LBB0_4:                                # %bb.words
    movq	n64_reverse_words@GOTPCREL(%rip), %rax
    movq	n64_word@GOTPCREL(%rip), %rsi
    jmp	.LBB0_6
.LBB0_3:                                # %bb.halves
    movq	n64_reverse_halves@GOTPCREL(%rip), %rax
    movq	n64_half@GOTPCREL(%rip), %rsi
    jmp	.LBB0_6
.LBB0_5:
    movq	n64_reverse_bytes@GOTPCREL(%rip), %rax
    movq	n64_byte@GOTPCREL(%rip), %rsi
.LBB0_6:                                # %bb.reversed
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, 16(%rdx)
    movq	n64_reverse_word@GOTPCREL(%rip), %rsi
.LBB0_7:                                # %common.ret
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end0:
    .size	n64_convert_word, .Lfunc_end0-n64_convert_word
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_7-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_receive_n64_vector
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
    .globl	asmx_receive_n64_vector
    .type	asmx_receive_n64_vector,@function
asmx_receive_n64_vector:                # @asmx_receive_n64_vector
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r15
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rdi, %rbp
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    callq	asmx_is_identifier@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB1_15
# %bb.1:                                # %next.57
    movq	152(%rsp), %r14
    movq	144(%rsp), %rax
    movzbl	1(%rax), %eax
    movb	%al, 7(%rsp)                    # 1-byte Spill
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    movq	8(%r15), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    leaq	8192(%r14), %r15
    leaq	8224(%r14), %r12
    movd	%ebx, %xmm4
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    xorl	%r13d, %r13d
    addq	$-7, %rbp
    xorl	%ecx, %ecx
    movdqa	%xmm4, 48(%rsp)                 # 16-byte Spill
    .p2align	4
.LBB1_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%cl, %eax
    movd	%eax, %xmm1
    movdqa	%xmm4, %xmm0
    movdqa	%xmm1, 64(%rsp)                 # 16-byte Spill
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8192(%r14)
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    je	.LBB1_3
# %bb.4:                                # %bb.parameter
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	12320(%r14), %rdi
    movq	n64_named_operand@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r14, %rbx
    jmp	.LBB1_5
    .p2align	4
.LBB1_3:                                # %next.76
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%r14, %rdi
    movq	n64_extract_word@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %rbx
    leaq	12320(%r14), %rdi
    movq	n64_raw_operand@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB1_5:                                # %bb.convert
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	n64_plain_word@GOTPCREL(%rip), %rdi
    movq	%rdi, %rsi
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB1_11
# %bb.6:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%rdi, %rsi
    cmpq	$4, %rbp
    ja	.LBB1_11
# %bb.7:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	.LJTI1_0(%rip), %rax
    movslq	(%rax,%rbp,4), %rdx
    addq	%rax, %rdx
    movq	n64_byte@GOTPCREL(%rip), %rcx
    movq	n64_reverse_bytes@GOTPCREL(%rip), %rax
    movq	%rdi, %rsi
    jmpq	*%rdx
.LBB1_9:                                # %bb.words.i
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	n64_word@GOTPCREL(%rip), %rcx
    movq	n64_reverse_words@GOTPCREL(%rip), %rax
    jmp	.LBB1_10
.LBB1_8:                                # %bb.halves.i
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	n64_half@GOTPCREL(%rip), %rcx
    movq	n64_reverse_halves@GOTPCREL(%rip), %rax
.LBB1_10:                               # %bb.reversed.i
                                        #   in Loop: Header=BB1_2 Depth=1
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8208(%r14)
    movq	n64_reverse_word@GOTPCREL(%rip), %rsi
.LBB1_11:                               # %n64_convert_word.exit
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rdx
    leaq	12320(%r14), %rcx
    callq	asmx_render@PLT
    movq	%rax, %rbx
    movaps	64(%rsp), %xmm0                 # 16-byte Reload
    movlps	%xmm0, (%r15)
    movq	%r12, %rdi
    movq	n64_symbol_slot@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	32(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	160(%rsp), %rdx
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    je	.LBB1_12
# %bb.13:                               # %next.138
                                        #   in Loop: Header=BB1_2 Depth=1
    movapd	48(%rsp), %xmm0                 # 16-byte Reload
    movlpd	%xmm0, 8192(%r14)
    movq	%rbx, %rdi
    movq	n64_store_word@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    movdqa	48(%rsp), %xmm4                 # 16-byte Reload
    cmpl	$-1, %eax
    setne	%dl
    movl	%r13d, %esi
    notb	%sil
    movb	$1, %cl
    testb	%dl, %sil
    movb	$1, %r13b
    jne	.LBB1_2
# %bb.14:                               # %common.ret.loopexit.split.loop.exit33
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	.LBB1_15
.LBB1_12:
    movl	$1, %ecx
.LBB1_15:                               # %common.ret
    movl	%ecx, %eax
    addq	$88, %rsp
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
    .size	asmx_receive_n64_vector, .Lfunc_end1-asmx_receive_n64_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_10-.LJTI1_0
    .long	.LBB1_8-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_send_n64_vector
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
    .globl	asmx_send_n64_vector
    .type	asmx_send_n64_vector,@function
asmx_send_n64_vector:                   # @asmx_send_n64_vector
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
    movq	%r9, %rbx
    movq	%r8, %rbp
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rdi, %r12
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    callq	asmx_is_identifier@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB2_11
# %bb.1:                                # %next.180
    movzbl	1(%rbp), %eax
    movb	%al, 3(%rsp)                    # 1-byte Spill
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    movq	8(%r14), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    leaq	12320(%rbx), %r14
    movd	%r15d, %xmm4
    movq	%r15, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 32(%rsp)                 # 16-byte Spill
    movb	$1, %cl
    xorl	%eax, %eax
    movq	n64_plain_word@GOTPCREL(%rip), %r13
    addq	$-7, %r12
    .p2align	4
.LBB2_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movl	%ecx, 4(%rsp)                   # 4-byte Spill
    movq	%r12, %rbp
    movzbl	%al, %r12d
    leaq	8192(%rbx), %rdx
    movq	%r12, (%rdx)
    movq	%r14, %r15
    leaq	8224(%rbx), %r14
    movq	%r14, %rdi
    movq	n64_symbol_slot@GOTPCREL(%rip), %rsi
    movq	24(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	%r15, %r14
    movq	%r15, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	112(%rsp), %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB2_10
# %bb.3:                                # %next.214
                                        #   in Loop: Header=BB2_2 Depth=1
    movd	%r12d, %xmm0
    movdqa	32(%rsp), %xmm1                 # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8192(%rbx)
    movq	%r13, %rsi
    cmpb	$0, 3(%rsp)                     # 1-byte Folded Reload
    movq	%rbp, %r12
    je	.LBB2_9
# %bb.4:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%r13, %rsi
    cmpq	$4, %r12
    ja	.LBB2_9
# %bb.5:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    leaq	.LJTI2_0(%rip), %rax
    movslq	(%rax,%r12,4), %rdx
    addq	%rax, %rdx
    movq	n64_byte@GOTPCREL(%rip), %rcx
    movq	n64_reverse_bytes@GOTPCREL(%rip), %rax
    movq	%r13, %rsi
    jmpq	*%rdx
.LBB2_7:                                # %bb.words.i
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	n64_word@GOTPCREL(%rip), %rcx
    movq	n64_reverse_words@GOTPCREL(%rip), %rax
    jmp	.LBB2_8
.LBB2_6:                                # %bb.halves.i
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	n64_half@GOTPCREL(%rip), %rcx
    movq	n64_reverse_halves@GOTPCREL(%rip), %rax
.LBB2_8:                                # %bb.reversed.i
                                        #   in Loop: Header=BB2_2 Depth=1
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
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8208(%rbx)
    movq	n64_reverse_word@GOTPCREL(%rip), %rsi
.LBB2_9:                                # %n64_convert_word.exit
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB2_10
# %bb.12:                               # %next.240
                                        #   in Loop: Header=BB2_2 Depth=1
    movb	$1, %al
    testb	$1, 4(%rsp)                     # 1-byte Folded Reload
    movl	$0, %ecx
    jne	.LBB2_2
# %bb.13:                               # %next.246
    movq	n64_pack_words@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	.LBB2_11
.LBB2_10:
    movl	$1, %ecx
.LBB2_11:                               # %common.ret
    movl	%ecx, %eax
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
.Lfunc_end2:
    .size	asmx_send_n64_vector, .Lfunc_end2-asmx_send_n64_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_8-.LJTI2_0
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
    .long	.LBB2_9-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_n64_parameter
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
    .globl	asmx_n64_parameter
    .type	asmx_n64_parameter,@function
asmx_n64_parameter:                     # @asmx_n64_parameter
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %rbp
    movq	%rsi, %r12
    movq	%rdi, %r14
    leaq	8192(%r8), %r13
    testq	%rdx, %rdx
    je	.LBB3_1
# %bb.2:                                # %next.275
    movq	n64_comma@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    testb	$1, 2(%r15)
    je	.LBB3_5
.LBB3_4:                                # %next.290
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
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
    movq	%xmm0, (%r13)
    movq	n64_parameter_padding@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
.LBB3_5:                                # %bb.pair
    movq	n64_parameter_pair@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movb	$0, 2(%r15)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
.LBB3_1:
    .cfi_def_cfa_offset 64
    movq	%rbx, %rdi
    testb	$1, 2(%r15)
    jne	.LBB3_4
    jmp	.LBB3_5
.Lfunc_end3:
    .size	asmx_n64_parameter, .Lfunc_end3-asmx_n64_parameter
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_n64_argument
.LCPI4_0:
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
    .globl	asmx_n64_argument
    .type	asmx_n64_argument,@function
asmx_n64_argument:                      # @asmx_n64_argument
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rsi, %r13
    movq	%rdi, %r14
    leaq	8192(%r8), %r12
    testq	%rdx, %rdx
    je	.LBB4_1
# %bb.2:                                # %next.333
    movq	n64_comma@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    testb	$1, 2(%r15)
    je	.LBB4_5
.LBB4_4:                                # %next.348
    movq	n64_argument_padding@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
.LBB4_5:                                # %bb.pair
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%rbx)
    movq	n64_argument_pair@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movb	$0, 2(%r15)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
.LBB4_1:
    .cfi_def_cfa_offset 48
    movq	%rbx, %rdi
    testb	$1, 2(%r15)
    jne	.LBB4_4
    jmp	.LBB4_5
.Lfunc_end4:
    .size	asmx_n64_argument, .Lfunc_end4-asmx_n64_argument
    .cfi_endproc
                                        # -- End function
    .type	n64_byte,@object                # @n64_byte
    .section	.rodata,"a",@progbits
    .globl	n64_byte
n64_byte:
    .asciz	"<8 x i8>"
    .size	n64_byte, 9

    .type	n64_half,@object                # @n64_half
    .globl	n64_half
n64_half:
    .asciz	"<4 x i16>"
    .size	n64_half, 10

    .type	n64_word,@object                # @n64_word
    .globl	n64_word
n64_word:
    .asciz	"<2 x i32>"
    .size	n64_word, 10

    .type	n64_reverse_bytes,@object       # @n64_reverse_bytes
    .globl	n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_bytes, 67

    .type	n64_reverse_halves,@object      # @n64_reverse_halves
    .globl	n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_halves, 39

    .type	n64_reverse_words,@object       # @n64_reverse_words
    .globl	n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	n64_reverse_words, 25

    .type	n64_plain_word,@object          # @n64_plain_word
    .globl	n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"
    .size	n64_plain_word, 32

    .type	n64_reverse_word,@object        # @n64_reverse_word
    .globl	n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"
    .size	n64_reverse_word, 145

    .type	n64_symbol_slot,@object         # @n64_symbol_slot
    .globl	n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	n64_symbol_slot, 15

    .type	n64_extract_word,@object        # @n64_extract_word
    .globl	n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"
    .size	n64_extract_word, 50

    .type	n64_raw_operand,@object         # @n64_raw_operand
    .globl	n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"
    .size	n64_raw_operand, 12

    .type	n64_named_operand,@object       # @n64_named_operand
    .globl	n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"
    .size	n64_named_operand, 6

    .type	n64_store_word,@object          # @n64_store_word
    .globl	n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"
    .size	n64_store_word, 37

    .type	n64_pack_words,@object          # @n64_pack_words
    .globl	n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"
    .size	n64_pack_words, 142

    .type	n64_comma,@object               # @n64_comma
    .globl	n64_comma
n64_comma:
    .asciz	", "
    .size	n64_comma, 3

    .type	n64_parameter_padding,@object   # @n64_parameter_padding
    .globl	n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "
    .size	n64_parameter_padding, 18

    .type	n64_argument_padding,@object    # @n64_argument_padding
    .globl	n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "
    .size	n64_argument_padding, 12

    .type	n64_parameter_pair,@object      # @n64_parameter_pair
    .globl	n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"
    .size	n64_parameter_pair, 37

    .type	n64_argument_pair,@object       # @n64_argument_pair
    .globl	n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"
    .size	n64_argument_pair, 45

    .section	".note.GNU-stack","",@progbits
