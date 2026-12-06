    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	n64_convert_word;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
n64_convert_word:                       # @n64_convert_word
.seh_proc n64_convert_word
# %bb.0:                                # %entry
    subq	$24, %rsp
    .seh_stackalloc 24
    movdqa	%xmm6, (%rsp)                   # 16-byte Spill
    .seh_savexmm %xmm6, 0
    .seh_endprologue
    movq	%r8, %rax
    movq	%rdx, %r8
    leaq	n64_plain_word(%rip), %rdx
    cmpq	$0, 64(%rsp)
    je	.LBB0_7
# %bb.1:                                # %next.6
    addq	$-7, %r9
    cmpq	$4, %r9
    ja	.LBB0_7
# %bb.2:                                # %next.6
    leaq	.LJTI0_0(%rip), %r10
    movslq	(%r10,%r9,4), %r9
    addq	%r10, %r9
    jmpq	*%r9
.LBB0_4:                                # %bb.words
    leaq	n64_reverse_words(%rip), %rdx
    leaq	n64_word(%rip), %r9
    jmp	.LBB0_6
.LBB0_3:                                # %bb.halves
    leaq	n64_reverse_halves(%rip), %rdx
    leaq	n64_half(%rip), %r9
    jmp	.LBB0_6
.LBB0_5:
    leaq	n64_reverse_bytes(%rip), %rdx
    leaq	n64_byte(%rip), %r9
.LBB0_6:                                # %bb.reversed
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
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
    movd	%edx, %xmm2
    movq	%rdx, %xmm3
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
    movdqu	%xmm0, 16(%r8)
    leaq	n64_reverse_word(%rip), %rdx
.LBB0_7:                                # %common.ret
    movq	%rax, %r9
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    .seh_startepilogue
    addq	$24, %rsp
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_7-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_receive_n64_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_receive_n64_vector:                # @asmx_receive_n64_vector
.seh_proc asmx_receive_n64_vector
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
    subq	$120, %rsp
    .seh_stackalloc 120
    movdqa	%xmm8, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 96
    movapd	%xmm7, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 80
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%r9, %r12
    movq	%r8, 48(%rsp)                   # 8-byte Spill
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	%rdx, %rcx
    callq	asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB1_15
# %bb.1:                                # %next.57
    movq	248(%rsp), %rdi
    movq	240(%rsp), %rax
    movq	232(%rsp), %rcx
    movzbl	1(%rax), %eax
    movb	%al, 47(%rsp)                   # 1-byte Spill
    movq	8(%rcx), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    leaq	8192(%rdi), %rsi
    leaq	8224(%rdi), %r15
    movd	%r12d, %xmm6
    movq	%r12, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI1_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    xorl	%ebp, %ebp
    leaq	n64_plain_word(%rip), %r13
    addq	$-7, %r14
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%cl, %eax
    movd	%eax, %xmm8
    movdqa	%xmm6, %xmm0
    punpcklqdq	%xmm8, %xmm0            # xmm0 = xmm0[0],xmm8[0]
    movdqu	%xmm0, 8192(%rdi)
    cmpq	$0, 224(%rsp)
    je	.LBB1_3
# %bb.4:                                # %bb.parameter
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	12320(%rdi), %rcx
    leaq	n64_named_operand(%rip), %rdx
    movq	%rsi, %r8
    movq	48(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rdi, %r12
    jmp	.LBB1_5
    .p2align	4
.LBB1_3:                                # %next.76
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%rdi, %rcx
    leaq	n64_extract_word(%rip), %rdx
    movq	%rsi, %r8
    movq	48(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rax, %r12
    leaq	12320(%rdi), %rcx
    leaq	n64_raw_operand(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB1_5:                                # %bb.convert
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%r13, %rdx
    cmpb	$0, 47(%rsp)                    # 1-byte Folded Reload
    je	.LBB1_11
# %bb.6:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%r13, %rdx
    cmpq	$4, %r14
    ja	.LBB1_11
# %bb.7:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	.LJTI1_0(%rip), %rax
    movslq	(%rax,%r14,4), %r8
    addq	%rax, %r8
    leaq	n64_byte(%rip), %rcx
    leaq	n64_reverse_bytes(%rip), %rax
    movq	%r13, %rdx
    jmpq	*%r8
.LBB1_9:                                # %bb.words.i
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	n64_word(%rip), %rcx
    leaq	n64_reverse_words(%rip), %rax
    jmp	.LBB1_10
.LBB1_8:                                # %bb.halves.i
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	n64_half(%rip), %rcx
    leaq	n64_reverse_halves(%rip), %rax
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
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
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8208(%rdi)
    leaq	n64_reverse_word(%rip), %rdx
.LBB1_11:                               # %n64_convert_word.exit
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%r12, %rcx
    movq	%rsi, %r8
    leaq	12320(%rdi), %r9
    callq	asmx_render
    movq	%rax, %r12
    movq	%xmm8, (%rsi)
    movq	%r15, %rcx
    leaq	n64_symbol_slot(%rip), %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movq	%r15, %rcx
    movq	232(%rsp), %rdx
    movq	256(%rsp), %r8
    callq	asmx_write_register
    testq	%rax, %rax
    je	.LBB1_12
# %bb.13:                               # %next.138
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%xmm6, 8192(%rdi)
    movq	%r12, %rcx
    leaq	n64_store_word(%rip), %rdx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_render
    movq	%rdi, %rcx
    movq	56(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    setne	%dl
    movl	%ebp, %r8d
    notb	%r8b
    movb	$1, %cl
    testb	%dl, %r8b
    movb	$1, %bpl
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
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    movaps	80(%rsp), %xmm7                 # 16-byte Reload
    movaps	96(%rsp), %xmm8                 # 16-byte Reload
    .seh_startepilogue
    addq	$120, %rsp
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
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_10-.LJTI1_0
    .long	.LBB1_8-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_send_n64_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_send_n64_vector:                   # @asmx_send_n64_vector
.seh_proc asmx_send_n64_vector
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
    subq	$104, %rsp
    .seh_stackalloc 104
    movapd	%xmm7, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 80
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %r12
    movq	%rcx, %r13
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    movq	%rdx, %rcx
    callq	asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB2_11
# %bb.1:                                # %next.180
    movq	216(%rsp), %rbx
    movq	208(%rsp), %rax
    movzbl	1(%rax), %eax
    movb	%al, 47(%rsp)                   # 1-byte Spill
    movq	8(%rdi), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    leaq	12320(%rbx), %rbp
    movd	%r12d, %xmm6
    movq	%r12, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movb	$1, %r12b
    xorl	%eax, %eax
    leaq	n64_plain_word(%rip), %rsi
    addq	$-7, %r13
    .p2align	4
.LBB2_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %r15
    movzbl	%al, %esi
    leaq	8192(%rbx), %r8
    movq	%rsi, (%r8)
    movq	%rdi, %r14
    leaq	8224(%rbx), %rdi
    movq	%rdi, %rcx
    leaq	n64_symbol_slot(%rip), %rdx
    movq	56(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%r14, %rdi
    movq	%rbp, %rdx
    movq	%r14, %r8
    movq	224(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB2_10
# %bb.3:                                # %next.214
                                        #   in Loop: Header=BB2_2 Depth=1
    movd	%esi, %xmm0
    movdqa	%xmm6, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8192(%rbx)
    movq	%r15, %rsi
    movq	%r15, %rdx
    cmpb	$0, 47(%rsp)                    # 1-byte Folded Reload
    je	.LBB2_9
# %bb.4:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%rsi, %rdx
    cmpq	$4, %r13
    ja	.LBB2_9
# %bb.5:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    leaq	.LJTI2_0(%rip), %rax
    movslq	(%rax,%r13,4), %r8
    addq	%rax, %r8
    leaq	n64_byte(%rip), %rcx
    leaq	n64_reverse_bytes(%rip), %rax
    movq	%rsi, %rdx
    jmpq	*%r8
.LBB2_7:                                # %bb.words.i
                                        #   in Loop: Header=BB2_2 Depth=1
    leaq	n64_word(%rip), %rcx
    leaq	n64_reverse_words(%rip), %rax
    jmp	.LBB2_8
.LBB2_6:                                # %bb.halves.i
                                        #   in Loop: Header=BB2_2 Depth=1
    leaq	n64_half(%rip), %rcx
    leaq	n64_reverse_halves(%rip), %rax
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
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
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8208(%rbx)
    leaq	n64_reverse_word(%rip), %rdx
.LBB2_9:                                # %n64_convert_word.exit
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%rbx, %rcx
    leaq	8192(%rbx), %r8
    movq	%rbp, %r9
    callq	asmx_render
    movq	%rbx, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB2_10
# %bb.12:                               # %next.240
                                        #   in Loop: Header=BB2_2 Depth=1
    movb	$1, %al
    testb	$1, %r12b
    movl	$0, %r12d
    jne	.LBB2_2
# %bb.13:                               # %next.246
    leaq	n64_pack_words(%rip), %rdx
    movq	%rbx, %rcx
    leaq	8192(%rbx), %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rbx, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	.LBB2_11
.LBB2_10:
    movl	$1, %ecx
.LBB2_11:                               # %common.ret
    movl	%ecx, %eax
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    movaps	80(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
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
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_8-.LJTI2_0
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
    .long	.LBB2_9-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_n64_parameter;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_n64_parameter:                     # @asmx_n64_parameter
.seh_proc asmx_n64_parameter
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
    movq	%r9, %rdi
    movq	%r8, %r12
    movq	%rdx, %r14
    movq	%rcx, %rsi
    movq	128(%rsp), %rbx
    leaq	8192(%rbx), %r15
    movq	%rbx, %rcx
    testq	%r8, %r8
    je	.LBB3_2
# %bb.1:                                # %next.275
    leaq	n64_comma(%rip), %rdx
    movq	%rbx, %rcx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
.LBB3_2:                                # %bb.padding
    testb	$1, 2(%rdi)
    je	.LBB3_4
# %bb.3:                                # %next.290
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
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
    movq	%xmm0, (%r15)
    leaq	n64_parameter_padding(%rip), %rdx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
.LBB3_4:                                # %bb.pair
    leaq	n64_parameter_pair(%rip), %rdx
    movq	%r15, %r8
    movq	%r14, %r9
    callq	asmx_render
    movb	$0, 2(%rdi)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
    .def	asmx_n64_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_n64_argument:                      # @asmx_n64_argument
.seh_proc asmx_n64_argument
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
    movq	%r9, %rdi
    movq	%rdx, %r15
    movq	%rcx, %rsi
    movq	112(%rsp), %rbx
    leaq	8192(%rbx), %r14
    movq	%rbx, %rcx
    testq	%r8, %r8
    je	.LBB4_2
# %bb.1:                                # %next.333
    leaq	n64_comma(%rip), %rdx
    movq	%rbx, %rcx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
.LBB4_2:                                # %bb.padding
    testb	$1, 2(%rdi)
    je	.LBB4_4
# %bb.3:                                # %next.348
    leaq	n64_argument_padding(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
.LBB4_4:                                # %bb.pair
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%rbx)
    leaq	n64_argument_pair(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movb	$0, 2(%rdi)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
    .section	.rdata,"dr"
    .globl	n64_byte                        # @n64_byte
n64_byte:
    .asciz	"<8 x i8>"

    .globl	n64_half                        # @n64_half
n64_half:
    .asciz	"<4 x i16>"

    .globl	n64_word                        # @n64_word
n64_word:
    .asciz	"<2 x i32>"

    .globl	n64_reverse_bytes               # @n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	n64_reverse_halves              # @n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	n64_reverse_words               # @n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	n64_plain_word                  # @n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"

    .globl	n64_reverse_word                # @n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"

    .globl	n64_symbol_slot                 # @n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	n64_extract_word                # @n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"

    .globl	n64_raw_operand                 # @n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"

    .globl	n64_named_operand               # @n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"

    .globl	n64_store_word                  # @n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"

    .globl	n64_pack_words                  # @n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"

    .globl	n64_comma                       # @n64_comma
n64_comma:
    .asciz	", "

    .globl	n64_parameter_padding           # @n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "

    .globl	n64_argument_padding            # @n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "

    .globl	n64_parameter_pair              # @n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"

    .globl	n64_argument_pair               # @n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"

