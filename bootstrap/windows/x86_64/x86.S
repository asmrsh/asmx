    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_streq;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_streq                      # -- Begin function asmx_streq
    .p2align	4
asmx_streq:                             # @asmx_streq
# %bb.0:                                # %entry
    movzbl	(%rcx), %r8d
    cmpb	(%rdx), %r8b
    jne	.LBB0_1
# %bb.2:                                # %next.10.preheader
    incq	%rcx
    incq	%rdx
    xorl	%eax, %eax
    .p2align	4
.LBB0_3:                                # %next.10
                                        # =>This Inner Loop Header: Depth=1
    testb	%r8b, %r8b
    je	.LBB0_4
# %bb.5:                                # %next.12
                                        #   in Loop: Header=BB0_3 Depth=1
    movzbl	(%rcx), %r8d
    incq	%rcx
    cmpb	(%rdx), %r8b
    leaq	1(%rdx), %rdx
    je	.LBB0_3
# %bb.6:                                # %common.ret
    retq
.LBB0_1:
    xorl	%eax, %eax
    retq
.LBB0_4:
    movl	$1, %eax
    retq
                                        # -- End function
    .def	asmx_x86_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_register               # -- Begin function asmx_x86_register
    .p2align	4
asmx_x86_register:                      # @asmx_x86_register
# %bb.0:                                # %entry
    pushq	%rbx
    cmpb	$37, (%rcx)
    jne	.LBB1_7
# %bb.1:                                # %next.26
    xorl	%eax, %eax
    cmpq	$50, %rdx
    setne	%al
    cmpq	$52, %rdx
    leaq	10(%rax,%rax,4), %rax
    movl	$5, %r8d
    cmovneq	%rax, %r8
    cmpq	$56, %rdx
    movl	$0, %edx
    cmovneq	%r8, %rdx
    movzbl	1(%rcx), %r8d
    addq	$2, %rcx
    leaq	x86_registers(%rip), %rax
    leaq	(%rdx,%rax), %r9
    incq	%r9
    jmp	.LBB1_2
    .p2align	4
.LBB1_6:                                # %next.59
                                        #   in Loop: Header=BB1_2 Depth=1
    addq	$20, %r9
    cmpb	$0, 20(%rax)
    leaq	20(%rax), %rax
    je	.LBB1_7
.LBB1_2:                                # %next.33
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_4 Depth 2
    cmpb	(%rax,%rdx), %r8b
    jne	.LBB1_6
# %bb.3:                                # %next.10.i.preheader
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	%r9, %r10
    movq	%rcx, %r11
    movl	%r8d, %ebx
    .p2align	4
.LBB1_4:                                # %next.10.i
                                        #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    testb	%bl, %bl
    je	.LBB1_8
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB1_4 Depth=2
    movzbl	(%r11), %ebx
    incq	%r11
    cmpb	(%r10), %bl
    leaq	1(%r10), %r10
    je	.LBB1_4
    jmp	.LBB1_6
.LBB1_7:
    xorl	%eax, %eax
.LBB1_8:                                # %common.ret
    popq	%rbx
    retq
                                        # -- End function
    .def	asmx_x86_preserved_index;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_preserved_index        # -- Begin function asmx_x86_preserved_index
    .p2align	4
asmx_x86_preserved_index:               # @asmx_x86_preserved_index
# %bb.0:                                # %entry
    leaq	x86_registers(%rip), %rax
    subq	%rax, %rcx
    addq	$-180, %rcx
    movq	$-1, %rax
    cmpq	$100, %rcx
    ja	.LBB2_2
# %bb.1:                                # %select.false.sink
    movabsq	$-3689348814741910323, %rdx     # imm = 0xCCCCCCCCCCCCCCCD
    movq	%rcx, %rax
    mulq	%rdx
    movq	%rdx, %rax
    shrq	$4, %rax
.LBB2_2:                                # %select.end
    retq
                                        # -- End function
    .def	asmx_lower_x86;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86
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
    .globl	asmx_lower_x86
    .p2align	4
asmx_lower_x86:                         # @asmx_lower_x86
.seh_proc asmx_lower_x86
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	(%r8), %r10
    cmpq	$1, %r9
    je	.LBB3_9
# %bb.1:                                # %entry
    cmpq	$4, %r9
    jne	.LBB3_48
# %bb.2:                                # %next.94
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_48
# %bb.3:                                # %bb.opcode.preheader
    movzbl	(%r10), %r9d
    incq	%r10
    leaq	x86_opcodes(%rip), %rbx
    movb	$109, %sil
    leaq	x86_opcodes+1(%rip), %r11
    xorl	%eax, %eax
    jmp	.LBB3_5
    .p2align	4
.LBB3_4:                                # %next.114
                                        #   in Loop: Header=BB3_5 Depth=1
    movzbl	20(%rbx), %esi
    addq	$20, %rbx
    addq	$20, %r11
    testb	%sil, %sil
    je	.LBB3_49
.LBB3_5:                                # %next.107
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
    cmpb	%sil, %r9b
    jne	.LBB3_4
# %bb.6:                                # %next.10.i.preheader
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%r11, %rsi
    movq	%r10, %rdi
    movl	%r9d, %ebp
    .p2align	4
.LBB3_7:                                # %next.10.i
                                        #   Parent Loop BB3_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    testb	%bpl, %bpl
    je	.LBB3_20
# %bb.8:                                # %next.12.i
                                        #   in Loop: Header=BB3_7 Depth=2
    movzbl	(%rdi), %ebp
    incq	%rdi
    cmpb	(%rsi), %bpl
    leaq	1(%rsi), %rsi
    je	.LBB3_7
    jmp	.LBB3_4
.LBB3_9:                                # %bb.single_instruction
    cmpb	$114, (%r10)
    jne	.LBB3_48
# %bb.10:                               # %next.10.i77.preheader
    leaq	1(%r10), %r8
    movb	$114, %r11b
    leaq	x86_ret+1(%rip), %r9
    leaq	return_text(%rip), %rax
    .p2align	4
.LBB3_11:                               # %next.10.i77
                                        # =>This Inner Loop Header: Depth=1
    testb	%r11b, %r11b
    je	.LBB3_27
# %bb.12:                               # %next.12.i82
                                        #   in Loop: Header=BB3_11 Depth=1
    movzbl	(%r8), %r11d
    incq	%r8
    cmpb	(%r9), %r11b
    leaq	1(%r9), %r9
    je	.LBB3_11
# %bb.13:                               # %next.10.i98.preheader
    incq	%r10
    movb	$114, %r9b
    leaq	x86_retq+1(%rip), %r8
    .p2align	4
.LBB3_14:                               # %next.10.i98
                                        # =>This Inner Loop Header: Depth=1
    testb	%r9b, %r9b
    je	.LBB3_27
# %bb.15:                               # %next.12.i103
                                        #   in Loop: Header=BB3_14 Depth=1
    movzbl	(%r10), %r9d
    incq	%r10
    cmpb	(%r8), %r9b
    leaq	1(%r8), %r8
    je	.LBB3_14
    jmp	.LBB3_48
.LBB3_20:                               # %bb.operands
    movq	24(%r8), %r9
    cmpb	$37, (%r9)
    jne	.LBB3_48
# %bb.21:                               # %next.26.i
    movzbl	16(%rbx), %edi
    movzbl	17(%rbx), %ebp
    xorl	%eax, %eax
    cmpq	$50, %rdi
    setne	%al
    cmpq	$52, %rdi
    leaq	10(%rax,%rax,4), %rax
    movl	$5, %r11d
    cmovneq	%rax, %r11
    xorl	%eax, %eax
    cmpq	$56, %rdi
    movl	$0, %r10d
    cmovneq	%r11, %r10
    movzbl	1(%r9), %r11d
    addq	$2, %r9
    leaq	x86_registers(%rip), %r14
    leaq	(%r10,%r14), %rsi
    incq	%rsi
    jmp	.LBB3_23
    .p2align	4
.LBB3_22:                               # %next.59.i
                                        #   in Loop: Header=BB3_23 Depth=1
    addq	$20, %rsi
    cmpb	$0, 20(%r14)
    leaq	20(%r14), %r14
    je	.LBB3_49
.LBB3_23:                               # %next.33.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_25 Depth 2
    cmpb	(%r14,%r10), %r11b
    jne	.LBB3_22
# %bb.24:                               # %next.10.i.i.preheader
                                        #   in Loop: Header=BB3_23 Depth=1
    movq	%rsi, %r15
    movq	%r9, %r12
    movl	%r11d, %r13d
    .p2align	4
.LBB3_25:                               # %next.10.i.i
                                        #   Parent Loop BB3_23 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    testb	%r13b, %r13b
    je	.LBB3_30
# %bb.26:                               # %next.12.i.i
                                        #   in Loop: Header=BB3_25 Depth=2
    movzbl	(%r12), %r13d
    incq	%r12
    cmpb	(%r15), %r13b
    leaq	1(%r15), %r15
    je	.LBB3_25
    jmp	.LBB3_22
.LBB3_27:
    movl	$2, %esi
    movq	%rdx, %r8
.LBB3_28:                               # %common.ret.sink.split
    movq	%rax, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rax
    jmp	.LBB3_49
.LBB3_30:                               # %asmx_x86_register.exit
    testq	%r14, %r14
    je	.LBB3_48
# %bb.31:                               # %next.129
    movq	8(%r8), %rsi
    movzbl	(%rsi), %eax
    cmpb	$36, %al
    jne	.LBB3_35
# %bb.32:                               # %bb.immediate_source
    incq	%rsi
    movq	%rcx, %r15
    movq	%rsi, %rcx
    movq	%rdx, %rdi
    callq	asmx_literal
    movq	%r15, %rcx
    movq	%rdi, %rdx
    testq	%rax, %rax
    je	.LBB3_48
.LBB3_33:                               # %bb.render
    addq	$8, %rbx
    movd	%ebx, %xmm1
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%r14d, %xmm2
    movq	%r14, %xmm3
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
    movdqu	%xmm1, (%rdx)
    movd	%esi, %xmm1
    movq	%rsi, %xmm2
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
    movq	%rdx, %r8
    movq	%xmm1, 16(%rdx)
    cmpb	$109, %bpl
    leaq	move_text(%rip), %rdx
    leaq	binary_text(%rip), %rax
    cmoveq	%rdx, %rax
    movl	$1, %esi
    jmp	.LBB3_28
.LBB3_35:                               # %next.137
    movq	%rcx, %r15
    cmpb	$115, %bpl
    jne	.LBB3_41
# %bb.36:                               # %bb.shift_source
    cmpb	$37, %al
    jne	.LBB3_48
# %bb.37:                               # %next.171
    cmpb	$99, 1(%rsi)
    jne	.LBB3_48
# %bb.38:                               # %next.10.i56.preheader
    movq	%rsi, %r8
    addq	$2, %r8
    movb	$99, %r10b
    leaq	x86_cl+1(%rip), %r9
    leaq	x86_rcx(%rip), %rsi
    xorl	%eax, %eax
    movq	%r15, %rcx
.LBB3_39:                               # %next.10.i56
                                        # =>This Inner Loop Header: Depth=1
    testb	%r10b, %r10b
    je	.LBB3_51
# %bb.40:                               # %next.12.i61
                                        #   in Loop: Header=BB3_39 Depth=1
    movzbl	(%r8), %r10d
    incq	%r8
    cmpb	(%r9), %r10b
    leaq	1(%r9), %r9
    je	.LBB3_39
    jmp	.LBB3_49
.LBB3_41:                               # %next.141
    movq	%rdx, %r12
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB3_48
# %bb.42:                               # %next.148
    movq	%rax, %rsi
    cmpb	$122, %bpl
    jne	.LBB3_50
# %bb.43:                               # %next.148
    cmpq	%r14, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    jne	.LBB3_33
# %bb.44:                               # %bb.zero_source
    cmpl	$52, %edi
    leaq	x86_opcodes+20(%rip), %rax
    leaq	x86_opcodes(%rip), %rbx
    cmoveq	%rax, %rbx
    leaq	x86_zero(%rip), %rsi
    movb	$109, %bpl
    jmp	.LBB3_33
.LBB3_48:
    xorl	%eax, %eax
.LBB3_49:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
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
.LBB3_50:
    movq	%r12, %rdx
    movq	%r15, %rcx
    jmp	.LBB3_33
.LBB3_51:
    movb	$115, %bpl
    jmp	.LBB3_33
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	x86_registers                   # @x86_registers
x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"

    .globl	x86_opcodes                     # @x86_opcodes
x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_cl                          # @x86_cl
x86_cl:
    .asciz	"cl"

    .globl	x86_rcx                         # @x86_rcx
x86_rcx:
    .asciz	"rcx"

    .globl	x86_zero                        # @x86_zero
x86_zero:
    .asciz	"0"

    .globl	x86_ret                         # @x86_ret
x86_ret:
    .asciz	"ret"

    .globl	x86_retq                        # @x86_retq
x86_retq:
    .asciz	"retq"

    .globl	return_text                     # @return_text
return_text:
    .asciz	"    ret rax\n"

    .globl	move_text                       # @move_text
move_text:
    .asciz	"    #a #b, #c\n"

    .globl	binary_text                     # @binary_text
binary_text:
    .asciz	"    #a #b, #b, #c\n"

