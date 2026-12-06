    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	lift_emit;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	lift_emit                       # -- Begin function lift_emit
    .p2align	4
lift_emit:                              # @lift_emit
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	lift_gcc_marker;
    .scl	2;
    .type	32;
    .endef
    .globl	lift_gcc_marker                 # -- Begin function lift_gcc_marker
    .p2align	4
lift_gcc_marker:                        # @lift_gcc_marker
# %bb.0:                                # %entry
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    movq	%rax, %r8
    xorq	$1111903278, %r8                # imm = 0x42464C2E
    xorq	$1162234926, %rax               # imm = 0x45464C2E
    movq	%rdx, %r9
    xorq	$1, %r9
    xorq	$2, %rdx
    orq	%rax, %rdx
    setne	%al
    orq	%r8, %r9
    je	.LBB1_3
# %bb.1:                                # %entry
    testb	%al, %al
    je	.LBB1_3
# %bb.2:
    xorl	%eax, %eax
    retq
.LBB1_3:                                # %next.33
    movzbl	4(%rcx), %eax
    addb	$-58, %al
    cmpb	$-10, %al
    jae	.LBB1_5
# %bb.4:
    xorl	%eax, %eax
    retq
.LBB1_5:                                # %bb.digits.preheader
    addq	$5, %rcx
    xorl	%eax, %eax
    .p2align	4
.LBB1_6:                                # %bb.digits
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %edx
    testb	%dl, %dl
    je	.LBB1_7
# %bb.8:                                # %next.49
                                        #   in Loop: Header=BB1_6 Depth=1
    addb	$-48, %dl
    incq	%rcx
    cmpb	$10, %dl
    jb	.LBB1_6
# %bb.9:                                # %common.ret
    retq
.LBB1_7:
    movl	$1, %eax
    retq
                                        # -- End function
    .def	asmx_lift_native;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lift_native:                       # @asmx_lift_native
.seh_proc asmx_lift_native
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
    subq	$472, %rsp                      # imm = 0x1D8
    .seh_stackalloc 472
    movdqa	%xmm11, 448(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 448
    movdqa	%xmm10, 432(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 432
    movdqa	%xmm9, 416(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 416
    movdqa	%xmm8, 400(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 400
    movdqa	%xmm7, 384(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 384
    movapd	%xmm6, 368(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 368
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rdi
    movq	%rdx, %r13
    movq	%rcx, 272(%rsp)                 # 8-byte Spill
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB2_254
# %bb.1:                                # %next.66
    movq	%rax, %r15
    movq	8(%r14), %rax
    movq	%rax, 184(%rsp)                 # 8-byte Spill
    movq	$0, 9184(%rax)
    movq	32(%r14), %rax
    movq	%rax, 152(%rsp)                 # 8-byte Spill
    movq	40(%r14), %r12
    movq	48(%r14), %rax
    movq	%rax, 216(%rsp)                 # 8-byte Spill
    leaq	8192(%r12), %rbp
    movzbl	72(%r13), %ecx
    movq	$0, 200(%rsp)                   # 8-byte Folded Spill
    cmpq	$14, %rcx
    sete	%bl
    xorl	%edx, %edx
    cmpq	$2, %rcx
    sete	%dl
    cmpq	$11, %rcx
    sete	87(%rsp)                        # 1-byte Folded Spill
    movq	$0, 232(%rsp)                   # 8-byte Folded Spill
    cmpq	$3, %rcx
    sete	%sil
    movl	%ecx, %r8d
    andl	$-2, %r8d
    xorl	%eax, %eax
    movq	%r8, 256(%rsp)                  # 8-byte Spill
    cmpq	$4, %r8
    sete	%al
    cmpq	$16, %rcx
    movzbl	73(%r13), %r8d
    movb	%r8b, 86(%rsp)                  # 1-byte Spill
    movq	%rdx, 288(%rsp)                 # 8-byte Spill
    leaq	(%rdx,%rax,2), %rax
    movl	$3, %edx
    cmovneq	%rax, %rdx
    movq	%rdx, 296(%rsp)                 # 8-byte Spill
    movq	%r13, 280(%rsp)                 # 8-byte Spill
    movq	64(%r13), %rax
    movq	%rax, 224(%rsp)                 # 8-byte Spill
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 160(%rdi)
    movq	(%r14), %rax
    movq	%rax, 248(%rsp)                 # 8-byte Spill
    movq	%rdi, 136(%rsp)                 # 8-byte Spill
    movq	16(%rdi), %r13
    movq	%rcx, %rdi
    testq	%r13, %r13
    je	.LBB2_6
# %bb.2:
    xorl	%r14d, %r14d
    .p2align	4
.LBB2_3:                                # %next.127
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    movq	%rdi, %rdx
    callq	asmx_native_word_contract
    testq	%rax, %rax
    je	.LBB2_253
# %bb.4:                                # %next.134
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%r13, %r8
    callq	asmx_native_extern_line
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB2_253
# %bb.5:                                # %next.148
                                        #   in Loop: Header=BB2_3 Depth=1
    movq	32(%r13), %r13
    testq	%r13, %r13
    jne	.LBB2_3
.LBB2_6:                                # %bb.next_line.preheader
    movq	184(%rsp), %rax                 # 8-byte Reload
    addq	$24, %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	136(%rsp), %rax                 # 8-byte Reload
    addq	$40, %rax
    movq	%rax, 168(%rsp)                 # 8-byte Spill
    orb	%sil, 87(%rsp)                  # 1-byte Folded Spill
    movq	232(%rsp), %rax                 # 8-byte Reload
    movb	%sil, %al
    movq	%rax, 232(%rsp)                 # 8-byte Spill
    movq	200(%rsp), %rax                 # 8-byte Reload
    movb	%bl, %al
    movq	%rax, 200(%rsp)                 # 8-byte Spill
    xorl	%eax, %eax
    movq	%rdi, 104(%rsp)                 # 8-byte Spill
    cmpb	$12, %dil
    setae	%al
    movq	%rax, 160(%rsp)                 # 8-byte Spill
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI2_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_2(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_3(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_5(%rip), %xmm11          # xmm11 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movq	$0, 264(%rsp)                   # 8-byte Folded Spill
    movq	$0, 192(%rsp)                   # 8-byte Folded Spill
    movq	$0, 208(%rsp)                   # 8-byte Folded Spill
    xorl	%r13d, %r13d
    movq	$0, 96(%rsp)                    # 8-byte Folded Spill
    movq	$0, 64(%rsp)                    # 8-byte Folded Spill
    movq	$0, 176(%rsp)                   # 8-byte Folded Spill
    movq	%r15, 128(%rsp)                 # 8-byte Spill
    movq	%r12, 144(%rsp)                 # 8-byte Spill
    movq	%rbp, 120(%rsp)                 # 8-byte Spill
    .p2align	4
.LBB2_7:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	584(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	272(%rsp), %rcx                 # 8-byte Reload
    movq	184(%rsp), %rdx                 # 8-byte Reload
    movq	296(%rsp), %r8                  # 8-byte Reload
    movq	576(%rsp), %r9
    callq	asmx_host_tokenize
    cmpq	$-1, %rax
    je	.LBB2_252
# %bb.8:                                # %bb.next_line
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    je	.LBB2_201
# %bb.9:                                # %next.167
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	24(%rax), %rcx
    movq	792(%rax), %r9
    movq	9184(%rax), %rdi
    movq	%rdi, %xmm1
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
    movapd	%xmm4, 336(%rsp)
    movapd	%xmm3, 352(%rsp)
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    movzbl	344(%rsp), %r8d
    movzbl	336(%rsp), %r15d
    movzbl	360(%rsp), %ebx
    psllq	$8, %xmm4
    movdqa	%xmm7, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	%xmm0, 320(%rsp)
    movzbl	328(%rsp), %ebp
    pand	%xmm8, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm8, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rdi, %rsi
    shrq	$56, %rsi
    movl	320(%rsp), %r14d
    movq	%r12, %rdx
    movl	352(%rsp), %r12d
    pand	%xmm9, %xmm1
    movd	%esi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	136(%rsp), %rax                 # 8-byte Reload
    movq	%xmm0, 144(%rax)
    movq	$0, 8224(%rdx)
    testq	%r13, %r13
    je	.LBB2_13
# %bb.10:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_nop(%rip), %rdx
    movq	%r9, %rsi
    callq	asmx_streq
    movq	%rsi, %r9
    xorl	%ecx, %ecx
    cmpq	$1, %rsi
    sete	%cl
    andl	%eax, %ecx
    cmpq	$3, %r13
    movq	128(%rsp), %r15                 # 8-byte Reload
    jbe	.LBB2_16
# %bb.11:                               # %bb.sparc_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %r13
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	120(%rsp), %rbp                 # 8-byte Reload
    jne	.LBB2_29
# %bb.12:                               # %bb.sparc_restore
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	136(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_sparc_restore
    cmpq	$1, %rax
    je	.LBB2_31
    jmp	.LBB2_252
    .p2align	4
.LBB2_13:                               # %next.180
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	%r8d, 244(%rsp)                 # 4-byte Spill
    movq	%rcx, 88(%rsp)                  # 8-byte Spill
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%r9, %rdx
    movq	264(%rsp), %r8                  # 8-byte Reload
    movq	%r9, %r13
    callq	asmx_native_data_line
    testq	%rax, %rax
    je	.LBB2_24
# %bb.14:                               # %next.180
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	.LBB2_209
# %bb.15:                               # %next.193
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    sete	%cl
    movq	%rcx, 264(%rsp)                 # 8-byte Spill
    xorl	%r13d, %r13d
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	144(%rsp), %r12                 # 8-byte Reload
    jmp	.LBB2_7
    .p2align	4
.LBB2_16:                               # %next.536
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r13
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	120(%rsp), %rbp                 # 8-byte Reload
    je	.LBB2_36
# %bb.17:                               # %bb.mips_slot
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rcx, %rcx
    jne	.LBB2_21
# %bb.18:                               # %next.544
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 208(%rsp)                   # 8-byte Folded Reload
    je	.LBB2_252
# %bb.19:                               # %next.546
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	200(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	192(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$1, 40(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_mips_o32
    cmpq	$1, %rax
    jne	.LBB2_252
# %bb.20:                               # %next.566
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB2_252
.LBB2_21:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%edi, %edi
    cmpq	$2, %r13
    sete	%dil
    incq	%rdi
    cmpq	$2, %r13
    jne	.LBB2_39
# %bb.22:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	176(%rsp), %rax                 # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_39
# %bb.23:                               # %next.582
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, 16(%rax)
    movq	152(%rsp), %rcx                 # 8-byte Reload
    leaq	lift_void_return(%rip), %rax
    cmoveq	%rax, %rcx
    jmp	.LBB2_49
.LBB2_24:                               # %bb.text_line
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 112(%rsp)                 # 8-byte Spill
    cmpl	$1, 104(%rsp)                   # 4-byte Folded Reload
    movq	136(%rsp), %r13                 # 8-byte Reload
    movq	96(%rsp), %rax                  # 8-byte Reload
    jne	.LBB2_40
# %bb.25:                               # %bb.text_line
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rax
    jne	.LBB2_40
# %bb.26:                               # %next.204
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	112(%rsp), %rdx                 # 8-byte Reload
    movq	%r13, %r8
    callq	asmx_x86_frame_registers
    testq	%rax, %rax
    je	.LBB2_208
# %bb.27:                               # %next.213
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 168(%r13)
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	120(%rsp), %rbp                 # 8-byte Reload
    je	.LBB2_58
.LBB2_28:                               # %bb.x86_setcc
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 40(%rsp)
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_x86_setcc
    movq	288(%rsp), %rcx                 # 8-byte Reload
    movl	%ecx, %esi
    testq	%rax, %rax
    movq	104(%rsp), %rdi                 # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_74
    jmp	.LBB2_66
.LBB2_29:                               # %next.592
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rcx, %rcx
    jne	.LBB2_32
# %bb.30:                               # %next.594
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	136(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$1, 40(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_sparc
    cmpq	$1, %rax
    jne	.LBB2_252
.LBB2_31:                               # %next.623
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB2_252
.LBB2_32:                               # %bb.sparc_transfer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %r13
    ja	.LBB2_37
# %bb.33:                               # %bb.sparc_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %edi
    movq	176(%rsp), %rax                 # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_48
# %bb.34:                               # %next.637
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	16(%rax), %r8
    cmpq	$6, %r8
    jne	.LBB2_45
# %bb.35:                               #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_void_return(%rip), %rcx
    jmp	.LBB2_49
.LBB2_36:                               # %next.540
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$0, %r13d
    movq	64(%rsp), %r14                  # 8-byte Reload
    testq	%rcx, %rcx
    jne	.LBB2_7
    jmp	.LBB2_253
.LBB2_37:                               # %bb.sparc_branch
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %edi
    cmpq	$7, %r13
    jne	.LBB2_39
# %bb.38:                               # %next.661
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	$0, (%rax)
.LBB2_39:                               #   in Loop: Header=BB2_7 Depth=1
    movq	152(%rsp), %rcx                 # 8-byte Reload
    jmp	.LBB2_49
.LBB2_40:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, 104(%rsp)                   # 4-byte Folded Reload
    jne	.LBB2_52
# %bb.41:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rax
    jne	.LBB2_52
# %bb.42:                               # %next.289
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	112(%rsp), %rdx                 # 8-byte Reload
    movq	%r13, %r8
    movq	120(%rsp), %r9                  # 8-byte Reload
    callq	asmx_arm_frame_registers
    testq	%rax, %rax
    je	.LBB2_208
# %bb.43:                               # %next.300
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	%r12, %rcx
    movq	120(%rsp), %rbp                 # 8-byte Reload
    movq	%rbp, %rdx
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %r8
    movq	112(%rsp), %rdi                 # 8-byte Reload
    movq	%rdi, %r9
    callq	asmx_lower_arm_tls_pointer
    testq	%rax, %rax
    je	.LBB2_60
# %bb.44:                               #   in Loop: Header=BB2_7 Depth=1
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	104(%rsp), %rdi                 # 8-byte Reload
    jmp	.LBB2_73
.LBB2_45:                               # %next.643
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r8, %rax
    andq	$-2, %rax
    cmpq	$4, %rax
    jne	.LBB2_48
# %bb.46:                               # %next.649
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    callq	asmx_sparc_float_return
.LBB2_47:                               #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    jmp	.LBB2_49
.LBB2_48:                               #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_sparc_return(%rip), %rcx
.LBB2_49:                               # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%r13d, %r13d
.LBB2_50:                               # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r15, %rdx
    callq	fputs
    movq	%rdi, 96(%rsp)                  # 8-byte Spill
.LBB2_51:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %r14                  # 8-byte Reload
    cmpl	$-1, %eax
    jne	.LBB2_7
    jmp	.LBB2_253
.LBB2_52:                               # %bb.try_rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rax
    setne	%al
    movzbl	87(%rsp), %ecx                  # 1-byte Folded Reload
    xorb	$1, %cl
    orb	%al, %cl
    jne	.LBB2_54
# %bb.53:                               # %next.318
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	112(%rsp), %rdx                 # 8-byte Reload
    movq	%r13, %r8
    movq	232(%rsp), %r9                  # 8-byte Reload
    callq	asmx_rv_frame_registers
    testq	%rax, %rax
    je	.LBB2_208
.LBB2_54:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%esi, %esi
    movq	104(%rsp), %rdi                 # 8-byte Reload
    cmpl	$11, %edi
    jne	.LBB2_64
# %bb.55:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 96(%rsp)                    # 8-byte Folded Reload
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	120(%rsp), %rbp                 # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_66
# %bb.56:                               # %next.334
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 40(%rsp)
    movq	192(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_rv32_pointer
    testq	%rax, %rax
    jne	.LBB2_73
# %bb.57:                               #   in Loop: Header=BB2_7 Depth=1
    xorl	%esi, %esi
    jmp	.LBB2_65
.LBB2_58:                               # %next.217
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %r8
    movq	112(%rsp), %rbx                 # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_lower_x86_tls_dynamic
    testq	%rax, %rax
    je	.LBB2_61
.LBB2_59:                               #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rdi                 # 8-byte Reload
    jmp	.LBB2_73
.LBB2_60:                               # %bb.arm_reservation
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_lower_arm_reservation
    testq	%rax, %rax
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	104(%rsp), %rdi                 # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_74
    jmp	.LBB2_69
.LBB2_61:                               # %next.230
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_lower_x86_tls_module
    testq	%rax, %rax
    movq	104(%rsp), %rdi                 # 8-byte Reload
    jne	.LBB2_73
# %bb.62:                               # %next.243
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_lower_x86_tls_initial
    testq	%rax, %rax
    jne	.LBB2_73
# %bb.63:                               # %next.256
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_lower_x86_tls_pointer
    testq	%rax, %rax
    jne	.LBB2_59
    jmp	.LBB2_28
.LBB2_64:                               #   in Loop: Header=BB2_7 Depth=1
    movq	128(%rsp), %r15                 # 8-byte Reload
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	120(%rsp), %rbp                 # 8-byte Reload
.LBB2_65:                               # %next.354
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
.LBB2_66:                               # %next.354
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 96(%rsp)                    # 8-byte Folded Reload
    setne	%al
    movzbl	87(%rsp), %edx                  # 1-byte Folded Reload
    xorb	$1, %dl
    orb	%al, %dl
    jne	.LBB2_68
# %bb.67:                               # %next.359
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_rv_reservation
    movq	88(%rsp), %rcx                  # 8-byte Reload
    testq	%rax, %rax
    jne	.LBB2_74
.LBB2_68:                               # %bb.pointers
                                        #   in Loop: Header=BB2_7 Depth=1
    testb	%sil, %sil
    je	.LBB2_70
.LBB2_69:                               # %bb.arm_symbol
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_arm_address
    jmp	.LBB2_73
.LBB2_70:                               # %next.392
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, %edi
    jne	.LBB2_79
# %bb.71:                               # %next.392
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 96(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_79
# %bb.72:                               # %next.397
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_rv_address
.LBB2_73:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
.LBB2_74:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    je	.LBB2_79
# %bb.75:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	.LBB2_252
# %bb.76:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
.LBB2_77:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r15, %rdx
    callq	fputs
.LBB2_78:                               # %next.425
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$0, %r13d
    jmp	.LBB2_51
.LBB2_79:                               # %bb.labels
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rcx, %rsi
    leaq	lift_globl(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_81
# %bb.80:                               # %next.440
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rsi, %rcx
    leaq	lift_global(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_89
.LBB2_81:                               # %bb.global_label
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 112(%rsp)                   # 8-byte Folded Reload
    jne	.LBB2_252
# %bb.82:                               # %next.668
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rcx                  # 8-byte Reload
    testq	%rcx, %rcx
    je	.LBB2_86
# %bb.83:                               # %next.670
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 86(%rsp)                    # 1-byte Folded Reload
    jne	.LBB2_221
# %bb.84:                               # %next.670
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 96(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_221
# %bb.85:                               # %next.676
                                        #   in Loop: Header=BB2_7 Depth=1
    callq	free
    movq	$0, 96(%rsp)                    # 8-byte Folded Spill
.LBB2_86:                               # %bb.copy_name
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	32(%rax), %r14
    movq	%r14, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB2_215
# %bb.87:                               # %next.685
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r14, %rcx
    callq	strdup
    movl	$0, %r13d
    movl	$0, %r14d
    movq	%rax, 64(%rsp)                  # 8-byte Spill
.LBB2_88:                               # %next.513
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    jne	.LBB2_7
    jmp	.LBB2_253
.LBB2_89:                               # %next.448
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	112(%rsp), %r9                  # 8-byte Reload
    cmpq	$2, %r9
    jne	.LBB2_100
# %bb.90:                               # %next.452
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$58, (%rax)
    jne	.LBB2_100
# %bb.91:                               # %bb.label
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %rdx                  # 8-byte Reload
    testq	%rdx, %rdx
    je	.LBB2_129
# %bb.92:                               # %next.692
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
    callq	lift_gcc_marker
    movl	$0, %r13d
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.93:                               # %next.699
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$10, %r8d
    movq	88(%rsp), %rcx                  # 8-byte Reload
    leaq	lift_end(%rip), %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB2_155
# %bb.94:                               # %bb.block
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	136(%rsp), %rsi                 # 8-byte Reload
    cmpb	$0, 48(%rsi)
    jne	.LBB2_252
# %bb.95:                               # %next.716
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rsi)
    movq	$0, 40(%rsi)
    movq	88(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_native_label
    movq	%rax, %r14
    testq	%rax, %rax
    movq	104(%rsp), %rax                 # 8-byte Reload
    je	.LBB2_252
# %bb.96:                               # %next.725
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$11, %al
    ja	.LBB2_99
# %bb.97:                               # %next.725
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2060, %ecx                     # imm = 0x80C
    btl	%eax, %ecx
    jae	.LBB2_99
# %bb.98:                               # %next.730
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rsi, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_reservation_label
    testq	%rax, %rax
    je	.LBB2_252
.LBB2_99:                               # %bb.emit_block
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    leaq	lift_block(%rip), %rdx
    movq	%rbp, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	fputs
    movl	$1, %ecx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    jmp	.LBB2_78
.LBB2_100:                              # %bb.metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rax                  # 8-byte Reload
    cmpb	$46, (%rax)
    jne	.LBB2_111
# %bb.101:                              # %next.466
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$14, 256(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_103
# %bb.102:                              # %next.468
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%r9, %rdx
    movq	208(%rsp), %r8                  # 8-byte Reload
    callq	asmx_mips_o32_reorder
    movq	%rax, 208(%rsp)                 # 8-byte Spill
.LBB2_103:                              # %bb.known_metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$16, %edi
    jne	.LBB2_105
# %bb.104:                              # %next.477
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_sparc_metadata
    movl	$0, %r13d
    testq	%rax, %rax
    jne	.LBB2_7
.LBB2_105:                              # %bb.general_metadata
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_native_metadata
    movl	$0, %r13d
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.106:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
    leaq	lift_section(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_252
# %bb.107:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, 96(%rsp)                    # 8-byte Folded Reload
    movq	112(%rsp), %rax                 # 8-byte Reload
    jne	.LBB2_252
# %bb.108:                              # %next.487
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %rax
    jb	.LBB2_252
# %bb.109:                              # %next.503
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	32(%rax), %r14
    movq	%r14, %rcx
    leaq	lift_gnu_stack(%rip), %rdx
    callq	asmx_streq
    movl	$2, %ecx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movl	$0, %r13d
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.110:                              # %next.513
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r14, %rcx
    leaq	lift_quoted_stack(%rip), %rdx
    callq	asmx_streq
    movl	$0, %r13d
    movq	64(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_88
.LBB2_111:                              # %bb.opcode
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, 96(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_252
# %bb.112:                              # %next.849
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$3, %dil
    jbe	.LBB2_121
.LBB2_113:                              # %bb.registers
                                        #   in Loop: Header=BB2_7 Depth=1
    leal	-1(%rdi), %eax
    cmpl	$15, %eax
    ja	.LBB2_156
# %bb.114:                              # %bb.registers
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	.LJTI2_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB2_115:                              # %bb.maybe_rv_float
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_rv_atomic
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.116:                              # %next.1075
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, %rcx
    cmpl	$3, %ecx
    jne	.LBB2_118
# %bb.117:                              # %next.1079
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_rv_float
    testq	%rax, %rax
    jne	.LBB2_174
.LBB2_118:                              # %bb.integer_risc
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %rsi                 # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_data_address
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.119:                              # %next.1103
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_risc_integer
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.120:                              # %next.1116
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_risc_full
    jmp	.LBB2_174
.LBB2_121:                              # %next.853
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%r15, %rcx
    movq	72(%rsp), %rdx                  # 8-byte Reload
    movq	%r9, %r8
    movq	%rdi, %r9
    callq	asmx_lift_tail
    testq	%rax, %rax
    js	.LBB2_252
# %bb.122:                              # %next.870
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %eax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movl	$0, %r13d
    jne	.LBB2_7
# %bb.123:                              # %next.872
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rdi                 # 8-byte Reload
    cmpl	$1, %edi
    movq	136(%rsp), %r13                 # 8-byte Reload
    movq	112(%rsp), %r8                  # 8-byte Reload
    jne	.LBB2_127
# %bb.124:                              # %next.876
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rax                  # 8-byte Reload
    cmpb	$106, (%rax)
    jne	.LBB2_127
# %bb.125:                              # %next.882
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 48(%r13)
    jne	.LBB2_252
# %bb.126:                              # %next.886
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%r13)
.LBB2_127:                              # %bb.stack
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%r15, %rcx
    movq	72(%rsp), %rdx                  # 8-byte Reload
    movq	%rdi, %r9
    callq	asmx_lift_stack
    testq	%rax, %rax
    je	.LBB2_149
# %bb.128:                              # %bb.stack
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %ecx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movl	$0, %r13d
    movq	64(%rsp), %r14                  # 8-byte Reload
    cmpq	$-1, %rax
    jne	.LBB2_7
    jmp	.LBB2_253
.LBB2_129:                              # %bb.function_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %r14                  # 8-byte Reload
    testq	%r14, %r14
    jne	.LBB2_134
# %bb.130:                              # %next.756
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 86(%rsp)                    # 1-byte Folded Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_132
# %bb.131:                              # %next.758
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdx
    callq	asmx_get_native_signature
    movq	88(%rsp), %rcx                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB2_215
.LBB2_132:                              # %bb.implicit_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rcx, %rsi
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB2_215
# %bb.133:                              # %next.770
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rsi, %rcx
    callq	strdup
    movq	%rax, %r14
    testq	%rax, %rax
    je	.LBB2_215
.LBB2_134:                              # %bb.match_entry
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_253
# %bb.135:                              # %next.782
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r14, 64(%rsp)                  # 8-byte Spill
    movq	%r14, %rcx
    movq	%r13, %rdx
    callq	asmx_get_native_signature
    testq	%rax, %rax
    movq	%rax, 176(%rsp)                 # 8-byte Spill
    je	.LBB2_142
# %bb.136:                              # %next.789
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rsi
    cmpq	$0, 8(%rax)
    jne	.LBB2_252
# %bb.137:                              # %next.793
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_native_word_contract
    testq	%rax, %rax
    je	.LBB2_252
# %bb.138:                              # %next.800
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	$1, 8(%rsi)
    movq	8(%r13), %rax
    decq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    pand	%xmm10, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm10, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm11, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm11, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm9, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%r13)
    movq	(%rsi), %rax
    movq	%rax, 224(%rsp)                 # 8-byte Spill
    movq	16(%rsi), %rax
    jmp	.LBB2_144
.LBB2_139:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	200(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	192(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$0, 40(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_mips_o32
    movq	%rax, %rdi
    cmpq	$3, %rax
    je	.LBB2_166
# %bb.140:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$1, %eax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movl	$2, %r13d
    cmpq	$4, %rdi
    je	.LBB2_7
    jmp	.LBB2_175
.LBB2_141:                              # %bb.arm
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_arm32
    jmp	.LBB2_174
.LBB2_142:                              # %bb.positional_arity
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 86(%rsp)                    # 1-byte Folded Reload
    je	.LBB2_252
# %bb.143:                              #   in Loop: Header=BB2_7 Depth=1
    xorl	%eax, %eax
.LBB2_144:                              # %bb.function_header
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    pand	%xmm10, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm10, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm11, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm11, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm9, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 152(%r13)
    movq	%r13, %rcx
    callq	asmx_reset_native_stack
    cmpl	$14, 256(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_146
# %bb.145:                              # %next.822
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	176(%rsp), %rbx                 # 8-byte Reload
    movq	%rbx, %rcx
    callq	asmx_mips_o32_pointer_mask
    movq	%rax, 192(%rsp)                 # 8-byte Spill
    movq	64(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB2_148
.LBB2_146:                              # %bb.rv32_header
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$11, %edi
    movq	64(%rsp), %r14                  # 8-byte Reload
    movq	176(%rsp), %rbx                 # 8-byte Reload
    jne	.LBB2_148
# %bb.147:                              # %next.827
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rcx
    callq	asmx_rv32_pointer_mask
    movq	%rax, 192(%rsp)                 # 8-byte Spill
.LBB2_148:                              # %bb.write_header
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movq	%r15, %rcx
    movq	%r14, %rdx
    movq	%rdi, %r8
    movq	224(%rsp), %r9                  # 8-byte Reload
    callq	asmx_native_header
    movl	$1, %ecx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movl	$0, %r13d
    testl	%eax, %eax
    je	.LBB2_7
    jmp	.LBB2_253
.LBB2_149:                              # %next.907
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$1, %edi
    movq	112(%rsp), %r9                  # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_160
.LBB2_150:                              # %bb.x86_registers
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r13, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %r8
    movq	%r9, %rbx
    callq	asmx_lower_x86_division
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.151:                              # %next.959
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_lower_x86_atomic
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.152:                              # %next.972
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	216(%rsp), %rcx                 # 8-byte Reload
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_lower_x86_packed
    testq	%rax, %rax
    jne	.LBB2_165
# %bb.153:                              # %next.983
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_lower_x86_float
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.154:                              # %next.996
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    callq	asmx_lower_x86_full
    jmp	.LBB2_174
.LBB2_155:                              # %next.708
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$0, %r13d
    movq	64(%rsp), %r14                  # 8-byte Reload
    cmpq	$2, 96(%rsp)                    # 8-byte Folded Reload
    movl	$2, %eax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    je	.LBB2_7
    jmp	.LBB2_253
.LBB2_156:                              # %bb.other
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rdi, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_other
    jmp	.LBB2_174
.LBB2_157:                              # %bb.i386
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	168(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	224(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_i386
    jmp	.LBB2_174
.LBB2_158:                              # %bb.sparc_registers
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	%r13, 32(%rsp)
    movq	$0, 40(%rsp)
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_lower_sparc
    movq	%rax, %rdi
    cmpq	$3, %rax
    jb	.LBB2_175
# %bb.159:                              # %next.1204
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	1(%rdi), %r13
    movl	$1, %eax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movq	%r12, %rcx
    cmpq	$4, %rdi
    movl	$1, %edi
    jbe	.LBB2_7
    jmp	.LBB2_50
.LBB2_160:                              # %next.909
                                        #   in Loop: Header=BB2_7 Depth=1
    movzbl	(%rcx), %eax
    cmpl	$2, %edi
    jne	.LBB2_167
# %bb.161:                              # %bb.arm_control
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$98, %al
    je	.LBB2_169
# %bb.162:                              # %switch.early.test
                                        #   in Loop: Header=BB2_7 Depth=1
    movzwl	(%rcx), %eax
    cmpl	$25187, %eax                    # imm = 0x6263
    je	.LBB2_169
# %bb.163:                              # %switch.early.test
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$25204, %eax                    # imm = 0x6274
    je	.LBB2_169
.LBB2_164:                              # %next.1018
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	216(%rsp), %rcx                 # 8-byte Reload
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%r9, %rsi
    callq	asmx_lower_arm_packed
    testq	%rax, %rax
    je	.LBB2_171
.LBB2_165:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movq	216(%rsp), %rcx                 # 8-byte Reload
    jmp	.LBB2_77
.LBB2_166:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rdi, %r13
    movl	$1, %edi
    jmp	.LBB2_50
.LBB2_167:                              # %bb.control_check
                                        #   in Loop: Header=BB2_7 Depth=1
    movzbl	%al, %eax
    addl	$-98, %eax
    cmpl	$8, %eax
    ja	.LBB2_113
# %bb.168:                              # %bb.control_check
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$259, %ecx                      # imm = 0x103
    btl	%eax, %ecx
    jae	.LBB2_113
.LBB2_169:                              # %next.939
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 48(%r13)
    jne	.LBB2_252
# %bb.170:                              # %next.943
                                        #   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%r13)
    jmp	.LBB2_113
.LBB2_171:                              # %next.1029
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_arm_atomic
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.172:                              # %next.1040
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_arm_flags
    testq	%rax, %rax
    jne	.LBB2_174
# %bb.173:                              # %next.1051
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_lower_arm_float
    testq	%rax, %rax
    je	.LBB2_118
.LBB2_174:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rdi
.LBB2_175:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %rdi
    je	.LBB2_177
# %bb.176:                              # %bb.status
                                        #   in Loop: Header=BB2_7 Depth=1
    testq	%rdi, %rdi
    jne	.LBB2_47
    jmp	.LBB2_252
.LBB2_177:                              # %next.1217
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	136(%rsp), %rax                 # 8-byte Reload
    cmpq	$0, 24(%rax)
    movq	176(%rsp), %rcx                 # 8-byte Reload
    jne	.LBB2_252
# %bb.178:                              # %next.1221
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 50(%rax)
    je	.LBB2_252
# %bb.179:                              # %next.1225
                                        #   in Loop: Header=BB2_7 Depth=1
    movl	$2, %edi
    testq	%rcx, %rcx
    je	.LBB2_194
# %bb.180:                              # %next.1229
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	16(%rcx), %rbp
    cmpq	$6, %rbp
    jne	.LBB2_182
# %bb.181:                              #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_void_return(%rip), %rcx
    movq	160(%rsp), %r13                 # 8-byte Reload
    jmp	.LBB2_50
.LBB2_182:                              # %next.1235
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$11, 104(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_185
# %bb.183:                              # %next.1235
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rbp
    jne	.LBB2_185
# %bb.184:                              #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_rv32_return(%rip), %rcx
    movq	160(%rsp), %r13                 # 8-byte Reload
    jmp	.LBB2_50
.LBB2_185:                              # %next.1242
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$7, %rbp
    setb	%al
    movl	%ebp, %ecx
    andl	$6, %ecx
    cmpl	$4, %ecx
    setne	%cl
    testb	%cl, %al
    jne	.LBB2_194
# %bb.186:                              # %bb.typed_result
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	104(%rsp), %rsi                 # 8-byte Reload
    movq	%rsi, %rcx
    xorl	%edx, %edx
    movq	%rbp, %r8
    callq	asmx_native_fp_register
    movq	%rax, %rbx
    cmpq	$1, %rsi
    jne	.LBB2_189
# %bb.187:                              # %bb.x86_result
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    cmpq	$4, %rbp
    je	.LBB2_193
# %bb.188:                              # %next.1299
                                        #   in Loop: Header=BB2_7 Depth=1
    xorl	%r14d, %r14d
    cmpq	$7, %rbp
    setae	%r14b
    addl	%r14d, %r14d
    xorl	%ecx, %ecx
    callq	asmx_x86_packed_name
    movq	%r12, %rcx
    movq	120(%rsp), %rdx                 # 8-byte Reload
    movq	%rax, %r8
    movq	%r14, %r9
    callq	asmx_x86_sync_low
    jmp	.LBB2_192
.LBB2_189:                              # %next.1262
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, 104(%rsp)                   # 4-byte Folded Reload
    jne	.LBB2_195
# %bb.190:                              # %next.1262
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, %rbp
    jbe	.LBB2_195
# %bb.191:                              # %bb.arm_result
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	120(%rsp), %rdx                 # 8-byte Reload
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_arm_vector_low
.LBB2_192:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rcx
.LBB2_193:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_7 Depth=1
    leaq	lift_typed_return(%rip), %rdx
    movq	120(%rsp), %r8                  # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_render
.LBB2_194:                              #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	160(%rsp), %r13                 # 8-byte Reload
    jmp	.LBB2_50
.LBB2_195:                              # %next.1267
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, 104(%rsp)                   # 4-byte Folded Reload
    jne	.LBB2_198
# %bb.196:                              # %next.1267
                                        #   in Loop: Header=BB2_7 Depth=1
    cmpq	$4, %rbp
    jne	.LBB2_198
# %bb.197:                              # %bb.boxed_return
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	%r12, %rcx
    movq	120(%rsp), %rdx                 # 8-byte Reload
    movq	%rbx, %r8
    callq	asmx_rv_return_float
    jmp	.LBB2_199
.LBB2_198:                              # %next.1276
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %r12                 # 8-byte Reload
    movq	%r12, %rcx
    leaq	lift_typed_return(%rip), %rdx
    movq	120(%rsp), %r8                  # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_render
.LBB2_199:                              # %bb.emit
                                        #   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rcx
    movq	160(%rsp), %r13                 # 8-byte Reload
    movq	128(%rsp), %r15                 # 8-byte Reload
    jmp	.LBB2_50
.LBB2_201:                              # %bb.done
    movq	136(%rsp), %rcx                 # 8-byte Reload
    movq	184(%rcx), %rax
    orq	176(%rcx), %rax
    jne	.LBB2_252
# %bb.204:                              # %next.1349
    cmpq	$0, 160(%rcx)
    jne	.LBB2_252
# %bb.210:                              # %next.1353
    cmpq	$0, 168(%rcx)
    jne	.LBB2_252
# %bb.218:                              # %next.1357
    cmpq	$0, 88(%rcx)
    je	.LBB2_222
.LBB2_252:
    movq	64(%rsp), %r14                  # 8-byte Reload
.LBB2_253:                              # %bb.release
    movq	136(%rsp), %rsi                 # 8-byte Reload
    movq	%rsi, %rcx
    callq	asmx_clear_x86_tls
    movq	%rsi, %rcx
    callq	asmx_clear_reservation
    movq	%rsi, %rcx
    callq	asmx_clear_addresses
    movq	%r14, %rcx
    callq	free
    movq	%r15, %rcx
    callq	fclose
.LBB2_254:                              # %common.ret
    xorl	%r15d, %r15d
.LBB2_255:                              # %common.ret
    movq	%r15, %rax
    movaps	368(%rsp), %xmm6                # 16-byte Reload
    movaps	384(%rsp), %xmm7                # 16-byte Reload
    movaps	400(%rsp), %xmm8                # 16-byte Reload
    movaps	416(%rsp), %xmm9                # 16-byte Reload
    movaps	432(%rsp), %xmm10               # 16-byte Reload
    movaps	448(%rsp), %xmm11               # 16-byte Reload
    .seh_startepilogue
    addq	$472, %rsp                      # imm = 0x1D8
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
.LBB2_208:                              # %bb.unsaved_register
    shll	$8, %r14d
    orl	%ebx, %r14d
    movzbl	%dil, %eax
    shll	$8, %r15d
    orl	%eax, %r15d
    movl	244(%rsp), %eax                 # 4-byte Reload
    shll	$16, %eax
    orl	%r15d, %eax
    shll	$24, %r12d
    orl	%eax, %r12d
    movd	%r12d, %xmm0
    pinsrw	$2, %r14d, %xmm0
    shll	$8, %esi
    orl	%ebp, %esi
    pinsrw	$3, %esi, %xmm0
    movq	144(%rsp), %rsi                 # 8-byte Reload
    movq	%xmm0, 8192(%rsi)
    leaq	lift_unsaved(%rip), %rdx
    movq	%rsi, %rcx
    movq	120(%rsp), %r8                  # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 304(%rsp)
    movzwl	%si, %eax
    movzbl	304(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	312(%rsp), %eax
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
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	248(%rsp), %rax                 # 8-byte Reload
    movq	%xmm2, 152(%rax)
.LBB2_209:                              # %bb.release
    movq	64(%rsp), %r14                  # 8-byte Reload
    movq	128(%rsp), %r15                 # 8-byte Reload
    jmp	.LBB2_253
.LBB2_215:
    xorl	%r14d, %r14d
    jmp	.LBB2_253
.LBB2_221:
    movq	%rcx, %r14
    jmp	.LBB2_253
.LBB2_222:                              # %next.1361
    movq	72(%rcx), %rax
    orq	64(%rcx), %rax
    jne	.LBB2_252
# %bb.223:                              # %next.1361
    testq	%r13, %r13
    jne	.LBB2_252
# %bb.224:                              # %next.1361
    cmpq	$2, 96(%rsp)                    # 8-byte Folded Reload
    movq	64(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_253
# %bb.225:                              # %next.1376
    movq	136(%rsp), %rax                 # 8-byte Reload
    cmpq	$0, 8(%rax)
    jne	.LBB2_253
# %bb.226:                              # %bb.seen_externals.preheader
    movq	16(%rax), %rax
    testq	%rax, %rax
    movq	280(%rsp), %rcx                 # 8-byte Reload
    movq	104(%rsp), %r8                  # 8-byte Reload
    je	.LBB2_229
.LBB2_227:                              # %next.1384
                                        # =>This Inner Loop Header: Depth=1
    cmpq	$3, 8(%rax)
    je	.LBB2_253
# %bb.228:                              # %next.1390
                                        #   in Loop: Header=BB2_227 Depth=1
    movq	32(%rax), %rax
    testq	%rax, %rax
    jne	.LBB2_227
.LBB2_229:                              # %bb.verify
    movq	16(%rcx), %rdx
    movq	96(%rcx), %r9
    addq	$8256, %r12                     # imm = 0x2040
    movq	248(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	576(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	%r12, 32(%rsp)
    movq	272(%rsp), %rcx                 # 8-byte Reload
    callq	asmx_verify_native
    testl	%eax, %eax
    jne	.LBB2_253
# %bb.230:                              # %next.1415
    movq	%r15, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    jne	.LBB2_253
# %bb.231:                              # %next.1422
    movq	%r14, %rcx
    callq	free
    jmp	.LBB2_255
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_150-.LJTI2_0
    .long	.LBB2_164-.LJTI2_0
    .long	.LBB2_115-.LJTI2_0
    .long	.LBB2_141-.LJTI2_0
    .long	.LBB2_141-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_157-.LJTI2_0
    .long	.LBB2_115-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_156-.LJTI2_0
    .long	.LBB2_139-.LJTI2_0
    .long	.LBB2_139-.LJTI2_0
    .long	.LBB2_158-.LJTI2_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	lift_globl                      # @lift_globl
lift_globl:
    .asciz	".globl"

    .globl	lift_global                     # @lift_global
lift_global:
    .asciz	".global"

    .globl	lift_end                        # @lift_end
lift_end:
    .asciz	".Lfunc_end"

    .globl	lift_section                    # @lift_section
lift_section:
    .asciz	".section"

    .globl	lift_gnu_stack                  # @lift_gnu_stack
lift_gnu_stack:
    .asciz	".note.GNU-stack"

    .globl	lift_quoted_stack               # @lift_quoted_stack
lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""

    .globl	lift_nop                        # @lift_nop
lift_nop:
    .asciz	"nop"

    .globl	lift_block                      # @lift_block
lift_block:
    .asciz	"asmx_bb_#s:\n"

    .globl	lift_void_return                # @lift_void_return
lift_void_return:
    .asciz	"    ret\n"

    .globl	lift_typed_return               # @lift_typed_return
lift_typed_return:
    .asciz	"    ret #s\n"

    .globl	lift_rv32_return                # @lift_rv32_return
lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"

    .globl	lift_sparc_return               # @lift_sparc_return
lift_sparc_return:
    .asciz	"    ret o0\n"

    .globl	lift_unsaved                    # @lift_unsaved
lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"

