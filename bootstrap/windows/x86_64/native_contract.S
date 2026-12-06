    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_native_indirect_name;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_native_indirect_name:              # @asmx_native_indirect_name
# %bb.0:                                # %entry
    movq	%rdx, %rax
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rdx)
    leaq	native_indirect_name(%rip), %rdx
    movq	%rax, %r8
    xorl	%r9d, %r9d
    jmp	asmx_render                     # TAILCALL
                                        # -- End function
    .def	asmx_register_native_indirect;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_register_native_indirect:          # @asmx_register_native_indirect
.seh_proc asmx_register_native_indirect
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%rcx, %rdi
    .p2align	4
.LBB1_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %eax
    testl	%eax, %eax
    je	.LBB1_9
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB1_1 Depth=1
    cmpl	$61, %eax
    je	.LBB1_4
# %bb.3:                                # %next.28
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%rdi
    jmp	.LBB1_1
.LBB1_4:                                # %bb.parse
    movq	%rdx, %rsi
    movq	%r8, %r14
    leaq	4096(%r8), %rbx
    movb	$0, (%rdi)
    movq	%rbx, %rdx
    callq	asmx_literal
    movb	$61, (%rdi)
    movl	$1, %ebp
    testq	%rax, %rax
    je	.LBB1_10
# %bb.5:                                # %next.43
    movq	(%rbx), %r15
    testq	%r15, %r15
    jle	.LBB1_10
# %bb.6:                                # %next.49
    incq	%rdi
    movq	%rdi, %rcx
    callq	strlen
    cmpq	$3999, %rax                     # imm = 0xF9F
    ja	.LBB1_10
# %bb.7:                                # %next.58
    incq	%rax
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 32(%rsp)
    movzwl	%r15w, %ecx
    movzbl	32(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	40(%rsp), %ecx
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
    movq	%xmm2, 4096(%r14)
    leaq	native_indirect_name(%rip), %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    movq	%rax, %r15
    callq	asmx_render
    movb	$61, (%rax)
    leaq	1(%rax), %rcx
    movq	%rdi, %rdx
    movq	%r15, %r8
    callq	memcpy
    movl	$1, %ebp
    movq	%r14, %rcx
    movl	$1, %edx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_register_native_signature
    testl	%eax, %eax
    jne	.LBB1_10
# %bb.8:                                # %next.88
    movq	16(%rsi), %rax
    movq	$3, 8(%rax)
    xorl	%ebp, %ebp
    jmp	.LBB1_10
.LBB1_9:                                # %common.ret.loopexit
    movl	$1, %ebp
.LBB1_10:                               # %common.ret
    movl	%ebp, %eax
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_find_native_external_data;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_find_native_external_data  # -- Begin function asmx_find_native_external_data
    .p2align	4
asmx_find_native_external_data:         # @asmx_find_native_external_data
.seh_proc asmx_find_native_external_data
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rdx, %rdi
    movq	%rcx, %rbx
    addq	$56, %rdi
    xorl	%esi, %esi
    .p2align	4
.LBB2_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rdi), %rdi
    testq	%rdi, %rdi
    je	.LBB2_4
# %bb.2:                                # %next.100
                                        #   in Loop: Header=BB2_1 Depth=1
    movq	8(%rdi), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_1
# %bb.3:                                # %bb.found
    movq	%rdi, %rsi
.LBB2_4:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_register_native_external_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_register_native_external_data:     # @asmx_register_native_external_data
.seh_proc asmx_register_native_external_data
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    callq	asmx_is_identifier
    movl	$1, %ebx
    testq	%rax, %rax
    je	.LBB3_6
# %bb.1:                                # %next.121
    addq	$56, %rsi
    movq	%rsi, %r14
    .p2align	4
.LBB3_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %r14
    testq	%r14, %r14
    je	.LBB3_4
# %bb.3:                                # %next.100.i
                                        #   in Loop: Header=BB3_2 Depth=1
    movq	8(%r14), %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB3_2
    jmp	.LBB3_6
.LBB3_4:                                # %next.128
    movl	$24, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB3_6
# %bb.5:                                # %next.132
    movq	(%rsi), %rcx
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
    movd	%edi, %xmm2
    movq	%rdi, %xmm3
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
    movq	%xmm1, (%rsi)
    xorl	%ebx, %ebx
.LBB3_6:                                # %common.ret
    movl	%ebx, %eax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_get_native_signature;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_get_native_signature       # -- Begin function asmx_get_native_signature
    .p2align	4
asmx_get_native_signature:              # @asmx_get_native_signature
.seh_proc asmx_get_native_signature
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB4_1
# %bb.3:                                # %next.156
    movq	(%rax), %rax
    addq	$-40, %rax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
.LBB4_1:
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_register_native_signature;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_register_native_signature:         # @asmx_register_native_signature
.seh_proc asmx_register_native_signature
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rsi
    xorl	%r14d, %r14d
    movl	$1, %edi
    .p2align	4
.LBB5_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx,%r14), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_8
# %bb.3:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    movzbl	1(%rcx,%r14), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.4:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_9
# %bb.5:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    movzbl	2(%rcx,%r14), %eax
    testl	%eax, %eax
    je	.LBB5_24
# %bb.6:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	.LBB5_10
# %bb.7:                                # %next.176.2
                                        #   in Loop: Header=BB5_1 Depth=1
    addq	$3, %r14
    cmpq	$3801, %r14                     # imm = 0xED9
    jne	.LBB5_1
    jmp	.LBB5_24
.LBB5_8:                                # %bb.allocatesplitsplit
    movq	%r9, %r12
    movl	%edx, %ebp
    movq	%rcx, %r15
    leaq	(%rcx,%r14), %r13
    jmp	.LBB5_11
.LBB5_9:                                # %next.176.bb.allocatesplit_crit_edge
    movq	%r9, %r12
    movl	%edx, %ebp
    movq	%rcx, %r15
    leaq	(%rcx,%r14), %r13
    incq	%r13
    incq	%r14
    jmp	.LBB5_11
.LBB5_10:                               # %next.176.1.bb.allocate_crit_edge
    movq	%r9, %r12
    movl	%edx, %ebp
    movq	%rcx, %r15
    leaq	(%r14,%rcx), %r13
    addq	$2, %r13
    addq	$2, %r14
.LBB5_11:                               # %bb.allocate
    leaq	41(%r14), %rdx
    movl	$1, %ecx
    callq	calloc
    testq	%rax, %rax
    je	.LBB5_24
# %bb.12:                               # %next.190
    movq	%rax, %rbx
    incq	%r13
    movq	%r13, %rcx
    movq	%rax, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_15
# %bb.13:                               # %next.202
    cmpq	$8, (%rbx)
    jbe	.LBB5_16
    jmp	.LBB5_14
.LBB5_15:                               # %bb.typed
    movq	%r13, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    callq	asmx_parse_native_contract
    testq	%rax, %rax
    je	.LBB5_14
.LBB5_16:                               # %bb.name
    leaq	40(%rbx), %r12
    movq	%r12, %rcx
    movq	%r15, %rdx
    movq	%r14, %r8
    callq	memcpy
    movq	%r12, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB5_14
# %bb.17:                               # %next.231
    movq	%r12, %rcx
    movq	%rsi, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB5_19
# %bb.18:                               # %asmx_get_native_signature.exit
    cmpq	$40, (%rax)
    jne	.LBB5_14
.LBB5_19:                               # %next.238
    movq	%r12, %rcx
    movq	%rsi, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB5_14
# %bb.20:                               # %next.245
    testl	%ebp, %ebp
    je	.LBB5_21
# %bb.22:                               # %bb.declaration
    movq	$2, 8(%rbx)
    movq	16(%rsi), %rax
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
    movq	%xmm1, 32(%rbx)
    movd	%ebx, %xmm1
    movq	%rbx, %xmm2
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
    movq	%xmm1, 16(%rsi)
    jmp	.LBB5_23
.LBB5_14:                               # %bb.release
    movq	%rbx, %rcx
    callq	free
.LBB5_24:                               # %common.ret
    movl	%edi, %eax
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB5_21:                               # %next.247
    movq	8(%rsi), %rax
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
    movq	%xmm0, 8(%rsi)
.LBB5_23:                               # %common.ret
    xorl	%edi, %edi
    jmp	.LBB5_24
    .seh_endproc
                                        # -- End function
    .def	asmx_native_call_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_call_symbol         # -- Begin function asmx_native_call_symbol
    .p2align	4
asmx_native_call_symbol:                # @asmx_native_call_symbol
# %bb.0:                                # %entry
    movq	%rcx, %rax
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
                                        # -- End function
    .def	asmx_get_native_call_signature;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_get_native_call_signature  # -- Begin function asmx_get_native_call_signature
    .p2align	4
asmx_get_native_call_signature:         # @asmx_get_native_call_signature
.seh_proc asmx_get_native_call_signature
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rax
    .p2align	4
.LBB7_1:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %r8d
    testl	%r8d, %r8d
    je	.LBB7_9
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB7_1 Depth=1
    cmpl	$64, %r8d
    je	.LBB7_4
# %bb.3:                                # %next.279.i
                                        #   in Loop: Header=BB7_1 Depth=1
    incq	%rax
    jmp	.LBB7_1
.LBB7_4:                                # %bb.check_p.i
    movzbl	1(%rax), %r8d
    andb	$-33, %r8b
    cmpb	$80, %r8b
    jne	.LBB7_12
# %bb.5:                                # %next.289.i
    movzbl	2(%rax), %r8d
    andb	$-33, %r8b
    cmpb	$76, %r8b
    jne	.LBB7_12
# %bb.6:                                # %next.297.i
    movzbl	3(%rax), %r8d
    andb	$-33, %r8b
    cmpb	$84, %r8b
    jne	.LBB7_12
# %bb.7:                                # %next.305.i
    cmpb	$0, 4(%rax)
    jne	.LBB7_12
# %bb.8:                                # %next.309.i
    movb	$0, (%rax)
.LBB7_9:                                # %asmx_native_call_symbol.exit
    testq	%rcx, %rcx
    je	.LBB7_12
# %bb.10:                               # %next.321
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB7_12
# %bb.11:                               # %next.156.i
    movq	(%rax), %rax
    addq	$-40, %rax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
.LBB7_12:
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_indirect_name            # @native_indirect_name
native_indirect_name:
    .asciz	"__asmx_indirect_#0"

