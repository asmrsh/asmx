    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_elf_word                   # -- Begin function asmx_elf_word
    .type	asmx_elf_word,@function
asmx_elf_word:                          # @asmx_elf_word
# %bb.0:                                # %entry
    pushq	%rbx
    addq	%rsi, %rdi
    leaq	-1(%rdx), %r8
    xorl	%esi, %esi
    testq	%rcx, %rcx
    cmoveq	%r8, %rsi
    movzbl	(%rsi,%rdi), %eax
    cmpq	$2, %rdx
    jb	.LBB0_7
# %bb.1:                                # %next.27.preheader
    addq	%rsi, %rdi
    xorl	%esi, %esi
    cmpq	$1, %rcx
    setae	%sil
    leaq	-1(,%rsi,2), %rcx
    addq	$-2, %rdx
    movl	%r8d, %esi
    andl	$3, %esi
    cmpq	$3, %rdx
    jb	.LBB0_5
# %bb.2:                                # %next.27.preheader.new
    andq	$-4, %r8
    leaq	(%rcx,%rcx,2), %rdx
    leaq	(%rcx,%rcx), %r9
    .p2align	4
.LBB0_3:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi,%rcx), %r10d
    movzbl	(%rdi,%rcx,2), %r11d
    shlq	$16, %rax
    shll	$8, %r10d
    orq	%rax, %r10
    movzbl	(%rdx,%rdi), %eax
    movzbl	(%rdi,%rcx,4), %ebx
    addq	%rcx, %rdi
    addq	%rcx, %rdi
    addq	%r9, %rdi
    orq	%r11, %r10
    shlq	$16, %r10
    shll	$8, %eax
    orq	%r10, %rax
    orq	%rbx, %rax
    addq	$-4, %r8
    jne	.LBB0_3
# %bb.4:                                # %bb.result.loopexit.unr-lcssa
    testq	%rsi, %rsi
    je	.LBB0_7
.LBB0_5:                                # %next.27.epil.preheader
    addq	%rcx, %rdi
    .p2align	4
.LBB0_6:                                # %next.27.epil
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %edx
    shlq	$8, %rax
    orq	%rdx, %rax
    addq	%rcx, %rdi
    decq	%rsi
    jne	.LBB0_6
.LBB0_7:                                # %bb.result
    popq	%rbx
    retq
.Lfunc_end0:
    .size	asmx_elf_word, .Lfunc_end0-asmx_elf_word
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_elf_header,@function
asmx_elf_header:                        # @asmx_elf_header
# %bb.0:                                # %entry
    cmpq	$52, %rsi
    jae	.LBB1_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB1_2:                                # %next.42
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1179403647, %eax               # imm = 0x464C457F
    jne	.LBB1_5
# %bb.3:                                # %next.48
    movzbl	5(%rdi), %ecx
    leal	-3(%rcx), %eax
    cmpb	$-2, %al
    jb	.LBB1_5
# %bb.7:                                # %next.58
    cmpb	$1, 6(%rdi)
    jne	.LBB1_5
# %bb.8:                                # %next.66
    xorl	%ebx, %ebx
    cmpb	$2, %cl
    setne	%bl
    leaq	(%rdi,%rbx), %rax
    movzbl	16(%rdi,%rbx), %r8d
    movq	%rbx, %r10
    negq	%r10
    orq	$1, %r10
    shll	$8, %r8d
    movzbl	16(%r10,%rax), %r9d
    orl	%r8d, %r9d
    cmpl	$1, %r9d
    jne	.LBB1_5
# %bb.9:                                # %next.77
    movzbl	4(%rdi), %r11d
    movzbl	18(%rdi,%rbx), %r8d
    movzbl	18(%r10,%rax), %r9d
    movzbl	%r11b, %r11d
    cmpb	$2, %r11b
    je	.LBB1_15
# %bb.10:                               # %next.77
    cmpl	$1, %r11d
    jne	.LBB1_5
# %bb.11:                               # %next.92
    movzbl	46(%rdi,%rbx), %ebp
    shll	$8, %ebp
    movzbl	46(%r10,%rax), %eax
    orl	%ebp, %eax
    cmpl	$40, %eax
    jne	.LBB1_5
# %bb.12:                               # %next.117
    movb	%r9b, -14(%rsp)                 # 1-byte Spill
    movb	%r8b, -13(%rsp)                 # 1-byte Spill
    xorl	%eax, %eax
    cmpb	$2, %cl
    setne	%al
    leaq	(%rax,%rax,2), %rax
    movzbl	32(%rdi,%rax), %ebp
    shll	$16, %ebp
    leaq	(%rdi,%rax), %r14
    leaq	(%r10,%r14), %r15
    addq	$32, %r15
    movzbl	32(%r10,%r14), %r14d
    shll	$8, %r14d
    orl	%ebp, %r14d
    movzbl	(%r10,%r15), %r13d
    addq	%r10, %r15
    orl	%r14d, %r13d
    shll	$8, %r13d
    movzbl	(%r10,%r15), %r12d
    orq	%r13, %r12
    leaq	(%rdi,%rax), %r13
    addq	$36, %r13
    movl	$40, %r8d
    movl	$50, %eax
    movl	$48, %r14d
    jmp	.LBB1_21
.LBB1_15:                               # %bb.elf64
    cmpq	$64, %rsi
    jb	.LBB1_5
# %bb.19:                               # %next.135
    movzbl	58(%rdi,%rbx), %ebp
    shll	$8, %ebp
    movzbl	58(%r10,%rax), %eax
    orl	%ebp, %eax
    cmpl	$64, %eax
    jne	.LBB1_5
# %bb.20:                               # %next.160
    movb	%r9b, -14(%rsp)                 # 1-byte Spill
    movb	%r8b, -13(%rsp)                 # 1-byte Spill
    leaq	7(%rdi), %r15
    xorl	%eax, %eax
    cmpb	$2, %cl
    setne	%al
    cmoveq	%rdi, %r15
    movzbl	40(%r15), %ebp
    shll	$16, %ebp
    leaq	(%r15,%r10), %r14
    addq	$40, %r14
    movzbl	40(%r15,%r10), %r15d
    shll	$8, %r15d
    orl	%ebp, %r15d
    movzbl	(%r10,%r14), %r12d
    addq	%r10, %r14
    orl	%r15d, %r12d
    shlq	$16, %r12
    movzbl	(%r10,%r14), %r15d
    addq	%r10, %r14
    shll	$8, %r15d
    orq	%r12, %r15
    movzbl	(%r10,%r14), %r12d
    addq	%r10, %r14
    orq	%r15, %r12
    shlq	$16, %r12
    movzbl	(%r10,%r14), %r15d
    addq	%r10, %r14
    shll	$8, %r15d
    orq	%r12, %r15
    movzbl	(%r10,%r14), %r13d
    addq	%r10, %r14
    orq	%r15, %r13
    shlq	$8, %r13
    movzbl	(%r10,%r14), %r12d
    orq	%r13, %r12
    leaq	(%rax,%rax,2), %rax
    leaq	(%rdi,%rax), %r13
    addq	$48, %r13
    movl	$64, %r8d
    movl	$62, %eax
    movl	$60, %r14d
.LBB1_21:                               # %bb.validate
    addq	%rdi, %rax
    movzbl	(%rbx,%rax), %r15d
    addq	%rbx, %rax
    movl	%r15d, %ebp
    shll	$8, %ebp
    movzbl	(%r10,%rax), %r9d
    xorl	%eax, %eax
    movq	%r9, -8(%rsp)                   # 8-byte Spill
    orq	%r9, %rbp
    je	.LBB1_6
# %bb.22:                               # %bb.validate
    movl	%r15d, -12(%rsp)                # 4-byte Spill
    addq	%r14, %rdi
    leaq	(%rdi,%rbx), %r15
    movzbl	(%rbx,%rdi), %edi
    movl	%edi, %r14d
    shll	$8, %r14d
    movzbl	(%r10,%r15), %ebx
    orq	%rbx, %r14
    cmpq	%r14, %rbp
    jae	.LBB1_6
# %bb.23:                               # %bb.validate
    subq	%r12, %rsi
    jb	.LBB1_6
# %bb.24:                               # %next.186
    imulq	%r8, %r14
    cmpq	%rsi, %r14
    jbe	.LBB1_27
.LBB1_5:
    xorl	%eax, %eax
.LBB1_6:
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.LBB1_27:                               # %next.197
    movq	%r8, %r15
    movzbl	(%r13), %r8d
    movzbl	(%r13,%r10), %r9d
    addq	%r10, %r13
    movzbl	(%r10,%r13), %esi
    addq	%r10, %r13
    movzbl	(%r10,%r13), %r10d
    movd	%r11d, %xmm0
    movzbl	%cl, %eax
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    pand	.LCPI1_0(%rip), %xmm0
    movdqu	%xmm0, (%rdx)
    movl	$1, %eax
    movq	%rax, %xmm2
    movzbl	-14(%rsp), %ecx                 # 1-byte Folded Reload
    movd	%ecx, %xmm1
    pxor	%xmm0, %xmm0
    punpcklwd	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0],xmm1[1],xmm0[1],xmm1[2],xmm0[2],xmm1[3],xmm0[3]
    xorps	%xmm3, %xmm3
    movss	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1,2,3]
    movzbl	-13(%rsp), %ecx                 # 1-byte Folded Reload
    movd	%ecx, %xmm4
    psllw	$8, %xmm4
    movdqa	.LCPI1_1(%rip), %xmm1           # xmm1 = [255,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm4, %xmm5
    andps	%xmm1, %xmm3
    orps	%xmm5, %xmm3
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, 16(%rdx)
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
    movzbl	%r10b, %ecx
    movzbl	%sil, %esi
    shll	$8, %esi
    orl	%ecx, %esi
    movzbl	%r9b, %ecx
    shll	$16, %ecx
    orl	%esi, %ecx
    movzbl	%r8b, %esi
    shll	$24, %esi
    orl	%ecx, %esi
    movd	%esi, %xmm3
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, 32(%rdx)
    movd	%r15d, %xmm2
    movzbl	%bl, %ecx
    movd	%ecx, %xmm3
    punpcklwd	%xmm0, %xmm3            # xmm3 = xmm3[0],xmm0[0],xmm3[1],xmm0[1],xmm3[2],xmm0[2],xmm3[3],xmm0[3]
    xorpd	%xmm4, %xmm4
    movss	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1,2,3]
    movzbl	%dil, %ecx
    movd	%ecx, %xmm3
    psllw	$8, %xmm3
    movdqa	%xmm1, %xmm5
    pandn	%xmm3, %xmm5
    andps	%xmm1, %xmm4
    orps	%xmm5, %xmm4
    punpcklqdq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0]
    movdqu	%xmm2, 48(%rdx)
    movzbl	-8(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm2
    punpcklwd	%xmm0, %xmm2            # xmm2 = xmm2[0],xmm0[0],xmm2[1],xmm0[1],xmm2[2],xmm0[2],xmm2[3],xmm0[3]
    movss	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1,2,3]
    movzbl	-12(%rsp), %ecx                 # 1-byte Folded Reload
    movd	%ecx, %xmm2
    psllw	$8, %xmm2
    andps	%xmm1, %xmm0
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, 64(%rdx)
    jmp	.LBB1_6
.Lfunc_end1:
    .size	asmx_elf_header, .Lfunc_end1-asmx_elf_header
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_elf_section,@function
asmx_elf_section:                       # @asmx_elf_section
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    subq	$24, %rsp
    movq	%r8, (%rsp)                     # 8-byte Spill
    cmpq	56(%rdx), %rcx
    jae	.LBB2_38
# %bb.1:                                # %next.238
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	32(%rdx), %rax
    imulq	48(%rdx), %rcx
    movq	%rdi, -16(%rsp)                 # 8-byte Spill
    movq	%rax, -24(%rsp)                 # 8-byte Spill
    leaq	(%rdi,%rax), %r14
    movq	%rcx, -8(%rsp)                  # 8-byte Spill
    addq	%rcx, %r14
    movq	(%rdx), %rax
    xorl	%ebx, %ebx
    movq	%rax, -120(%rsp)                # 8-byte Spill
    cmpq	$2, %rax
    sete	%bl
    shll	$2, %ebx
    leaq	3(%rbx), %rsi
    xorl	%r11d, %r11d
    xorl	%eax, %eax
    cmpq	$2, 8(%rdx)
    setne	%al
    leaq	(%rax,%rax,2), %rcx
    cmovneq	%rsi, %r11
    leaq	(%rcx,%r14), %rdx
    negq	%rax
    orq	$1, %rax
    leaq	(%rdx,%rax), %r9
    leaq	(%r9,%rax), %r10
    movzbl	4(%rcx,%r14), %esi
    movq	%rsi, -72(%rsp)                 # 8-byte Spill
    movq	%rdx, -64(%rsp)                 # 8-byte Spill
    leaq	4(%rax,%rdx), %rdi
    leaq	(%rdi,%rax), %r8
    leaq	4(%rbx), %rbp
    leaq	(%r11,%r14), %rsi
    addq	$8, %rsi
    orq	$2, %rbx
    movq	%r11, -80(%rsp)                 # 8-byte Spill
    movq	%r14, -112(%rsp)                # 8-byte Spill
    movzbl	8(%r11,%r14), %edx
    movq	%rbx, -104(%rsp)                # 8-byte Spill
    cmpq	$2, %rbx
    je	.LBB2_4
# %bb.2:                                # %next.238.new
    leaq	(%rax,%rax,2), %r11
    leaq	-4(%rbp), %rbx
    leaq	(%rax,%rax), %r14
    .p2align	4
.LBB2_3:                                # %next.27.i99
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%rax), %r15d
    movzbl	(%rsi,%rax,2), %r12d
    shlq	$16, %rdx
    shll	$8, %r15d
    orq	%rdx, %r15
    movzbl	(%r11,%rsi), %edx
    movzbl	(%rsi,%rax,4), %r13d
    addq	%rax, %rsi
    addq	%rax, %rsi
    addq	%r14, %rsi
    orq	%r12, %r15
    shlq	$16, %r15
    shll	$8, %edx
    orq	%r15, %rdx
    orq	%r13, %rdx
    addq	$-4, %rbx
    jne	.LBB2_3
.LBB2_4:                                # %next.27.i99.epil.preheader
    movq	-112(%rsp), %rbx                # 8-byte Reload
    movzbl	(%rcx,%rbx), %r11d
    movb	%r11b, -124(%rsp)               # 1-byte Spill
    leaq	(%rcx,%rbx), %r11
    movzbl	(%rax,%r11), %r14d
    movb	%r14b, -88(%rsp)                # 1-byte Spill
    movzbl	4(%rax,%r11), %r11d
    movb	%r11b, -48(%rsp)                # 1-byte Spill
    movzbl	(%rax,%r9), %r9d
    movb	%r9b, -96(%rsp)                 # 1-byte Spill
    movzbl	(%rax,%r10), %r9d
    movb	%r9b, -121(%rsp)                # 1-byte Spill
    leaq	4(%rcx,%rbx), %rcx
    movq	%rcx, -40(%rsp)                 # 8-byte Spill
    movzbl	(%rax,%rdi), %ecx
    movb	%cl, -122(%rsp)                 # 1-byte Spill
    movzbl	(%rax,%r8), %ecx
    movb	%cl, -123(%rsp)                 # 1-byte Spill
    addq	%rax, %rsi
    movl	$3, %ecx
    .p2align	4
.LBB2_5:                                # %next.27.i99.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdx, %r8
    movzbl	(%rsi), %edi
    movq	%rdx, %r9
    shlq	$8, %r9
    leaq	(%r9,%rdi), %rdx
    addq	%rax, %rsi
    decq	%rcx
    jne	.LBB2_5
# %bb.6:                                # %asmx_elf_word.exit112.epilog-lcssa
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movzbl	%dil, %edx
    movq	-112(%rsp), %rcx                # 8-byte Reload
    leaq	(%rcx,%rbp), %r8
    addq	$8, %r8
    movq	-80(%rsp), %rbx                 # 8-byte Reload
    movzbl	(%rbx,%r8), %ecx
    cmpl	$2, -104(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_8
# %bb.7:
    addq	%rbx, %r8
    jmp	.LBB2_11
.LBB2_8:                                # %asmx_elf_word.exit112.new
    movq	-24(%rsp), %rsi                 # 8-byte Reload
    addq	%rsi, %rbx
    addq	-16(%rsp), %rbx                 # 8-byte Folded Reload
    addq	-8(%rsp), %rbx                  # 8-byte Folded Reload
    movq	$-8, %rsi
    subq	%rbx, %rsi
    leaq	(,%rax,4), %rdi
    leaq	(%rbx,%rax,4), %r8
    addq	$8, %r8
    leaq	(%rax,%rax,2), %r10
    addq	%rbx, %r10
    addq	$8, %r10
    leaq	(%rbx,%rax,2), %r11
    addq	$8, %r11
    addq	%rax, %rbx
    addq	$8, %rbx
    movl	$4, %r15d
    .p2align	4
.LBB2_9:                                # %next.27.i123
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp,%rbx), %r12d
    movzbl	(%rbp,%r11), %r13d
    shlq	$16, %rcx
    shll	$8, %r12d
    orq	%rcx, %r12
    orq	%r13, %r12
    movzbl	(%rbp,%r10), %ecx
    movzbl	(%rbp,%r8), %r13d
    shlq	$16, %r12
    shll	$8, %ecx
    orq	%r12, %rcx
    orq	%r13, %rcx
    subq	%rdi, %rsi
    addq	%rdi, %r8
    addq	%rdi, %r10
    addq	%rdi, %r11
    addq	%rdi, %rbx
    addq	$4, %r15
    cmpq	%r15, %rbp
    jne	.LBB2_9
# %bb.10:                               # %next.27.i123.epil.preheader.loopexit
    movq	%rbp, %r8
    subq	%rsi, %r8
    movq	-80(%rsp), %rbx                 # 8-byte Reload
.LBB2_11:                               # %next.27.i123.epil.preheader
    movd	%edx, %xmm1
    movq	%rbp, -56(%rsp)                 # 8-byte Spill
    leaq	8(%rbp), %rsi
    addq	%rax, %r8
    movl	$3, %edx
    .p2align	4
.LBB2_12:                               # %next.27.i123.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rbp
    movzbl	(%r8), %r10d
    movq	%rcx, %rdi
    shlq	$8, %rdi
    leaq	(%rdi,%r10), %rcx
    addq	%rax, %r8
    decq	%rdx
    jne	.LBB2_12
# %bb.13:                               # %asmx_elf_word.exit136.epilog-lcssa
    movzbl	%r10b, %ecx
    movq	-56(%rsp), %r11                 # 8-byte Reload
    addq	%r11, %rsi
    movq	-112(%rsp), %rdx                # 8-byte Reload
    addq	%rsi, %rdx
    movzbl	(%rbx,%rdx), %r10d
    addq	%rbx, %rdx
    cmpl	$2, -104(%rsp)                  # 4-byte Folded Reload
    je	.LBB2_16
# %bb.14:                               # %asmx_elf_word.exit136.new
    leaq	(%rax,%rax,2), %r8
    addq	$-4, %r11
    leaq	(%rax,%rax), %rbx
    .p2align	4
.LBB2_15:                               # %next.27.i147
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdx,%rax), %r15d
    movzbl	(%rdx,%rax,2), %r12d
    shlq	$16, %r10
    shll	$8, %r15d
    orq	%r10, %r15
    movzbl	(%r8,%rdx), %r10d
    movzbl	(%rdx,%rax,4), %r13d
    addq	%rax, %rdx
    addq	%rax, %rdx
    addq	%rbx, %rdx
    orq	%r12, %r15
    shlq	$16, %r15
    shll	$8, %r10d
    orq	%r15, %r10
    orq	%r13, %r10
    addq	$-4, %r11
    jne	.LBB2_15
.LBB2_16:                               # %next.27.i147.epil.preheader
    movd	%ecx, %xmm5
    addq	%rax, %rdx
    movl	$3, %r11d
    .p2align	4
.LBB2_17:                               # %next.27.i147.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r10, %rcx
    movzbl	(%rdx), %ebx
    movq	%r10, %r8
    shlq	$8, %r8
    leaq	(%r8,%rbx), %r10
    addq	%rax, %rdx
    decq	%r11
    jne	.LBB2_17
# %bb.18:                               # %asmx_elf_word.exit160.epilog-lcssa
    movzbl	%bl, %edx
    movl	%edx, -28(%rsp)                 # 4-byte Spill
    movq	-56(%rsp), %r11                 # 8-byte Reload
    movq	-112(%rsp), %rdx                # 8-byte Reload
    addq	%r11, %rdx
    addq	%rdx, %rsi
    movq	-80(%rsp), %rbx                 # 8-byte Reload
    movzbl	(%rbx,%rsi), %r15d
    addq	%rbx, %rsi
    cmpl	$2, -104(%rsp)                  # 4-byte Folded Reload
    je	.LBB2_21
# %bb.19:                               # %asmx_elf_word.exit160.new
    leaq	-4(%r11), %r12
    .p2align	4
.LBB2_20:                               # %next.27.i171
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%rax), %r11d
    movzbl	(%rsi,%rax,2), %ebx
    shlq	$16, %r15
    shll	$8, %r11d
    orq	%r15, %r11
    leaq	(%rax,%rax,2), %r15
    movzbl	(%r15,%rsi), %r15d
    movzbl	(%rsi,%rax,4), %r13d
    addq	%rax, %rsi
    addq	%rax, %rsi
    addq	%rax, %rsi
    addq	%rax, %rsi
    orq	%rbx, %r11
    shlq	$16, %r11
    shll	$8, %r15d
    orq	%r11, %r15
    orq	%r13, %r15
    addq	$-4, %r12
    jne	.LBB2_20
.LBB2_21:                               # %next.27.i171.epil.preheader
    movd	-28(%rsp), %xmm6                # 4-byte Folded Reload
                                        # xmm6 = mem[0],zero,zero,zero
    addq	%rax, %rsi
    movl	$3, %r13d
    .p2align	4
.LBB2_22:                               # %next.27.i171.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rbx
    movzbl	(%rsi), %r11d
    movq	%r15, %r12
    shlq	$8, %r12
    leaq	(%r12,%r11), %r15
    addq	%rax, %rsi
    decq	%r13
    jne	.LBB2_22
# %bb.23:                               # %asmx_elf_word.exit184.epilog-lcssa
    xorl	%esi, %esi
    cmpq	$2, -120(%rsp)                  # 8-byte Folded Reload
    sete	%sil
    movq	%rsi, -120(%rsp)                # 8-byte Spill
    movq	-72(%rsp), %rsi                 # 8-byte Reload
                                        # kill: def $esi killed $esi killed $rsi
    shll	$24, %esi
    movzbl	-122(%rsp), %r13d               # 1-byte Folded Reload
    movd	%r13d, %xmm3
                                        # kill: def $r13d killed $r13d def $r13
    shll	$8, %r13d
    orl	%esi, %r13d
    movzbl	-48(%rsp), %esi                 # 1-byte Folded Reload
    movd	%esi, %xmm7
    shll	$16, %esi
    orl	%esi, %r13d
    movq	%r13, -48(%rsp)                 # 8-byte Spill
    movzbl	-121(%rsp), %esi                # 1-byte Folded Reload
    movd	%esi, %xmm0
    movzbl	-96(%rsp), %esi                 # 1-byte Folded Reload
    movd	%esi, %xmm4
    movzbl	-88(%rsp), %esi                 # 1-byte Folded Reload
    movd	%esi, %xmm12
    movzbl	-124(%rsp), %esi                # 1-byte Folded Reload
    movd	%esi, %xmm11
    movd	-72(%rsp), %xmm8                # 4-byte Folded Reload
                                        # xmm8 = mem[0],zero,zero,zero
    movzbl	16(%rsp), %esi                  # 1-byte Folded Reload
    movl	%r9d, %r14d
    shrl	$8, %r14d
    andl	$16776960, %r14d                # imm = 0xFFFF00
    orl	%esi, %r14d
    movd	%r14d, %xmm9
    movd	%r9d, %xmm10
    movq	%r9, %xmm13
    movzbl	%bpl, %esi
    movl	%edi, %r9d
    shrl	$8, %r9d
    andl	$16776960, %r9d                 # imm = 0xFFFF00
    orl	%esi, %r9d
    movd	%r9d, %xmm14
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
    movzbl	-123(%rsp), %esi                # 1-byte Folded Reload
    psllw	$8, %xmm3
    movdqa	%xmm2, %xmm11
    pandn	%xmm3, %xmm11
    movl	%esi, -72(%rsp)                 # 4-byte Spill
    movd	%esi, %xmm3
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
    movq	-120(%rsp), %r14                # 8-byte Reload
    shll	$4, %r14d
    punpcklqdq	%xmm3, %xmm12           # xmm12 = xmm12[0],xmm3[0]
    movq	(%rsp), %r9                     # 8-byte Reload
    movdqu	%xmm12, (%r9)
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
    movd	%edi, %xmm8
    movdqa	%xmm3, %xmm9
    pandn	%xmm5, %xmm9
    pslld	$8, %xmm14
    por	%xmm9, %xmm14
    pand	%xmm0, %xmm14
    movdqa	%xmm0, %xmm5
    pandn	%xmm8, %xmm5
    por	%xmm14, %xmm5
    movq	%rdi, %xmm8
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
    movdqu	%xmm7, 16(%r9)
    movzbl	%cl, %ecx
    movd	%r8d, %xmm7
    movl	%r8d, %esi
    shrl	$8, %esi
    andl	$16776960, %esi                 # imm = 0xFFFF00
    orl	%ecx, %esi
    movd	%esi, %xmm8
    movdqa	%xmm3, %xmm5
    pandn	%xmm6, %xmm5
    pslld	$8, %xmm8
    por	%xmm5, %xmm8
    pand	%xmm0, %xmm8
    movdqa	%xmm0, %xmm5
    pandn	%xmm7, %xmm5
    por	%xmm8, %xmm5
    movq	%r8, %xmm6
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
    movzbl	%r11b, %ecx
    movzbl	%bl, %esi
    shll	$8, %esi
    orl	%ecx, %esi
    movl	%r12d, %ecx
    andl	$16711680, %ecx                 # imm = 0xFF0000
    orl	%esi, %ecx
    movl	%r12d, %esi
    andl	$-16777216, %esi                # imm = 0xFF000000
    orl	%ecx, %esi
    movd	%esi, %xmm6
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
    movdqu	%xmm5, 32(%r9)
    movq	-64(%rsp), %rcx                 # 8-byte Reload
    leaq	24(%rcx,%r14), %rcx
    leaq	(%rcx,%rax), %rdi
    leaq	(%rdi,%rax), %rsi
    movq	%rsi, -88(%rsp)                 # 8-byte Spill
    movq	-40(%rsp), %rsi                 # 8-byte Reload
    leaq	24(%rsi,%r14), %r13
    leaq	(%r13,%rax), %rbp
    leaq	(%rbp,%rax), %rsi
    movq	%rsi, -96(%rsp)                 # 8-byte Spill
    movq	-112(%rsp), %rsi                # 8-byte Reload
    movq	%r14, -120(%rsp)                # 8-byte Spill
    leaq	(%r14,%rsi), %rbx
    addq	$32, %rbx
    movq	-80(%rsp), %rsi                 # 8-byte Reload
    movzbl	(%rsi,%rbx), %r11d
    addq	%rsi, %rbx
    cmpl	$2, -104(%rsp)                  # 4-byte Folded Reload
    je	.LBB2_26
# %bb.24:                               # %asmx_elf_word.exit184.new
    leaq	(%rax,%rax,2), %r9
    movq	-56(%rsp), %rsi                 # 8-byte Reload
    leaq	-4(%rsi), %r12
    .p2align	4
.LBB2_25:                               # %next.27.i241
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx,%rax), %esi
    movzbl	(%rbx,%rax,2), %r8d
    shlq	$16, %r11
    shll	$8, %esi
    orq	%r11, %rsi
    movzbl	(%r9,%rbx), %r11d
    movzbl	(%rbx,%rax,4), %r14d
    addq	%rax, %rbx
    addq	%rax, %rbx
    orq	%r8, %rsi
    addq	%rax, %rbx
    addq	%rax, %rbx
    shlq	$16, %rsi
    shll	$8, %r11d
    orq	%rsi, %r11
    orq	%r14, %r11
    addq	$-4, %r12
    jne	.LBB2_25
.LBB2_26:                               # %next.27.i241.epil.preheader
    movq	-120(%rsp), %r8                 # 8-byte Reload
    leaq	24(%r8), %r9
    movq	-64(%rsp), %rsi                 # 8-byte Reload
    movzbl	24(%rsi,%r8), %r14d
    movb	%r14b, -40(%rsp)                # 1-byte Spill
    movzbl	28(%rsi,%r8), %r12d
    movzbl	(%rax,%rcx), %ecx
    movb	%cl, -123(%rsp)                 # 1-byte Spill
    movzbl	(%rax,%rdi), %ecx
    movb	%cl, -124(%rsp)                 # 1-byte Spill
    movq	%r8, %rdi
    movq	-88(%rsp), %rcx                 # 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    movb	%cl, -88(%rsp)                  # 1-byte Spill
    movzbl	(%rax,%r13), %ecx
    movb	%cl, -112(%rsp)                 # 1-byte Spill
    movzbl	(%rax,%rbp), %ebp
    movq	-96(%rsp), %rcx                 # 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    movb	%cl, -64(%rsp)                  # 1-byte Spill
    orq	$32, %rdi
    addq	%rax, %rbx
    movl	$3, %esi
    .p2align	4
.LBB2_27:                               # %next.27.i241.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r11, %r8
    movzbl	(%rbx), %r14d
    movq	%r11, %rcx
    shlq	$8, %rcx
    leaq	(%rcx,%r14), %r11
    addq	%rax, %rbx
    decq	%rsi
    jne	.LBB2_27
# %bb.28:                               # %asmx_elf_word.exit254.epilog-lcssa
    movzbl	%r14b, %r11d
    addq	%rdi, %rdx
    movq	-80(%rsp), %rsi                 # 8-byte Reload
    movzbl	(%rsi,%rdx), %r13d
    cmpl	$2, -104(%rsp)                  # 4-byte Folded Reload
    jne	.LBB2_30
# %bb.29:
    addq	%rsi, %rdx
    jmp	.LBB2_33
.LBB2_30:                               # %asmx_elf_word.exit254.new
    movl	%r11d, -96(%rsp)                # 4-byte Spill
    movb	%bpl, -120(%rsp)                # 1-byte Spill
    movb	%r12b, -104(%rsp)               # 1-byte Spill
    addq	%r9, %rsi
    addq	-24(%rsp), %rsi                 # 8-byte Folded Reload
    addq	-16(%rsp), %rsi                 # 8-byte Folded Reload
    addq	-8(%rsp), %rsi                  # 8-byte Folded Reload
    movq	$-8, %rdx
    subq	%rsi, %rdx
    leaq	(%rsi,%rax,4), %rbx
    addq	$8, %rbx
    leaq	(%rax,%rax,2), %r9
    leaq	8(%rsi,%r9), %r14
    leaq	(%rsi,%rax,2), %rbp
    addq	$8, %rbp
    leaq	(%rax,%rsi), %r12
    addq	$8, %r12
    movl	$4, %r9d
    movq	-56(%rsp), %rsi                 # 8-byte Reload
    .p2align	4
.LBB2_31:                               # %next.27.i265
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%r12), %edi
    movzbl	(%rsi,%rbp), %r11d
    shlq	$16, %r13
    shll	$8, %edi
    orq	%r13, %rdi
    orq	%r11, %rdi
    movzbl	(%rsi,%r14), %r13d
    movzbl	(%rsi,%rbx), %r11d
    shlq	$16, %rdi
    shll	$8, %r13d
    orq	%rdi, %r13
    orq	%r11, %r13
    leaq	(,%rax,4), %rdi
    subq	%rdi, %rdx
    addq	%rdi, %rbx
    addq	%rdi, %r14
    addq	%rdi, %rbp
    addq	%rdi, %r12
    addq	$4, %r9
    cmpq	%r9, %rsi
    jne	.LBB2_31
# %bb.32:                               # %next.27.i265.epil.preheader.loopexit
    subq	%rdx, %rsi
    movq	%rsi, %rdx
    movzbl	-104(%rsp), %r12d               # 1-byte Folded Reload
    movzbl	-120(%rsp), %ebp                # 1-byte Folded Reload
    movl	-96(%rsp), %r11d                # 4-byte Reload
.LBB2_33:                               # %next.27.i265.epil.preheader
    movd	%r11d, %xmm5
    addq	%rax, %rdx
    movl	$3, %r9d
    .p2align	4
.LBB2_34:                               # %next.27.i265.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rbx
    movzbl	(%rdx), %r11d
    movq	%r13, %rsi
    shlq	$8, %rsi
    leaq	(%rsi,%r11), %r13
    addq	%rax, %rdx
    decq	%r9
    jne	.LBB2_34
# %bb.35:                               # %asmx_elf_word.exit278.epilog-lcssa
    movq	-48(%rsp), %r9                  # 8-byte Reload
    addl	-72(%rsp), %r9d                 # 4-byte Folded Reload
    movzbl	-88(%rsp), %eax                 # 1-byte Folded Reload
    movd	%eax, %xmm6
    movzbl	-124(%rsp), %eax                # 1-byte Folded Reload
    movd	%eax, %xmm7
    pand	%xmm4, %xmm6
    psllw	$8, %xmm7
    movdqa	%xmm2, %xmm8
    pandn	%xmm7, %xmm8
    por	%xmm6, %xmm8
    movzbl	-123(%rsp), %eax                # 1-byte Folded Reload
    movd	%eax, %xmm6
    punpcklwd	%xmm6, %xmm8            # xmm8 = xmm8[0],xmm6[0],xmm8[1],xmm6[1],xmm8[2],xmm6[2],xmm8[3],xmm6[3]
    pshufhw	$232, %xmm8, %xmm6              # xmm6 = xmm8[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm6, %xmm7              # xmm7 = xmm6[0,2,2,3]
    movzbl	-40(%rsp), %eax                 # 1-byte Folded Reload
    movd	%eax, %xmm8
    pand	%xmm0, %xmm7
    pslld	$24, %xmm8
    movdqa	%xmm0, %xmm6
    pandn	%xmm8, %xmm6
    por	%xmm7, %xmm6
    movzbl	-64(%rsp), %eax                 # 1-byte Folded Reload
    movd	%eax, %xmm7
    movzbl	%bpl, %eax
    movd	%eax, %xmm8
    pand	%xmm4, %xmm7
    psllw	$8, %xmm8
    pandn	%xmm8, %xmm2
    por	%xmm7, %xmm2
    movzbl	-112(%rsp), %eax                # 1-byte Folded Reload
    movd	%eax, %xmm4
    punpcklwd	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1],xmm2[2],xmm4[2],xmm2[3],xmm4[3]
    pshufhw	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,1,2,3,4,6,6,7]
    pshufd	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    movzbl	%r12b, %eax
    movd	%eax, %xmm4
    pand	%xmm0, %xmm2
    pslld	$24, %xmm4
    movdqa	%xmm0, %xmm7
    pandn	%xmm4, %xmm7
    por	%xmm2, %xmm7
    punpcklqdq	%xmm7, %xmm6            # xmm6 = xmm6[0],xmm7[0]
    movq	(%rsp), %rdi                    # 8-byte Reload
    movdqu	%xmm6, 48(%rdi)
    movzbl	%r8b, %eax
    movd	%ecx, %xmm2
    movl	%ecx, %edx
    shrl	$8, %edx
    andl	$16776960, %edx                 # imm = 0xFFFF00
    orl	%eax, %edx
    movd	%edx, %xmm4
    pandn	%xmm5, %xmm3
    pslld	$8, %xmm4
    por	%xmm3, %xmm4
    pand	%xmm0, %xmm4
    pandn	%xmm2, %xmm0
    por	%xmm4, %xmm0
    movq	%rcx, %xmm2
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
    movzbl	%r11b, %eax
    movzbl	%bl, %ecx
    shll	$8, %ecx
    orl	%eax, %ecx
    movl	%esi, %eax
    andl	$16711680, %eax                 # imm = 0xFF0000
    orl	%ecx, %eax
    movl	%esi, %ecx
    andl	$-16777216, %ecx                # imm = 0xFF000000
    orl	%eax, %ecx
    movd	%ecx, %xmm2
    movq	%rsi, %xmm3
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
    movdqu	%xmm0, 64(%rdi)
    movl	$1, %eax
    cmpl	$8, %r9d
    je	.LBB2_39
# %bb.36:                               # %next.393
    movq	8(%rsp), %rcx                   # 8-byte Reload
    subq	%r10, %rcx
    jb	.LBB2_38
# %bb.37:                               # %next.393
    cmpq	%rcx, %r15
    jbe	.LBB2_39
.LBB2_38:                               # %bb.invalid
    xorl	%eax, %eax
.LBB2_39:                               # %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.Lfunc_end2:
    .size	asmx_elf_section, .Lfunc_end2-asmx_elf_section
                                        # -- End function
    .globl	asmx_elf_string                 # -- Begin function asmx_elf_string
    .type	asmx_elf_string,@function
asmx_elf_string:                        # @asmx_elf_string
# %bb.0:                                # %entry
    subq	%rdx, %rsi
    jbe	.LBB3_1
# %bb.4:                                # %next.417.preheader
    leaq	(%rdx,%rdi), %rcx
    xorl	%eax, %eax
    .p2align	4
.LBB3_5:                                # %next.417
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rcx)
    je	.LBB3_6
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB3_5 Depth=1
    incq	%rcx
    decq	%rsi
    jne	.LBB3_5
# %bb.2:                                # %common.ret
    retq
.LBB3_1:
    xorl	%eax, %eax
    retq
.LBB3_6:                                # %bb.valid
    addq	%rdi, %rdx
    movq	%rdx, %rax
    retq
.Lfunc_end3:
    .size	asmx_elf_string, .Lfunc_end3-asmx_elf_string
                                        # -- End function
    .globl	asmx_validate_native_elf        # -- Begin function asmx_validate_native_elf
    .type	asmx_validate_native_elf,@function
asmx_validate_native_elf:               # @asmx_validate_native_elf
# %bb.0:                                # %entry
    leaq	-1(%rdx), %rax
    cmpq	$15, %rax
    jbe	.LBB4_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB4_2:                                # %next.441
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, %rbx
    movq	%rdi, %r12
    movq	%rsi, %r15
    movq	%rcx, %rdx
    callq	asmx_elf_header@PLT
    testq	%rax, %rax
    je	.LBB4_16
# %bb.3:                                # %next.450
    movq	native_elf_machine@GOTPCREL(%rip), %rax
    movzwl	-2(%rax,%r13,2), %eax
    cmpq	%rax, 24(%r14)
    jne	.LBB4_16
# %bb.4:                                # %next.463
    movq	native_elf_layout@GOTPCREL(%rip), %rax
    movzbl	-4(%rax,%r13,4), %ecx
    cmpq	%rcx, (%r14)
    jne	.LBB4_16
# %bb.5:                                # %next.478
    movzbl	-3(%rax,%r13,4), %ecx
    cmpq	%rcx, 8(%r14)
    jne	.LBB4_16
# %bb.6:                                # %next.487
    movzbl	-2(%rax,%r13,4), %ecx
    movzbl	-1(%rax,%r13,4), %edx
    movq	40(%r14), %rax
    andl	%eax, %ecx
    cmpl	%edx, %ecx
    jne	.LBB4_16
# %bb.7:                                # %next.501
    andl	$30, %r13d
    cmpl	$14, %r13d
    sete	%cl
    andl	$61440, %eax                    # imm = 0xF000
    cmpl	$4096, %eax                     # imm = 0x1000
    setne	%al
    testb	%al, %cl
    jne	.LBB4_16
# %bb.8:                                # %bb.section_names
    movq	64(%r14), %rcx
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbx, %r8
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB4_16
# %bb.9:                                # %next.530
    xorl	%eax, %eax
    cmpq	$3, 8(%rbx)
    sete	%al
    jmp	.LBB4_17
.LBB4_16:
    xorl	%eax, %eax
.LBB4_17:
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
.Lfunc_end4:
    .size	asmx_validate_native_elf, .Lfunc_end4-asmx_validate_native_elf
                                        # -- End function
    .type	native_elf_machine,@object      # @native_elf_machine
    .section	.rodata,"a",@progbits
    .globl	native_elf_machine
native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"
    .size	native_elf_machine, 32

    .type	native_elf_layout,@object       # @native_elf_layout
    .globl	native_elf_layout
native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"
    .size	native_elf_layout, 64

    .section	".note.GNU-stack","",@progbits
