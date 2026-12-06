    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_elf_word;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_elf_word                   # -- Begin function asmx_elf_word
    .p2align	4
asmx_elf_word:                          # @asmx_elf_word
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    addq	%rdx, %rcx
    leaq	-1(%r8), %r10
    xorl	%edx, %edx
    testq	%r9, %r9
    cmoveq	%r10, %rdx
    movzbl	(%rdx,%rcx), %eax
    cmpq	$2, %r8
    jb	.LBB0_7
# %bb.1:                                # %next.27.preheader
    addq	%rdx, %rcx
    xorl	%edx, %edx
    cmpq	$1, %r9
    setae	%dl
    leaq	-1(,%rdx,2), %rdx
    addq	$-2, %r8
    movl	%r10d, %r9d
    andl	$3, %r9d
    cmpq	$3, %r8
    jb	.LBB0_5
# %bb.2:                                # %next.27.preheader.new
    andq	$-4, %r10
    leaq	(%rdx,%rdx,2), %r8
    leaq	(%rdx,%rdx), %r11
    .p2align	4
.LBB0_3:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx,%rdx), %esi
    movzbl	(%rcx,%rdx,2), %edi
    shlq	$16, %rax
    shll	$8, %esi
    orq	%rax, %rsi
    movzbl	(%r8,%rcx), %eax
    movzbl	(%rcx,%rdx,4), %ebx
    addq	%rdx, %rcx
    addq	%rdx, %rcx
    addq	%r11, %rcx
    orq	%rdi, %rsi
    shlq	$16, %rsi
    shll	$8, %eax
    orq	%rsi, %rax
    orq	%rbx, %rax
    addq	$-4, %r10
    jne	.LBB0_3
# %bb.4:                                # %bb.result.loopexit.unr-lcssa
    testq	%r9, %r9
    je	.LBB0_7
.LBB0_5:                                # %next.27.epil.preheader
    addq	%rdx, %rcx
    .p2align	4
.LBB0_6:                                # %next.27.epil
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %r8d
    shlq	$8, %rax
    orq	%r8, %rax
    addq	%rdx, %rcx
    decq	%r9
    jne	.LBB0_6
.LBB0_7:                                # %bb.result
    popq	%rbx
    popq	%rdi
    popq	%rsi
    retq
                                        # -- End function
    .def	asmx_elf_header;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_elf_header
.LCPI1_0:
    .quad	255                             # 0xff
    .quad	255                             # 0xff
.LCPI1_1:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	asmx_elf_header
    .p2align	4
asmx_elf_header:                        # @asmx_elf_header
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rsi
    pushq	%rdi
    pushq	%rbp
    pushq	%rbx
    subq	$40, %rsp
    movdqa	%xmm6, 16(%rsp)                 # 16-byte Spill
    cmpq	$52, %rdx
    jb	.LBB1_16
# %bb.1:                                # %next.42
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1179403647, %eax               # imm = 0x464C457F
    jne	.LBB1_16
# %bb.2:                                # %next.48
    movzbl	5(%rcx), %r9d
    leal	-3(%r9), %eax
    cmpb	$-2, %al
    jb	.LBB1_16
# %bb.3:                                # %next.58
    cmpb	$1, 6(%rcx)
    jne	.LBB1_16
# %bb.4:                                # %next.66
    xorl	%ebx, %ebx
    cmpb	$2, %r9b
    setne	%bl
    leaq	(%rcx,%rbx), %rax
    movzbl	16(%rcx,%rbx), %r10d
    movq	%rbx, %rsi
    negq	%rsi
    orq	$1, %rsi
    shll	$8, %r10d
    movzbl	16(%rsi,%rax), %r11d
    orl	%r10d, %r11d
    cmpl	$1, %r11d
    jne	.LBB1_16
# %bb.5:                                # %next.77
    movzbl	4(%rcx), %edi
    movzbl	18(%rcx,%rbx), %r10d
    movzbl	18(%rsi,%rax), %r11d
    movzbl	%dil, %edi
    cmpb	$2, %dil
    je	.LBB1_9
# %bb.6:                                # %next.77
    cmpl	$1, %edi
    jne	.LBB1_16
# %bb.7:                                # %next.92
    movzbl	46(%rcx,%rbx), %ebp
    shll	$8, %ebp
    movzbl	46(%rsi,%rax), %eax
    orl	%ebp, %eax
    cmpl	$40, %eax
    jne	.LBB1_16
# %bb.8:                                # %next.117
    movb	%r11b, 2(%rsp)                  # 1-byte Spill
    movb	%r10b, 3(%rsp)                  # 1-byte Spill
    xorl	%eax, %eax
    cmpb	$2, %r9b
    setne	%al
    leaq	(%rax,%rax,2), %rax
    movzbl	32(%rcx,%rax), %ebp
    shll	$16, %ebp
    leaq	(%rcx,%rax), %r14
    leaq	(%rsi,%r14), %r15
    addq	$32, %r15
    movzbl	32(%rsi,%r14), %r14d
    shll	$8, %r14d
    orl	%ebp, %r14d
    movzbl	(%rsi,%r15), %r13d
    addq	%rsi, %r15
    orl	%r14d, %r13d
    shll	$8, %r13d
    movzbl	(%rsi,%r15), %r12d
    orq	%r13, %r12
    leaq	(%rcx,%rax), %r13
    addq	$36, %r13
    movl	$40, %r10d
    movl	$50, %eax
    movl	$48, %r14d
    jmp	.LBB1_12
.LBB1_9:                                # %bb.elf64
    cmpq	$64, %rdx
    jb	.LBB1_16
# %bb.10:                               # %next.135
    movzbl	58(%rcx,%rbx), %ebp
    shll	$8, %ebp
    movzbl	58(%rsi,%rax), %eax
    orl	%ebp, %eax
    cmpl	$64, %eax
    jne	.LBB1_16
# %bb.11:                               # %next.160
    movb	%r11b, 2(%rsp)                  # 1-byte Spill
    movb	%r10b, 3(%rsp)                  # 1-byte Spill
    leaq	7(%rcx), %r15
    xorl	%eax, %eax
    cmpb	$2, %r9b
    setne	%al
    cmoveq	%rcx, %r15
    movzbl	40(%r15), %ebp
    shll	$16, %ebp
    leaq	(%r15,%rsi), %r14
    addq	$40, %r14
    movzbl	40(%r15,%rsi), %r15d
    shll	$8, %r15d
    orl	%ebp, %r15d
    movzbl	(%rsi,%r14), %r12d
    addq	%rsi, %r14
    orl	%r15d, %r12d
    shlq	$16, %r12
    movzbl	(%rsi,%r14), %r15d
    addq	%rsi, %r14
    shll	$8, %r15d
    orq	%r12, %r15
    movzbl	(%rsi,%r14), %r12d
    addq	%rsi, %r14
    orq	%r15, %r12
    shlq	$16, %r12
    movzbl	(%rsi,%r14), %r15d
    addq	%rsi, %r14
    shll	$8, %r15d
    orq	%r12, %r15
    movzbl	(%rsi,%r14), %r13d
    addq	%rsi, %r14
    orq	%r15, %r13
    shlq	$8, %r13
    movzbl	(%rsi,%r14), %r12d
    orq	%r13, %r12
    leaq	(%rax,%rax,2), %rax
    leaq	(%rcx,%rax), %r13
    addq	$48, %r13
    movl	$64, %r10d
    movl	$62, %eax
    movl	$60, %r14d
.LBB1_12:                               # %bb.validate
    addq	%rcx, %rax
    movzbl	(%rbx,%rax), %r15d
    addq	%rbx, %rax
    movl	%r15d, %ebp
    shll	$8, %ebp
    movzbl	(%rsi,%rax), %r11d
    xorl	%eax, %eax
    movq	%r11, 8(%rsp)                   # 8-byte Spill
    orq	%r11, %rbp
    je	.LBB1_17
# %bb.13:                               # %bb.validate
    movl	%r15d, 4(%rsp)                  # 4-byte Spill
    addq	%r14, %rcx
    leaq	(%rcx,%rbx), %r15
    movzbl	(%rbx,%rcx), %ecx
    movl	%ecx, %r14d
    shll	$8, %r14d
    movzbl	(%rsi,%r15), %ebx
    orq	%rbx, %r14
    cmpq	%r14, %rbp
    jae	.LBB1_17
# %bb.14:                               # %bb.validate
    subq	%r12, %rdx
    jb	.LBB1_17
# %bb.15:                               # %next.186
    imulq	%r10, %r14
    cmpq	%rdx, %r14
    jbe	.LBB1_18
.LBB1_16:
    xorl	%eax, %eax
.LBB1_17:                               # %common.ret
    movaps	16(%rsp), %xmm6                 # 16-byte Reload
    addq	$40, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
.LBB1_18:                               # %next.197
    movq	%r10, %r15
    movzbl	(%r13), %r10d
    movzbl	(%r13,%rsi), %r11d
    addq	%rsi, %r13
    movzbl	(%rsi,%r13), %edx
    addq	%rsi, %r13
    movzbl	(%rsi,%r13), %esi
    movd	%edi, %xmm0
    movzbl	%r9b, %eax
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    pand	.LCPI1_0(%rip), %xmm0
    movdqu	%xmm0, (%r8)
    movl	$1, %eax
    movq	%rax, %xmm2
    movzbl	2(%rsp), %r9d                   # 1-byte Folded Reload
    movd	%r9d, %xmm1
    pxor	%xmm0, %xmm0
    punpcklwd	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0],xmm1[1],xmm0[1],xmm1[2],xmm0[2],xmm1[3],xmm0[3]
    xorps	%xmm3, %xmm3
    movss	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1,2,3]
    movzbl	3(%rsp), %r9d                   # 1-byte Folded Reload
    movd	%r9d, %xmm4
    psllw	$8, %xmm4
    movdqa	.LCPI1_1(%rip), %xmm1           # xmm1 = [255,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm4, %xmm5
    andps	%xmm1, %xmm3
    orps	%xmm5, %xmm3
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, 16(%r8)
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
    movapd	.LCPI1_0(%rip), %xmm3           # xmm3 = [255,255]
    andpd	%xmm3, %xmm4
    andpd	%xmm3, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    movzbl	%sil, %r9d
    movzbl	%dl, %edx
    shll	$8, %edx
    orl	%r9d, %edx
    movzbl	%r11b, %r9d
    shll	$16, %r9d
    orl	%edx, %r9d
    movzbl	%r10b, %edx
    shll	$24, %edx
    orl	%r9d, %edx
    movd	%edx, %xmm3
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, 32(%r8)
    movd	%r15d, %xmm2
    movzbl	%bl, %edx
    movd	%edx, %xmm3
    punpcklwd	%xmm0, %xmm3            # xmm3 = xmm3[0],xmm0[0],xmm3[1],xmm0[1],xmm3[2],xmm0[2],xmm3[3],xmm0[3]
    xorpd	%xmm4, %xmm4
    movss	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1,2,3]
    movzbl	%cl, %ecx
    movd	%ecx, %xmm3
    psllw	$8, %xmm3
    movdqa	%xmm1, %xmm5
    pandn	%xmm3, %xmm5
    andps	%xmm1, %xmm4
    orps	%xmm5, %xmm4
    punpcklqdq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0]
    movdqu	%xmm2, 48(%r8)
    movzbl	8(%rsp), %ecx                   # 1-byte Folded Reload
    movd	%ecx, %xmm2
    punpcklwd	%xmm0, %xmm2            # xmm2 = xmm2[0],xmm0[0],xmm2[1],xmm0[1],xmm2[2],xmm0[2],xmm2[3],xmm0[3]
    movss	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1,2,3]
    movzbl	4(%rsp), %ecx                   # 1-byte Folded Reload
    movd	%ecx, %xmm2
    psllw	$8, %xmm2
    andps	%xmm1, %xmm0
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, 64(%r8)
    jmp	.LBB1_17
                                        # -- End function
    .def	asmx_elf_section;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_elf_section
.LCPI2_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
.LCPI2_1:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI2_2:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI2_3:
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
.LCPI2_4:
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
    .globl	asmx_elf_section
    .p2align	4
asmx_elf_section:                       # @asmx_elf_section
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rsi
    pushq	%rdi
    pushq	%rbp
    pushq	%rbx
    subq	$328, %rsp                      # imm = 0x148
    movdqa	%xmm15, 304(%rsp)               # 16-byte Spill
    movdqa	%xmm14, 288(%rsp)               # 16-byte Spill
    movapd	%xmm13, 272(%rsp)               # 16-byte Spill
    movdqa	%xmm12, 256(%rsp)               # 16-byte Spill
    movdqa	%xmm11, 240(%rsp)               # 16-byte Spill
    movdqa	%xmm10, 224(%rsp)               # 16-byte Spill
    movapd	%xmm9, 208(%rsp)                # 16-byte Spill
    movdqa	%xmm8, 192(%rsp)                # 16-byte Spill
    movdqa	%xmm7, 176(%rsp)                # 16-byte Spill
    movdqa	%xmm6, 160(%rsp)                # 16-byte Spill
    cmpq	56(%r8), %r9
    jae	.LBB2_38
# %bb.1:                                # %next.238
    movq	%rdx, 144(%rsp)                 # 8-byte Spill
    movq	32(%r8), %rax
    imulq	48(%r8), %r9
    movq	%rcx, 128(%rsp)                 # 8-byte Spill
    movq	%rax, 120(%rsp)                 # 8-byte Spill
    leaq	(%rcx,%rax), %r14
    movq	%r9, 136(%rsp)                  # 8-byte Spill
    addq	%r9, %r14
    movq	(%r8), %rax
    xorl	%ebx, %ebx
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    cmpq	$2, %rax
    sete	%bl
    shll	$2, %ebx
    leaq	3(%rbx), %rax
    xorl	%edx, %edx
    xorl	%r10d, %r10d
    cmpq	$2, 8(%r8)
    setne	%r10b
    leaq	(%r10,%r10,2), %rcx
    cmovneq	%rax, %rdx
    leaq	(%rcx,%r14), %rax
    negq	%r10
    orq	$1, %r10
    leaq	(%rax,%r10), %rsi
    leaq	(%rsi,%r10), %rdi
    movzbl	4(%rcx,%r14), %r8d
    movq	%r8, 72(%rsp)                   # 8-byte Spill
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    leaq	4(%r10,%rax), %r9
    leaq	(%r9,%r10), %r11
    leaq	4(%rbx), %rbp
    leaq	(%rdx,%r14), %r8
    addq	$8, %r8
    orq	$2, %rbx
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movq	%r14, 24(%rsp)                  # 8-byte Spill
    movzbl	8(%rdx,%r14), %edx
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    cmpq	$2, %rbx
    je	.LBB2_4
# %bb.2:                                # %next.238.new
    leaq	(%r10,%r10,2), %rbx
    leaq	-4(%rbp), %r14
    leaq	(%r10,%r10), %r15
    .p2align	4
.LBB2_3:                                # %next.27.i99
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r8,%r10), %eax
    movzbl	(%r8,%r10,2), %r12d
    shlq	$16, %rdx
    shll	$8, %eax
    orq	%rdx, %rax
    movzbl	(%rbx,%r8), %edx
    movzbl	(%r8,%r10,4), %r13d
    addq	%r10, %r8
    addq	%r10, %r8
    addq	%r15, %r8
    orq	%r12, %rax
    shlq	$16, %rax
    shll	$8, %edx
    orq	%rax, %rdx
    orq	%r13, %rdx
    addq	$-4, %r14
    jne	.LBB2_3
.LBB2_4:                                # %next.27.i99.epil.preheader
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movzbl	(%rcx,%rbx), %eax
    movb	%al, 56(%rsp)                   # 1-byte Spill
    leaq	(%rcx,%rbx), %rax
    movzbl	(%r10,%rax), %r14d
    movb	%r14b, 48(%rsp)                 # 1-byte Spill
    movzbl	4(%r10,%rax), %eax
    movb	%al, 96(%rsp)                   # 1-byte Spill
    movzbl	(%r10,%rsi), %eax
    movb	%al, 44(%rsp)                   # 1-byte Spill
    movzbl	(%r10,%rdi), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    leaq	4(%rcx,%rbx), %rax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    movzbl	(%r10,%r9), %eax
    movb	%al, 14(%rsp)                   # 1-byte Spill
    movzbl	(%r10,%r11), %eax
    movb	%al, 13(%rsp)                   # 1-byte Spill
    addq	%r10, %r8
    movl	$3, %r9d
    .p2align	4
.LBB2_5:                                # %next.27.i99.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdx, %rcx
    movzbl	(%r8), %eax
    movq	%rdx, %r13
    shlq	$8, %r13
    leaq	(%rax,%r13), %rdx
    addq	%r10, %r8
    decq	%r9
    jne	.LBB2_5
# %bb.6:                                # %asmx_elf_word.exit112.epilog-lcssa
    movzbl	%al, %edx
    movq	24(%rsp), %rax                  # 8-byte Reload
    leaq	(%rax,%rbp), %rsi
    addq	$8, %rsi
    movq	64(%rsp), %rbx                  # 8-byte Reload
    movzbl	(%rbx,%rsi), %r8d
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    jne	.LBB2_8
# %bb.7:
    addq	%rbx, %rsi
    jmp	.LBB2_11
.LBB2_8:                                # %asmx_elf_word.exit112.new
    movq	120(%rsp), %rax                 # 8-byte Reload
    addq	%rbx, %rax
    addq	128(%rsp), %rax                 # 8-byte Folded Reload
    addq	136(%rsp), %rax                 # 8-byte Folded Reload
    movq	$-8, %r9
    subq	%rax, %r9
    leaq	(,%r10,4), %r11
    leaq	(%rax,%r10,4), %rsi
    addq	$8, %rsi
    leaq	(%r10,%r10,2), %rdi
    addq	%rax, %rdi
    addq	$8, %rdi
    leaq	(%rax,%r10,2), %rbx
    addq	$8, %rbx
    leaq	(%r10,%rax), %r14
    addq	$8, %r14
    movl	$4, %r15d
    .p2align	4
.LBB2_9:                                # %next.27.i123
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp,%r14), %eax
    movzbl	(%rbp,%rbx), %r12d
    shlq	$16, %r8
    shll	$8, %eax
    orq	%r8, %rax
    orq	%r12, %rax
    movzbl	(%rbp,%rdi), %r8d
    movzbl	(%rbp,%rsi), %r12d
    shlq	$16, %rax
    shll	$8, %r8d
    orq	%rax, %r8
    orq	%r12, %r8
    subq	%r11, %r9
    addq	%r11, %rsi
    addq	%r11, %rdi
    addq	%r11, %rbx
    addq	%r11, %r14
    addq	$4, %r15
    cmpq	%r15, %rbp
    jne	.LBB2_9
# %bb.10:                               # %next.27.i123.epil.preheader.loopexit
    movq	%rbp, %rsi
    subq	%r9, %rsi
    movq	64(%rsp), %rbx                  # 8-byte Reload
.LBB2_11:                               # %next.27.i123.epil.preheader
    movd	%edx, %xmm1
    movq	%rbp, 88(%rsp)                  # 8-byte Spill
    leaq	8(%rbp), %r11
    addq	%r10, %rsi
    movl	$3, %r9d
    .p2align	4
.LBB2_12:                               # %next.27.i123.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r8, %rbp
    movzbl	(%rsi), %eax
    movq	%r8, %rdx
    shlq	$8, %rdx
    leaq	(%rdx,%rax), %r8
    addq	%r10, %rsi
    decq	%r9
    jne	.LBB2_12
# %bb.13:                               # %asmx_elf_word.exit136.epilog-lcssa
    movzbl	%al, %r8d
    movq	88(%rsp), %rax                  # 8-byte Reload
    addq	%rax, %r11
    movq	24(%rsp), %r9                   # 8-byte Reload
    leaq	(%r11,%r9), %rsi
    movzbl	(%rbx,%rsi), %edi
    addq	%rbx, %rsi
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    je	.LBB2_16
# %bb.14:                               # %asmx_elf_word.exit136.new
    leaq	(%r10,%r10,2), %r9
    leaq	-4(%rax), %rbx
    leaq	(%r10,%r10), %r14
    .p2align	4
.LBB2_15:                               # %next.27.i147
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%r10), %eax
    movzbl	(%rsi,%r10,2), %r15d
    shlq	$16, %rdi
    shll	$8, %eax
    orq	%rdi, %rax
    movzbl	(%r9,%rsi), %edi
    movzbl	(%rsi,%r10,4), %r12d
    addq	%r10, %rsi
    addq	%r10, %rsi
    addq	%r14, %rsi
    orq	%r15, %rax
    shlq	$16, %rax
    shll	$8, %edi
    orq	%rax, %rdi
    orq	%r12, %rdi
    addq	$-4, %rbx
    jne	.LBB2_15
.LBB2_16:                               # %next.27.i147.epil.preheader
    movq	%rcx, 152(%rsp)                 # 8-byte Spill
    movd	%r8d, %xmm5
    addq	%r10, %rsi
    movl	$3, %r8d
    .p2align	4
.LBB2_17:                               # %next.27.i147.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %r9
    movzbl	(%rsi), %eax
    movq	%rdi, %r14
    shlq	$8, %r14
    leaq	(%r14,%rax), %rdi
    addq	%r10, %rsi
    decq	%r8
    jne	.LBB2_17
# %bb.18:                               # %asmx_elf_word.exit160.epilog-lcssa
    movzbl	%al, %eax
    movl	%eax, 116(%rsp)                 # 4-byte Spill
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    addq	%rax, %r8
    addq	%r8, %r11
    movq	64(%rsp), %rsi                  # 8-byte Reload
    movzbl	(%rsi,%r11), %r15d
    addq	%rsi, %r11
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    je	.LBB2_21
# %bb.19:                               # %asmx_elf_word.exit160.new
    leaq	-4(%rax), %r12
    .p2align	4
.LBB2_20:                               # %next.27.i171
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r11,%r10), %eax
    movzbl	(%r11,%r10,2), %ebx
    shlq	$16, %r15
    shll	$8, %eax
    orq	%r15, %rax
    leaq	(%r10,%r10,2), %rsi
    movzbl	(%rsi,%r11), %r15d
    movzbl	(%r11,%r10,4), %esi
    addq	%r10, %r11
    addq	%r10, %r11
    addq	%r10, %r11
    addq	%r10, %r11
    orq	%rbx, %rax
    shlq	$16, %rax
    shll	$8, %r15d
    orq	%rax, %r15
    orq	%rsi, %r15
    addq	$-4, %r12
    jne	.LBB2_20
.LBB2_21:                               # %next.27.i171.epil.preheader
    movd	116(%rsp), %xmm6                # 4-byte Folded Reload
                                        # xmm6 = mem[0],zero,zero,zero
    addq	%r10, %r11
    movl	$3, %eax
    .p2align	4
.LBB2_22:                               # %next.27.i171.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rbx
    movzbl	(%r11), %esi
    movq	%r15, %r12
    shlq	$8, %r12
    leaq	(%r12,%rsi), %r15
    addq	%r10, %r11
    decq	%rax
    jne	.LBB2_22
# %bb.23:                               # %asmx_elf_word.exit184.epilog-lcssa
    xorl	%eax, %eax
    cmpq	$2, 16(%rsp)                    # 8-byte Folded Reload
    sete	%al
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	72(%rsp), %rax                  # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax
    shll	$24, %eax
    movzbl	14(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm3
    movl	%ecx, %r11d
    shll	$8, %r11d
    orl	%eax, %r11d
    movzbl	96(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm7
    shll	$16, %eax
    orl	%eax, %r11d
    movq	%r11, 96(%rsp)                  # 8-byte Spill
    movzbl	15(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm0
    movzbl	44(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm4
    movzbl	48(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm12
    movzbl	56(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm11
    movd	72(%rsp), %xmm8                 # 4-byte Folded Reload
                                        # xmm8 = mem[0],zero,zero,zero
    movzbl	152(%rsp), %eax                 # 1-byte Folded Reload
    movl	%r13d, %ecx
    shrl	$8, %ecx
    andl	$16776960, %ecx                 # imm = 0xFFFF00
    orl	%eax, %ecx
    movd	%ecx, %xmm9
    movd	%r13d, %xmm10
    movq	%r13, %xmm13
    movzbl	%bpl, %eax
    movl	%edx, %ecx
    shrl	$8, %ecx
    andl	$16776960, %ecx                 # imm = 0xFFFF00
    orl	%eax, %ecx
    movd	%ecx, %xmm14
    psllw	$8, %xmm4
    movdqa	.LCPI2_1(%rip), %xmm2           # xmm2 = [255,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm15
    pandn	%xmm4, %xmm15
    movd	.LCPI2_0(%rip), %xmm4           # xmm4 = [255,0,255,255,0,0,0,0,0,0,0,0,0,0,0,0]
    pand	%xmm4, %xmm0
    por	%xmm0, %xmm15
    punpcklwd	%xmm12, %xmm15          # xmm15 = xmm15[0],xmm12[0],xmm15[1],xmm12[1],xmm15[2],xmm12[2],xmm15[3],xmm12[3]
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,0,255,255,255,255,255,255,255,255,255,255,255,255]
    pslld	$24, %xmm11
    movdqa	%xmm0, %xmm12
    pandn	%xmm11, %xmm12
    pshufhw	$232, %xmm15, %xmm11            # xmm11 = xmm15[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm11, %xmm11            # xmm11 = xmm11[0,2,2,3]
    pand	%xmm0, %xmm11
    por	%xmm11, %xmm12
    movzbl	13(%rsp), %eax                  # 1-byte Folded Reload
    psllw	$8, %xmm3
    movdqa	%xmm2, %xmm11
    pandn	%xmm3, %xmm11
    movl	%eax, 72(%rsp)                  # 4-byte Spill
    movd	%eax, %xmm3
    pand	%xmm4, %xmm3
    por	%xmm3, %xmm11
    punpcklwd	%xmm7, %xmm11           # xmm11 = xmm11[0],xmm7[0],xmm11[1],xmm7[1],xmm11[2],xmm7[2],xmm11[3],xmm7[3]
    pslld	$24, %xmm8
    movdqa	%xmm0, %xmm3
    pandn	%xmm8, %xmm3
    pshufhw	$232, %xmm11, %xmm7             # xmm7 = xmm11[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm7, %xmm7              # xmm7 = xmm7[0,2,2,3]
    pand	%xmm0, %xmm7
    por	%xmm7, %xmm3
    movq	16(%rsp), %r13                  # 8-byte Reload
    shll	$4, %r13d
    punpcklqdq	%xmm3, %xmm12           # xmm12 = xmm12[0],xmm3[0]
    movq	432(%rsp), %r11
    movdqu	%xmm12, (%r11)
    movdqa	.LCPI2_3(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm3, %xmm7
    pandn	%xmm1, %xmm7
    pslld	$8, %xmm9
    por	%xmm7, %xmm9
    pand	%xmm0, %xmm9
    movdqa	%xmm0, %xmm7
    pandn	%xmm10, %xmm7
    por	%xmm9, %xmm7
    pshufd	$68, %xmm13, %xmm8              # xmm8 = xmm13[0,1,0,1]
    movdqa	%xmm13, %xmm1
    psrlq	$32, %xmm1
    movdqa	%xmm8, %xmm9
    psrlq	$40, %xmm9
    movsd	%xmm1, %xmm9                    # xmm9 = xmm1[0],xmm9[1]
    psrlq	$48, %xmm13
    psrlq	$56, %xmm8
    movsd	%xmm13, %xmm8                   # xmm8 = xmm13[0],xmm8[1]
    movapd	.LCPI2_4(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm8
    andpd	%xmm1, %xmm9
    packuswb	%xmm8, %xmm9
    packuswb	%xmm9, %xmm9
    packuswb	%xmm9, %xmm9
    punpckldq	%xmm9, %xmm7            # xmm7 = xmm7[0],xmm9[0],xmm7[1],xmm9[1]
    movd	%edx, %xmm8
    movdqa	%xmm3, %xmm9
    pandn	%xmm5, %xmm9
    pslld	$8, %xmm14
    por	%xmm9, %xmm14
    pand	%xmm0, %xmm14
    movdqa	%xmm0, %xmm5
    pandn	%xmm8, %xmm5
    por	%xmm14, %xmm5
    movq	%rdx, %xmm8
    pshufd	$68, %xmm8, %xmm9               # xmm9 = xmm8[0,1,0,1]
    movdqa	%xmm8, %xmm10
    psrlq	$32, %xmm10
    movdqa	%xmm9, %xmm11
    psrlq	$40, %xmm11
    movsd	%xmm10, %xmm11                  # xmm11 = xmm10[0],xmm11[1]
    psrlq	$48, %xmm8
    psrlq	$56, %xmm9
    movsd	%xmm8, %xmm9                    # xmm9 = xmm8[0],xmm9[1]
    andpd	%xmm1, %xmm9
    andpd	%xmm1, %xmm11
    packuswb	%xmm9, %xmm11
    packuswb	%xmm11, %xmm11
    packuswb	%xmm11, %xmm11
    punpckldq	%xmm11, %xmm5           # xmm5 = xmm5[0],xmm11[0],xmm5[1],xmm11[1]
    punpcklqdq	%xmm5, %xmm7            # xmm7 = xmm7[0],xmm5[0]
    movdqu	%xmm7, 16(%r11)
    movzbl	%r9b, %eax
    movd	%r14d, %xmm7
    movl	%r14d, %ecx
    shrl	$8, %ecx
    andl	$16776960, %ecx                 # imm = 0xFFFF00
    orl	%eax, %ecx
    movd	%ecx, %xmm8
    movdqa	%xmm3, %xmm5
    pandn	%xmm6, %xmm5
    pslld	$8, %xmm8
    por	%xmm5, %xmm8
    pand	%xmm0, %xmm8
    movdqa	%xmm0, %xmm5
    pandn	%xmm7, %xmm5
    por	%xmm8, %xmm5
    movq	%r14, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$32, %xmm8
    movdqa	%xmm7, %xmm9
    psrlq	$40, %xmm9
    movsd	%xmm8, %xmm9                    # xmm9 = xmm8[0],xmm9[1]
    psrlq	$48, %xmm6
    psrlq	$56, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm1, %xmm7
    andpd	%xmm1, %xmm9
    packuswb	%xmm7, %xmm9
    packuswb	%xmm9, %xmm9
    packuswb	%xmm9, %xmm9
    punpckldq	%xmm9, %xmm5            # xmm5 = xmm5[0],xmm9[0],xmm5[1],xmm9[1]
    movzbl	%sil, %eax
    movzbl	%bl, %ecx
    shll	$8, %ecx
    orl	%eax, %ecx
    movl	%r12d, %eax
    andl	$16711680, %eax                 # imm = 0xFF0000
    orl	%ecx, %eax
    movl	%r12d, %ecx
    andl	$-16777216, %ecx                # imm = 0xFF000000
    orl	%eax, %ecx
    movd	%ecx, %xmm6
    movq	%r12, %xmm7
    pshufd	$68, %xmm7, %xmm8               # xmm8 = xmm7[0,1,0,1]
    movdqa	%xmm7, %xmm9
    psrlq	$32, %xmm9
    movdqa	%xmm8, %xmm10
    psrlq	$40, %xmm10
    movsd	%xmm9, %xmm10                   # xmm10 = xmm9[0],xmm10[1]
    psrlq	$48, %xmm7
    psrlq	$56, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    andpd	%xmm1, %xmm8
    andpd	%xmm1, %xmm10
    packuswb	%xmm8, %xmm10
    packuswb	%xmm10, %xmm10
    packuswb	%xmm10, %xmm10
    punpckldq	%xmm10, %xmm6           # xmm6 = xmm6[0],xmm10[0],xmm6[1],xmm10[1]
    punpcklqdq	%xmm6, %xmm5            # xmm5 = xmm5[0],xmm6[0]
    movdqu	%xmm5, 32(%r11)
    movq	80(%rsp), %rax                  # 8-byte Reload
    leaq	24(%rax,%r13), %rcx
    leaq	(%rcx,%r10), %rdx
    leaq	(%rdx,%r10), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	104(%rsp), %rax                 # 8-byte Reload
    leaq	24(%rax,%r13), %rsi
    leaq	(%rsi,%r10), %r14
    leaq	(%r14,%r10), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	%r13, 16(%rsp)                  # 8-byte Spill
    leaq	(%rax,%r13), %rbp
    addq	$32, %rbp
    movq	64(%rsp), %rax                  # 8-byte Reload
    movzbl	(%rax,%rbp), %ebx
    addq	%rax, %rbp
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    je	.LBB2_26
# %bb.24:                               # %asmx_elf_word.exit184.new
    leaq	(%r10,%r10,2), %r13
    movq	88(%rsp), %rax                  # 8-byte Reload
    leaq	-4(%rax), %r9
    .p2align	4
.LBB2_25:                               # %next.27.i241
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp,%r10), %r11d
    movzbl	(%rbp,%r10,2), %eax
    shlq	$16, %rbx
    shll	$8, %r11d
    orq	%rbx, %r11
    movzbl	(%r13,%rbp), %ebx
    movzbl	(%rbp,%r10,4), %r12d
    addq	%r10, %rbp
    addq	%r10, %rbp
    orq	%rax, %r11
    addq	%r10, %rbp
    addq	%r10, %rbp
    shlq	$16, %r11
    shll	$8, %ebx
    orq	%r11, %rbx
    orq	%r12, %rbx
    addq	$-4, %r9
    jne	.LBB2_25
.LBB2_26:                               # %next.27.i241.epil.preheader
    movq	16(%rsp), %r11                  # 8-byte Reload
    leaq	24(%r11), %r9
    movq	80(%rsp), %rax                  # 8-byte Reload
    movzbl	24(%rax,%r11), %r12d
    movb	%r12b, 104(%rsp)                # 1-byte Spill
    movzbl	28(%rax,%r11), %r12d
    movzbl	(%r10,%rcx), %eax
    movb	%al, 80(%rsp)                   # 1-byte Spill
    movzbl	(%r10,%rdx), %eax
    movb	%al, 13(%rsp)                   # 1-byte Spill
    movq	56(%rsp), %rax                  # 8-byte Reload
    movzbl	(%r10,%rax), %eax
    movb	%al, 56(%rsp)                   # 1-byte Spill
    movzbl	(%r10,%rsi), %r13d
    movzbl	(%r10,%r14), %r14d
    movq	48(%rsp), %rax                  # 8-byte Reload
    movzbl	(%r10,%rax), %eax
    movb	%al, 24(%rsp)                   # 1-byte Spill
    orq	$32, %r11
    addq	%r10, %rbp
    movl	$3, %eax
    .p2align	4
.LBB2_27:                               # %next.27.i241.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rsi
    movzbl	(%rbp), %ecx
    movq	%rbx, %rdx
    shlq	$8, %rdx
    leaq	(%rdx,%rcx), %rbx
    addq	%r10, %rbp
    decq	%rax
    jne	.LBB2_27
# %bb.28:                               # %asmx_elf_word.exit254.epilog-lcssa
    movzbl	%cl, %eax
    addq	%r11, %r8
    movq	64(%rsp), %rcx                  # 8-byte Reload
    movzbl	(%rcx,%r8), %r11d
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    jne	.LBB2_30
# %bb.29:
    addq	%rcx, %r8
    jmp	.LBB2_33
.LBB2_30:                               # %asmx_elf_word.exit254.new
    movl	%eax, 44(%rsp)                  # 4-byte Spill
    movb	%r14b, 48(%rsp)                 # 1-byte Spill
    movb	%r13b, 16(%rsp)                 # 1-byte Spill
    movb	%r12b, 32(%rsp)                 # 1-byte Spill
    addq	%r9, %rcx
    addq	120(%rsp), %rcx                 # 8-byte Folded Reload
    addq	128(%rsp), %rcx                 # 8-byte Folded Reload
    addq	136(%rsp), %rcx                 # 8-byte Folded Reload
    movq	$-8, %r8
    subq	%rcx, %r8
    leaq	(%rcx,%r10,4), %rbp
    addq	$8, %rbp
    leaq	(%r10,%r10,2), %rax
    leaq	8(%rcx,%rax), %r14
    leaq	(%rcx,%r10,2), %r13
    addq	$8, %r13
    addq	%r10, %rcx
    addq	$8, %rcx
    movl	$4, %r9d
    movq	88(%rsp), %r12                  # 8-byte Reload
    .p2align	4
.LBB2_31:                               # %next.27.i265
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12,%rcx), %eax
    movzbl	(%r12,%r13), %ebx
    shlq	$16, %r11
    shll	$8, %eax
    orq	%r11, %rax
    orq	%rbx, %rax
    movzbl	(%r12,%r14), %r11d
    movzbl	(%r12,%rbp), %ebx
    shlq	$16, %rax
    shll	$8, %r11d
    orq	%rax, %r11
    orq	%rbx, %r11
    leaq	(,%r10,4), %rax
    subq	%rax, %r8
    addq	%rax, %rbp
    addq	%rax, %r14
    addq	%rax, %r13
    addq	%rax, %rcx
    addq	$4, %r9
    cmpq	%r9, %r12
    jne	.LBB2_31
# %bb.32:                               # %next.27.i265.epil.preheader.loopexit
    subq	%r8, %r12
    movq	%r12, %r8
    movzbl	32(%rsp), %r12d                 # 1-byte Folded Reload
    movzbl	16(%rsp), %r13d                 # 1-byte Folded Reload
    movzbl	48(%rsp), %r14d                 # 1-byte Folded Reload
    movl	44(%rsp), %eax                  # 4-byte Reload
.LBB2_33:                               # %next.27.i265.epil.preheader
    movd	%eax, %xmm5
    addq	%r10, %r8
    movl	$3, %ecx
    .p2align	4
.LBB2_34:                               # %next.27.i265.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r11, %rbp
    movzbl	(%r8), %ebx
    movq	%r11, %rax
    shlq	$8, %rax
    leaq	(%rax,%rbx), %r11
    addq	%r10, %r8
    decq	%rcx
    jne	.LBB2_34
# %bb.35:                               # %asmx_elf_word.exit278.epilog-lcssa
    movq	96(%rsp), %r10                  # 8-byte Reload
    addl	72(%rsp), %r10d                 # 4-byte Folded Reload
    movzbl	56(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm6
    movzbl	13(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm7
    pand	%xmm4, %xmm6
    psllw	$8, %xmm7
    movdqa	%xmm2, %xmm8
    pandn	%xmm7, %xmm8
    por	%xmm6, %xmm8
    movzbl	80(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm6
    punpcklwd	%xmm6, %xmm8            # xmm8 = xmm8[0],xmm6[0],xmm8[1],xmm6[1],xmm8[2],xmm6[2],xmm8[3],xmm6[3]
    pshufhw	$232, %xmm8, %xmm6              # xmm6 = xmm8[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm6, %xmm7              # xmm7 = xmm6[0,2,2,3]
    movzbl	104(%rsp), %ecx                 # 1-byte Folded Reload
    movd	%ecx, %xmm8
    pand	%xmm0, %xmm7
    pslld	$24, %xmm8
    movdqa	%xmm0, %xmm6
    pandn	%xmm8, %xmm6
    por	%xmm7, %xmm6
    movzbl	24(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm7
    movzbl	%r14b, %ecx
    movd	%ecx, %xmm8
    pand	%xmm4, %xmm7
    psllw	$8, %xmm8
    pandn	%xmm8, %xmm2
    por	%xmm7, %xmm2
    movzbl	%r13b, %ecx
    movd	%ecx, %xmm4
    punpcklwd	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1],xmm2[2],xmm4[2],xmm2[3],xmm4[3]
    pshufhw	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    movzbl	%r12b, %ecx
    movd	%ecx, %xmm4
    pand	%xmm0, %xmm2
    pslld	$24, %xmm4
    movdqa	%xmm0, %xmm7
    pandn	%xmm4, %xmm7
    por	%xmm2, %xmm7
    punpcklqdq	%xmm7, %xmm6            # xmm6 = xmm6[0],xmm7[0]
    movq	432(%rsp), %r9
    movdqu	%xmm6, 48(%r9)
    movzbl	%sil, %ecx
    movd	%edx, %xmm2
    movl	%edx, %r8d
    shrl	$8, %r8d
    andl	$16776960, %r8d                 # imm = 0xFFFF00
    orl	%ecx, %r8d
    movd	%r8d, %xmm4
    pandn	%xmm5, %xmm3
    pslld	$8, %xmm4
    por	%xmm3, %xmm4
    pand	%xmm0, %xmm4
    pandn	%xmm2, %xmm0
    por	%xmm4, %xmm0
    movq	%rdx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm1, %xmm3
    andpd	%xmm1, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1]
    movzbl	%bl, %ecx
    movzbl	%bpl, %edx
    shll	$8, %edx
    orl	%ecx, %edx
    movl	%eax, %ecx
    andl	$16711680, %ecx                 # imm = 0xFF0000
    orl	%edx, %ecx
    movl	%eax, %edx
    andl	$-16777216, %edx                # imm = 0xFF000000
    orl	%ecx, %edx
    movd	%edx, %xmm2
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
    movdqu	%xmm0, 64(%r9)
    movl	$1, %eax
    cmpl	$8, %r10d
    je	.LBB2_39
# %bb.36:                               # %next.393
    movq	144(%rsp), %rcx                 # 8-byte Reload
    subq	%rdi, %rcx
    jb	.LBB2_38
# %bb.37:                               # %next.393
    cmpq	%rcx, %r15
    jbe	.LBB2_39
.LBB2_38:                               # %bb.invalid
    xorl	%eax, %eax
.LBB2_39:                               # %common.ret
    movaps	160(%rsp), %xmm6                # 16-byte Reload
    movaps	176(%rsp), %xmm7                # 16-byte Reload
    movaps	192(%rsp), %xmm8                # 16-byte Reload
    movaps	208(%rsp), %xmm9                # 16-byte Reload
    movaps	224(%rsp), %xmm10               # 16-byte Reload
    movaps	240(%rsp), %xmm11               # 16-byte Reload
    movaps	256(%rsp), %xmm12               # 16-byte Reload
    movaps	272(%rsp), %xmm13               # 16-byte Reload
    movaps	288(%rsp), %xmm14               # 16-byte Reload
    movaps	304(%rsp), %xmm15               # 16-byte Reload
    addq	$328, %rsp                      # imm = 0x148
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
                                        # -- End function
    .def	asmx_elf_string;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_elf_string                 # -- Begin function asmx_elf_string
    .p2align	4
asmx_elf_string:                        # @asmx_elf_string
# %bb.0:                                # %entry
    subq	%r8, %rdx
    jbe	.LBB3_1
# %bb.3:                                # %next.417.preheader
    leaq	(%r8,%rcx), %r9
    xorl	%eax, %eax
    .p2align	4
.LBB3_4:                                # %next.417
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r9)
    je	.LBB3_5
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB3_4 Depth=1
    incq	%r9
    decq	%rdx
    jne	.LBB3_4
# %bb.6:                                # %common.ret
    retq
.LBB3_1:
    xorl	%eax, %eax
    retq
.LBB3_5:                                # %bb.valid
    addq	%rcx, %r8
    movq	%r8, %rax
    retq
                                        # -- End function
    .def	asmx_validate_native_elf;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_validate_native_elf        # -- Begin function asmx_validate_native_elf
    .p2align	4
asmx_validate_native_elf:               # @asmx_validate_native_elf
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    subq	$40, %rsp
    leaq	-1(%r8), %rax
    cmpq	$15, %rax
    ja	.LBB4_8
# %bb.1:                                # %next.441
    movq	%r9, %rsi
    movq	%r8, %r14
    movq	%rcx, %rbx
    movq	%rdx, %rdi
    movq	%r9, %r8
    callq	asmx_elf_header
    testq	%rax, %rax
    je	.LBB4_8
# %bb.2:                                # %next.450
    leaq	native_elf_machine(%rip), %rax
    movzwl	-2(%rax,%r14,2), %eax
    cmpq	%rax, 24(%rsi)
    jne	.LBB4_8
# %bb.3:                                # %next.463
    leaq	native_elf_layout(%rip), %rax
    movzbl	-4(%rax,%r14,4), %ecx
    cmpq	%rcx, (%rsi)
    jne	.LBB4_8
# %bb.4:                                # %next.478
    movzbl	-3(%rax,%r14,4), %ecx
    cmpq	%rcx, 8(%rsi)
    jne	.LBB4_8
# %bb.5:                                # %next.487
    movzbl	-2(%rax,%r14,4), %ecx
    movzbl	-1(%rax,%r14,4), %edx
    movq	40(%rsi), %rax
    andl	%eax, %ecx
    cmpl	%edx, %ecx
    jne	.LBB4_8
# %bb.6:                                # %next.501
    andl	$30, %r14d
    cmpl	$14, %r14d
    sete	%cl
    andl	$61440, %eax                    # imm = 0xF000
    cmpl	$4096, %eax                     # imm = 0x1000
    setne	%al
    testb	%al, %cl
    jne	.LBB4_8
# %bb.7:                                # %bb.section_names
    movq	112(%rsp), %r14
    movq	64(%rsi), %r9
    movq	%r14, 32(%rsp)
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB4_8
# %bb.10:                               # %next.530
    xorl	%eax, %eax
    cmpq	$3, 8(%r14)
    sete	%al
    jmp	.LBB4_9
.LBB4_8:
    xorl	%eax, %eax
.LBB4_9:                                # %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    retq
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_elf_machine              # @native_elf_machine
native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"

    .globl	native_elf_layout               # @native_elf_layout
native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"

