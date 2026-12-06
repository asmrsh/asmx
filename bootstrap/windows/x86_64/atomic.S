    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	atomic_record;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	atomic_record                   # -- Begin function atomic_record
    .p2align	4
atomic_record:                          # @atomic_record
.seh_proc atomic_record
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
    cmpb	$0, (%rcx)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %rsi
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rsi,%rbx)
    leaq	(%rsi,%rbx), %rsi
    jne	.LBB0_2
.LBB0_4:
    xorl	%esi, %esi
.LBB0_5:                                # %common.ret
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
    .def	atomic_type;
    .scl	2;
    .type	32;
    .endef
    .globl	atomic_type                     # -- Begin function atomic_type
    .p2align	4
atomic_type:                            # @atomic_type
# %bb.0:                                # %entry
    leaq	atomic_widths(%rip), %rax
    leaq	(%rax,%rcx,4), %rax
    retq
                                        # -- End function
    .def	atomic_write;
    .scl	2;
    .type	32;
    .endef
    .globl	atomic_write                    # -- Begin function atomic_write
    .p2align	4
atomic_write:                           # @atomic_write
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
    .def	asmx_emit_fence;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_emit_fence                 # -- Begin function asmx_emit_fence
    .p2align	4
asmx_emit_fence:                        # @asmx_emit_fence
.seh_proc asmx_emit_fence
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
    movl	$1, %esi
    cmpq	$2, %rdx
    jne	.LBB3_7
# %bb.1:                                # %next.47
    movq	%r9, %rdi
    movq	%r8, %r15
    movq	8(%rcx), %r14
    leaq	atomic_orders(%rip), %rbx
    .p2align	4
.LBB3_2:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpb	$0, 21(%rbx)
    leaq	21(%rbx), %rbx
    jne	.LBB3_2
    jmp	.LBB3_7
.LBB3_4:                                # %atomic_record.exit
    testq	%rbx, %rbx
    je	.LBB3_7
# %bb.5:                                # %next.58
    cmpb	$0, 20(%rbx)
    je	.LBB3_7
# %bb.6:                                # %next.62
    leaq	8192(%rdi), %r8
    leaq	atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rbx, %r9
    callq	asmx_render
    movq	8(%r15), %rdx
    movq	%rdi, %rcx
    callq	fputs
    xorl	%esi, %esi
    cmpl	$-1, %eax
    sete	%sil
.LBB3_7:                                # %common.ret
    movl	%esi, %eax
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
    .def	asmx_emit_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_atomic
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
.LCPI4_1:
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
.LCPI4_2:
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
.LCPI4_3:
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
.LCPI4_4:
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
.LCPI4_5:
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
    .globl	asmx_emit_atomic
    .p2align	4
asmx_emit_atomic:                       # @asmx_emit_atomic
.seh_proc asmx_emit_atomic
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
    subq	$184, %rsp
    .seh_stackalloc 184
    movaps	%xmm9, 160(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 160
    movaps	%xmm8, 144(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 144
    movaps	%xmm7, 128(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 128
    movaps	%xmm6, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 112
    .seh_endprologue
    movl	$1, %esi
    movq	%rdx, %rax
    orq	$2, %rax
    cmpq	$14, %rax
    jne	.LBB4_47
# %bb.1:                                # %next.103.preheader
    movq	288(%rsp), %rbx
    leaq	16(%rcx), %rax
    movl	$2, %r10d
    .p2align	4
.LBB4_3:                                # %next.103
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rax), %r11
    cmpb	$44, (%r11)
    jne	.LBB4_47
# %bb.2:                                # %bb.separators
                                        #   in Loop: Header=BB4_3 Depth=1
    addq	$2, %r10
    addq	$16, %rax
    cmpq	%rdx, %r10
    jb	.LBB4_3
# %bb.4:                                # %bb.operation
    movq	%rdx, %rdi
    movq	%r9, %r15
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%rcx, %rbp
    movq	88(%rcx), %r14
    leaq	atomic_actions+17(%rip), %r13
    xorl	%r12d, %r12d
    .p2align	4
.LBB4_5:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-17(%r13), %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_7
# %bb.6:                                # %next.13.i
                                        #   in Loop: Header=BB4_5 Depth=1
    addq	$-17, %r12
    cmpb	$0, (%r13)
    leaq	17(%r13), %r13
    jne	.LBB4_5
    jmp	.LBB4_47
.LBB4_7:                                # %atomic_record.exit
    leaq	atomic_actions(%rip), %r13
    cmpq	%r13, %r12
    je	.LBB4_47
# %bb.8:                                # %next.127
    cmpq	$14, %rdi
    sete	%al
    subq	%r12, %r13
    movzbl	16(%r13), %edi
    cmpb	$5, %dil
    sete	%cl
    xorb	%al, %cl
    jne	.LBB4_47
# %bb.9:                                # %next.138
    addq	$8, %r13
    movq	72(%rbp), %r14
    leaq	atomic_orders(%rip), %r12
    .p2align	4
.LBB4_10:                               # %next.6.i180
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_12
# %bb.11:                               # %next.13.i185
                                        #   in Loop: Header=BB4_10 Depth=1
    cmpb	$0, 21(%r12)
    leaq	21(%r12), %r12
    jne	.LBB4_10
    jmp	.LBB4_47
.LBB4_12:                               # %atomic_record.exit191
    testq	%r12, %r12
    je	.LBB4_47
# %bb.13:                               # %next.153
    movl	%edi, %eax
    xorb	$7, %al
    movl	%edi, %ecx
    xorb	$6, %cl
    movzbl	20(%r12), %edx
    movl	%edx, %r8d
    andb	$-2, %r8b
    xorb	$2, %r8b
    andb	$-3, %dl
    xorb	$1, %dl
    orb	%al, %dl
    sete	%al
    orb	%cl, %r8b
    je	.LBB4_47
# %bb.14:                               # %next.153
    testb	%al, %al
    jne	.LBB4_47
# %bb.15:                               # %next.180
    movb	%dil, 47(%rsp)                  # 1-byte Spill
    leaq	8192(%r15), %rdi
    movq	56(%rbp), %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB4_47
# %bb.16:                               # %next.191
    movq	(%rdi), %rcx
    leaq	-1(%rcx), %rdx
    movq	%rcx, %rax
    xorq	%rdx, %rax
    cmpq	%rdx, %rax
    jbe	.LBB4_47
# %bb.17:                               # %next.191.split
    movq	%rcx, 48(%rsp)                  # 8-byte Spill
    rep		bsfq	%rcx, %r14
    cmpq	$3, %r14
    ja	.LBB4_47
# %bb.18:                               # %bb.operands
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movq	24(%rbp), %rcx
    movq	%r15, %rdx
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_47
# %bb.19:                               # %next.215
    movq	%r15, %rdx
    leaq	32(%r15), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    leaq	64(%r15), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    cmpb	$6, 47(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_20
.LBB4_23:                               # %bb.setup
    leaq	atomic_widths(%rip), %rax
    leaq	(%rax,%r14,4), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	16(%r8), %rax
    movq	160(%r8), %r9
    movq	%rax, %xmm0
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm3, %xmm5
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm3, %xmm7                    # xmm7 = xmm3[0],xmm7[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm2
    movsd	%xmm4, %xmm2                    # xmm2 = xmm4[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm7
    packuswb	%xmm2, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    por	%xmm7, %xmm5
    movq	%rcx, %r10
    shrq	$40, %r10
    movdqa	.LCPI4_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm5
    movd	%r10d, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm5, %xmm2
    movq	%rcx, %r10
    shrq	$48, %r10
    movdqa	.LCPI4_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    movd	%r10d, %xmm4
    psllq	$48, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm2, %xmm3
    shrq	$56, %rcx
    movdqa	.LCPI4_4(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%ecx, %xmm4
    psllq	$56, %xmm4
    por	%xmm3, %xmm4
    movq	%xmm4, 16(%r8)
    movl	$1, %r10d
    movl	%r14d, %ecx
    shlq	%cl, %r10
    orl	%r9d, %r10d
    movd	%r10d, %xmm5
    movq	%r9, %xmm3
    movdqa	%xmm3, %xmm7
    psrlq	$8, %xmm7
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm4, %xmm8
    psrlq	$16, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    movdqa	%xmm3, %xmm7
    psrlq	$24, %xmm7
    movdqa	%xmm4, %xmm9
    psrlq	$32, %xmm9
    movsd	%xmm7, %xmm9                    # xmm9 = xmm7[0],xmm9[1]
    andpd	%xmm6, %xmm9
    andpd	%xmm6, %xmm8
    packuswb	%xmm9, %xmm8
    packuswb	%xmm8, %xmm8
    packuswb	%xmm8, %xmm8
    psllq	$8, %xmm8
    movdqa	%xmm1, %xmm7
    pandn	%xmm5, %xmm7
    por	%xmm8, %xmm7
    psrlq	$40, %xmm3
    psrlq	$48, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm7
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm4, %xmm4            # xmm4 = xmm4[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm4, %xmm4              # xmm4 = xmm4[0,1,0,2,4,5,6,7]
    movdqa	%xmm3, %xmm5
    pandn	%xmm4, %xmm5
    por	%xmm7, %xmm5
    shrq	$56, %r9
    pand	%xmm2, %xmm5
    movd	%r9d, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    movq	%xmm4, 160(%r8)
    leaq	128(%rdx), %rcx
    movdqa	%xmm0, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm0, %xmm4               # xmm4 = xmm0[0,1,0,1]
    movdqa	%xmm4, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    movdqa	%xmm0, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm8
    psrlq	$32, %xmm8
    movsd	%xmm5, %xmm8                    # xmm8 = xmm5[0],xmm8[1]
    andpd	%xmm6, %xmm8
    andpd	%xmm6, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    pandn	%xmm0, %xmm1
    por	%xmm7, %xmm1
    psrlq	$40, %xmm0
    psrlq	$48, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    pand	%xmm3, %xmm1
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm0              # xmm0 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm3
    por	%xmm1, %xmm3
    shrq	$56, %rax
    pand	%xmm2, %xmm3
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm3, %xmm0
    movd	%edx, %xmm1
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8192(%rdx)
    movq	64(%rsp), %rax                  # 8-byte Reload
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
    movq	%xmm0, 8208(%rdx)
    leaq	atomic_address(%rip), %rdx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	48(%rsp), %r10                  # 8-byte Reload
    movq	%r10, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 96(%rsp)
    movzwl	%r10w, %edx
    movzbl	96(%rsp), %r8d
    shll	$16, %r8d
    orl	%edx, %r8d
    movl	104(%rsp), %r9d
    shll	$24, %r9d
    orl	%r8d, %r9d
    movq	%r10, %rdx
    movd	%r9d, %xmm0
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
    movq	88(%rsp), %r8                   # 8-byte Reload
    movd	%r8d, %xmm1
    movq	%r8, %xmm2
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
    movdqu	%xmm0, 8200(%r15)
    decq	%rdx
    je	.LBB4_25
# %bb.24:                               # %next.296
    leaq	atomic_endian(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB4_25:                               # %bb.lower
    movq	%r15, %rcx
    movzbl	47(%rsp), %r14d                 # 1-byte Folded Reload
    cmpb	$6, %r14b
    jne	.LBB4_26
# %bb.41:                               # %bb.load_value
    leaq	atomic_load(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r12, %r9
    jmp	.LBB4_42
.LBB4_20:                               # %next.217
    movq	40(%rbp), %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_47
# %bb.21:                               # %next.230
    cmpb	$5, 47(%rsp)                    # 1-byte Folded Reload
    movq	%r15, %rdx
    jne	.LBB4_23
# %bb.22:                               # %next.232
    movq	104(%rbp), %rcx
    movq	72(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_read_operand
    movq	%r15, %rdx
    testl	%eax, %eax
    jne	.LBB4_47
    jmp	.LBB4_23
.LBB4_26:                               # %next.307
    cmpq	$8, 48(%rsp)                    # 8-byte Folded Reload
    leaq	atomic_value_long(%rip), %r8
    leaq	atomic_value_short(%rip), %rdx
    cmoveq	%r8, %rdx
    movq	80(%rsp), %r8                   # 8-byte Reload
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%rcx)
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$5, %r14b
    jne	.LBB4_27
# %bb.36:                               # %bb.compare_exchange
    movq	48(%rsp), %r14                  # 8-byte Reload
    cmpq	$8, %r14
    leaq	atomic_cmp_long(%rip), %rcx
    leaq	atomic_cmp_short(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	72(%rsp), %rcx                  # 8-byte Reload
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%r15)
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, %r14
    leaq	atomic_byte_expected(%rip), %rcx
    leaq	atomic_encode_expected(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB4_37
.LBB4_27:                               # %next.326
    cmpb	$7, 47(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_29
# %bb.28:
    movq	48(%rsp), %r14                  # 8-byte Reload
.LBB4_37:                               # %bb.encode
    leaq	atomic_exchange(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, %r14
    leaq	atomic_byte_update(%rip), %rcx
    leaq	atomic_encode_update(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$7, 47(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_38
# %bb.45:                               # %bb.commit_store
    leaq	atomic_store(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r12, %r9
    jmp	.LBB4_46
.LBB4_29:                               # %next.328
    leaq	atomic_start(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, 48(%rsp)                    # 8-byte Folded Reload
    leaq	atomic_byte_decode(%rip), %rcx
    leaq	atomic_decode(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movzbl	47(%rsp), %ecx                  # 1-byte Folded Reload
    decl	%ecx
    cmpl	$3, %ecx
    ja	.LBB4_47
# %bb.30:                               # %next.328
    leaq	.LJTI4_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB4_31:
    leaq	atomic_update(%rip), %rdx
    jmp	.LBB4_35
.LBB4_33:                               # %bb.clear
    leaq	atomic_clear(%rip), %rdx
    jmp	.LBB4_35
.LBB4_34:                               # %bb.minimum_maximum
    leaq	atomic_minmax(%rip), %rdx
    jmp	.LBB4_35
.LBB4_32:                               # %bb.exchange
    leaq	atomic_exchange(%rip), %rdx
.LBB4_35:                               # %bb.encode.thread
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r13, %r9
    callq	asmx_render
    cmpq	$1, 48(%rsp)                    # 8-byte Folded Reload
    leaq	atomic_byte_update(%rip), %rcx
    leaq	atomic_encode_update(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB4_38:                               # %next.421
    leaq	10(%r12), %r9
    movzbl	47(%rsp), %r14d                 # 1-byte Folded Reload
    cmpb	$5, %r14b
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%r15)
    leaq	atomic_strong_exchange(%rip), %rcx
    leaq	atomic_weak_exchange(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    callq	asmx_render
    cmpb	$5, %r14b
    jne	.LBB4_39
# %bb.40:                               # %bb.cas_read
    leaq	atomic_cas_read(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
.LBB4_42:                               # %bb.decode_read
    callq	asmx_render
    movq	48(%rsp), %r14                  # 8-byte Reload
    cmpq	$1, %r14
    leaq	atomic_byte_read(%rip), %rcx
    leaq	atomic_decode_read(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
.LBB4_43:                               # %bb.result
    movq	8(%rbp), %r15
    movq	%r15, %rcx
    movq	56(%rsp), %rdx                  # 8-byte Reload
    movq	%rbx, %r8
    callq	asmx_write_register
    testq	%rax, %rax
    je	.LBB4_47
# %bb.44:                               # %next.494
    cmpq	$8, %r14
    leaq	atomic_result_long(%rip), %rax
    leaq	atomic_result_short(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r12, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	atomic_assign(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r15, %r9
.LBB4_46:                               # %bb.write
    callq	asmx_render
    movq	56(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rdx
    movq	64(%rsp), %rcx                  # 8-byte Reload
    callq	fputs
    xorl	%esi, %esi
    cmpl	$-1, %eax
    sete	%sil
.LBB4_47:                               # %common.ret
    movl	%esi, %eax
    movaps	112(%rsp), %xmm6                # 16-byte Reload
    movaps	128(%rsp), %xmm7                # 16-byte Reload
    movaps	144(%rsp), %xmm8                # 16-byte Reload
    movaps	160(%rsp), %xmm9                # 16-byte Reload
    .seh_startepilogue
    addq	$184, %rsp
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
.LBB4_39:                               # %next.441
    leaq	atomic_retry(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
    movq	48(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB4_43
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI4_0:
    .long	.LBB4_31-.LJTI4_0
    .long	.LBB4_32-.LJTI4_0
    .long	.LBB4_33-.LJTI4_0
    .long	.LBB4_34-.LJTI4_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_declare_atomics;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_declare_atomics            # -- Begin function asmx_declare_atomics
    .p2align	4
asmx_declare_atomics:                   # @asmx_declare_atomics
.seh_proc asmx_declare_atomics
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
    xorl	%esi, %esi
    testq	%rdx, %rdx
    je	.LBB5_9
# %bb.1:                                # %next.543
    movq	%r8, %rdi
    movq	%rdx, %r14
    movq	%rcx, %rbx
    leaq	atomic_declarations(%rip), %rcx
    movq	%rbx, %rdx
    callq	fputs
    movl	$1, %esi
    cmpl	$-1, %eax
    je	.LBB5_9
# %bb.2:                                # %next.551
    leaq	8192(%rdi), %r15
    testb	$2, %r14b
    je	.LBB5_4
# %bb.3:                                # %next.564
    leaq	atomic_bswap_decl(%rip), %rdx
    leaq	atomic_widths+4(%rip), %r9
    movq	%rdi, %rcx
    movq	%r15, %r8
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_4:                                # %bb.advance
    testb	$4, %r14b
    je	.LBB5_6
# %bb.5:                                # %next.564.1
    leaq	atomic_bswap_decl(%rip), %rdx
    leaq	atomic_widths+8(%rip), %r9
    movq	%rdi, %rcx
    movq	%r15, %r8
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_6:                                # %bb.advance.1
    testb	$8, %r14b
    je	.LBB5_8
# %bb.7:                                # %next.564.2
    leaq	atomic_bswap_decl(%rip), %rdx
    leaq	atomic_widths+12(%rip), %r9
    movq	%rdi, %rcx
    movq	%r15, %r8
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_8:                                # %bb.advance.2
    xorl	%esi, %esi
.LBB5_9:                                # %common.ret
    movl	%esi, %eax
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
    .globl	atomic_orders                   # @atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"

    .globl	atomic_actions                  # @atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"

    .globl	atomic_widths                   # @atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"

    .globl	atomic_address                  # @atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"

    .globl	atomic_endian                   # @atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"

    .globl	atomic_value_short              # @atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"

    .globl	atomic_value_long               # @atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"

    .globl	atomic_cmp_short                # @atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"

    .globl	atomic_cmp_long                 # @atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"

    .globl	atomic_start                    # @atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"

    .globl	atomic_decode                   # @atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"

    .globl	atomic_byte_decode              # @atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"

    .globl	atomic_update                   # @atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"

    .globl	atomic_exchange                 # @atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"

    .globl	atomic_clear                    # @atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"

    .globl	atomic_minmax                   # @atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"

    .globl	atomic_encode_update            # @atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"

    .globl	atomic_byte_update              # @atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"

    .globl	atomic_encode_expected          # @atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"

    .globl	atomic_byte_expected            # @atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"

    .globl	atomic_weak_exchange            # @atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	atomic_strong_exchange          # @atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	atomic_retry                    # @atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"

    .globl	atomic_cas_read                 # @atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"

    .globl	atomic_load                     # @atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	atomic_store                    # @atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	atomic_decode_read              # @atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"

    .globl	atomic_byte_read                # @atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"

    .globl	atomic_result_short             # @atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"

    .globl	atomic_result_long              # @atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"

    .globl	atomic_assign                   # @atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"

    .globl	atomic_fence_ir                 # @atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"

    .globl	atomic_declarations             # @atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"

    .globl	atomic_bswap_decl               # @atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"

