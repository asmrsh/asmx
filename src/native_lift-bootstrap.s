    .att_syntax
    .file	"<stdin>"
    .text
    .globl	lift_emit                       # -- Begin function lift_emit
    .type	lift_emit,@function
lift_emit:                              # @lift_emit
# %bb.0:                                # %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rcx
    retq
.Lfunc_end0:
    .size	lift_emit, .Lfunc_end0-lift_emit
                                        # -- End function
    .globl	lift_gcc_marker                 # -- Begin function lift_gcc_marker
    .type	lift_gcc_marker,@function
lift_gcc_marker:                        # @lift_gcc_marker
# %bb.0:                                # %entry
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    movq	%rax, %rcx
    xorq	$1111903278, %rcx               # imm = 0x42464C2E
    xorq	$1162234926, %rax               # imm = 0x45464C2E
    movq	%rsi, %rdx
    xorq	$1, %rdx
    xorq	$2, %rsi
    orq	%rax, %rsi
    setne	%al
    orq	%rcx, %rdx
    je	.LBB1_3
# %bb.1:                                # %entry
    testb	%al, %al
    je	.LBB1_3
# %bb.2:
    xorl	%eax, %eax
    retq
.LBB1_3:                                # %next.33
    movzbl	4(%rdi), %eax
    addb	$-58, %al
    cmpb	$-10, %al
    jae	.LBB1_5
# %bb.4:
    xorl	%eax, %eax
    retq
.LBB1_5:                                # %bb.digits.preheader
    addq	$5, %rdi
    xorl	%eax, %eax
    .p2align	4
.LBB1_6:                                # %bb.digits
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %ecx
    testb	%cl, %cl
    je	.LBB1_7
# %bb.8:                                # %next.49
                                        #   in Loop: Header=BB1_6 Depth=1
    addb	$-48, %cl
    incq	%rdi
    cmpb	$10, %cl
    jb	.LBB1_6
# %bb.9:                                # %common.ret
    retq
.LBB1_7:
    movl	$1, %eax
    retq
.Lfunc_end1:
    .size	lift_gcc_marker, .Lfunc_end1-lift_gcc_marker
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lift_native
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
.LCPI2_1:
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
.LCPI2_2:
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
.LCPI2_3:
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
.LCPI2_4:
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
.LCPI2_5:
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
    .globl	asmx_lift_native
    .type	asmx_lift_native,@function
asmx_lift_native:                       # @asmx_lift_native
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
    subq	$360, %rsp                      # imm = 0x168
    .cfi_def_cfa_offset 416
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 280(%rsp)                  # 8-byte Spill
    movq	%r8, 248(%rsp)                  # 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, 240(%rsp)                 # 8-byte Spill
    callq	tmpfile@PLT
    testq	%rax, %rax
    je	.LBB2_223
# %bb.1:                                # %next.66
    movq	%rax, %r13
    movq	8(%rbx), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	$0, 9184(%rax)
    movq	32(%rbx), %rax
    movq	%rax, 120(%rsp)                 # 8-byte Spill
    movq	40(%rbx), %r12
    movq	48(%rbx), %rax
    movq	%rax, 176(%rsp)                 # 8-byte Spill
    leaq	8192(%r12), %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movzbl	72(%r15), %esi
    movq	$0, 160(%rsp)                   # 8-byte Folded Spill
    cmpq	$14, %rsi
    movq	%r15, %rcx
    sete	%bpl
    xorl	%edx, %edx
    cmpq	$2, %rsi
    sete	%dl
    cmpq	$11, %rsi
    sete	55(%rsp)                        # 1-byte Folded Spill
    movq	$0, 192(%rsp)                   # 8-byte Folded Spill
    cmpq	$3, %rsi
    sete	%r15b
    movl	%esi, %edi
    andl	$-2, %edi
    xorl	%eax, %eax
    movq	%rdi, 224(%rsp)                 # 8-byte Spill
    cmpq	$4, %rdi
    sete	%al
    cmpq	$16, %rsi
    movzbl	73(%rcx), %edi
    movb	%dil, 54(%rsp)                  # 1-byte Spill
    movq	%rdx, 264(%rsp)                 # 8-byte Spill
    leaq	(%rdx,%rax,2), %rax
    movl	$3, %edx
    cmovneq	%rax, %rdx
    movq	%rdx, 272(%rsp)                 # 8-byte Spill
    movq	%rcx, 256(%rsp)                 # 8-byte Spill
    movq	64(%rcx), %rax
    movq	%rax, 184(%rsp)                 # 8-byte Spill
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 160(%r14)
    movq	(%rbx), %rax
    movq	%rax, 216(%rsp)                 # 8-byte Spill
    movq	%r14, 112(%rsp)                 # 8-byte Spill
    movq	16(%r14), %r14
    testq	%r14, %r14
    movq	%rsi, 80(%rsp)                  # 8-byte Spill
    je	.LBB2_6
# %bb.2:
    xorl	%ebx, %ebx
    .p2align	4
.LBB2_3:                                # %next.127
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    callq	asmx_native_word_contract@PLT
    testq	%rax, %rax
    je	.LBB2_222
# %bb.4:                                # %next.134
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r14, %rdx
    callq	asmx_native_extern_line@PLT
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB2_222
# %bb.5:                                # %next.148
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	32(%r14), %r14
    testq	%r14, %r14
    movq	80(%rsp), %rsi                  # 8-byte Reload
    jne	.LBB2_3
.LBB2_6:                                # %bb.next_line.preheader
    movq	72(%rsp), %r14                  # 8-byte Reload
    leaq	24(%r14), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	112(%rsp), %rax                 # 8-byte Reload
    addq	$40, %rax
    movq	%rax, 136(%rsp)                 # 8-byte Spill
    orb	%r15b, 55(%rsp)                 # 1-byte Folded Spill
    movq	192(%rsp), %rax                 # 8-byte Reload
    movb	%r15b, %al
    movq	%rax, 192(%rsp)                 # 8-byte Spill
    movq	160(%rsp), %rax                 # 8-byte Reload
    movb	%bpl, %al
    movq	%rax, 160(%rsp)                 # 8-byte Spill
    xorl	%eax, %eax
    cmpb	$12, %sil
    setae	%al
    movq	%rax, 128(%rsp)                 # 8-byte Spill
    movq	$0, 232(%rsp)                   # 8-byte Folded Spill
    movq	$0, 152(%rsp)                   # 8-byte Folded Spill
    movq	$0, 168(%rsp)                   # 8-byte Folded Spill
    xorl	%ebp, %ebp
    movq	$0, 64(%rsp)                    # 8-byte Folded Spill
    movq	$0, 24(%rsp)                    # 8-byte Folded Spill
    movq	$0, 144(%rsp)                   # 8-byte Folded Spill
    movq	%r13, 104(%rsp)                 # 8-byte Spill
    movq	%r12, 96(%rsp)                  # 8-byte Spill
    .p2align	4
.LBB2_7:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	240(%rsp), %rdi                 # 8-byte Reload
    movq	%r14, %rsi
    movq	272(%rsp), %rdx                 # 8-byte Reload
    movq	248(%rsp), %rcx                 # 8-byte Reload
    movq	280(%rsp), %r8                  # 8-byte Reload
    callq	asmx_host_tokenize@PLT
    cmpq	$-1, %rax
    je	.LBB2_13
# %bb.8:                                # %bb.next_line
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    je	.LBB2_204
# %bb.9:                                # %next.167
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	24(%r14), %rdi
    movq	792(%r14), %r8
    movq	%r12, %rcx
    movq	9184(%r14), %r12
    movq	%r12, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	%xmm4, 320(%rsp)
    movapd	%xmm3, 336(%rsp)
    movapd	.LCPI2_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    movzbl	328(%rsp), %edx
    movzbl	320(%rsp), %esi
    movzbl	344(%rsp), %r14d
    psllq	$8, %xmm4
    movdqa	.LCPI2_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	%xmm0, 304(%rsp)
    movzbl	312(%rsp), %r9d
    movdqa	.LCPI2_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%r12, %r13
    shrq	$56, %r13
    movl	304(%rsp), %r15d
    movl	336(%rsp), %ebx
    pand	.LCPI2_3(%rip), %xmm1
    movd	%r13d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%xmm0, 144(%rax)
    movq	$0, 8224(%rcx)
    testq	%rbp, %rbp
    je	.LBB2_14
# %bb.10:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	lift_nop@GOTPCREL(%rip), %rsi
    movq	%r8, %rbx
    callq	asmx_streq@PLT
    movq	%rbx, %rcx
    xorl	%edx, %edx
    cmpq	$1, %rbx
    sete	%dl
    andl	%eax, %edx
    cmpq	$3, %rbp
    movq	104(%rsp), %r13                 # 8-byte Reload
    jbe	.LBB2_17
# %bb.11:                               # %bb.sparc_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %rbp
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_31
# %bb.12:                               # %bb.sparc_restore
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	112(%rsp), %r8                  # 8-byte Reload
    callq	asmx_sparc_restore@PLT
    cmpq	$1, %rax
    je	.LBB2_33
    jmp	.LBB2_13
    .p2align	4
.LBB2_14:                               # %next.180
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	%r9d, 204(%rsp)                 # 4-byte Spill
    movl	%esi, 208(%rsp)                 # 4-byte Spill
    movl	%edx, 212(%rsp)                 # 4-byte Spill
    movq	%rdi, 56(%rsp)                  # 8-byte Spill
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	%r8, %rsi
    movq	232(%rsp), %rdx                 # 8-byte Reload
    movq	%r8, %rbp
    callq	asmx_native_data_line@PLT
    testq	%rax, %rax
    je	.LBB2_26
# %bb.15:                               # %next.180
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	.LBB2_219
# %bb.16:                               # %next.193
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    sete	%cl
    movq	%rcx, 232(%rsp)                 # 8-byte Spill
    xorl	%ebp, %ebp
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_7
    .p2align	4
.LBB2_17:                               # %next.536
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rbp
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    je	.LBB2_38
# %bb.18:                               # %bb.mips_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rdx, %rdx
    jne	.LBB2_22
# %bb.19:                               # %next.544
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 168(%rsp)                   # 8-byte Folded Reload
    je	.LBB2_13
# %bb.20:                               # %next.546
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	160(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, (%rsp)
    movl	$1, %r9d
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	120(%rsp), %r8                  # 8-byte Reload
    callq	asmx_lower_mips_o32@PLT
    cmpq	$1, %rax
    jne	.LBB2_13
# %bb.21:                               # %next.566
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB2_13
.LBB2_22:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%ebx, %ebx
    cmpq	$2, %rbp
    sete	%bl
    incq	%rbx
    cmpq	$2, %rbp
    jne	.LBB2_41
# %bb.23:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %rax                 # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_41
# %bb.24:                               # %next.582
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, 16(%rax)
    movq	120(%rsp), %rdi                 # 8-byte Reload
    jne	.LBB2_51
    jmp	.LBB2_25
.LBB2_26:                               # %bb.text_line
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbp, 88(%rsp)                  # 8-byte Spill
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpl	$1, %eax
    movq	112(%rsp), %rbp                 # 8-byte Reload
    jne	.LBB2_42
# %bb.27:                               # %bb.text_line
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 64(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_42
# %bb.28:                               # %next.204
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	88(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    callq	asmx_x86_frame_registers@PLT
    testq	%rax, %rax
    je	.LBB2_218
# %bb.29:                               # %next.213
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 168(%rbp)
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    je	.LBB2_60
.LBB2_30:                               # %bb.x86_setcc
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    movq	136(%rsp), %r8                  # 8-byte Reload
    movq	%rbp, %r9
    callq	asmx_lower_x86_setcc@PLT
    movq	264(%rsp), %rcx                 # 8-byte Reload
    movl	%ecx, %ebx
    testq	%rax, %rax
    movq	56(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_75
    jmp	.LBB2_67
.LBB2_31:                               # %next.592
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rdx, %rdx
    jne	.LBB2_34
# %bb.32:                               # %next.594
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, (%rsp)
    movl	$1, %r9d
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	112(%rsp), %r8                  # 8-byte Reload
    callq	asmx_lower_sparc@PLT
    cmpq	$1, %rax
    jne	.LBB2_13
.LBB2_33:                               # %next.623
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB2_13
.LBB2_34:                               # %bb.sparc_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %rbp
    ja	.LBB2_39
# %bb.35:                               # %bb.sparc_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %ebx
    movq	144(%rsp), %rax                 # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_50
# %bb.36:                               # %next.637
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	16(%rax), %rdx
    cmpq	$6, %rdx
    jne	.LBB2_47
.LBB2_25:                               # %next.582
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	lift_void_return@GOTPCREL(%rip), %rdi
    jmp	.LBB2_51
.LBB2_38:                               # %next.540
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl  %ebp, %ebp
    movq	24(%rsp), %rbx                  # 8-byte Reload
    testq	%rdx, %rdx
    jne	.LBB2_7
    jmp	.LBB2_222
.LBB2_39:                               # %bb.sparc_branch
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %ebx
    cmpq	$7, %rbp
    jne	.LBB2_41
# %bb.40:                               # %next.661
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	136(%rsp), %rax                 # 8-byte Reload
    movq	$0, (%rax)
.LBB2_41:                               #   in Loop: Header=BB2_7 Depth=1
    movq	120(%rsp), %rdi                 # 8-byte Reload
    jmp	.LBB2_51
.LBB2_42:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, %eax
    movq	64(%rsp), %rax                  # 8-byte Reload
    jne	.LBB2_54
# %bb.43:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rax
    jne	.LBB2_54
# %bb.44:                               # %next.289
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	88(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	32(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_arm_frame_registers@PLT
    testq	%rax, %rax
    je	.LBB2_218
# %bb.45:                               # %next.300
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %rdi
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rsi
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rdx
    movq	88(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%rbp, %r8
    callq	asmx_lower_arm_tls_pointer@PLT
    testq	%rax, %rax
    je	.LBB2_64
# %bb.46:                               #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_74
.LBB2_47:                               # %next.643
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdx, %rax
    andq	$-2, %rax
    cmpq	$4, %rax
    jne	.LBB2_50
# %bb.48:                               # %next.649
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_sparc_float_return@PLT
.LBB2_49:                               #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    jmp	.LBB2_51
.LBB2_50:                               #   in Loop: Header=BB2_7 Depth=1
    movq	lift_sparc_return@GOTPCREL(%rip), %rdi
.LBB2_51:                               # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%ebp, %ebp
.LBB2_52:                               # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rsi
    callq	fputs@PLT
    movq	%rbx, 64(%rsp)                  # 8-byte Spill
.LBB2_53:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	24(%rsp), %rbx                  # 8-byte Reload
    cmpl	$-1, %eax
    jne	.LBB2_7
    jmp	.LBB2_222
.LBB2_54:                               # %bb.try_rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rax
    setne	%al
    movzbl	55(%rsp), %ecx                  # 1-byte Folded Reload
    xorb	$1, %cl
    orb	%al, %cl
    jne	.LBB2_56
# %bb.55:                               # %next.318
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	88(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	192(%rsp), %rcx                 # 8-byte Reload
    callq	asmx_rv_frame_registers@PLT
    testq	%rax, %rax
    je	.LBB2_218
.LBB2_56:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%ebx, %ebx
    cmpl	$11, 80(%rsp)                   # 4-byte Folded Reload
    jne	.LBB2_65
# %bb.57:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 64(%rsp)                    # 8-byte Folded Reload
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    movq	88(%rsp), %r15                  # 8-byte Reload
    movq	56(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_67
# %bb.58:                               # %next.334
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	152(%rsp), %r8                  # 8-byte Reload
    movq	%rbp, %r9
    callq	asmx_lower_rv32_pointer@PLT
    testq	%rax, %rax
    jne	.LBB2_74
# %bb.59:                               #   in Loop: Header=BB2_7 Depth=1
    xorl	%ebx, %ebx
    jmp	.LBB2_66
.LBB2_60:                               # %next.217
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rsi
    movq	40(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdx
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %r8
    callq	asmx_lower_x86_tls_dynamic@PLT
    testq	%rax, %rax
    jne	.LBB2_74
# %bb.61:                               # %next.230
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %r8
    callq	asmx_lower_x86_tls_module@PLT
    testq	%rax, %rax
    jne	.LBB2_74
# %bb.62:                               # %next.243
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %r8
    callq	asmx_lower_x86_tls_initial@PLT
    testq	%rax, %rax
    jne	.LBB2_74
# %bb.63:                               # %next.256
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %r8
    callq	asmx_lower_x86_tls_pointer@PLT
    testq	%rax, %rax
    jne	.LBB2_74
    jmp	.LBB2_30
.LBB2_64:                               # %bb.arm_reservation
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	%rbp, %r8
    callq	asmx_lower_arm_reservation@PLT
    testq	%rax, %rax
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    movq	56(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_75
    jmp	.LBB2_70
.LBB2_65:                               #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
.LBB2_66:                               # %next.354
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %r15                  # 8-byte Reload
    movq	56(%rsp), %rdi                  # 8-byte Reload
.LBB2_67:                               # %next.354
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 64(%rsp)                    # 8-byte Folded Reload
    setne	%al
    movzbl	55(%rsp), %ecx                  # 1-byte Folded Reload
    xorb	$1, %cl
    orb	%al, %cl
    jne	.LBB2_69
# %bb.68:                               # %next.359
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%rbp, %r8
    movq	80(%rsp), %r9                   # 8-byte Reload
    callq	asmx_lower_rv_reservation@PLT
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	88(%rsp), %r15                  # 8-byte Reload
    testq	%rax, %rax
    jne	.LBB2_75
.LBB2_69:                               # %bb.pointers
                                        #   in Loop: Header=BB2_7 Depth=1
    testb	%bl, %bl
    je	.LBB2_71
.LBB2_70:                               # %bb.arm_symbol
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%rbp, %r8
    callq	asmx_lower_arm_address@PLT
    jmp	.LBB2_74
.LBB2_71:                               # %next.392
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, 80(%rsp)                    # 4-byte Folded Reload
    jne	.LBB2_79
# %bb.72:                               # %next.392
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 64(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_79
# %bb.73:                               # %next.397
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%rbp, %r8
    callq	asmx_lower_rv_address@PLT
.LBB2_74:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
.LBB2_75:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    je	.LBB2_79
# %bb.76:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	.LBB2_13
# %bb.77:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
.LBB2_78:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rsi
    callq	fputs@PLT
    movl	$0, %ebp
    jmp	.LBB2_53
.LBB2_79:                               # %bb.labels
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, %rbx
    movq	lift_globl@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_81
# %bb.80:                               # %next.440
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	lift_global@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_89
.LBB2_81:                               # %bb.global_label
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 88(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_13
# %bb.82:                               # %next.668
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	24(%rsp), %rdi                  # 8-byte Reload
    testq	%rdi, %rdi
    je	.LBB2_86
# %bb.83:                               # %next.670
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 54(%rsp)                    # 1-byte Folded Reload
    jne	.LBB2_220
# %bb.84:                               # %next.670
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 64(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_220
# %bb.85:                               # %next.676
                                        #   in Loop: Header=BB2_7 Depth=1
    callq	free@PLT
    movq	$0, 64(%rsp)                    # 8-byte Folded Spill
.LBB2_86:                               # %bb.copy_name
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	32(%r14), %rbx
    movq	%rbx, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB2_221
# %bb.87:                               # %next.685
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	strdup@PLT
    movl	$0, %ebp
    movl	$0, %ebx
    movq	%rax, 24(%rsp)                  # 8-byte Spill
.LBB2_88:                               # %next.685
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    jne	.LBB2_7
    jmp	.LBB2_222
.LBB2_89:                               # %next.448
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %r9                   # 8-byte Reload
    cmpq	$2, %r9
    jne	.LBB2_100
# %bb.90:                               # %next.452
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	32(%r14), %rax
    cmpb	$58, (%rax)
    jne	.LBB2_100
# %bb.91:                               # %bb.label
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rsi                  # 8-byte Reload
    testq	%rsi, %rsi
    je	.LBB2_129
# %bb.92:                               # %next.692
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
    callq	lift_gcc_marker@PLT
    xorl  %ebp, %ebp
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.93:                               # %next.699
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$10, %edx
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	lift_end@GOTPCREL(%rip), %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB2_153
# %bb.94:                               # %bb.block
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	112(%rsp), %rbx                 # 8-byte Reload
    cmpb	$0, 48(%rbx)
    jne	.LBB2_13
# %bb.95:                               # %next.716
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rbx)
    movq	$0, 40(%rbx)
    movq	56(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB2_13
# %bb.96:                               # %next.725
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %r14
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpb	$11, %al
    ja	.LBB2_99
# %bb.97:                               # %next.725
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2060, %ecx                     # imm = 0x80C
    btl	%eax, %ecx
    jae	.LBB2_99
# %bb.98:                               # %next.730
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	56(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_reservation_label@PLT
    testq	%rax, %rax
    je	.LBB2_13
.LBB2_99:                               # %bb.emit_block
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	lift_block@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    movl	$1, %ecx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    xorl  %ebp, %ebp
    movq	24(%rsp), %rbx                  # 8-byte Reload
    cmpl	$-1, %eax
    movq	72(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_7
    jmp	.LBB2_222
.LBB2_100:                              # %bb.metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rax                  # 8-byte Reload
    cmpb	$46, (%rax)
    jne	.LBB2_111
# %bb.101:                              # %next.466
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$14, 224(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_103
# %bb.102:                              # %next.468
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	%r9, %rsi
    movq	168(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_mips_o32_reorder@PLT
    movq	%rax, 168(%rsp)                 # 8-byte Spill
.LBB2_103:                              # %bb.known_metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpl	$16, %eax
    jne	.LBB2_105
# %bb.104:                              # %next.477
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_sparc_metadata@PLT
    xorl  %ebp, %ebp
    testq	%rax, %rax
    jne	.LBB2_7
.LBB2_105:                              # %bb.general_metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_native_metadata@PLT
    xorl  %ebp, %ebp
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.106:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	lift_section@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_13
# %bb.107:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 64(%rsp)                    # 8-byte Folded Reload
    movq	88(%rsp), %rax                  # 8-byte Reload
    jne	.LBB2_13
# %bb.108:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %rax
    jb	.LBB2_13
# %bb.109:                              # %next.503
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	32(%r14), %rbx
    movq	%rbx, %rdi
    movq	lift_gnu_stack@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$2, %ecx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    xorl  %ebp, %ebp
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.110:                              # %next.513
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	lift_quoted_stack@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$0, %ebp
    movq	24(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB2_88
.LBB2_111:                              # %bb.opcode
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 64(%rsp)                    # 8-byte Folded Reload
    movq	80(%rsp), %r8                   # 8-byte Reload
    jne	.LBB2_13
# %bb.112:                              # %next.849
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$3, %r8b
    jbe	.LBB2_121
.LBB2_113:                              # %bb.registers
                                        #   in Loop: Header=BB2_7 Depth=1
    leal	-1(%r8), %eax
    cmpl	$15, %eax
    ja	.LBB2_154
# %bb.114:                              # %bb.registers
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	.LJTI2_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB2_115:                              # %bb.maybe_rv_float
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    movq	%r8, %r14
    callq	asmx_lower_rv_atomic@PLT
    testq	%rax, %rax
    jne	.LBB2_152
# %bb.116:                              # %next.1075
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, %r14d
    jne	.LBB2_118
# %bb.117:                              # %next.1079
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_lower_rv_float@PLT
    movq	80(%rsp), %r14                  # 8-byte Reload
    testq	%rax, %rax
    jne	.LBB2_152
.LBB2_118:                              # %bb.integer_risc
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%r14, %r8
    callq	asmx_lower_data_address@PLT
    testq	%rax, %rax
    jne	.LBB2_152
# %bb.119:                              # %next.1103
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	80(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_risc_integer@PLT
    testq	%rax, %rax
    movq	72(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_171
# %bb.120:                              # %next.1116
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	80(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_risc_full@PLT
    jmp	.LBB2_171
.LBB2_121:                              # %next.853
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    movq	%r9, %rdx
    movq	%r8, %rcx
    movq	%rbp, %r8
    movq	%r12, %r9
    callq	asmx_lift_tail@PLT
    testq	%rax, %rax
    js	.LBB2_13
# %bb.122:                              # %next.870
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %eax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movl	$0, %ebp
    jne	.LBB2_7
# %bb.123:                              # %next.872
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	80(%rsp), %rcx                  # 8-byte Reload
    cmpl	$1, %ecx
    movq	112(%rsp), %rbp                 # 8-byte Reload
    movq	88(%rsp), %rdx                  # 8-byte Reload
    jne	.LBB2_127
# %bb.124:                              # %next.876
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rax                  # 8-byte Reload
    cmpb	$106, (%rax)
    jne	.LBB2_127
# %bb.125:                              # %next.882
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 48(%rbp)
    jne	.LBB2_13
# %bb.126:                              # %next.886
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rbp)
.LBB2_127:                              # %bb.stack
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    movq	%rcx, %rbx
    movq	%rbp, %r8
    movq	%r12, %r9
    callq	asmx_lift_stack@PLT
    testq	%rax, %rax
    je	.LBB2_149
# %bb.128:                              # %bb.stack
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %ecx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    xorl  %ebp, %ebp
    movq	24(%rsp), %rbx                  # 8-byte Reload
    cmpq	$-1, %rax
    jne	.LBB2_7
    jmp	.LBB2_222
.LBB2_129:                              # %bb.function_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	24(%rsp), %rbx                  # 8-byte Reload
    testq	%rbx, %rbx
    jne	.LBB2_134
# %bb.130:                              # %next.756
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 54(%rsp)                    # 1-byte Folded Reload
    movq	56(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_132
# %bb.131:                              # %next.758
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbp, %rsi
    callq	asmx_get_native_signature@PLT
    movq	56(%rsp), %rdi                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_221
.LBB2_132:                              # %bb.implicit_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, %rbx
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB2_221
# %bb.133:                              # %next.770
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	strdup@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    je	.LBB2_221
.LBB2_134:                              # %bb.match_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_222
# %bb.135:                              # %next.782
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    callq	asmx_get_native_signature@PLT
    testq	%rax, %rax
    movq	%rax, 144(%rsp)                 # 8-byte Spill
    je	.LBB2_142
# %bb.136:                              # %next.789
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rbx
    cmpq	$0, 8(%rax)
    movq	80(%rsp), %rsi                  # 8-byte Reload
    jne	.LBB2_13
# %bb.137:                              # %next.793
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	asmx_native_word_contract@PLT
    testq	%rax, %rax
    je	.LBB2_13
# %bb.138:                              # %next.800
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	$1, 8(%rbx)
    movq	8(%rbp), %rax
    decq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI2_1(%rip), %xmm5           # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm5, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm2
    andpd	%xmm4, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI2_4(%rip), %xmm7           # xmm7 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm7, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm7, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI2_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm8, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    movdqa	.LCPI2_3(%rip), %xmm6           # xmm6 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm6, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%rbp)
    movq	(%rbx), %rax
    movq	%rax, 184(%rsp)                 # 8-byte Spill
    movq	16(%rbx), %rax
    jmp	.LBB2_144
.LBB2_139:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	160(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    movq	120(%rsp), %r8                  # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_lower_mips_o32@PLT
    movq	%rax, %rbx
    cmpq	$3, %rax
    je	.LBB2_164
# %bb.140:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %eax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movl	$2, %ebp
    cmpq	$4, %rbx
    je	.LBB2_7
    jmp	.LBB2_172
.LBB2_141:                              # %bb.arm
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    callq	asmx_lower_arm32@PLT
    jmp	.LBB2_171
.LBB2_142:                              # %bb.positional_arity
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 54(%rsp)                    # 1-byte Folded Reload
    je	.LBB2_13
# %bb.143:                              #   in Loop: Header=BB2_7 Depth=1
    xorl	%eax, %eax
    movapd	.LCPI2_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI2_1(%rip), %xmm5           # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_3(%rip), %xmm6           # xmm6 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_4(%rip), %xmm7           # xmm7 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
.LBB2_144:                              # %bb.function_header
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm5, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm4, %xmm2
    andpd	%xmm4, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    pand	%xmm7, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm7, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm8, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm8, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm6, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 152(%rbp)
    movq	%rbp, %rdi
    callq	asmx_reset_native_stack@PLT
    cmpl	$14, 224(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_146
# %bb.145:                              # %next.822
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %r15                 # 8-byte Reload
    movq	%r15, %rdi
    callq	asmx_mips_o32_pointer_mask@PLT
    movq	%rax, 152(%rsp)                 # 8-byte Spill
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	24(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB2_148
.LBB2_146:                              # %bb.rv32_header
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	80(%rsp), %rdx                  # 8-byte Reload
    cmpl	$11, %edx
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	144(%rsp), %r15                 # 8-byte Reload
    jne	.LBB2_148
# %bb.147:                              # %next.827
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r15, %rdi
    callq	asmx_rv32_pointer_mask@PLT
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, 152(%rsp)                 # 8-byte Spill
.LBB2_148:                              # %bb.write_header
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	184(%rsp), %rcx                 # 8-byte Reload
    movq	%r15, %r8
    movq	%r12, %r9
    callq	asmx_native_header@PLT
    movl	$1, %ecx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    xorl  %ebp, %ebp
    testl	%eax, %eax
    je	.LBB2_7
    jmp	.LBB2_222
.LBB2_149:                              # %next.907
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$1, %ebx
    movq	88(%rsp), %r9                   # 8-byte Reload
    movq	56(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_158
.LBB2_150:                              # %bb.x86_registers
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rsi
    movq	40(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdx
    movq	%r9, %rcx
    movq	%rbp, %r8
    movq	%r9, %rbp
    callq	asmx_lower_x86_division@PLT
    testq	%rax, %rax
    jne	.LBB2_152
# %bb.151:                              # %next.959
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    movq	136(%rsp), %r8                  # 8-byte Reload
    callq	asmx_lower_x86_atomic@PLT
    testq	%rax, %rax
    je	.LBB2_189
.LBB2_152:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rbx
    movq	72(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_172
.LBB2_153:                              # %next.708
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl  %ebp, %ebp
    movq	24(%rsp), %rbx                  # 8-byte Reload
    cmpq	$2, 64(%rsp)                    # 8-byte Folded Reload
    movl	$2, %eax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    je	.LBB2_7
    jmp	.LBB2_222
.LBB2_154:                              # %bb.other
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    callq	asmx_lower_other@PLT
    jmp	.LBB2_171
.LBB2_155:                              # %bb.i386
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    movq	184(%rsp), %r8                  # 8-byte Reload
    movq	136(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_i386@PLT
    jmp	.LBB2_171
.LBB2_156:                              # %bb.sparc_registers
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    movq	%rbp, %r8
    xorl	%r9d, %r9d
    callq	asmx_lower_sparc@PLT
    movq	%rax, %rbx
    cmpq	$3, %rax
    jb	.LBB2_172
# %bb.157:                              # %next.1204
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	1(%rbx), %rbp
    movl	$1, %eax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	%r12, %rdi
    cmpq	$4, %rbx
    movl	$1, %ebx
    jbe	.LBB2_7
    jmp	.LBB2_52
.LBB2_158:                              # %next.909
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %r8
    movzbl	(%rcx), %eax
    cmpl	$2, %r8d
    jne	.LBB2_165
# %bb.159:                              # %bb.arm_control
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$98, %al
    je	.LBB2_167
# %bb.160:                              # %switch.early.test
                                        #   in Loop: Header=BB2_7 Depth=1
    movzwl	(%rcx), %eax
    cmpl	$25187, %eax                    # imm = 0x6263
    je	.LBB2_167
# %bb.161:                              # %switch.early.test
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$25204, %eax                    # imm = 0x6274
    je	.LBB2_167
.LBB2_162:                              # %next.1018
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	176(%rsp), %rdi                 # 8-byte Reload
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %rcx
    movq	%r9, %r15
    callq	asmx_lower_arm_packed@PLT
    testq	%rax, %rax
    je	.LBB2_169
# %bb.163:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	176(%rsp), %rdi                 # 8-byte Reload
    jmp	.LBB2_78
.LBB2_164:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rbp
    movl	$1, %ebx
    jmp	.LBB2_52
.LBB2_165:                              # %bb.control_check
                                        #   in Loop: Header=BB2_7 Depth=1
    movzbl	%al, %eax
    addl	$-98, %eax
    cmpl	$8, %eax
    ja	.LBB2_113
# %bb.166:                              # %bb.control_check
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$259, %ecx                      # imm = 0x103
    btl	%eax, %ecx
    jae	.LBB2_113
.LBB2_167:                              # %next.939
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 48(%rbp)
    jne	.LBB2_13
# %bb.168:                              # %next.943
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rbp)
    jmp	.LBB2_113
.LBB2_169:                              # %next.1029
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_lower_arm_atomic@PLT
    testq	%rax, %rax
    jne	.LBB2_171
# %bb.170:                              # %next.1040
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_lower_arm_flags@PLT
    testq	%rax, %rax
    je	.LBB2_201
.LBB2_171:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rbx
.LBB2_172:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %rbx
    je	.LBB2_174
# %bb.173:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rbx, %rbx
    jne	.LBB2_49
    jmp	.LBB2_13
.LBB2_174:                              # %next.1217
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	112(%rsp), %rax                 # 8-byte Reload
    cmpq	$0, 24(%rax)
    movq	144(%rsp), %rcx                 # 8-byte Reload
    jne	.LBB2_13
# %bb.175:                              # %next.1221
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 50(%rax)
    je	.LBB2_13
# %bb.176:                              # %next.1225
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %ebx
    testq	%rcx, %rcx
    movq	80(%rsp), %rdi                  # 8-byte Reload
    je	.LBB2_188
# %bb.177:                              # %next.1229
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	16(%rcx), %r12
    cmpq	$6, %r12
    jne	.LBB2_179
# %bb.178:                              #   in Loop: Header=BB2_7 Depth=1
    movq	lift_void_return@GOTPCREL(%rip), %rdi
    jmp	.LBB2_182
.LBB2_179:                              # %next.1235
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$11, %edi
    jne	.LBB2_183
# %bb.180:                              # %next.1235
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r12
    jne	.LBB2_183
# %bb.181:                              #   in Loop: Header=BB2_7 Depth=1
    movq	lift_rv32_return@GOTPCREL(%rip), %rdi
.LBB2_182:                              # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	128(%rsp), %rbp                 # 8-byte Reload
    movq	96(%rsp), %r12                  # 8-byte Reload
    jmp	.LBB2_52
.LBB2_183:                              # %next.1242
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$7, %r12
    setb	%al
    movl	%r12d, %ecx
    andl	$6, %ecx
    cmpl	$4, %ecx
    setne	%cl
    testb	%cl, %al
    jne	.LBB2_187
# %bb.184:                              # %bb.typed_result
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%esi, %esi
    movq	%r12, %rdx
    callq	asmx_native_fp_register@PLT
    movq	80(%rsp), %rcx                  # 8-byte Reload
    movq	%rax, %rbp
    cmpq	$1, %rcx
    jne	.LBB2_191
# %bb.185:                              # %bb.x86_result
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdi
    cmpq	$4, %r12
    je	.LBB2_195
# %bb.186:                              # %next.1299
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%r14d, %r14d
    cmpq	$7, %r12
    setae	%r14b
    addl	%r14d, %r14d
    xorl	%edi, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r15, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rax, %rdx
    movq	%r14, %rcx
    movq	72(%rsp), %r14                  # 8-byte Reload
    callq	asmx_x86_sync_low@PLT
    jmp	.LBB2_194
.LBB2_187:                              #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r12                  # 8-byte Reload
.LBB2_188:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	128(%rsp), %rbp                 # 8-byte Reload
    jmp	.LBB2_52
.LBB2_189:                              # %next.972
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	176(%rsp), %rdi                 # 8-byte Reload
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_lower_x86_packed@PLT
    testq	%rax, %rax
    je	.LBB2_196
# %bb.190:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	72(%rsp), %r14                  # 8-byte Reload
    movq	176(%rsp), %rdi                 # 8-byte Reload
    jmp	.LBB2_78
.LBB2_191:                              # %next.1262
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, %ecx
    jne	.LBB2_198
# %bb.192:                              # %next.1262
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, %r12
    jbe	.LBB2_198
# %bb.193:                              # %bb.arm_result
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    xorl	%ecx, %ecx
    callq	asmx_arm_vector_low@PLT
.LBB2_194:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rdi
.LBB2_195:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	lift_typed_return@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movq	%r15, %rdi
    movq	128(%rsp), %rbp                 # 8-byte Reload
    movq	%r15, %r12
    jmp	.LBB2_52
.LBB2_196:                              # %next.983
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%r15, %rdx
    movq	%rbp, %rcx
    movq	136(%rsp), %r8                  # 8-byte Reload
    callq	asmx_lower_x86_float@PLT
    testq	%rax, %rax
    jne	.LBB2_152
# %bb.197:                              # %next.996
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	136(%rsp), %r8                  # 8-byte Reload
    callq	asmx_lower_x86_full@PLT
    jmp	.LBB2_152
.LBB2_198:                              # %next.1267
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, 80(%rsp)                    # 4-byte Folded Reload
    jne	.LBB2_202
# %bb.199:                              # %next.1267
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$4, %r12
    jne	.LBB2_202
# %bb.200:                              # %bb.boxed_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    callq	asmx_rv_return_float@PLT
    jmp	.LBB2_203
.LBB2_201:                              # %next.1051
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_lower_arm_float@PLT
    testq	%rax, %rax
    movq	80(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_152
    jmp	.LBB2_118
.LBB2_202:                              # %next.1276
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %rdi
    movq	lift_typed_return@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%rbp, %rcx
    callq	asmx_render@PLT
.LBB2_203:                              # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	128(%rsp), %rbp                 # 8-byte Reload
    movq	104(%rsp), %r13                 # 8-byte Reload
    movq	72(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_52
.LBB2_204:                              # %bb.done
    movq	112(%rsp), %rcx                 # 8-byte Reload
    movq	184(%rcx), %rax
    orq	176(%rcx), %rax
    jne	.LBB2_13
# %bb.205:                              # %next.1349
    cmpq	$0, 160(%rcx)
    jne	.LBB2_13
# %bb.206:                              # %next.1353
    cmpq	$0, 168(%rcx)
    jne	.LBB2_13
# %bb.207:                              # %next.1357
    cmpq	$0, 88(%rcx)
    je	.LBB2_208
.LBB2_13:
    movq	24(%rsp), %rbx                  # 8-byte Reload
.LBB2_222:                              # %bb.release
    movq	112(%rsp), %r14                 # 8-byte Reload
    movq	%r14, %rdi
    callq	asmx_clear_x86_tls@PLT
    movq	%r14, %rdi
    callq	asmx_clear_reservation@PLT
    movq	%r14, %rdi
    callq	asmx_clear_addresses@PLT
    movq	%rbx, %rdi
    callq	free@PLT
    movq	%r13, %rdi
    callq	fclose@PLT
.LBB2_223:                              # %common.ret
    xorl	%r13d, %r13d
.LBB2_224:                              # %common.ret
    movq	%r13, %rax
    addq	$360, %rsp                      # imm = 0x168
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
.LBB2_218:                              # %bb.unsaved_register
    .cfi_def_cfa_offset 416
    shll	$8, %r15d
    orl	%r14d, %r15d
    movzbl	%r12b, %eax
    movl	208(%rsp), %ecx                 # 4-byte Reload
    shll	$8, %ecx
    orl	%eax, %ecx
    movl	212(%rsp), %eax                 # 4-byte Reload
    shll	$16, %eax
    orl	%ecx, %eax
    shll	$24, %ebx
    orl	%eax, %ebx
    movd	%ebx, %xmm0
    pinsrw	$2, %r15d, %xmm0
    shll	$8, %r13d
    addl	204(%rsp), %r13d                # 4-byte Folded Reload
    pinsrw	$3, %r13d, %xmm0
    movq	96(%rsp), %rbx                  # 8-byte Reload
    movq	%xmm0, 8192(%rbx)
    movq	lift_unsaved@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 288(%rsp)
    movzwl	%bx, %eax
    movzbl	288(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	296(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	216(%rsp), %rax                 # 8-byte Reload
    movq	%xmm2, 152(%rax)
.LBB2_219:                              # %bb.release
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	104(%rsp), %r13                 # 8-byte Reload
    jmp	.LBB2_222
.LBB2_221:
    xorl	%ebx, %ebx
    jmp	.LBB2_222
.LBB2_220:
    movq	%rdi, %rbx
    jmp	.LBB2_222
.LBB2_208:                              # %next.1361
    movq	72(%rcx), %rax
    orq	64(%rcx), %rax
    jne	.LBB2_13
# %bb.209:                              # %next.1361
    testq	%rbp, %rbp
    jne	.LBB2_13
# %bb.210:                              # %next.1361
    cmpq	$2, 64(%rsp)                    # 8-byte Folded Reload
    movq	24(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB2_222
# %bb.211:                              # %next.1376
    movq	112(%rsp), %rax                 # 8-byte Reload
    cmpq	$0, 8(%rax)
    jne	.LBB2_222
# %bb.212:                              # %bb.seen_externals.preheader
    movq	16(%rax), %rax
    testq	%rax, %rax
    movq	256(%rsp), %rcx                 # 8-byte Reload
    movq	80(%rsp), %rdx                  # 8-byte Reload
    je	.LBB2_215
.LBB2_213:                              # %next.1384
                                        # =>This Inner Loop Header: Depth=1
    cmpq	$3, 8(%rax)
    je	.LBB2_222
# %bb.214:                              # %next.1390
                                        #   in Loop: Header=BB2_213 Depth=1
    movq	32(%rax), %rax
    testq	%rax, %rax
    jne	.LBB2_213
.LBB2_215:                              # %bb.verify
    movq	16(%rcx), %rsi
    movq	96(%rcx), %rcx
    addq	$8256, %r12                     # imm = 0x2040
    movq	216(%rsp), %rax                 # 8-byte Reload
    movq	%rax, (%rsp)
    movq	240(%rsp), %rdi                 # 8-byte Reload
    movq	%r12, %r8
    movq	248(%rsp), %r9                  # 8-byte Reload
    callq	asmx_verify_native@PLT
    testl	%eax, %eax
    jne	.LBB2_222
# %bb.216:                              # %next.1415
    movq	%r13, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    testl	%eax, %eax
    jne	.LBB2_222
# %bb.217:                              # %next.1422
    movq	%rbx, %rdi
    callq	free@PLT
    jmp	.LBB2_224
.Lfunc_end2:
    .size	asmx_lift_native, .Lfunc_end2-asmx_lift_native
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_150-.LJTI2_0
    .long	.LBB2_162-.LJTI2_0
    .long	.LBB2_115-.LJTI2_0
    .long	.LBB2_141-.LJTI2_0
    .long	.LBB2_141-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_155-.LJTI2_0
    .long	.LBB2_115-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_139-.LJTI2_0
    .long	.LBB2_139-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
                                        # -- End function
    .type	lift_globl,@object              # @lift_globl
    .globl	lift_globl
lift_globl:
    .asciz	".globl"
    .size	lift_globl, 7

    .type	lift_global,@object             # @lift_global
    .globl	lift_global
lift_global:
    .asciz	".global"
    .size	lift_global, 8

    .type	lift_end,@object                # @lift_end
    .globl	lift_end
lift_end:
    .asciz	".Lfunc_end"
    .size	lift_end, 11

    .type	lift_section,@object            # @lift_section
    .globl	lift_section
lift_section:
    .asciz	".section"
    .size	lift_section, 9

    .type	lift_gnu_stack,@object          # @lift_gnu_stack
    .globl	lift_gnu_stack
lift_gnu_stack:
    .asciz	".note.GNU-stack"
    .size	lift_gnu_stack, 16

    .type	lift_quoted_stack,@object       # @lift_quoted_stack
    .globl	lift_quoted_stack
lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""
    .size	lift_quoted_stack, 18

    .type	lift_nop,@object                # @lift_nop
    .globl	lift_nop
lift_nop:
    .asciz	"nop"
    .size	lift_nop, 4

    .type	lift_block,@object              # @lift_block
    .globl	lift_block
lift_block:
    .asciz	"asmx_bb_#s:\n"
    .size	lift_block, 13

    .type	lift_void_return,@object        # @lift_void_return
    .globl	lift_void_return
lift_void_return:
    .asciz	"    ret\n"
    .size	lift_void_return, 9

    .type	lift_typed_return,@object       # @lift_typed_return
    .globl	lift_typed_return
lift_typed_return:
    .asciz	"    ret #s\n"
    .size	lift_typed_return, 12

    .type	lift_rv32_return,@object        # @lift_rv32_return
    .globl	lift_rv32_return
lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"
    .size	lift_rv32_return, 148

    .type	lift_sparc_return,@object       # @lift_sparc_return
    .globl	lift_sparc_return
lift_sparc_return:
    .asciz	"    ret o0\n"
    .size	lift_sparc_return, 12

    .type	lift_unsaved,@object            # @lift_unsaved
    .globl	lift_unsaved
lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"
    .size	lift_unsaved, 67

    .section	".note.GNU-stack","",@progbits
