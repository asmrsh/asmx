    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	o32_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	o32_register                    # -- Begin function o32_register
    .p2align	4
o32_register:                           # @o32_register
.seh_proc o32_register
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
    cmpb	$36, (%rcx)
    jne	.LBB0_9
# %bb.1:                                # %next.7
    movq	%rdx, %rbx
    movq	%rcx, %rdi
    incq	%rdi
    leaq	o32_zero_name(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %rsi
    testq	%rax, %rax
    jne	.LBB0_10
# %bb.2:                                # %next.17
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_3
# %bb.7:                                # %next.24
    movq	(%rbx), %r14
    testq	%r14, %r14
    je	.LBB0_10
# %bb.8:                                # %next.28
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB0_11
.LBB0_9:
    xorl	%esi, %esi
.LBB0_10:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
.LBB0_3:                                # %next.47.preheader
    leaq	o32_aliases+8(%rip), %rbx
    movl	$2, %r14d
    xorl	%esi, %esi
    jmp	.LBB0_4
    .p2align	4
.LBB0_6:                                # %bb.advance
                                        #   in Loop: Header=BB0_4 Depth=1
    incq	%r14
    addq	$4, %rbx
    cmpq	$26, %r14
    je	.LBB0_10
.LBB0_4:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	.LBB0_6
# %bb.5:                                # %next.51
                                        #   in Loop: Header=BB0_4 Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_6
.LBB0_11:                               # %bb.found
    leaq	o32_names(%rip), %rax
    leaq	(%rax,%r14,4), %rsi
    jmp	.LBB0_10
    .seh_endproc
                                        # -- End function
    .def	asmx_mips_o32_pointer_mask;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_mips_o32_pointer_mask      # -- Begin function asmx_mips_o32_pointer_mask
    .p2align	4
asmx_mips_o32_pointer_mask:             # @asmx_mips_o32_pointer_mask
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    testq	%rcx, %rcx
    je	.LBB1_5
# %bb.1:                                # %next.77
    movq	(%rcx), %r8
    testq	%r8, %r8
    je	.LBB1_5
# %bb.2:                                # %next.84.lr.ph
    cmpq	$1, %r8
    jne	.LBB1_6
# %bb.3:
    xorl	%eax, %eax
    xorl	%edx, %edx
    jmp	.LBB1_9
.LBB1_5:
    xorl	%eax, %eax
    jmp	.LBB1_10
.LBB1_6:                                # %next.84.lr.ph.new
    movq	%r8, %r10
    andq	$-2, %r10
    movq	%rcx, %r9
    leaq	25(%rcx), %r11
    xorl	%eax, %eax
    xorl	%edx, %edx
    .p2align	4
.LBB1_7:                                # %next.84
                                        # =>This Inner Loop Header: Depth=1
    xorl	%esi, %esi
    cmpb	$3, -1(%r11)
    sete	%sil
    movl	%edx, %ecx
    andb	$62, %cl
    shlq	%cl, %rsi
    movq	%rax, %rdi
    orq	%rsi, %rdi
    xorl	%eax, %eax
    cmpb	$3, (%r11)
    sete	%al
    leal	1(%rdx), %ecx
                                        # kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rax
    orq	%rdi, %rax
    addq	$2, %rdx
    addq	$2, %r11
    cmpq	%rdx, %r10
    jne	.LBB1_7
# %bb.8:                                # %bb.done.loopexit.unr-lcssa
    testb	$1, %r8b
    movq	%r9, %rcx
    je	.LBB1_10
.LBB1_9:                                # %next.84.epil.preheader
    movq	%rax, %r8
    xorl	%eax, %eax
    cmpb	$3, 24(%rcx,%rdx)
    sete	%al
    movl	%edx, %ecx
    shlq	%cl, %rax
    orq	%r8, %rax
.LBB1_10:                               # %bb.done
    popq	%rdi
    popq	%rsi
    retq
                                        # -- End function
    .def	o32_scalar_register;
    .scl	2;
    .type	32;
    .endef
    .globl	o32_scalar_register             # -- Begin function o32_scalar_register
    .p2align	4
o32_scalar_register:                    # @o32_scalar_register
.seh_proc o32_scalar_register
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
    cmpb	$36, (%rcx)
    jne	.LBB2_12
# %bb.1:                                # %next.7.i
    movq	%r8, %rsi
    movq	%rdx, %rbx
    movq	%rcx, %rdi
    incq	%rdi
    leaq	o32_zero_name(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    leaq	o32_zero_value(%rip), %rax
    testq	%rcx, %rcx
    je	.LBB2_2
.LBB2_10:                               # %next.111
    movzbl	1(%rax), %ecx
    addq	$-52, %rcx
    cmpq	$3, %rcx
    ja	.LBB2_13
# %bb.11:                               # %next.119
    btq	%rcx, %rsi
    jb	.LBB2_12
    jmp	.LBB2_13
.LBB2_2:                                # %next.17.i
    movq	%rax, %r15
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB2_3
# %bb.7:                                # %next.24.i
    movq	(%rbx), %r14
    testq	%r14, %r14
    movq	%r15, %rax
    je	.LBB2_10
# %bb.8:                                # %next.28.i
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB2_9
    jmp	.LBB2_12
.LBB2_3:                                # %next.47.i.preheader
    leaq	o32_aliases+8(%rip), %rbx
    movl	$2, %r14d
    jmp	.LBB2_4
    .p2align	4
.LBB2_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_4 Depth=1
    incq	%r14
    addq	$4, %rbx
    cmpq	$26, %r14
    je	.LBB2_12
.LBB2_4:                                # %next.47.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	.LBB2_6
# %bb.5:                                # %next.51.i
                                        #   in Loop: Header=BB2_4 Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_6
.LBB2_9:                                # %o32_register.exit
    shlq	$2, %r14
    leaq	o32_names(%rip), %rax
    addq	%r14, %rax
    jne	.LBB2_10
.LBB2_12:                               # %bb.invalid
    xorl	%eax, %eax
.LBB2_13:                               # %common.ret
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
    .def	o32_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function o32_memory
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
.LCPI3_3:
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
.LCPI3_4:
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
    .globl	o32_memory
    .p2align	4
o32_memory:                             # @o32_memory
.seh_proc o32_memory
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %rax
    andq	$-2, %rax
    cmpq	$6, %rax
    jne	.LBB3_31
# %bb.1:                                # %next.144
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rbp
    movq	(%r8), %rcx
    leaq	o32_memory_codes(%rip), %rdx
    movl	$6, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB3_31
# %bb.2:                                # %next.155
    movq	8(%rbx), %r15
    cmpb	$36, (%r15)
    jne	.LBB3_31
# %bb.3:                                # %next.7.i.i
    movzbl	4(%rax), %r13d
    movzbl	5(%rax), %eax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    incq	%r15
    leaq	o32_zero_name(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %rdi
    testq	%rax, %rax
    je	.LBB3_4
.LBB3_12:                               # %next.111.i
    movzbl	1(%rdi), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB3_14
# %bb.13:                               # %next.119.i
    movq	176(%rsp), %rcx
    btq	%rax, %rcx
    jb	.LBB3_31
.LBB3_14:                               # %next.176
    cmpb	$48, (%rdi)
    jne	.LBB3_16
# %bb.15:                               # %next.176
    movq	40(%rsp), %rax                  # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax
    andl	$2, %eax
    je	.LBB3_31
.LBB3_16:                               # %next.187
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_31
# %bb.17:                               # %next.195
    xorl	%eax, %eax
    cmpq	$6, %r14
    setne	%al
    movq	24(%rbx,%rax,8), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB3_31
# %bb.18:                               # %next.206
    leaq	24(,%rax,8), %rax
    movq	16(%rbx,%rax), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB3_31
# %bb.19:                               # %next.217
    movq	8(%rbx,%rax), %rcx
    movq	%rsi, %rdx
    callq	o32_register
    testq	%rax, %rax
    je	.LBB3_31
# %bb.20:                               # %next.229
    movq	%rax, %r15
    cmpq	$6, %r14
    jne	.LBB3_30
# %bb.21:
    leaq	o32_zero_value(%rip), %r14
    movq	%rbp, %rcx
    movq	%r13, %r12
    jmp	.LBB3_22
.LBB3_4:                                # %next.17.i.i
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_5
# %bb.9:                                # %next.24.i.i
    movq	(%rsi), %r12
    testq	%r12, %r12
    je	.LBB3_12
# %bb.10:                               # %next.28.i.i
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB3_11
    jmp	.LBB3_31
.LBB3_5:                                # %next.47.i.i.preheader
    leaq	o32_aliases+8(%rip), %rdi
    movl	$2, %r12d
    xorl	%eax, %eax
    jmp	.LBB3_6
    .p2align	4
.LBB3_8:                                # %bb.advance.i.i
                                        #   in Loop: Header=BB3_6 Depth=1
    incq	%r12
    addq	$4, %rdi
    cmpq	$26, %r12
    je	.LBB3_32
.LBB3_6:                                # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rdi)
    je	.LBB3_8
# %bb.7:                                # %next.51.i.i
                                        #   in Loop: Header=BB3_6 Depth=1
    movq	%r15, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB3_8
.LBB3_11:                               # %o32_register.exit.i
    shlq	$2, %r12
    leaq	o32_names(%rip), %rdi
    addq	%r12, %rdi
    jne	.LBB3_12
.LBB3_31:
    xorl	%eax, %eax
.LBB3_32:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB3_30:                               # %next.232
    movq	24(%rbx), %r14
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    movq	%rbp, %rcx
    movq	%r13, %r12
    je	.LBB3_31
.LBB3_22:                               # %bb.endian
    movq	184(%rsp), %rbp
    movq	40(%rsp), %rax                  # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax def $rax
    shrl	%eax
    andl	$1, %ebp
    testq	%r12, %r12
    cmoveq	%r12, %rbp
    xorl	%ebx, %ebx
    cmpq	$1, %r12
    setne	%bl
    shll	$4, %ebx
    addq	$16, %rbx
    testl	%ebp, %eax
    je	.LBB3_24
# %bb.23:                               # %next.255
    movq	%rsi, %rdx
    movq	%rdi, %r8
    movq	%rbx, %r9
    callq	asmx_native_byte_swap
    movq	%rax, %rcx
    leaq	o32_memory_bytes(%rip), %rdi
.LBB3_24:                               # %bb.access
    leaq	(%r12,%r12,2), %rax
    leaq	o32_memory_widths(%rip), %r9
    addq	%rax, %r9
    movq	40(%rsp), %r13                  # 8-byte Reload
    testb	$2, %r13b
    leaq	o32_memory_load(%rip), %rax
    leaq	o32_memory_store(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    movdqa	.LCPI3_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm3
    psrlq	$8, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rdi, %rax
    shrq	$40, %rax
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%rdi, %rax
    shrq	$48, %rax
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    movq	%rdi, %rax
    shrq	$56, %rax
    pand	.LCPI3_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movd	%r15d, %xmm2
    movq	%r15, %xmm3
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
    movdqu	%xmm1, 8(%rsi)
    movd	%r14d, %xmm1
    movq	%r14, %xmm2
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
    movq	%xmm1, 24(%rsi)
    movq	%rsi, %r8
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testb	$2, %r13b
    jne	.LBB3_32
# %bb.25:                               # %next.297
    testq	%rbp, %rbp
    je	.LBB3_27
# %bb.26:                               # %next.299
    movq	%rsi, %rdx
    movq	%rdi, %r8
    movq	%rbx, %r9
    callq	asmx_native_byte_swap
    leaq	o32_swapped_value(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movq	%rax, %rcx
.LBB3_27:                               # %bb.signed_load
    testb	$1, 40(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_29
# %bb.28:                               # %next.320
    cmpb	$1, %r12b
    setne	%al
    shlb	$3, %al
    orb	$16, %al
    movzbl	%al, %eax
    movq	%rax, (%rsi)
    leaq	o32_sign_load(%rip), %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
.LBB3_29:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB3_32
    .seh_endproc
                                        # -- End function
    .def	asmx_mips_o32_reorder;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_mips_o32_reorder           # -- Begin function asmx_mips_o32_reorder
    .p2align	4
asmx_mips_o32_reorder:                  # @asmx_mips_o32_reorder
.seh_proc asmx_mips_o32_reorder
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpq	$2, %rdx
    jne	.LBB4_1
# %bb.2:                                # %next.344
    movq	%rcx, %rsi
    movq	%r8, %rdi
    movq	(%rcx), %rcx
    leaq	o32_set(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_3
# %bb.4:                                # %next.354
    movq	8(%rsi), %rsi
    leaq	o32_noreorder(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB4_9
# %bb.5:                                # %next.364
    leaq	o32_reorder(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_8
# %bb.6:                                # %next.372
    leaq	o32_push(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_8
# %bb.7:                                # %next.380
    leaq	o32_pop(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	%rdi, %rax
    testq	%rcx, %rcx
    je	.LBB4_9
.LBB4_8:                                # %bb.unknown_order
    xorl	%eax, %eax
    jmp	.LBB4_9
.LBB4_1:
    movq	%r8, %rax
    jmp	.LBB4_9
.LBB4_3:
    movq	%rdi, %rax
.LBB4_9:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	o32_trap;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function o32_trap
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
.LCPI5_2:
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
.LCPI5_3:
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
    .text
    .globl	o32_trap
    .p2align	4
o32_trap:                               # @o32_trap
.seh_proc o32_trap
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_41
# %bb.1:                                # %next.406
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rcx
    leaq	o32_traps(%rip), %rdx
    movl	$17, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB5_41
# %bb.2:                                # %next.417
    movzbl	16(%rax), %r13d
    cmpq	$6, %r14
    jne	.LBB5_6
# %bb.3:                                # %next.425
    testb	$2, %r13b
    jne	.LBB5_41
# %bb.4:                                # %next.427
    movq	32(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_41
# %bb.5:                                # %next.435
    movq	40(%rbx), %rcx
    movq	%rsi, %rdx
    movq	%rax, %r14
    callq	asmx_literal
    movq	%rax, %rcx
    movq	%r14, %rax
    testq	%rcx, %rcx
    je	.LBB5_41
.LBB5_6:                                # %bb.operands
    movq	16(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_41
# %bb.7:                                # %next.452
    movq	8(%rbx), %r14
    cmpb	$36, (%r14)
    jne	.LBB5_41
# %bb.8:                                # %next.7.i.i
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    incq	%r14
    leaq	o32_zero_name(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %r15
    testq	%rax, %rax
    je	.LBB5_24
.LBB5_9:                                # %next.111.i
    movq	176(%rsp), %rbp
    movzbl	1(%r15), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB5_18
# %bb.10:                               # %next.119.i
    btq	%rax, %rbp
    jb	.LBB5_41
.LBB5_18:                               # %next.463
    movq	24(%rbx), %rbx
    testb	$2, %r13b
    jne	.LBB5_29
# %bb.19:                               # %next.467
    cmpb	$36, (%rbx)
    jne	.LBB5_41
# %bb.20:                               # %next.7.i.i68
    incq	%rbx
    leaq	o32_zero_name(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %r14
    testq	%rax, %rax
    je	.LBB5_43
.LBB5_21:                               # %next.111.i72
    movzbl	1(%r14), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB5_31
# %bb.22:                               # %next.119.i81
    btq	%rax, %rbp
    jb	.LBB5_41
    jmp	.LBB5_31
.LBB5_24:                               # %next.17.i.i
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_34
# %bb.25:                               # %next.24.i.i
    movq	(%rsi), %rbp
    testq	%rbp, %rbp
    je	.LBB5_9
# %bb.26:                               # %next.28.i.i
    leaq	-2(%rbp), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbp, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB5_38
    jmp	.LBB5_41
.LBB5_29:                               # %bb.constant
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_41
# %bb.30:                               # %next.483
    movq	(%rsi), %rcx
    movswq	%cx, %rax
    movd	%ecx, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$32, %xmm1
    psrlq	$40, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpcklwd	%xmm0, %xmm4            # xmm4 = xmm4[0],xmm0[0],xmm4[1],xmm0[1],xmm4[2],xmm0[2],xmm4[3],xmm0[3]
    pshuflw	$225, %xmm4, %xmm0              # xmm0 = xmm4[1,0,2,3,4,5,6,7]
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI5_1(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI5_2(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rsi)
    leaq	o32_narrow_immediate(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	o32_immediate(%rip), %r14
.LBB5_31:                               # %bb.operands_ready
    movd	%r15d, %xmm0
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
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r14, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI5_3(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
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
    movq	%r14, %rax
    shrq	$40, %rax
    movdqa	.LCPI5_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm4
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm4, %xmm1
    movq	%r14, %rax
    shrq	$48, %rax
    movdqa	.LCPI5_1(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %r14
    pand	.LCPI5_2(%rip), %xmm2
    movd	%r14d, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rsi)
    testb	$1, %r13b
    je	.LBB5_33
# %bb.32:                               # %next.510
    leaq	o32_sign_left(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	o32_sign_right(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	o32_left(%rip), %rax
    movq	%rax, %xmm0
    movdqa	%xmm0, %xmm1
    psrlq	$32, %xmm1
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movdqa	%xmm0, %xmm1
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    leaq	o32_right(%rip), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    pshufd	$68, %xmm1, %xmm3               # xmm3 = xmm1[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movdqa	%xmm1, %xmm2
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rsi)
.LBB5_33:                               # %bb.condition
    movq	40(%rsp), %rax                  # 8-byte Reload
    addq	$8, %rax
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
    movq	%xmm0, (%rsi)
    leaq	o32_conditional_trap(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB5_42
.LBB5_34:                               # %next.47.i.i.preheader
    leaq	o32_aliases+8(%rip), %r15
    movl	$2, %ebp
    xorl	%eax, %eax
    jmp	.LBB5_36
.LBB5_35:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB5_36 Depth=1
    incq	%rbp
    addq	$4, %r15
    cmpq	$26, %rbp
    je	.LBB5_42
.LBB5_36:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	.LBB5_35
# %bb.37:                               # %next.51.i.i
                                        #   in Loop: Header=BB5_36 Depth=1
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB5_35
.LBB5_38:                               # %o32_register.exit.i
    shlq	$2, %rbp
    leaq	o32_names(%rip), %r15
    addq	%rbp, %r15
    jne	.LBB5_9
.LBB5_41:
    xorl	%eax, %eax
.LBB5_42:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB5_43:                               # %next.17.i.i83
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_47
# %bb.44:                               # %next.24.i.i86
    movq	(%rsi), %r12
    testq	%r12, %r12
    je	.LBB5_21
# %bb.45:                               # %next.28.i.i90
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    je	.LBB5_41
    jmp	.LBB5_51
.LBB5_47:                               # %next.47.i.i100.preheader
    leaq	o32_aliases+8(%rip), %r14
    movl	$2, %r12d
    xorl	%eax, %eax
    jmp	.LBB5_49
.LBB5_48:                               # %bb.advance.i.i110
                                        #   in Loop: Header=BB5_49 Depth=1
    incq	%r12
    addq	$4, %r14
    cmpq	$26, %r12
    je	.LBB5_42
.LBB5_49:                               # %next.47.i.i100
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	.LBB5_48
# %bb.50:                               # %next.51.i.i107
                                        #   in Loop: Header=BB5_49 Depth=1
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB5_48
.LBB5_51:                               # %o32_register.exit.i95
    shlq	$2, %r12
    leaq	o32_names(%rip), %r14
    addq	%r12, %r14
    jne	.LBB5_21
    jmp	.LBB5_41
    .seh_endproc
                                        # -- End function
    .def	o32_branches;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function o32_branches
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
    .globl	o32_branches
    .p2align	4
o32_branches:                           # @o32_branches
.seh_proc o32_branches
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r12
    cmpq	$2, %r9
    jne	.LBB6_1
# %bb.37:                               # %bb.unconditional
    leaq	o32_jump(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_40
# %bb.38:                               # %next.676
    movq	8(%r14), %rcx
    movb	$0, (%rdi)
    leaq	o32_branch_jump(%rip), %rdi
.LBB6_39:                               # %bb.label
    callq	asmx_native_label
    testq	%rax, %rax
    je	.LBB6_40
# %bb.42:                               # %next.686
    movq	176(%rsp), %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movl	$3, %eax
    jmp	.LBB6_41
.LBB6_1:                                # %next.564
    movq	%r9, %r15
    movq	184(%rsp), %r13
    leaq	o32_ne(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %rbx
    testq	%rax, %rax
    jne	.LBB6_9
# %bb.2:                                # %next.572
    leaq	o32_eq(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_3
.LBB6_9:                                # %bb.two_registers
    cmpq	$6, %r15
    jne	.LBB6_40
# %bb.10:                               # %next.607
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_40
# %bb.11:                               # %next.615
    movq	24(%r14), %r15
    cmpb	$36, (%r15)
    jne	.LBB6_40
# %bb.12:                               # %next.7.i.i
    incq	%r15
    leaq	o32_zero_name(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %r12
    testq	%rax, %rax
    je	.LBB6_13
.LBB6_21:                               # %next.111.i
    movzbl	1(%r12), %ecx
    addq	$-52, %rcx
    movl	$40, %eax
    cmpq	$3, %rcx
    ja	.LBB6_23
# %bb.22:                               # %next.119.i
    btq	%rcx, %r13
    jb	.LBB6_40
    jmp	.LBB6_23
.LBB6_3:                                # %next.580
    leaq	o32_nez(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_4
# %bb.7:                                # %bb.one_register
    cmpq	$4, %r15
    jne	.LBB6_40
# %bb.8:
    movl	$1, %ebx
    jmp	.LBB6_6
.LBB6_4:                                # %next.588
    movq	%rax, %rbx
    leaq	o32_eqz(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    cmpq	$4, %r15
    jne	.LBB6_41
# %bb.5:                                # %next.588
    testq	%rcx, %rcx
    je	.LBB6_41
.LBB6_6:
    leaq	o32_zero_value(%rip), %r12
    movl	$24, %eax
.LBB6_23:                               # %bb.left_operand
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_40
# %bb.24:                               # %next.636
    movq	8(%r14), %r15
    cmpb	$36, (%r15)
    jne	.LBB6_40
# %bb.25:                               # %next.7.i.i61
    movq	(%r14,%rax), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    incq	%r15
    leaq	o32_zero_name(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %r14
    testq	%rax, %rax
    je	.LBB6_26
.LBB6_34:                               # %next.111.i65
    movzbl	1(%r14), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB6_36
# %bb.35:                               # %next.119.i74
    btq	%rax, %r13
    jb	.LBB6_40
.LBB6_36:                               # %next.647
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%rsi)
    testq	%rbx, %rbx
    leaq	o32_branch_eq(%rip), %rax
    leaq	o32_branch_ne(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	o32_branch_conditional(%rip), %rdi
    movq	40(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB6_39
.LBB6_13:                               # %next.17.i.i
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_14
# %bb.18:                               # %next.24.i.i
    movq	(%rsi), %rbp
    testq	%rbp, %rbp
    je	.LBB6_21
# %bb.19:                               # %next.28.i.i
    leaq	-2(%rbp), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbp, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB6_20
    jmp	.LBB6_40
.LBB6_14:                               # %next.47.i.i.preheader
    leaq	o32_aliases+8(%rip), %r12
    movl	$2, %ebp
    xorl	%eax, %eax
    jmp	.LBB6_15
.LBB6_17:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB6_15 Depth=1
    incq	%rbp
    addq	$4, %r12
    cmpq	$26, %rbp
    je	.LBB6_41
.LBB6_15:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r12)
    je	.LBB6_17
# %bb.16:                               # %next.51.i.i
                                        #   in Loop: Header=BB6_15 Depth=1
    movq	%r15, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB6_17
.LBB6_20:                               # %o32_register.exit.i
    shlq	$2, %rbp
    leaq	o32_names(%rip), %r12
    addq	%rbp, %r12
    jne	.LBB6_21
    jmp	.LBB6_40
.LBB6_26:                               # %next.17.i.i76
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_27
# %bb.31:                               # %next.24.i.i79
    movq	(%rsi), %rbp
    testq	%rbp, %rbp
    je	.LBB6_34
# %bb.32:                               # %next.28.i.i83
    leaq	-2(%rbp), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbp, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB6_33
    jmp	.LBB6_40
.LBB6_27:                               # %next.47.i.i93.preheader
    leaq	o32_aliases+8(%rip), %r14
    movl	$2, %ebp
    xorl	%eax, %eax
    jmp	.LBB6_28
.LBB6_30:                               # %bb.advance.i.i103
                                        #   in Loop: Header=BB6_28 Depth=1
    incq	%rbp
    addq	$4, %r14
    cmpq	$26, %rbp
    je	.LBB6_41
.LBB6_28:                               # %next.47.i.i93
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	.LBB6_30
# %bb.29:                               # %next.51.i.i100
                                        #   in Loop: Header=BB6_28 Depth=1
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB6_30
.LBB6_33:                               # %o32_register.exit.i88
    shlq	$2, %rbp
    leaq	o32_names(%rip), %r14
    addq	%rbp, %r14
    jne	.LBB6_34
.LBB6_40:
    xorl	%eax, %eax
.LBB6_41:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
    .def	asmx_lower_mips_o32;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_mips_o32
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
.LCPI7_1:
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
.LCPI7_2:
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
.LCPI7_3:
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
.LCPI7_4:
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
    .text
    .globl	asmx_lower_mips_o32
    .p2align	4
asmx_lower_mips_o32:                    # @asmx_lower_mips_o32
.seh_proc asmx_lower_mips_o32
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
    movq	%r9, %rbx
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	224(%rsp), %r12
    cmpq	$2, %r9
    je	.LBB7_12
# %bb.1:                                # %next.709
    movq	%rbx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB7_10
# %bb.2:                                # %next.718
    movq	(%r15), %rcx
    leaq	o32_operations(%rip), %rdx
    movl	$17, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB7_10
# %bb.3:                                # %next.729
    cmpq	$6, %rbx
    sete	%cl
    movzbl	16(%rax), %r9d
    leaq	-4(%r9), %rbp
    leal	-1(%r9), %edx
    cmpb	$10, %dl
    setb	%dl
    cmpq	$6, %rbp
    setae	%r8b
    andb	%dl, %r8b
    cmpb	%r8b, %cl
    je	.LBB7_16
# %bb.4:                                # %next.752
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_16
# %bb.5:                                # %next.760
    movq	8(%r15), %r14
    cmpb	$36, (%r14)
    jne	.LBB7_16
# %bb.6:                                # %next.7.i.i
    movq	%r9, 72(%rsp)                   # 8-byte Spill
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    incq	%r14
    leaq	o32_zero_name(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    leaq	o32_zero_value(%rip), %rbx
    testq	%rax, %rax
    je	.LBB7_22
.LBB7_7:                                # %next.111.i
    movzbl	1(%rbx), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB7_19
# %bb.8:                                # %next.119.i
    btq	%rax, %r12
    jb	.LBB7_16
.LBB7_19:                               # %next.771
    movzbl	(%rbx), %eax
    movq	72(%rsp), %r13                  # 8-byte Reload
    cmpb	$10, %r13b
    ja	.LBB7_26
# %bb.20:                               # %next.771
    cmpb	$48, %al
    je	.LBB7_16
.LBB7_26:                               # %next.782
    movb	%al, 55(%rsp)                   # 1-byte Spill
    movq	24(%r15), %rcx
    movl	%r13d, %r14d
    andl	$-2, %r14d
    cmpq	$2, %r14
    jne	.LBB7_36
# %bb.27:                               # %bb.move_immediate
    movq	%rcx, %r14
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB7_16
# %bb.28:                               # %next.918
    cmpl	$3, %r13d
    jne	.LBB7_44
# %bb.29:
    leaq	o32_sixteen(%rip), %r15
    movq	56(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rcx
    jmp	.LBB7_40
.LBB7_10:                               # %bb.memory
    movq	232(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	%r12, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	o32_memory
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB7_51
# %bb.11:                               # %next.1019
    movq	%r12, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	o32_trap
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB7_51
.LBB7_12:                               # %bb.branch
    cmpq	$0, 216(%rsp)
    je	.LBB7_14
.LBB7_16:
    xorl	%eax, %eax
.LBB7_51:                               # %common.ret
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
.LBB7_14:                               # %next.1034
    movq	208(%rsp), %r14
    movq	%rbx, %r13
    xorq	$2, %r13
    movq	%r12, 40(%rsp)
    movq	%r14, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	o32_branches
    orq	%rax, %r13
    jne	.LBB7_51
# %bb.15:                               # %next.1053
    movq	$14, 32(%rsp)
    movl	$2, %r9d
    movq	%r14, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    callq	asmx_lower_other
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    shll	$2, %eax
    jmp	.LBB7_51
.LBB7_22:                               # %next.17.i.i
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB7_30
# %bb.23:                               # %next.24.i.i
    movq	(%rsi), %r13
    testq	%r13, %r13
    je	.LBB7_7
# %bb.24:                               # %next.28.i.i
    leaq	-2(%r13), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r13, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB7_34
    jmp	.LBB7_16
.LBB7_30:                               # %next.47.i.i.preheader
    leaq	o32_aliases+8(%rip), %rbx
    movl	$2, %r13d
    xorl	%eax, %eax
    jmp	.LBB7_32
.LBB7_31:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB7_32 Depth=1
    incq	%r13
    addq	$4, %rbx
    cmpq	$26, %r13
    je	.LBB7_51
.LBB7_32:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	.LBB7_31
# %bb.33:                               # %next.51.i.i
                                        #   in Loop: Header=BB7_32 Depth=1
    movq	%r14, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB7_31
.LBB7_34:                               # %o32_register.exit.i
    shlq	$2, %r13
    leaq	o32_names(%rip), %rbx
    addq	%r13, %rbx
    jne	.LBB7_7
    jmp	.LBB7_16
.LBB7_36:                               # %next.791
    movq	%rsi, %rdx
    movq	%r12, %r8
    callq	o32_scalar_register
    testq	%rax, %rax
    je	.LBB7_16
# %bb.37:                               # %next.800
    movq	%rax, %rcx
    cmpq	$1, %r13
    je	.LBB7_47
# %bb.38:                               # %next.800
    cmpl	$10, %r13d
    movq	56(%rsp), %rax                  # 8-byte Reload
    jne	.LBB7_52
# %bb.39:
    movq	%rcx, %r15
    leaq	o32_zero_value(%rip), %rcx
.LBB7_40:                               # %bb.binary_result
    movd	%r15d, %xmm1
    movq	%r15, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movq	%xmm1, 24(%rsi)
    cmpb	$10, %r13b
    ja	.LBB7_45
# %bb.41:
    leaq	o32_binary(%rip), %rdx
    jmp	.LBB7_48
.LBB7_44:
    leaq	o32_move(%rip), %rdx
    movq	56(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rcx
    jmp	.LBB7_48
.LBB7_45:                               # %bb.overflow
    movd	%ecx, %xmm1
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rsi)
    cmpl	$13, %r13d
    leaq	o32_sub_overflow(%rip), %rax
    leaq	o32_add_overflow(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	o32_trap_overflow(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpb	$48, 55(%rsp)                   # 1-byte Folded Reload
    je	.LBB7_51
# %bb.46:                               # %next.993
    leaq	o32_overflow_result(%rip), %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    jmp	.LBB7_50
.LBB7_47:
    leaq	o32_move(%rip), %rdx
    movq	56(%rsp), %rax                  # 8-byte Reload
.LBB7_48:                               # %bb.render
    addq	$8, %rax
    movd	%eax, %xmm1
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm1, (%rsi)
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI7_3(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm2, %xmm5                    # xmm5 = xmm2[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rcx, %rax
    shrq	$40, %rax
    movdqa	.LCPI7_4(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm4
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm4, %xmm0
    movq	%rcx, %rax
    shrq	$48, %rax
    movdqa	.LCPI7_1(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%eax, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	.LCPI7_2(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rsi)
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpl	$9, %r13d
    jne	.LBB7_51
# %bb.49:                               # %next.954
    leaq	o32_complement(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
.LBB7_50:                               # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB7_51
.LBB7_52:                               # %next.808
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB7_16
# %bb.53:                               # %next.816
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	40(%r15), %r15
    cmpl	$2, %ebp
    jb	.LBB7_56
# %bb.54:                               # %switch.early.test
    cmpb	$12, %r13b
    ja	.LBB7_62
# %bb.55:                               # %switch.early.test
    movl	$4480, %eax                     # imm = 0x1180
    btl	%r13d, %eax
    jae	.LBB7_62
.LBB7_56:                               # %bb.immediate_rhs
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB7_16
# %bb.57:                               # %next.855
    cmpl	$4, %r13d
    jne	.LBB7_61
# %bb.58:
    movq	56(%rsp), %rax                  # 8-byte Reload
    movq	64(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB7_40
.LBB7_61:                               # %next.861
    movq	(%rsi), %rcx
    movswq	%cx, %rax
    movd	%ecx, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$32, %xmm1
    psrlq	$40, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpcklwd	%xmm0, %xmm4            # xmm4 = xmm4[0],xmm0[0],xmm4[1],xmm0[1],xmm4[2],xmm0[2],xmm4[3],xmm0[3]
    pshuflw	$225, %xmm4, %xmm0              # xmm0 = xmm4[1,0,2,3,4,5,6,7]
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI7_1(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI7_2(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rsi)
    leaq	o32_narrow_immediate(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	o32_immediate(%rip), %r15
    jmp	.LBB7_63
.LBB7_62:                               # %next.839
    movq	%r15, %rcx
    movq	%rsi, %rdx
    movq	%r12, %r8
    callq	o32_scalar_register
    movq	%rax, %r15
    testq	%rax, %rax
    je	.LBB7_16
.LBB7_63:                               # %bb.signed_inputs
    cmpl	$6, %r14d
    movq	64(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB7_65
# %bb.64:                               # %next.885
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r15d, %xmm2
    movq	%r15, %xmm3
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
    movdqu	%xmm0, 16(%rsi)
    leaq	o32_sign_left(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	o32_sign_right(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	o32_left(%rip), %rcx
    leaq	o32_right(%rip), %r15
.LBB7_65:
    movq	56(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB7_40
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	o32_operations                  # @o32_operations
o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"

    .globl	o32_traps                       # @o32_traps
o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"

    .globl	o32_aliases                     # @o32_aliases
o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"

    .globl	o32_names                       # @o32_names
o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"

    .globl	o32_zero_name                   # @o32_zero_name
o32_zero_name:
    .asciz	"zero"

    .globl	o32_zero_value                  # @o32_zero_value
o32_zero_value:
    .asciz	"0"

    .globl	o32_sixteen                     # @o32_sixteen
o32_sixteen:
    .asciz	"16"

    .globl	o32_immediate                   # @o32_immediate
o32_immediate:
    .asciz	"__asmx_o32_imm"

    .globl	o32_left                        # @o32_left
o32_left:
    .asciz	"__asmx_o32_left"

    .globl	o32_right                       # @o32_right
o32_right:
    .asciz	"__asmx_o32_right"

    .globl	o32_complement                  # @o32_complement
o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"

    .globl	o32_narrow_immediate            # @o32_narrow_immediate
o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"

    .globl	o32_move                        # @o32_move
o32_move:
    .asciz	"    #a #b, #c\n"

    .globl	o32_binary                      # @o32_binary
o32_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	o32_sign_left                   # @o32_sign_left
o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"

    .globl	o32_sign_right                  # @o32_sign_right
o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"

    .globl	o32_jump                        # @o32_jump
o32_jump:
    .asciz	"b"

    .globl	o32_eq                          # @o32_eq
o32_eq:
    .asciz	"beq"

    .globl	o32_ne                          # @o32_ne
o32_ne:
    .asciz	"bne"

    .globl	o32_eqz                         # @o32_eqz
o32_eqz:
    .asciz	"beqz"

    .globl	o32_nez                         # @o32_nez
o32_nez:
    .asciz	"bnez"

    .globl	o32_branch_jump                 # @o32_branch_jump
o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	o32_branch_eq                   # @o32_branch_eq
o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"

    .globl	o32_branch_ne                   # @o32_branch_ne
o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"

    .globl	o32_branch_conditional          # @o32_branch_conditional
o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"

    .globl	o32_set                         # @o32_set
o32_set:
    .asciz	".set"

    .globl	o32_noreorder                   # @o32_noreorder
o32_noreorder:
    .asciz	"noreorder"

    .globl	o32_reorder                     # @o32_reorder
o32_reorder:
    .asciz	"reorder"

    .globl	o32_push                        # @o32_push
o32_push:
    .asciz	"push"

    .globl	o32_pop                         # @o32_pop
o32_pop:
    .asciz	"pop"

    .globl	o32_memory_codes                # @o32_memory_codes
o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"

    .globl	o32_memory_widths               # @o32_memory_widths
o32_memory_widths:
    .asciz	"8\000\00016\00032"

    .globl	o32_memory_load                 # @o32_memory_load
o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"

    .globl	o32_memory_store                # @o32_memory_store
o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	o32_memory_bytes                # @o32_memory_bytes
o32_memory_bytes:
    .asciz	"__asmx_endian_value"

    .globl	o32_swapped_value               # @o32_swapped_value
o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"

    .globl	o32_sign_load                   # @o32_sign_load
o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"

    .globl	o32_conditional_trap            # @o32_conditional_trap
o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	o32_add_overflow                # @o32_add_overflow
o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"

    .globl	o32_sub_overflow                # @o32_sub_overflow
o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"

    .globl	o32_trap_overflow               # @o32_trap_overflow
o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	o32_overflow_result             # @o32_overflow_result
o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"

