    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function malloc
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
    .globl	malloc
    .type	malloc,@function
malloc:                                 # @malloc
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$16, %rsp
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$-17, %rdi
    jbe	.LBB0_2
# %bb.1:
    xorl	%r15d, %r15d
    jmp	.LBB0_4
.LBB0_2:                                # %next.7
    movq	%rdi, %r14
    addq	$16, %r14
    movq	$0, (%rsp)
    xorl	%r15d, %r15d
    movl	$4, %edi
    movl	$3, %ecx
    movl	$34, %r8d
    xorl	%esi, %esi
    movq	%r14, %rdx
    movq	$-1, %r9
    callq	asmx_linux_call@PLT
    movq	%rax, %rbx
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    jne	.LBB0_4
# %bb.3:                                # %next.21
    movd	%r14d, %xmm0
    movq	%r14, %xmm1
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
    movq	%xmm0, (%rbx)
    addq	$16, %rbx
    movq	%rbx, %r15
.LBB0_4:                                # %common.ret
    movq	%r15, %rax
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	malloc, .-malloc
    .cfi_endproc
                                        # -- End function
    .globl	free                            # -- Begin function free
    .type	free,@function
free:                                   # @free
    .cfi_startproc
# %bb.0:                                # %entry
    testq	%rdi, %rdi
    je	.LBB1_2
# %bb.1:                                # %next.32
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rdi, %rsi
    movq	-16(%rdi), %rdx
    addq	$-16, %rsi
    movq	$0, (%rsp)
    movl	$5, %edi
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    popq	%rax
    .cfi_def_cfa_offset 8
.LBB1_2:                                # %bb.done
    retq
    .size	free, .-free
    .cfi_endproc
                                        # -- End function
    .globl	asmx_size_product               # -- Begin function asmx_size_product
    .type	asmx_size_product,@function
asmx_size_product:                      # @asmx_size_product
# %bb.0:                                # %entry
    movq	%rdi, %rcx
    shrq	$32, %rcx
    movq	%rsi, %rax
    shrq	$32, %rax
    testq	%rcx, %rcx
    setne	%dl
    testq	%rax, %rax
    setne	%r8b
    testb	%dl, %r8b
    jne	.LBB2_1
# %bb.2:                                # %next.57
    movl	%edi, %r8d
    movl	%esi, %edx
    imulq	%rdx, %rcx
    imulq	%r8, %rax
    movq	%rcx, %r9
    orq	%rax, %r9
    shrq	$32, %r9
    jne	.LBB2_1
# %bb.3:                                # %next.77
    imulq	%r8, %rdx
    shrq	$32, %rdx
    addq	%rax, %rcx
    addq	%rdx, %rcx
    shrq	$32, %rcx
    imulq	%rdi, %rsi
    xorl	%eax, %eax
    testq	%rcx, %rcx
    cmoveq	%rsi, %rax
    retq
.LBB2_1:
    xorl	%eax, %eax
    retq
    .size	asmx_size_product, .-asmx_size_product
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function calloc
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
    .globl	calloc
    .type	calloc,@function
calloc:                                 # @calloc
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rax
    shrq	$32, %rax
    movq	%rsi, %rcx
    shrq	$32, %rcx
    testq	%rax, %rax
    setne	%dl
    testq	%rcx, %rcx
    setne	%r8b
    testb	%dl, %r8b
    jne	.LBB3_4
# %bb.2:                                # %next.57.i
    movl	%edi, %r8d
    movl	%esi, %edx
    imulq	%rdx, %rax
    imulq	%r8, %rcx
    movq	%rax, %r9
    orq	%rcx, %r9
    shrq	$32, %r9
    jne	.LBB3_4
# %bb.3:                                # %next.77.i
    imulq	%r8, %rdx
    shrq	$32, %rdx
    addq	%rcx, %rax
    addq	%rdx, %rax
    shrq	$32, %rax
    movq	%rsi, %rcx
    imulq	%rdi, %rcx
    xorl	%ebx, %ebx
    testq	%rax, %rax
    cmoveq	%rcx, %rbx
    testq	%rdi, %rdi
    jne	.LBB3_5
    jmp	.LBB3_7
.LBB3_4:
    xorl	%ebx, %ebx
    testq	%rdi, %rdi
    je	.LBB3_7
.LBB3_5:                                # %asmx_size_product.exit
    testq	%rsi, %rsi
    je	.LBB3_7
# %bb.6:                                # %asmx_size_product.exit
    testq	%rbx, %rbx
    je	.LBB3_8
.LBB3_7:                                # %next.116
    cmpq	$-17, %rbx
    jbe	.LBB3_10
.LBB3_8:
    xorl	%eax, %eax
.LBB3_9:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.LBB3_10:                               # %next.7.i
    .cfi_def_cfa_offset 32
    addq	$16, %rbx
    movq	$0, (%rsp)
    movl	$4, %edi
    movl	$3, %ecx
    movl	$34, %r8d
    xorl	%esi, %esi
    movq	%rbx, %rdx
    movq	$-1, %r9
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    testl	%ecx, %ecx
    jne	.LBB3_9
# %bb.11:                               # %next.21.i
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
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
    movq	%xmm0, (%r14)
    addq	$16, %r14
    movq	%r14, %rax
    jmp	.LBB3_9
    .size	calloc, .-calloc
    .cfi_endproc
                                        # -- End function
    .globl	memcpy                          # -- Begin function memcpy
    .type	memcpy,@function
memcpy:                                 # @memcpy
# %bb.0:                                # %entry
    movq	%rdi, %rax
    testq	%rdx, %rdx
    je	.LBB4_8
# %bb.1:                                # %next.130.preheader
    movl	%edx, %ecx
    andl	$3, %ecx
    cmpq	$4, %rdx
    jae	.LBB4_3
# %bb.2:
    xorl	%edi, %edi
    jmp	.LBB4_6
.LBB4_3:                                # %next.130.preheader.new
    andq	$-4, %rdx
    xorl	%edi, %edi
    .p2align	4
.LBB4_4:                                # %next.130
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%rdi), %r8d
    movb	%r8b, (%rax,%rdi)
    movzbl	1(%rsi,%rdi), %r8d
    movb	%r8b, 1(%rax,%rdi)
    movzbl	2(%rsi,%rdi), %r8d
    movb	%r8b, 2(%rax,%rdi)
    movzbl	3(%rsi,%rdi), %r8d
    movb	%r8b, 3(%rax,%rdi)
    addq	$4, %rdi
    cmpq	%rdi, %rdx
    jne	.LBB4_4
# %bb.5:                                # %bb.done.loopexit.unr-lcssa
    testq	%rcx, %rcx
    je	.LBB4_8
.LBB4_6:                                # %next.130.epil.preheader
    leaq	(%rdi,%rax), %rdx
    addq	%rdi, %rsi
    .p2align	4
.LBB4_7:                                # %next.130.epil
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi), %edi
    movb	%dil, (%rdx)
    incq	%rdx
    incq	%rsi
    decq	%rcx
    jne	.LBB4_7
.LBB4_8:                                # %bb.done
    retq
    .size	memcpy, .-memcpy
                                        # -- End function
    .globl	memset                          # -- Begin function memset
    .type	memset,@function
memset:                                 # @memset
# %bb.0:                                # %entry
    movq	%rdi, %rax
    testq	%rdx, %rdx
    je	.LBB5_8
# %bb.1:                                # %next.149.lr.ph
    movl	%edx, %ecx
    andl	$7, %ecx
    cmpq	$8, %rdx
    jae	.LBB5_3
# %bb.2:
    xorl	%edi, %edi
    jmp	.LBB5_6
.LBB5_3:                                # %next.149.lr.ph.new
    andq	$-8, %rdx
    xorl	%edi, %edi
    .p2align	4
.LBB5_4:                                # %next.149
                                        # =>This Inner Loop Header: Depth=1
    movb	%sil, (%rax,%rdi)
    movb	%sil, 1(%rax,%rdi)
    movb	%sil, 2(%rax,%rdi)
    movb	%sil, 3(%rax,%rdi)
    movb	%sil, 4(%rax,%rdi)
    movb	%sil, 5(%rax,%rdi)
    movb	%sil, 6(%rax,%rdi)
    movb	%sil, 7(%rax,%rdi)
    addq	$8, %rdi
    cmpq	%rdi, %rdx
    jne	.LBB5_4
# %bb.5:                                # %bb.done.loopexit.unr-lcssa
    testq	%rcx, %rcx
    je	.LBB5_8
.LBB5_6:                                # %next.149.epil.preheader
    addq	%rax, %rdi
    .p2align	4
.LBB5_7:                                # %next.149.epil
                                        # =>This Inner Loop Header: Depth=1
    movb	%sil, (%rdi)
    incq	%rdi
    decq	%rcx
    jne	.LBB5_7
.LBB5_8:                                # %bb.done
    retq
    .size	memset, .-memset
                                        # -- End function
    .globl	strlen                          # -- Begin function strlen
    .type	strlen,@function
strlen:                                 # @strlen
# %bb.0:                                # %entry
    xorl	%eax, %eax
    .p2align	4
.LBB6_1:                                # %bb.loop
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rdi,%rax)
    leaq	1(%rax), %rax
    jne	.LBB6_1
# %bb.2:                                # %bb.done
    decq	%rax
    retq
    .size	strlen, .-strlen
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function strdup
.LCPI7_0:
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
    .globl	strdup
    .type	strdup,@function
strdup:                                 # @strdup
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
    movb	$1, %al
    xorl	%r13d, %r13d
    .p2align	4
.LBB7_1:                                # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    movl	%eax, %r12d
    cmpb	$0, (%rdi,%r13)
    leaq	1(%r13), %r13
    leal	1(%r12), %eax
    jne	.LBB7_1
# %bb.2:                                # %strlen.exit
    cmpq	$-17, %r13
    jbe	.LBB7_4
.LBB7_3:
    xorl	%ebx, %ebx
    jmp	.LBB7_5
.LBB7_4:                                # %next.7.i
    movq	%rdi, %rbp
    leaq	16(%r13), %r15
    movq	$0, (%rsp)
    xorl	%ebx, %ebx
    movl	$4, %edi
    movl	$3, %ecx
    movl	$34, %r8d
    xorl	%esi, %esi
    movq	%r15, %rdx
    movq	$-1, %r9
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    je	.LBB7_6
.LBB7_5:                                # %bb.done
    movq	%rbx, %rax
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
.LBB7_6:                                # %malloc.exit
    .cfi_def_cfa_offset 64
    movl	%r15d, %eax
    andl	$65280, %eax                    # imm = 0xFF00
    movzbl	%r15b, %ecx
    orl	%eax, %ecx
    movl	%r15d, %eax
    andl	$16711680, %eax                 # imm = 0xFF0000
    orl	%ecx, %eax
    movl	%r15d, %ecx
    andl	$-16777216, %ecx                # imm = 0xFF000000
    orl	%eax, %ecx
    movd	%ecx, %xmm0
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%r14)
    movq	%r14, %rbx
    addq	$16, %rbx
    je	.LBB7_3
# %bb.7:                                # %next.178
    testq	%r13, %r13
    je	.LBB7_5
# %bb.8:                                # %next.130.i.preheader
    leaq	-1(%r13), %rax
    cmpq	$3, %rax
    jae	.LBB7_11
# %bb.9:
    xorl	%eax, %eax
    jmp	.LBB7_14
.LBB7_11:                               # %next.130.i.preheader.new
    movq	%r13, %rcx
    andq	$-4, %rcx
    xorl	%eax, %eax
    .p2align	4
.LBB7_12:                               # %next.130.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp,%rax), %edx
    movb	%dl, 16(%r14,%rax)
    movzbl	1(%rbp,%rax), %edx
    movb	%dl, 17(%r14,%rax)
    movzbl	2(%rbp,%rax), %edx
    movb	%dl, 18(%r14,%rax)
    movzbl	3(%rbp,%rax), %edx
    movb	%dl, 19(%r14,%rax)
    addq	$4, %rax
    cmpq	%rax, %rcx
    jne	.LBB7_12
# %bb.13:                               # %bb.done.loopexit.unr-lcssa
    testb	$3, %r13b
    je	.LBB7_5
.LBB7_14:                               # %next.130.i.epil.preheader
    leaq	(%r14,%rax), %rcx
    addq	$16, %rcx
    addq	%rax, %rbp
    movzbl	%r12b, %eax
    andl	$3, %eax
    .p2align	4
.LBB7_15:                               # %next.130.i.epil
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp), %edx
    movb	%dl, (%rcx)
    incq	%rcx
    incq	%rbp
    decq	%rax
    jne	.LBB7_15
    jmp	.LBB7_5
    .size	strdup, .-strdup
    .cfi_endproc
                                        # -- End function
    .globl	strncmp                         # -- Begin function strncmp
    .type	strncmp,@function
strncmp:                                # @strncmp
# %bb.0:                                # %entry
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	.LBB8_6
# %bb.1:                                # %next.195.preheader
    decq	%rdx
    .p2align	4
.LBB8_2:                                # %next.195
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %ecx
    movzbl	(%rsi), %r8d
    cmpb	%r8b, %cl
    jne	.LBB8_5
# %bb.3:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    subq	$1, %rdx
    setb	%r8b
    testb	%cl, %cl
    je	.LBB8_6
# %bb.4:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    incq	%rsi
    incq	%rdi
    testb	%r8b, %r8b
    je	.LBB8_2
.LBB8_6:                                # %common.ret
    retq
.LBB8_5:                                # %bb.result
    movzbl	%cl, %eax
    movzbl	%r8b, %ecx
    subl	%ecx, %eax
    retq
    .size	strncmp, .-strncmp
                                        # -- End function
    .globl	strchr                          # -- Begin function strchr
    .type	strchr,@function
strchr:                                 # @strchr
# %bb.0:                                # %entry
    movq	%rdi, %rax
    movzbl	(%rdi), %ecx
    cmpb	%sil, %cl
    je	.LBB9_6
# %bb.1:                                # %next.224.preheader
    incq	%rax
    .p2align	4
.LBB9_2:                                # %next.224
                                        # =>This Inner Loop Header: Depth=1
    testb	%cl, %cl
    je	.LBB9_5
# %bb.3:                                # %bb.loop
                                        #   in Loop: Header=BB9_2 Depth=1
    movq	%rax, %rdx
    movzbl	(%rax), %ecx
    incq	%rax
    cmpb	%sil, %cl
    jne	.LBB9_2
# %bb.4:
    movq	%rdx, %rax
    retq
.LBB9_5:
    xorl	%eax, %eax
.LBB9_6:                                # %common.ret
    retq
    .size	strchr, .-strchr
                                        # -- End function
    .globl	strcspn                         # -- Begin function strcspn
    .type	strcspn,@function
strcspn:                                # @strcspn
# %bb.0:                                # %entry
    movzbl	(%rdi), %ecx
    testb	%cl, %cl
    je	.LBB10_1
# %bb.3:                                # %next.238.lr.ph
    movzbl	(%rsi), %edx
    incq	%rsi
    xorl	%eax, %eax
.LBB10_4:                               # %next.238
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB10_6 Depth 2
    movq	%rsi, %r8
    movl	%edx, %r9d
    cmpb	%cl, %dl
    je	.LBB10_2
    .p2align	4
.LBB10_6:                               # %next.224.i
                                        #   Parent Loop BB10_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    testb	%r9b, %r9b
    je	.LBB10_7
# %bb.5:                                # %bb.loop.i
                                        #   in Loop: Header=BB10_6 Depth=2
    movzbl	(%r8), %r9d
    incq	%r8
    cmpb	%cl, %r9b
    jne	.LBB10_6
    jmp	.LBB10_2
    .p2align	4
.LBB10_7:                               # %next.245
                                        #   in Loop: Header=BB10_4 Depth=1
    movzbl	1(%rax,%rdi), %ecx
    incq	%rax
    testb	%cl, %cl
    jne	.LBB10_4
    jmp	.LBB10_2
.LBB10_1:
    xorl	%eax, %eax
.LBB10_2:                               # %bb.done
    retq
    .size	strcspn, .-strcspn
                                        # -- End function
    .globl	strstr                          # -- Begin function strstr
    .type	strstr,@function
strstr:                                 # @strstr
# %bb.0:                                # %entry
    movq	%rdi, %rax
    movl	$2, %ecx
    movq	%rsi, %rdx
    .p2align	4
.LBB11_1:                               # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    decq	%rcx
    cmpb	$0, (%rdx)
    leaq	1(%rdx), %rdx
    jne	.LBB11_1
# %bb.2:                                # %strlen.exit
    cmpq	$1, %rcx
    jne	.LBB11_3
.LBB11_12:                              # %common.ret
    retq
.LBB11_3:                               # %bb.loop.preheader
    cmpb	$0, (%rax)
    je	.LBB11_4
# %bb.5:                                # %next.195.i.preheader.preheader
    movq	%rax, %rdx
    negq	%rcx
    xorl	%eax, %eax
.LBB11_6:                               # %next.195.i.preheader
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB11_7 Depth 2
    xorl	%edi, %edi
    .p2align	4
.LBB11_7:                               # %next.195.i
                                        #   Parent Loop BB11_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%rdx,%rdi), %r8d
    cmpb	(%rsi,%rdi), %r8b
    jne	.LBB11_11
# %bb.8:                                # %next.206.i
                                        #   in Loop: Header=BB11_7 Depth=2
    cmpq	%rdi, %rcx
    je	.LBB11_10
# %bb.9:                                # %next.206.i
                                        #   in Loop: Header=BB11_7 Depth=2
    incq	%rdi
    testb	%r8b, %r8b
    jne	.LBB11_7
    jmp	.LBB11_10
    .p2align	4
.LBB11_11:                              # %next.269
                                        #   in Loop: Header=BB11_6 Depth=1
    cmpb	$0, 1(%rdx)
    leaq	1(%rdx), %rdx
    jne	.LBB11_6
    jmp	.LBB11_12
.LBB11_10:                              # %bb.done.loopexit
    movq	%rdx, %rax
    retq
.LBB11_4:
    xorl	%eax, %eax
    retq
    .size	strstr, .-strstr
                                        # -- End function
    .globl	asmx_host_big_endian            # -- Begin function asmx_host_big_endian
    .type	asmx_host_big_endian,@function
asmx_host_big_endian:                   # @asmx_host_big_endian
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    callq	asmx_host_assets@PLT
    movzbl	36(%rax), %eax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
    .size	asmx_host_big_endian, .-asmx_host_big_endian
    .cfi_endproc
                                        # -- End function
    .globl	htonl                           # -- Begin function htonl
    .type	htonl,@function
htonl:                                  # @htonl
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movl	%edi, %ebx
    callq	asmx_host_assets@PLT
    cmpb	$0, 36(%rax)
    movl	%ebx, %eax
    bswapl	%eax
    cmovnel	%ebx, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	htonl, .-htonl
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
