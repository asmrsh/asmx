    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	function_write;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	function_write                  # -- Begin function function_write
    .p2align	4
function_write:                         # @function_write
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	asmx_begin_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_begin_function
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
.LCPI1_1:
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
.LCPI1_2:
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
.LCPI1_3:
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
.LCPI1_4:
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
.LCPI1_5:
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
    .text
    .globl	asmx_begin_function
    .p2align	4
asmx_begin_function:                    # @asmx_begin_function
.seh_proc asmx_begin_function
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
    subq	$264, %rsp                      # imm = 0x108
    .seh_stackalloc 264
    movdqa	%xmm12, 240(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm12, 240
    movdqa	%xmm11, 224(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 224
    movdqa	%xmm10, 208(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 208
    movdqa	%xmm9, 192(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 192
    movdqa	%xmm8, 176(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 176
    movdqa	%xmm7, 160(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 160
    movapd	%xmm6, 144(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 144
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rbx
    movq	%rdx, 128(%rsp)                 # 8-byte Spill
    movq	%rcx, %r15
    movq	(%rcx), %r14
    movq	8(%rcx), %r13
    movq	16(%rcx), %rdi
    leaq	104(%r8), %r9
    leaq	120(%r8), %rax
    movq	%rax, 32(%rsp)
    movq	%rdi, %rcx
    movl	%r14d, %edx
    movl	$1, %r8d
    callq	asmx_reference_function
    testl	%eax, %eax
    je	.LBB1_42
# %bb.1:                                # %next.40
    movq	368(%rsp), %rcx
    movq	%rbx, 120(%rsp)                 # 8-byte Spill
    movq	(%rbx), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movzbl	(%rsi), %ebp
    movzbl	3(%rsi), %eax
    movb	%al, 79(%rsp)                   # 1-byte Spill
    testq	%rcx, %rcx
    movq	%r15, 104(%rsp)                 # 8-byte Spill
    je	.LBB1_4
# %bb.2:                                # %next.48
    movq	%rcx, %r12
    callq	asmx_target_class
    movl	%eax, %eax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    jmp	.LBB1_5
.LBB1_4:
    movq	%rcx, %r12
    movq	$0, 112(%rsp)                   # 8-byte Folded Spill
.LBB1_5:                                # %bb.output
    movq	376(%rsp), %r15
    leaq	8192(%r15), %rax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    leaq	8224(%r15), %rbx
    cmpq	$13, %r13
    setae	%al
    cmpb	$0, 79(%rsp)                    # 1-byte Folded Reload
    setne	%dl
    andb	%al, %dl
    movq	%r13, %rcx
    movzbl	%dl, %r13d
    testb	%r13b, %r13b
    movq	%rcx, 80(%rsp)                  # 8-byte Spill
    je	.LBB1_7
# %bb.6:
    leaq	function_void(%rip), %rax
    leaq	function_empty(%rip), %rcx
    jmp	.LBB1_8
.LBB1_7:                                # %next.66
    movq	%rbx, 32(%rsp)
    movq	%rbp, %rdx
    movq	112(%rsp), %r8                  # 8-byte Reload
    movq	%r12, %r9
    callq	asmx_llvm_contract
    movq	(%rbx), %rcx
.LBB1_8:                                # %bb.function_header_text
    cmpq	$0, 128(%rsp)                   # 8-byte Folded Reload
    leaq	function_define(%rip), %rdx
    leaq	function_declare(%rip), %r8
    cmoveq	%rdx, %r8
    movd	%r8d, %xmm0
    movq	%r8, %xmm1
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
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI1_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm7, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm2, %xmm5                    # xmm5 = xmm2[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI1_2(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm4
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm8, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI1_3(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm9, %xmm2
    movd	%edx, %xmm1
    psllq	$48, %xmm1
    movdqa	%xmm9, %xmm3
    pandn	%xmm1, %xmm3
    por	%xmm2, %xmm3
    pand	.LCPI1_4(%rip), %xmm3
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm3, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%r15)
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%r15)
    leaq	function_header(%rip), %rdx
    movq	%r15, %rcx
    leaq	8192(%r15), %r8
    movq	%rdi, %r9
    callq	asmx_render
    testq	%r13, %r13
    je	.LBB1_10
# %bb.9:                                # %next.108
    movq	%rax, %rdi
    movq	80(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_llvm_type
    movzbl	79(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm0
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
    movdqu	%xmm0, 8192(%r15)
    leaq	function_wide_result(%rip), %rdx
    movq	%rdi, %rcx
    leaq	8192(%r15), %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB1_10:                               # %bb.finish_header
    movq	%r15, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB1_42
# %bb.11:                               # %next.133
    movq	%rbx, 136(%rsp)                 # 8-byte Spill
    movq	%rsi, 80(%rsp)                  # 8-byte Spill
    movb	$0, 2(%rsi)
    testq	%r14, %r14
    je	.LBB1_25
# %bb.12:                               # %next.142.lr.ph
    movzbl	79(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm10
    movq	104(%rsp), %rax                 # 8-byte Reload
    leaq	24(%rax), %rsi
    xorl	%edi, %edi
    movdqa	.LCPI1_5(%rip), %xmm11          # xmm11 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI1_4(%rip), %xmm12          # xmm12 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB1_16
    .p2align	4
.LBB1_13:                               # %bb.direct
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	136(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rbx, %rcx
    movq	%rbp, %rdx
    movq	112(%rsp), %r8                  # 8-byte Reload
    movq	368(%rsp), %r9
    callq	asmx_llvm_contract
    movq	376(%rsp), %rbx
    movq	8232(%rbx), %rcx
    movq	%rcx, %xmm1
    movd	%eax, %xmm0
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
    punpckldq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm2, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    andpd	%xmm6, %xmm5
    andpd	%xmm6, %xmm4
    packuswb	%xmm5, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    psrlq	$40, %xmm1
    psrlq	$48, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    pand	%xmm11, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm1              # xmm1 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm11, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    pand	%xmm12, %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%rbx)
    leaq	function_parameter(%rip), %rdx
    movq	96(%rsp), %r8                   # 8-byte Reload
.LBB1_14:                               # %bb.parameter_text
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	%r15, %rcx
    movq	%r12, %r9
    callq	asmx_render
    movq	%rbx, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    movq	%rbx, %r15
    je	.LBB1_42
.LBB1_15:                               # %bb.advance
                                        #   in Loop: Header=BB1_16 Depth=1
    incq	%rdi
    addq	$16, %rsi
    cmpq	%rdi, %r14
    je	.LBB1_25
.LBB1_16:                               # %next.142
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %r12
    movq	8(%rsi), %rbx
    cmpb	$3, %bpl
    jne	.LBB1_20
# %bb.17:                               # %next.155
                                        #   in Loop: Header=BB1_16 Depth=1
    cmpq	$6, %rbx
    jbe	.LBB1_19
# %bb.18:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	384(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%r12, %rdx
    movq	%rdi, %r8
    movq	80(%rsp), %r9                   # 8-byte Reload
    callq	asmx_n64_parameter
    testl	%eax, %eax
    je	.LBB1_15
    jmp	.LBB1_42
    .p2align	4
.LBB1_19:                               # %next.159
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	80(%rsp), %rax                  # 8-byte Reload
    incb	2(%rax)
.LBB1_20:                               # %bb.ordinary
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	%rdi, %rax
    orq	%r13, %rax
    je	.LBB1_22
# %bb.21:                               # %next.172
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	%r15, %rcx
    leaq	function_comma(%rip), %rdx
    movq	96(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r15
.LBB1_22:                               # %bb.parameter_type
                                        #   in Loop: Header=BB1_16 Depth=1
    cmpq	$13, %rbx
    jb	.LBB1_13
# %bb.23:                               # %bb.parameter_type
                                        #   in Loop: Header=BB1_16 Depth=1
    cmpb	$0, 79(%rsp)                    # 1-byte Folded Reload
    je	.LBB1_13
# %bb.24:                               # %next.187
                                        #   in Loop: Header=BB1_16 Depth=1
    movq	96(%rsp), %r8                   # 8-byte Reload
    movq	%xmm10, (%r8)
    leaq	function_wide_parameter(%rip), %rdx
    movq	376(%rsp), %rbx
    jmp	.LBB1_14
.LBB1_25:                               # %bb.finish_parameters
    cmpq	$0, 128(%rsp)                   # 8-byte Folded Reload
    je	.LBB1_28
# %bb.26:                               # %bb.finish_declaration
    leaq	function_declaration_end(%rip), %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    sete	%al
    jmp	.LBB1_43
.LBB1_28:                               # %next.244
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB1_42
# %bb.29:                               # %next.247
    movq	%rax, %rbp
    movd	%ebp, %xmm0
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	120(%rsp), %rsi                 # 8-byte Reload
    movq	%xmm0, 8(%rsi)
    leaq	48(%rsi), %rcx
    callq	asmx_host_graph_block
    testq	%rax, %rax
    je	.LBB1_42
# %bb.30:                               # %next.257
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pshufd	$68, %xmm0, %xmm0               # xmm0 = xmm0[0,1,0,1]
    movdqu	%xmm0, 72(%rsi)
    leaq	function_entry(%rip), %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    sete	%al
    je	.LBB1_43
# %bb.31:                               # %next.257
    testq	%r14, %r14
    movq	104(%rsp), %rcx                 # 8-byte Reload
    je	.LBB1_43
# %bb.32:                               # %next.276.lr.ph
    movq	392(%rsp), %rsi
    leaq	8240(%r15), %r12
    addq	$24, %rcx
    leaq	function_argument(%rip), %rbx
    movdqa	.LCPI1_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB1_35
.LBB1_33:                               # %bb.save_vector
                                        #   in Loop: Header=BB1_35 Depth=1
    movq	%rsi, 64(%rsp)
    movq	384(%rsp), %rax
    movq	%rax, 56(%rsp)
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	%rdx, 40(%rsp)
    movq	$1, 32(%rsp)
    movq	%rdi, %rcx
    movq	%r15, %rdx
    movq	%r12, %r8
    movq	%r13, %r9
    callq	asmx_receive_vector
    testl	%eax, %eax
    jne	.LBB1_42
.LBB1_34:                               # %bb.advance_save
                                        #   in Loop: Header=BB1_35 Depth=1
    movq	104(%rsp), %rcx                 # 8-byte Reload
    addq	$16, %rcx
    xorl	%eax, %eax
    decq	%r14
    je	.LBB1_43
.LBB1_35:                               # %next.276
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rcx), %r15
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    movq	8(%rcx), %rdi
    movq	%r12, %rcx
    movq	%rbx, %rdx
    movq	96(%rsp), %r8                   # 8-byte Reload
    movq	%r15, %r9
    callq	asmx_render
    movq	120(%rsp), %rdx                 # 8-byte Reload
    movq	16(%rdx), %r13
    leaq	1(%r13), %rax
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
    pand	%xmm8, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm8, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm9, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm9, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	%xmm10, %xmm1
    shrq	$56, %rax
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rdx)
    cmpq	$6, %rdi
    ja	.LBB1_33
# %bb.36:                               # %next.308
                                        #   in Loop: Header=BB1_35 Depth=1
    movq	%r15, %rcx
    movq	%rsi, %r8
    callq	asmx_write_register
    testq	%rax, %rax
    je	.LBB1_42
# %bb.37:                               # %next.317
                                        #   in Loop: Header=BB1_35 Depth=1
    movq	%r13, 32(%rsp)
    movq	$0, 40(%rsp)
    movq	376(%rsp), %rcx
    movq	%rbx, %r13
    movq	%rbp, %rbx
    movq	%rsi, %rbp
    movq	96(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %rdx
    movq	%rdi, %r8
    movq	%r12, %r9
    callq	asmx_render_cast
    movq	%rax, %rcx
    leaq	function_argument_store(%rip), %rdx
    movq	%rsi, %r8
    movq	%rbp, %rsi
    movq	%rbx, %rbp
    movq	%r13, %rbx
    movq	%r15, %r9
    callq	asmx_render
    movq	376(%rsp), %rcx
    movq	%rbp, %rdx
    callq	fputs
    cmpl	$-1, %eax
    jne	.LBB1_34
.LBB1_42:
    movb	$1, %al
.LBB1_43:                               # %common.ret
    movzbl	%al, %eax
    movaps	144(%rsp), %xmm6                # 16-byte Reload
    movaps	160(%rsp), %xmm7                # 16-byte Reload
    movaps	176(%rsp), %xmm8                # 16-byte Reload
    movaps	192(%rsp), %xmm9                # 16-byte Reload
    movaps	208(%rsp), %xmm10               # 16-byte Reload
    movaps	224(%rsp), %xmm11               # 16-byte Reload
    movaps	240(%rsp), %xmm12               # 16-byte Reload
    .seh_startepilogue
    addq	$264, %rsp                      # imm = 0x108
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
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_vector_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_vector_return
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
.LCPI2_4:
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
    .globl	asmx_emit_vector_return
    .p2align	4
asmx_emit_vector_return:                # @asmx_emit_vector_return
.seh_proc asmx_emit_vector_return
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
    movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdx
    movq	16(%r8), %rdi
    leaq	1(%rdi), %rax
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm2
    psrlq	$8, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movdqa	224(%rsp), %xmm0
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm2
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI2_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%ecx, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm1
    por	%xmm2, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI2_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%r8)
    movdqu	%xmm0, 40(%rsp)
    movq	%r9, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	asmx_send_vector
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	.LBB2_5
# %bb.1:                                # %next.410
    movq	216(%rsp), %rbx
    movq	208(%rsp), %r12
    movq	8(%r14), %r14
    movzbl	(%r15), %r13d
    movzbl	3(%r15), %ebp
    testq	%r12, %r12
    je	.LBB2_2
# %bb.3:                                # %next.418
    movq	%r12, %rcx
    callq	asmx_target_class
    movl	%eax, %r8d
    jmp	.LBB2_4
.LBB2_2:
    xorl	%r8d, %r8d
.LBB2_4:                                # %bb.render
    leaq	8192(%rbx), %r15
    leaq	8224(%rbx), %rax
    movq	%rax, 32(%rsp)
    movq	%rsi, %rcx
    movq	%r13, %rdx
    movq	%r12, %r9
    callq	asmx_llvm_contract
    movq	%rdi, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 64(%rsp)
    movzwl	%di, %ecx
    movzbl	64(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	72(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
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
    movdqu	%xmm0, 8192(%rbx)
    movzbl	%bpl, %eax
    testb	%al, %al
    leaq	function_vector_indirect(%rip), %rdx
    leaq	function_vector_return(%rip), %rcx
    cmoveq	%rcx, %rdx
    movq	%rax, 8208(%rbx)
    cmpq	$13, %rsi
    cmovbq	%rcx, %rdx
    movq	%rbx, %rcx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
.LBB2_5:                                # %common.ret
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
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
    .seh_endproc
                                        # -- End function
    .def	asmx_finish_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_finish_function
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
    .globl	asmx_finish_function
    .p2align	4
asmx_finish_function:                   # @asmx_finish_function
.seh_proc asmx_finish_function
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movl	$1, %eax
    testq	%rdx, %rdx
    je	.LBB3_10
# %bb.1:                                # %next.479
    cmpq	$0, 96(%rcx)
    jne	.LBB3_10
# %bb.2:                                # %next.483
    movq	%r8, %rdi
    movq	%rcx, %r14
    leaq	48(%rcx), %rsi
    movq	%rsi, %rcx
    callq	asmx_host_graph_validate
    cmpq	$1, %rax
    jne	.LBB3_8
# %bb.3:                                # %next.492
    movq	8(%r14), %rbx
    leaq	function_end(%rip), %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB3_9
# %bb.4:                                # %next.502
    movq	%rbx, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    jne	.LBB3_9
# %bb.5:                                # %next.509
    movq	(%r14), %rdx
    movl	$8192, %r9d                     # imm = 0x2000
    movq	%rbx, %rcx
    movq	%rdi, %r8
    callq	asmx_host_copy_stream
    testl	%eax, %eax
    jne	.LBB3_9
# %bb.6:                                # %next.521
    movq	%rbx, %rcx
    callq	fclose
    testl	%eax, %eax
    movl	$1, %eax
    jne	.LBB3_10
# %bb.7:                                # %next.526
    movq	%r14, %rdi
    movq	$0, 8(%r14)
    movq	%r14, %rcx
    callq	asmx_clear_defined
    leaq	24(%r14), %rcx
    movl	$8, %edx
    callq	asmx_symbols_discard
    addq	$88, %rdi
    movl	$16, %edx
    movq	%rdi, %rcx
    callq	asmx_symbols_discard
    movq	%rsi, %rcx
    callq	asmx_host_graph_discard
    xorl	%eax, %eax
    jmp	.LBB3_10
.LBB3_8:                                # %bb.graph_error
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 128(%r14)
.LBB3_9:                                # %common.ret
    movl	$1, %eax
.LBB3_10:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	function_define                 # @function_define
function_define:
    .asciz	"define"

    .globl	function_declare                # @function_declare
function_declare:
    .asciz	"declare"

    .globl	function_void                   # @function_void
function_void:
    .asciz	"void"

    .globl	function_empty                  # @function_empty
function_empty:
    .zero	1

    .globl	function_header                 # @function_header
function_header:
    .asciz	"#b #c#d @#s("

    .globl	function_parameter              # @function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"

    .globl	function_wide_parameter         # @function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"

    .globl	function_wide_result            # @function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"

    .globl	function_comma                  # @function_comma
function_comma:
    .asciz	", "

    .globl	function_declaration_end        # @function_declaration_end
function_declaration_end:
    .asciz	")\n"

    .globl	function_entry                  # @function_entry
function_entry:
    .asciz	") {\nentry:\n"

    .globl	function_end                    # @function_end
function_end:
    .asciz	"}\n"

    .globl	function_argument               # @function_argument
function_argument:
    .asciz	"%a.#s"

    .globl	function_argument_store         # @function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	function_vector_return          # @function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"

    .globl	function_vector_indirect        # @function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"

