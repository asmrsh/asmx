    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_rv_fp_name;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_rv_fp_name                 # -- Begin function asmx_rv_fp_name
    .p2align	4
asmx_rv_fp_name:                        # @asmx_rv_fp_name
# %bb.0:                                # %entry
    leaq	rv_fp_names(%rip), %rax
    leaq	(%rax,%rcx,8), %rdx
    subq	%rcx, %rdx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    cmovbq	%rdx, %rax
    retq
                                        # -- End function
    .def	asmx_rv_fp_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_fp_register             # -- Begin function asmx_rv_fp_register
    .p2align	4
asmx_rv_fp_register:                    # @asmx_rv_fp_register
.seh_proc asmx_rv_fp_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$102, (%rcx)
    jne	.LBB1_15
# %bb.1:                                # %next.21
    movq	%rdx, %rsi
    movzbl	1(%rcx), %eax
    cmpl	$116, %eax
    je	.LBB1_10
# %bb.2:                                # %next.21
    cmpl	$115, %eax
    je	.LBB1_7
# %bb.3:                                # %next.21
    cmpl	$97, %eax
    jne	.LBB1_14
# %bb.4:                                # %bb.argument
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_15
# %bb.5:                                # %next.35
    movq	(%rsi), %rcx
    cmpq	$7, %rcx
    ja	.LBB1_15
# %bb.6:                                # %next.41
    addq	$10, %rcx
    jmp	.LBB1_13
.LBB1_7:                                # %bb.saved
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_15
# %bb.8:                                # %next.52
    movq	(%rsi), %rax
    cmpq	$11, %rax
    ja	.LBB1_15
# %bb.9:                                # %next.58
    xorl	%ecx, %ecx
    cmpq	$2, %rax
    setae	%cl
    leaq	(%rax,%rcx,8), %rcx
    addq	$8, %rcx
    jmp	.LBB1_13
.LBB1_10:                               # %bb.temporary
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_15
# %bb.11:                               # %next.74
    movq	(%rsi), %rax
    cmpq	$11, %rax
    ja	.LBB1_15
# %bb.12:                               # %next.80
    leaq	20(%rax), %rcx
    cmpq	$8, %rax
    cmovbq	%rax, %rcx
    jmp	.LBB1_13
.LBB1_14:                               # %bb.raw
    incq	%rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_15
# %bb.17:                               # %next.94
    movq	(%rsi), %rcx
.LBB1_13:                               # %bb.name
    leaq	rv_fp_names(%rip), %rax
    leaq	(%rax,%rcx,8), %rdx
    subq	%rcx, %rdx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    cmovbq	%rdx, %rax
    jmp	.LBB1_16
.LBB1_15:
    xorl	%eax, %eax
.LBB1_16:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_rv_box_float;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_box_float               # -- Begin function asmx_rv_box_float
    .p2align	4
asmx_rv_box_float:                      # @asmx_rv_box_float
# %bb.0:                                # %entry
    movq	%r8, %r9
    movq	%rdx, %r8
    leaq	rv_fp_box(%rip), %rdx
    jmp	asmx_render                     # TAILCALL
                                        # -- End function
    .def	asmx_rv_return_float;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_return_float            # -- Begin function asmx_rv_return_float
    .p2align	4
asmx_rv_return_float:                   # @asmx_rv_return_float
.seh_proc asmx_rv_return_float
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %r9
    movq	%rdx, %rsi
    leaq	rv_fp_unbox0(%rip), %rdx
    movq	%rsi, %r8
    callq	asmx_render
    leaq	rv_fp_return(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	rv_fp_rounding;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_fp_rounding                  # -- Begin function rv_fp_rounding
    .p2align	4
rv_fp_rounding:                         # @rv_fp_rounding
.seh_proc rv_fp_rounding
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	rv_fp_rne(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_2
# %bb.1:                                # %common.ret
    movl	$1, %eax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB4_2:                                # %next.150
    leaq	rv_fp_dyn(%rip), %rdx
    movq	%rsi, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_streq                      # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	rv_fp_canonicalize;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function rv_fp_canonicalize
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
    .text
    .globl	rv_fp_canonicalize
    .p2align	4
rv_fp_canonicalize:                     # @rv_fp_canonicalize
.seh_proc rv_fp_canonicalize
# %bb.0:                                # %entry
    subq	$24, %rsp
    .seh_stackalloc 24
    movaps	%xmm6, (%rsp)                   # 16-byte Spill
    .seh_savexmm %xmm6, 0
    .seh_endprologue
    movq	%rdx, %rax
    testq	%r9, %r9
    leaq	rv_fp_f64(%rip), %rdx
    leaq	rv_fp_f32(%rip), %r9
    cmoveq	%rdx, %r9
    leaq	rv_fp_nan64(%rip), %r10
    leaq	rv_fp_nan32(%rip), %rdx
    cmoveq	%r10, %rdx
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%edx, %xmm2
    movq	%rdx, %xmm3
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
    movdqu	%xmm0, 8(%rax)
    leaq	rv_fp_canonical(%rip), %rdx
    movq	%rax, %r8
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    .seh_startepilogue
    addq	$24, %rsp
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	rv_fp_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function rv_fp_memory
.LCPI6_0:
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
    .globl	rv_fp_memory
    .p2align	4
rv_fp_memory:                           # @rv_fp_memory
.seh_proc rv_fp_memory
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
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
    cmpq	$7, %r9
    jne	.LBB6_13
# %bb.1:                                # %next.203
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    movq	8(%r8), %rcx
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB6_13
# %bb.2:                                # %next.212
    movq	%rax, %rdi
    movq	24(%r15), %r14
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_13
# %bb.3:                                # %next.221
    movq	32(%r15), %rax
    cmpb	$40, (%rax)
    jne	.LBB6_13
# %bb.4:                                # %next.229
    movq	48(%r15), %rax
    cmpb	$41, (%rax)
    jne	.LBB6_13
# %bb.5:                                # %next.237
    movq	40(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_13
# %bb.6:                                # %next.244
    movq	152(%rsp), %r15
    movq	144(%rsp), %r12
    movd	%edi, %xmm0
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm2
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
    testq	%r12, %r12
    leaq	rv_fp_load64(%rip), %rax
    leaq	rv_fp_load32(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	rv_fp_store64(%rip), %rax
    leaq	rv_fp_store32(%rip), %rdx
    cmoveq	%rax, %rdx
    movdqu	%xmm0, 8(%rsi)
    testq	%r15, %r15
    cmovneq	%rcx, %rdx
    movq	%rbx, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%r12, %r15
    je	.LBB6_14
# %bb.7:                                # %next.280
    leaq	rv_fp_box(%rip), %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB6_14
.LBB6_13:
    xorl	%eax, %eax
.LBB6_14:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	rv_fp_integer_type;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_fp_integer_type              # -- Begin function rv_fp_integer_type
    .p2align	4
rv_fp_integer_type:                     # @rv_fp_integer_type
# %bb.0:                                # %entry
    movzbl	(%rcx), %eax
    cmpl	$108, %eax
    je	.LBB7_4
# %bb.1:                                # %entry
    cmpl	$119, %eax
    jne	.LBB7_2
.LBB7_4:                                # %next.301
    xorl	%edx, %edx
    cmpb	$119, %al
    setne	%dl
    xorl	%eax, %eax
    cmpb	$117, 1(%rcx)
    sete	%al
    leaq	(%rax,%rdx,2), %rax
    incq	%rax
    retq
.LBB7_2:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	rv_fp_integer_convert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function rv_fp_integer_convert
.LCPI8_0:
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
    .globl	rv_fp_integer_convert
    .p2align	4
rv_fp_integer_convert:                  # @rv_fp_integer_convert
.seh_proc rv_fp_integer_convert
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
    movq	160(%rsp), %r10
    movzbl	5(%r10), %ebx
    xorl	%eax, %eax
    leal	-100(%rbx), %r11d
    cmpl	$19, %r11d
    ja	.LBB8_48
# %bb.1:                                # %entry
    leaq	.LJTI8_0(%rip), %rsi
    movslq	(%rsi,%r11,4), %r11
    addq	%rsi, %r11
    jmpq	*%r11
.LBB8_2:                                # %bb.decode_integer_source
    movzbl	7(%r10), %eax
    cmpl	$119, %eax
    je	.LBB8_4
# %bb.3:                                # %bb.decode_integer_source
    cmpl	$108, %eax
    jne	.LBB8_15
.LBB8_4:                                # %rv_fp_integer_type.exit114
    xorl	%r11d, %r11d
    cmpb	$119, %al
    setne	%r11b
    xorl	%eax, %eax
    cmpb	$117, 8(%r10)
    sete	%al
    leaq	(%rax,%r11,2), %r13
    incq	%r13
    movl	%ebx, %ebp
    cmpb	$115, %bpl
    jne	.LBB8_7
    jmp	.LBB8_8
.LBB8_5:                                # %rv_fp_integer_type.exit
    xorl	%eax, %eax
    cmpb	$119, %bl
    setne	%al
    xorl	%r11d, %r11d
    cmpb	$117, 6(%r10)
    sete	%r11b
    leaq	(%r11,%rax,2), %r13
    incq	%r13
    movl	%r13d, %eax
    andl	$1, %eax
    movq	%rax, %r11
    xorq	$7, %r11
    cmpb	$46, (%r11,%r10)
    jne	.LBB8_15
# %bb.6:                                # %next.349
    subq	%rax, %r10
    movzbl	8(%r10), %ebp
    cmpb	$115, %bpl
    je	.LBB8_8
.LBB8_7:                                # %bb.precision_kind
    movzbl	%bpl, %eax
    cmpl	$100, %eax
    jne	.LBB8_15
.LBB8_8:                                # %next.371
    cmpb	$115, %bpl
    leaq	rv_fp_f32(%rip), %rax
    leaq	rv_fp_f64(%rip), %rsi
    cmoveq	%rax, %rsi
    cmpq	$6, %r9
    jne	.LBB8_16
# %bb.9:                                # %bb.rounding
    movq	32(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB8_15
# %bb.10:                               # %next.399
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%r8, %r12
    movq	40(%r8), %rdi
    cmpb	$100, %bl
    je	.LBB8_12
# %bb.11:                               # %next.399
    movzbl	%bl, %eax
    cmpl	$115, %eax
    jne	.LBB8_24
.LBB8_12:                               # %bb.nearest
    leaq	rv_fp_rne(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    movq	%r15, %rdx
    movq	%r12, %r8
    jne	.LBB8_25
# %bb.13:                               # %rv_fp_rounding.exit
    leaq	rv_fp_dyn(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    movq	%r12, %r8
    movq	%r15, %rdx
    testq	%rax, %rax
    jne	.LBB8_25
    jmp	.LBB8_15
.LBB8_16:                               # %next.385
    cmpb	$115, %bl
    je	.LBB8_18
# %bb.17:                               # %next.385
    movzbl	%bl, %eax
    cmpl	$100, %eax
    jne	.LBB8_15
.LBB8_18:                               # %next.387
    movq	%rcx, %r14
    cmpq	$4, %r9
    jne	.LBB8_15
    jmp	.LBB8_25
.LBB8_24:                               # %next.403
    leaq	rv_fp_rtz(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    movq	%r15, %rdx
    movq	%r12, %r8
    je	.LBB8_15
.LBB8_25:                               # %bb.operands
    movq	8(%r8), %rcx
    movq	24(%r8), %r15
    cmpb	$100, %bl
    je	.LBB8_27
# %bb.26:                               # %bb.operands
    movzbl	%bl, %eax
    cmpl	$115, %eax
    jne	.LBB8_31
.LBB8_27:                               # %bb.from_integer
    movq	%rdx, %rdi
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB8_15
# %bb.28:                               # %next.543
    movq	%rax, %rbx
    movq	%r15, %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB8_15
# %bb.29:                               # %next.548
    cmpl	$2, %r13d
    jbe	.LBB8_37
# %bb.30:
    movq	%r14, %rcx
    jmp	.LBB8_38
.LBB8_31:                               # %next.422
    movq	%rdx, %rdi
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB8_15
# %bb.32:                               # %next.427
    movq	%rax, %rbx
    movq	%r15, %rcx
    movq	%rdi, %rdx
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB8_15
# %bb.33:                               # %next.434
    cmpb	$48, (%rbx)
    jne	.LBB8_45
# %bb.34:                               # %bb.nop_result
    movb	$0, (%r14)
    jmp	.LBB8_41
.LBB8_15:
    xorl	%eax, %eax
.LBB8_48:                               # %common.ret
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
.LBB8_37:                               # %next.550
    testb	$1, %r13b
    leaq	rv_fp_zero_integer(%rip), %rcx
    leaq	rv_fp_sign_integer(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%r14, %rcx
    movq	%rdi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rcx
    leaq	rv_fp_integer(%rip), %rax
.LBB8_38:                               # %bb.to_float
    testb	$1, %r13b
    leaq	rv_fp_unsigned(%rip), %rdx
    leaq	rv_fp_signed(%rip), %r8
    cmoveq	%rdx, %r8
    movd	%r8d, %xmm1
    movq	%r8, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI8_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%ebx, %xmm2
    movq	%rbx, %xmm3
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
    movq	%rdi, %r8
    movdqu	%xmm1, (%rdi)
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
    movq	%xmm1, 16(%rdi)
    leaq	rv_fp_arithmetic0(%rip), %rdx
    movq	%rsi, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpb	$115, %bpl
    jne	.LBB8_48
# %bb.39:                               # %next.593
    leaq	rv_fp_box(%rip), %rdx
.LBB8_40:                               # %common.ret
    movq	%rdi, %r8
    movq	%rbx, %r9
    callq	asmx_render
.LBB8_41:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB8_48
.LBB8_45:                               # %next.440
    cmpb	$115, %bpl
    movq	%r14, %rcx
    jne	.LBB8_47
# %bb.46:                               # %next.442
    leaq	rv_fp_unbox0(%rip), %rdx
    movq	%rdi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rcx
    leaq	rv_fp_value0(%rip), %rax
.LBB8_47:                               # %bb.to_integer
    testb	$1, %r13b
    leaq	rv_fp_sat_unsigned32(%rip), %rdx
    leaq	rv_fp_sat_signed32(%rip), %r9
    cmoveq	%rdx, %r9
    leaq	rv_fp_sat_unsigned64(%rip), %rdx
    leaq	rv_fp_sat_signed64(%rip), %r10
    cmoveq	%rdx, %r10
    leaq	rv_fp_unsigned_max32(%rip), %rdx
    leaq	rv_fp_signed_max32(%rip), %r8
    cmoveq	%rdx, %r8
    leaq	rv_fp_unsigned_max64(%rip), %rdx
    leaq	rv_fp_signed_max64(%rip), %r14
    cmoveq	%rdx, %r14
    cmpq	$3, %r13
    cmovbq	%r9, %r10
    movd	%r10d, %xmm1
    movq	%r10, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI8_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%ebx, %xmm2
    movq	%rbx, %xmm3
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
    movdqu	%xmm1, (%rdi)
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
    movq	%xmm1, 16(%rdi)
    leaq	rv_fp_check_nan(%rip), %rdx
    leaq	rv_fp_arithmetic0(%rip), %r12
    cmovbq	%r8, %r14
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_render
    leaq	rv_fp_saturate_nan(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpq	$2, %r13
    ja	.LBB8_48
# %bb.49:                               # %next.526
    leaq	rv_fp_sign_result(%rip), %rdx
    jmp	.LBB8_40
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI8_0:
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_48-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_rv_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_rv_float
.LCPI9_0:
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
    .globl	asmx_lower_rv_float
    .p2align	4
asmx_lower_rv_float:                    # @asmx_lower_rv_float
.seh_proc asmx_lower_rv_float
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
    movdqa	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    cmpq	$4, %r9
    jb	.LBB9_15
# %bb.2:                                # %next.613
    movq	(%r8), %rbp
    cmpb	$102, (%rbp)
    jne	.LBB9_15
# %bb.3:                                # %next.621
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.4:                                # %next.629
    movq	%r9, %r13
    movq	%rcx, %rbx
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	8(%r8), %r14
    movq	%r8, %r15
    movq	24(%r8), %r12
    leaq	rv_fp_to_d(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_8
# %bb.5:
    xorl	%ecx, %ecx
    jmp	.LBB9_9
.LBB9_8:                                # %next.642
    leaq	rv_fp_to_s(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB9_18
.LBB9_9:                                # %bb.bits_to_float
    cmpq	$4, %r13
    jne	.LBB9_15
# %bb.10:                               # %next.1070
    movq	%rcx, %r15
    movq	%r14, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    movq	%rax, %r14
    movq	%r12, %rcx
    callq	asmx_rv_register
    movb	$1, %sil
.LBB9_11:                               # %bb.bit_move
    xorl	%edi, %edi
    testq	%r14, %r14
    je	.LBB9_16
# %bb.12:                               # %bb.bit_move
    testq	%rax, %rax
    je	.LBB9_16
# %bb.13:                               # %next.1094
    movq	%rbx, %rcx
    cmpb	$48, (%r14)
    jne	.LBB9_22
.LBB9_14:                               # %bb.nop_result
    movb	$0, (%rcx)
    movl	$1, %edi
    jmp	.LBB9_16
.LBB9_18:                               # %next.650
    leaq	rv_fp_from_d(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%sil
    jne	.LBB9_20
# %bb.19:                               # %next.658
    leaq	rv_fp_from_s(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_26
.LBB9_20:                               # %bb.bits_to_integer
    cmpq	$4, %r13
    jne	.LBB9_15
# %bb.21:                               # %next.1082
    movq	%r14, %rcx
    callq	asmx_rv_register
    movq	%rax, %r14
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    xorl	%r15d, %r15d
    jmp	.LBB9_11
.LBB9_22:                               # %next.1100
    leaq	rv_fp_mov(%rip), %r8
    leaq	rv_fp_mov32(%rip), %rdx
    testb	%sil, %sil
    cmovneq	%r8, %rdx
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%xmm0, 8(%r8)
    movq	%rax, %r9
    callq	asmx_render
    movq	%r15, %rsi
.LBB9_23:                               # %bb.box
    movl	$1, %edi
    testq	%rsi, %rsi
    je	.LBB9_16
# %bb.24:                               # %next.993
    leaq	rv_fp_box(%rip), %rdx
    movq	%rax, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r14, %r9
    callq	asmx_render
    jmp	.LBB9_16
.LBB9_26:                               # %next.666
    leaq	rv_fp_ext(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %rdi
    testq	%rax, %rax
    je	.LBB9_28
# %bb.27:
    xorl	%esi, %esi
    jmp	.LBB9_29
.LBB9_28:                               # %next.674
    leaq	rv_fp_trunc(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movl	$1, %esi
    testq	%rax, %rax
    je	.LBB9_40
.LBB9_29:                               # %bb.extend
    cmpq	$4, %r13
    je	.LBB9_33
# %bb.30:                               # %bb.extend
    cmpq	$6, %r13
    jne	.LBB9_15
# %bb.31:                               # %next.1126
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.32:                               # %next.1134
    movq	40(%r15), %rcx
    callq	rv_fp_rounding
    testq	%rax, %rax
    je	.LBB9_15
.LBB9_33:                               # %bb.cast
    movq	%r14, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB9_15
# %bb.34:                               # %next.1148
    movq	%rax, %r14
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB9_15
# %bb.35:                               # %next.1155
    movq	%rax, %r9
    testq	%rdi, %rdi
    je	.LBB9_45
# %bb.36:                               # %next.1157
    leaq	rv_fp_unbox0(%rip), %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    callq	asmx_render
    movq	%rax, %rcx
    leaq	rv_fp_value0(%rip), %r9
    leaq	rv_fp_extend(%rip), %rdx
    jmp	.LBB9_46
.LBB9_40:                               # %next.682
    leaq	rv_fp_convert(%rip), %rdx
    movl	$5, %r8d
    movq	%rbp, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB9_49
# %bb.41:                               # %next.691
    leaq	rv_fp_flw(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_50
# %bb.42:                               # %bb.load_single
    movq	$1, 40(%rsp)
.LBB9_43:                               # %bb.load_single
    movq	$1, 32(%rsp)
    jmp	.LBB9_52
.LBB9_45:
    leaq	rv_fp_narrow(%rip), %rdx
    movq	%rbx, %rcx
.LBB9_46:                               # %bb.cast_conversion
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%xmm0, 8(%rdi)
    movq	%rdi, %r8
    callq	asmx_render
    movq	%rax, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
.LBB9_47:                               # %bb.box
    movq	%rsi, %r9
    callq	rv_fp_canonicalize
    jmp	.LBB9_23
.LBB9_49:                               # %bb.conversion
    movq	%rbp, 32(%rsp)
    movq	%rbx, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %r8
    movq	%r13, %r9
    callq	rv_fp_integer_convert
    jmp	.LBB9_17
.LBB9_50:                               # %next.699
    leaq	rv_fp_fld(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_53
# %bb.51:                               # %bb.load_double
    movq	$1, 40(%rsp)
    movq	$0, 32(%rsp)
.LBB9_52:                               # %bb.load_single
    movq	%rbx, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %r8
    movq	%r13, %r9
    callq	rv_fp_memory
    jmp	.LBB9_17
.LBB9_53:                               # %next.707
    leaq	rv_fp_fsw(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_55
# %bb.54:                               # %bb.store_single
    movq	$0, 40(%rsp)
    jmp	.LBB9_43
.LBB9_55:                               # %next.715
    leaq	rv_fp_fsd(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_57
# %bb.56:                               # %bb.store_double
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 32(%rsp)
    jmp	.LBB9_52
.LBB9_57:                               # %next.728.preheader
    leaq	rv_fp_operations(%rip), %rcx
    leaq	rv_fp_operations+18(%rip), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    xorl	%edi, %edi
    jmp	.LBB9_59
.LBB9_58:                               # %bb.advance
                                        #   in Loop: Header=BB9_59 Depth=1
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %rcx
    cmpb	$0, (%rsi)
    leaq	18(%rsi), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    je	.LBB9_16
.LBB9_59:                               # %next.728
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rsi
    callq	strlen
    movq	%rbp, %rcx
    movq	%rsi, %rdx
    movq	%rax, %rsi
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB9_58
# %bb.60:                               # %next.740
                                        #   in Loop: Header=BB9_59 Depth=1
    addq	%rbp, %rsi
    movq	%rsi, %rcx
    leaq	rv_fp_s(%rip), %rdx
    callq	asmx_streq
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    jne	.LBB9_62
# %bb.61:                               # %next.751
                                        #   in Loop: Header=BB9_59 Depth=1
    movq	%rsi, %rcx
    leaq	rv_fp_d(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_58
.LBB9_62:                               # %bb.prepare
    movq	72(%rsp), %rax                  # 8-byte Reload
    movzbl	-2(%rax), %ebp
    movzbl	-1(%rax), %eax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    leal	(,%rbp,2), %eax
    leaq	2(%rax), %rcx
    cmpq	%rcx, %r13
    jne	.LBB9_65
.LBB9_63:                               # %bb.destination
    testb	$8, 56(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_70
# %bb.64:                               # %next.812
    movq	%r14, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    jmp	.LBB9_71
.LBB9_65:                               # %next.776
    leaq	4(%rax), %rcx
    xorl	%edi, %edi
    cmpq	%rcx, %r13
    jne	.LBB9_16
# %bb.66:                               # %next.776
    movq	56(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx
    andl	$2, %ecx
    je	.LBB9_16
# %bb.67:                               # %next.787
    movq	16(%r15,%rax,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB9_15
# %bb.68:                               # %next.798
    movq	24(%r15,%rax,8), %rcx
    callq	rv_fp_rounding
    testq	%rax, %rax
    jne	.LBB9_63
    jmp	.LBB9_15
.LBB9_70:                               # %bb.integer_result
    movq	%r14, %rcx
    callq	asmx_rv_register
.LBB9_71:                               # %bb.first_operand
    movq	%rax, %r14
    testq	%rax, %rax
    je	.LBB9_15
# %bb.72:                               # %next.822
    cmpb	$48, (%r14)
    movq	%rbx, %rcx
    je	.LBB9_14
# %bb.73:                               # %next.828
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB9_15
# %bb.74:                               # %next.835
    movq	%rax, %r12
    cmpb	$1, %bpl
    jne	.LBB9_84
# %bb.75:                               # %bb.normalize.thread
    cmpq	$0, 64(%rsp)                    # 8-byte Folded Reload
    je	.LBB9_77
# %bb.76:                               # %next.879.thread
    leaq	rv_fp_unbox0(%rip), %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r12, %r9
    callq	asmx_render
    movq	%rax, %rbx
    leaq	rv_fp_value0(%rip), %r12
.LBB9_77:
    xorl	%r15d, %r15d
    xorl	%r13d, %r13d
.LBB9_78:                               # %bb.arithmetic
    movq	72(%rsp), %rsi                  # 8-byte Reload
    addq	$-10, %rsi
    movd	%esi, %xmm1
    movq	%rsi, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movq	48(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm1, (%rax)
    movd	%r12d, %xmm1
    movq	%r12, %xmm2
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
    movd	%r13d, %xmm2
    movq	%r13, %xmm3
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
    movdqu	%xmm1, 16(%rax)
    testb	$4, 56(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_88
# %bb.79:                               # %next.938
    cmpq	$0, 64(%rsp)                    # 8-byte Folded Reload
    leaq	rv_fp_f64(%rip), %rax
    leaq	rv_fp_f32(%rip), %r9
    cmoveq	%rax, %r9
    testq	%r15, %r15
    leaq	rv_fp_arithmetic1(%rip), %rax
    leaq	rv_fp_arithmetic2(%rip), %rcx
    cmoveq	%rax, %rcx
    testq	%r13, %r13
    leaq	rv_fp_arithmetic0(%rip), %rdx
    cmovneq	%rcx, %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    callq	asmx_render
    testq	%r15, %r15
    je	.LBB9_90
# %bb.80:                               # %next.956
    leaq	rv_fp_arithmetic3(%rip), %rdx
    movq	%rax, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r15, %r9
    jmp	.LBB9_89
.LBB9_84:                               # %next.839
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.85:                               # %next.847
    movq	40(%r15), %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    testq	%rax, %rax
    je	.LBB9_15
# %bb.86:                               # %next.856
    movq	%rax, %r13
    cmpb	$2, %bpl
    jne	.LBB9_96
# %bb.87:
    xorl	%r15d, %r15d
    jmp	.LBB9_98
.LBB9_88:                               # %bb.same_precision_move
    leaq	rv_fp_mov(%rip), %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r12, %r9
.LBB9_89:                               # %bb.finalize
    callq	asmx_render
.LBB9_90:                               # %bb.finalize
    movl	$1, %edi
    testb	$8, 56(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_16
# %bb.91:                               # %next.978
    testb	$1, 56(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_94
# %bb.92:
    movq	64(%rsp), %rsi                  # 8-byte Reload
    jmp	.LBB9_23
.LBB9_94:                               # %next.982
    movq	%rax, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %r8
    movq	64(%rsp), %rsi                  # 8-byte Reload
    jmp	.LBB9_47
.LBB9_96:                               # %next.860
    movq	48(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.97:                               # %next.868
    movq	56(%r15), %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_rv_fp_register
    movq	%rax, %r15
    testq	%rax, %rax
    je	.LBB9_15
.LBB9_98:                               # %bb.normalize
    cmpq	$0, 64(%rsp)                    # 8-byte Folded Reload
    je	.LBB9_78
# %bb.99:                               # %next.879
    leaq	rv_fp_unbox0(%rip), %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%rdi, %r8
    movq	%r12, %r9
    callq	asmx_render
    leaq	rv_fp_unbox1(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r13, %r9
    callq	asmx_render
    movq	%rax, %rbx
    leaq	rv_fp_value0(%rip), %r12
    leaq	rv_fp_value1(%rip), %r13
    testq	%r15, %r15
    je	.LBB9_102
# %bb.100:                              # %next.905
    leaq	rv_fp_unbox2(%rip), %rdx
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r15, %r9
    callq	asmx_render
    movq	%rax, %rbx
    leaq	rv_fp_value2(%rip), %r15
    jmp	.LBB9_78
.LBB9_15:
    xorl	%edi, %edi
.LBB9_16:                               # %common.ret
    movq	%rdi, %rax
.LBB9_17:                               # %common.ret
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
.LBB9_102:
    xorl	%r15d, %r15d
    jmp	.LBB9_78
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	rv_fp_operations                # @rv_fp_operations
rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"

    .globl	rv_fp_names                     # @rv_fp_names
rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"

    .globl	rv_fp_rne                       # @rv_fp_rne
rv_fp_rne:
    .asciz	"rne"

    .globl	rv_fp_dyn                       # @rv_fp_dyn
rv_fp_dyn:
    .asciz	"dyn"

    .globl	rv_fp_f32                       # @rv_fp_f32
rv_fp_f32:
    .asciz	".f32"

    .globl	rv_fp_f64                       # @rv_fp_f64
rv_fp_f64:
    .asciz	".f64"

    .globl	rv_fp_s                         # @rv_fp_s
rv_fp_s:
    .asciz	".s"

    .globl	rv_fp_d                         # @rv_fp_d
rv_fp_d:
    .asciz	".d"

    .globl	rv_fp_box                       # @rv_fp_box
rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"

    .globl	rv_fp_unbox0                    # @rv_fp_unbox0
rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_unbox1                    # @rv_fp_unbox1
rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_unbox2                    # @rv_fp_unbox2
rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_value0                    # @rv_fp_value0
rv_fp_value0:
    .asciz	"__asmx_rv_fp0"

    .globl	rv_fp_value1                    # @rv_fp_value1
rv_fp_value1:
    .asciz	"__asmx_rv_fp1"

    .globl	rv_fp_value2                    # @rv_fp_value2
rv_fp_value2:
    .asciz	"__asmx_rv_fp2"

    .globl	rv_fp_arithmetic0               # @rv_fp_arithmetic0
rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"

    .globl	rv_fp_arithmetic1               # @rv_fp_arithmetic1
rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	rv_fp_arithmetic2               # @rv_fp_arithmetic2
rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	rv_fp_arithmetic3               # @rv_fp_arithmetic3
rv_fp_arithmetic3:
    .asciz	"#s\n"

    .globl	rv_fp_canonical                 # @rv_fp_canonical
rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"

    .globl	rv_fp_nan32                     # @rv_fp_nan32
rv_fp_nan32:
    .asciz	"0x7fc00000"

    .globl	rv_fp_nan64                     # @rv_fp_nan64
rv_fp_nan64:
    .asciz	"0x7ff8000000000000"

    .globl	rv_fp_mov                       # @rv_fp_mov
rv_fp_mov:
    .asciz	"    mov #b, #s\n"

    .globl	rv_fp_mov32                     # @rv_fp_mov32
rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"

    .globl	rv_fp_to_d                      # @rv_fp_to_d
rv_fp_to_d:
    .asciz	"fmv.d.x"

    .globl	rv_fp_to_s                      # @rv_fp_to_s
rv_fp_to_s:
    .asciz	"fmv.w.x"

    .globl	rv_fp_from_d                    # @rv_fp_from_d
rv_fp_from_d:
    .asciz	"fmv.x.d"

    .globl	rv_fp_from_s                    # @rv_fp_from_s
rv_fp_from_s:
    .asciz	"fmv.x.w"

    .globl	rv_fp_ext                       # @rv_fp_ext
rv_fp_ext:
    .asciz	"fcvt.d.s"

    .globl	rv_fp_trunc                     # @rv_fp_trunc
rv_fp_trunc:
    .asciz	"fcvt.s.d"

    .globl	rv_fp_extend                    # @rv_fp_extend
rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"

    .globl	rv_fp_narrow                    # @rv_fp_narrow
rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"

    .globl	rv_fp_return                    # @rv_fp_return
rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"

    .globl	rv_fp_flw                       # @rv_fp_flw
rv_fp_flw:
    .asciz	"flw"

    .globl	rv_fp_fld                       # @rv_fp_fld
rv_fp_fld:
    .asciz	"fld"

    .globl	rv_fp_fsw                       # @rv_fp_fsw
rv_fp_fsw:
    .asciz	"fsw"

    .globl	rv_fp_fsd                       # @rv_fp_fsd
rv_fp_fsd:
    .asciz	"fsd"

    .globl	rv_fp_load32                    # @rv_fp_load32
rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"

    .globl	rv_fp_load64                    # @rv_fp_load64
rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"

    .globl	rv_fp_store32                   # @rv_fp_store32
rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"

    .globl	rv_fp_store64                   # @rv_fp_store64
rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"

    .globl	rv_fp_convert                   # @rv_fp_convert
rv_fp_convert:
    .asciz	"fcvt."

    .globl	rv_fp_rtz                       # @rv_fp_rtz
rv_fp_rtz:
    .asciz	"rtz"

    .globl	rv_fp_signed                    # @rv_fp_signed
rv_fp_signed:
    .asciz	"sitofp"

    .globl	rv_fp_unsigned                  # @rv_fp_unsigned
rv_fp_unsigned:
    .asciz	"uitofp"

    .globl	rv_fp_sat_signed32              # @rv_fp_sat_signed32
rv_fp_sat_signed32:
    .asciz	"fptosi32"

    .globl	rv_fp_sat_unsigned32            # @rv_fp_sat_unsigned32
rv_fp_sat_unsigned32:
    .asciz	"fptoui32"

    .globl	rv_fp_sat_signed64              # @rv_fp_sat_signed64
rv_fp_sat_signed64:
    .asciz	"fptosi"

    .globl	rv_fp_sat_unsigned64            # @rv_fp_sat_unsigned64
rv_fp_sat_unsigned64:
    .asciz	"fptoui"

    .globl	rv_fp_signed_max32              # @rv_fp_signed_max32
rv_fp_signed_max32:
    .asciz	"0x7fffffff"

    .globl	rv_fp_unsigned_max32            # @rv_fp_unsigned_max32
rv_fp_unsigned_max32:
    .asciz	"0xffffffff"

    .globl	rv_fp_signed_max64              # @rv_fp_signed_max64
rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"

    .globl	rv_fp_unsigned_max64            # @rv_fp_unsigned_max64
rv_fp_unsigned_max64:
    .asciz	"-1"

    .globl	rv_fp_zero_integer              # @rv_fp_zero_integer
rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"

    .globl	rv_fp_sign_integer              # @rv_fp_sign_integer
rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"

    .globl	rv_fp_integer                   # @rv_fp_integer
rv_fp_integer:
    .asciz	"__asmx_rv_int"

    .globl	rv_fp_check_nan                 # @rv_fp_check_nan
rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"

    .globl	rv_fp_saturate_nan              # @rv_fp_saturate_nan
rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"

    .globl	rv_fp_sign_result               # @rv_fp_sign_result
rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"

