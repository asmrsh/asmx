    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_emit_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_data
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
.LCPI0_1:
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
.LCPI0_2:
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .globl	asmx_emit_data
    .p2align	4
asmx_emit_data:                         # @asmx_emit_data
.seh_proc asmx_emit_data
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
    subq	$136, %rsp
    .seh_stackalloc 136
    movapd	%xmm8, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 112
    movdqa	%xmm7, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 96
    movapd	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	240(%rsp), %r15
    movl	$1, %ebp
    cmpq	$4, %r15
    jb	.LBB0_12
# %bb.1:                                # %next.9
    movq	16(%r9), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_12
# %bb.2:                                # %next.17
    movq	248(%rsp), %rsi
    leaq	20480(%rsi), %r13
    movq	24(%r9), %rax
    testq	%r8, %r8
    je	.LBB0_3
# %bb.13:                               # %bb.zero_count
    cmpq	$4, %r15
    jne	.LBB0_12
# %bb.14:                               # %next.95
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	%rax, %rcx
    movq	%r13, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_12
# %bb.15:                               # %next.102
    movq	(%r13), %r14
    testq	%r14, %r14
    jns	.LBB0_17
    jmp	.LBB0_12
.LBB0_3:                                # %next.23
    cmpb	$34, (%rax)
    jne	.LBB0_4
# %bb.10:                               # %bb.string_value
    cmpq	$4, %r15
    jne	.LBB0_12
# %bb.11:                               # %next.82
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_decode_string
    movq	%rax, %r14
    cmpq	$-1, %rax
    jne	.LBB0_17
    jmp	.LBB0_12
.LBB0_4:                                # %bb.byte_value.preheader
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    leaq	24(%r9), %r12
    movl	$4, %eax
    subq	%r15, %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movl	$5, %edi
    movq	$-1, %r14
    movq	%rsi, %rbx
    .p2align	4
.LBB0_5:                                # %bb.byte_value
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r12), %rcx
    movq	%r13, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_12
# %bb.6:                                # %next.41
                                        #   in Loop: Header=BB0_5 Depth=1
    movq	(%r13), %rax
    cmpq	$255, %rax
    ja	.LBB0_12
# %bb.7:                                # %next.47
                                        #   in Loop: Header=BB0_5 Depth=1
    movb	%al, (%rbx)
    movq	72(%rsp), %rax                  # 8-byte Reload
    addq	%rdi, %rax
    cmpq	$5, %rax
    je	.LBB0_16
# %bb.8:                                # %next.60
                                        #   in Loop: Header=BB0_5 Depth=1
    cmpq	%r15, %rdi
    jae	.LBB0_12
# %bb.9:                                # %next.60
                                        #   in Loop: Header=BB0_5 Depth=1
    movq	8(%r12), %rax
    addq	$16, %r12
    addq	$2, %rdi
    decq	%r14
    incq	%rbx
    cmpb	$44, (%rax)
    je	.LBB0_5
    jmp	.LBB0_12
.LBB0_16:                               # %bb.header.loopexit
    negq	%r14
.LBB0_17:                               # %bb.header
    leaq	4096(%rsi), %r15
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, %xmm1
    movq	%r14, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%r14, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI0_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%ecx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%r14, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI0_3(%rip), %xmm5           # xmm5 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm3
    movd	%ecx, %xmm4
    psllq	$48, %xmm4
    pandn	%xmm4, %xmm5
    por	%xmm3, %xmm5
    movq	%r14, %rcx
    shrq	$56, %rcx
    movdqa	.LCPI0_4(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm5
    movd	%ecx, %xmm3
    psllq	$56, %xmm3
    por	%xmm5, %xmm3
    movdqa	%xmm1, %xmm6
    psrlq	$8, %xmm6
    pshufd	$68, %xmm1, %xmm5               # xmm5 = xmm1[0,1,0,1]
    movdqa	%xmm5, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movdqa	%xmm1, %xmm6
    psrlq	$24, %xmm6
    movdqa	%xmm5, %xmm8
    psrlq	$32, %xmm8
    movsd	%xmm6, %xmm8                    # xmm8 = xmm6[0],xmm8[1]
    andpd	%xmm0, %xmm8
    andpd	%xmm0, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    pandn	%xmm1, %xmm2
    por	%xmm7, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm5
    movsd	%xmm1, %xmm5                    # xmm5 = xmm1[0],xmm5[1]
    movdqa	.LCPI0_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3]
    pshuflw	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm5, %xmm5            # xmm5 = xmm5[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm5, %xmm5              # xmm5 = xmm5[0,1,0,2,4,5,6,7]
    pandn	%xmm5, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm4, %xmm1
    movd	%eax, %xmm2
    psllq	$56, %xmm2
    por	%xmm1, %xmm2
    punpcklqdq	%xmm2, %xmm3            # xmm3 = xmm3[0],xmm2[0]
    movdqu	%xmm3, 20480(%rsi)
    movq	48(%rsp), %rax                  # 8-byte Reload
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
    movq	%xmm1, 20496(%rsi)
    leaq	data_ir_header(%rip), %rdx
    movq	%r15, %rcx
    movq	%r13, %rdi
    movq	%r13, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	data_ir_zero(%rip), %rdx
    cmpq	$0, 56(%rsp)                    # 8-byte Folded Reload
    jne	.LBB0_21
# %bb.18:                               # %bb.header
    testq	%r14, %r14
    je	.LBB0_21
# %bb.19:                               # %next.134
    leaq	data_ir_open(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	data_ir_hex(%rip), %rcx
    leaq	data_ir_close(%rip), %rdx
    .p2align	4
.LBB0_20:                               # %bb.hex_byte
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi), %r8d
    movl	%r8d, %r9d
    shrl	$4, %r9d
    andl	$15, %r8d
    movzbl	(%r9,%rcx), %r9d
    movzbl	(%r8,%rcx), %r8d
    movb	$92, (%rax)
    movb	%r9b, 1(%rax)
    movb	%r8b, 2(%rax)
    addq	$3, %rax
    incq	%rsi
    decq	%r14
    jne	.LBB0_20
.LBB0_21:
    movq	%rdi, %r8
    movq	%rax, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rcx
    movq	64(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
.LBB0_12:                               # %common.ret
    movl	%ebp, %eax
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
    movaps	112(%rsp), %xmm8                # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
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
    .section	.rdata,"dr"
    .globl	data_ir_header                  # @data_ir_header
data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "

    .globl	data_ir_zero                    # @data_ir_zero
data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"

    .globl	data_ir_open                    # @data_ir_open
data_ir_open:
    .asciz	"c\""

    .globl	data_ir_close                   # @data_ir_close
data_ir_close:
    .asciz	"\", align 1\n"

    .globl	data_ir_hex                     # @data_ir_hex
data_ir_hex:
    .ascii	"0123456789ABCDEF"

