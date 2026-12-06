    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	sparc_fp_name;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sparc_fp_name                   # -- Begin function sparc_fp_name
    .p2align	4
sparc_fp_name:                          # @sparc_fp_name
# %bb.0:                                # %entry
    leaq	sparc_float_registers(%rip), %rax
    leaq	(%rax,%rcx,4), %rax
    retq
                                        # -- End function
    .def	asmx_sparc_fp_argument;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_argument          # -- Begin function asmx_sparc_fp_argument
    .p2align	4
asmx_sparc_fp_argument:                 # @asmx_sparc_fp_argument
# %bb.0:                                # %entry
    cmpq	$4, %rdx
    jne	.LBB1_1
# %bb.3:                                # %bb.single_argument
    leaq	sparc_float_registers(%rip), %rax
    leaq	(%rax,%rcx,8), %rax
    addq	$4, %rax
    retq
.LBB1_1:                                # %next.14
    leaq	(%rcx,%rcx,4), %rax
    leaq	(%rcx,%rax,2), %rcx
    leaq	sparc_float_arguments(%rip), %rax
    addq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_sparc_fp_call_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_call_name         # -- Begin function asmx_sparc_fp_call_name
    .p2align	4
asmx_sparc_fp_call_name:                # @asmx_sparc_fp_call_name
# %bb.0:                                # %entry
    leaq	(%rcx,%rcx,2), %rax
    leaq	sparc_float_call_arguments(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    retq
                                        # -- End function
    .def	asmx_sparc_fp_call_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_sparc_fp_call_argument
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
    .globl	asmx_sparc_fp_call_argument
    .p2align	4
asmx_sparc_fp_call_argument:            # @asmx_sparc_fp_call_argument
.seh_proc asmx_sparc_fp_call_argument
# %bb.0:                                # %entry
    subq	$24, %rsp
    .seh_stackalloc 24
    movaps	%xmm6, (%rsp)                   # 16-byte Spill
    .seh_savexmm %xmm6, 0
    .seh_endprologue
    movq	%r9, %rax
    movq	%rdx, %r10
    leaq	(%r8,%r8,2), %rdx
    leaq	sparc_float_call_arguments(%rip), %r9
    leaq	(%r9,%rdx,4), %r9
    shlq	$3, %r8
    xorl	%edx, %edx
    cmpq	$4, %rax
    sete	%dl
    leaq	(%r8,%rdx,4), %rax
    leaq	sparc_read_single(%rip), %r8
    leaq	sparc_read_double(%rip), %rdx
    cmoveq	%r8, %rdx
    leaq	sparc_float_registers(%rip), %r8
    leaq	(%rax,%r8), %r11
    movd	%r11d, %xmm0
    movq	%r11, %xmm1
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
    leaq	4(%rax,%r8), %rax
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
    movdqu	%xmm0, 8(%r10)
    movq	%r10, %r8
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    .seh_startepilogue
    addq	$24, %rsp
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_fp_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_register          # -- Begin function asmx_sparc_fp_register
    .p2align	4
asmx_sparc_fp_register:                 # @asmx_sparc_fp_register
.seh_proc asmx_sparc_fp_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movzwl	(%rcx), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB4_6
# %bb.1:                                # %next.78
    movq	%r8, %rdi
    movq	%rdx, %rsi
    addq	$2, %rcx
    movq	%r8, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB4_6
# %bb.2:                                # %next.87
    movq	(%rdi), %rax
    cmpq	$32, %rsi
    jne	.LBB4_3
# %bb.5:                                # %bb.single
    cmpq	$32, %rax
    jae	.LBB4_6
    jmp	.LBB4_4
.LBB4_3:                                # %next.93
    cmpq	$64, %rax
    setae	%cl
    movl	%eax, %edx
    andl	$1, %edx
    orb	%cl, %dl
    je	.LBB4_4
.LBB4_6:                                # %bb.invalid
    movq	$-1, %rax
.LBB4_4:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	sparc_fp_pair;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function sparc_fp_pair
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
    .globl	sparc_fp_pair
    .p2align	4
sparc_fp_pair:                          # @sparc_fp_pair
# %bb.0:                                # %entry
    subq	$24, %rsp
    movaps	%xmm6, (%rsp)                   # 16-byte Spill
    leaq	sparc_float_registers(%rip), %rax
    leaq	(%rax,%rdx,4), %r8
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
    leaq	4(%rax,%rdx,4), %rax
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
    movdqu	%xmm0, 8(%rcx)
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    addq	$24, %rsp
    retq
                                        # -- End function
    .def	asmx_sparc_float_read;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_sparc_float_read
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
    .globl	asmx_sparc_float_read
    .p2align	4
asmx_sparc_float_read:                  # @asmx_sparc_float_read
.seh_proc asmx_sparc_float_read
# %bb.0:                                # %entry
    subq	$24, %rsp
    .seh_stackalloc 24
    movaps	%xmm6, (%rsp)                   # 16-byte Spill
    .seh_savexmm %xmm6, 0
    .seh_endprologue
    movq	%r9, %rax
    movq	%rdx, %r10
    movq	64(%rsp), %r9
    leaq	sparc_float_registers(%rip), %rdx
    leaq	(%rdx,%r8,4), %r11
    movd	%r11d, %xmm0
    movq	%r11, %xmm1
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
    leaq	4(%rdx,%r8,4), %rdx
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
    movdqu	%xmm0, 8(%r10)
    cmpq	$32, %rax
    leaq	sparc_read_single(%rip), %rax
    leaq	sparc_read_double(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r10, %r8
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    .seh_startepilogue
    addq	$24, %rsp
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_float_write;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_sparc_float_write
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
    .globl	asmx_sparc_float_write
    .p2align	4
asmx_sparc_float_write:                 # @asmx_sparc_float_write
.seh_proc asmx_sparc_float_write
# %bb.0:                                # %entry
    subq	$24, %rsp
    .seh_stackalloc 24
    movaps	%xmm6, (%rsp)                   # 16-byte Spill
    .seh_savexmm %xmm6, 0
    .seh_endprologue
    movq	%r9, %rax
    movq	%rdx, %r10
    movq	64(%rsp), %r9
    leaq	sparc_float_registers(%rip), %rdx
    leaq	(%rdx,%r8,4), %r11
    movd	%r11d, %xmm0
    movq	%r11, %xmm1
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
    leaq	4(%rdx,%r8,4), %rdx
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
    movdqu	%xmm0, 8(%r10)
    cmpq	$32, %rax
    leaq	sparc_write_single(%rip), %rax
    leaq	sparc_write_double(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r10, %r8
    movaps	(%rsp), %xmm6                   # 16-byte Reload
    .seh_startepilogue
    addq	$24, %rsp
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_float_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_sparc_float_return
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
    .globl	asmx_sparc_float_return
    .p2align	4
asmx_sparc_float_return:                # @asmx_sparc_float_return
.seh_proc asmx_sparc_float_return
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rdx, %rsi
    cmpq	$4, %r8
    leaq	sparc_float_registers(%rip), %rax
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
    movapd	.LCPI8_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    leaq	sparc_float_registers+4(%rip), %rax
    movq	%rax, %xmm2
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    pshufd	$68, %xmm2, %xmm4               # xmm4 = xmm2[0,1,0,1]
    movdqa	%xmm4, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    movdqa	%xmm2, %xmm3
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 8(%rdx)
    leaq	sparc_read_single(%rip), %rax
    leaq	sparc_read_double(%rip), %rdx
    cmoveq	%rax, %rdx
    leaq	sparc_fp_result(%rip), %rdi
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    leaq	sparc_fp_return(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_float_clobbers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_float_clobbers       # -- Begin function asmx_sparc_float_clobbers
    .p2align	4
asmx_sparc_float_clobbers:              # @asmx_sparc_float_clobbers
.seh_proc asmx_sparc_float_clobbers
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
    movq	%rdx, %rsi
    movq	%rcx, %rax
    xorl	%ebx, %ebx
    leaq	sparc_float_registers(%rip), %r14
    leaq	sparc_fp_kill(%rip), %rdi
    .p2align	4
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    leaq	(%rbx,%r14), %r9
    movq	%rax, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    callq	asmx_render
    addq	$4, %rbx
    cmpq	$256, %rbx                      # imm = 0x100
    jne	.LBB9_1
# %bb.2:                                # %next.234
    leaq	sparc_fcc_clobbers(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	sparc_fcc;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_fcc                       # -- Begin function sparc_fcc
    .p2align	4
sparc_fcc:                              # @sparc_fcc
# %bb.0:                                # %entry
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1667458597, %eax               # imm = 0x63636625
    jne	.LBB10_2
# %bb.1:                                # %next.252
    movzwl	4(%rcx), %eax
    addq	$-48, %rax
    cmpq	$4, %rax
    jb	.LBB10_4
.LBB10_2:
    xorl	%eax, %eax
    retq
.LBB10_4:                               # %next.260
    leaq	(%rax,%rax,4), %rcx
    leaq	sparc_fcc_names(%rip), %rax
    addq	%rcx, %rax
    retq
                                        # -- End function
    .def	sparc_fp_convert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function sparc_fp_convert
.LCPI11_0:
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
    .globl	sparc_fp_convert
    .p2align	4
sparc_fp_convert:                       # @sparc_fp_convert
.seh_proc sparc_fp_convert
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
    movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    cmpq	$4, %r9
    jne	.LBB11_8
# %bb.1:                                # %next.278
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %rsi
    movq	176(%rsp), %rdi
    leaq	sparc_fp_conversions(%rip), %rdx
    movl	$21, %r8d
    movq	%rdi, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB11_8
# %bb.2:                                # %next.287
    movq	16(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB11_8
# %bb.3:                                # %next.301
    movq	8(%rbx), %rcx
    movzwl	(%rcx), %edx
    cmpl	$26149, %edx                    # imm = 0x6625
    jne	.LBB11_8
# %bb.4:                                # %next.78.i
    movzbl	18(%rax), %ebp
    movzbl	19(%rax), %r14d
    movq	%rax, %r13
    movzbl	20(%rax), %r12d
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB11_8
# %bb.5:                                # %next.87.i
    movb	%r14b, 47(%rsp)                 # 1-byte Spill
    movq	%rsi, %rdx
    movq	(%rsi), %r14
    cmpb	$32, %bpl
    jne	.LBB11_13
# %bb.6:                                # %bb.single.i
    cmpq	$31, %r14
    jbe	.LBB11_15
    jmp	.LBB11_8
.LBB11_13:                              # %next.93.i
    xorl	%eax, %eax
    cmpq	$64, %r14
    setae	%al
    movl	%r14d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r14
    sete	%cl
    orb	%al, %cl
    jne	.LBB11_8
.LBB11_15:                              # %next.314
    movq	24(%rbx), %rcx
    movzwl	(%rcx), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB11_8
# %bb.16:                               # %next.78.i43
    addq	$2, %rcx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB11_8
# %bb.17:                               # %next.87.i47
    movq	%rsi, %r8
    movq	(%rsi), %rbx
    cmpb	$32, 47(%rsp)                   # 1-byte Folded Reload
    jne	.LBB11_22
# %bb.18:                               # %bb.single.i57
    cmpq	$31, %rbx
    movq	%r15, %rcx
    jbe	.LBB11_24
.LBB11_8:
    xorl	%eax, %eax
.LBB11_27:                              # %common.ret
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
.LBB11_22:                              # %next.93.i51
    xorl	%eax, %eax
    cmpq	$64, %rbx
    setae	%al
    movl	%ebx, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %rbx
    sete	%cl
    orb	%al, %cl
    movq	%r15, %rcx
    jne	.LBB11_8
.LBB11_24:                              # %next.327
    cmpb	$32, %bpl
    leaq	sparc_float_registers(%rip), %r15
    leaq	(%r15,%r14,4), %rax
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
    movapd	.LCPI11_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r15,%r14,4), %rax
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
    movdqu	%xmm0, 8(%r8)
    leaq	sparc_read_single(%rip), %rax
    leaq	sparc_read_double(%rip), %rdx
    cmoveq	%rax, %rdx
    leaq	sparc_fp_left(%rip), %r14
    movq	%r14, %r9
    callq	asmx_render
    movzwl	(%rdi), %ecx
    cmpl	$26982, %ecx                    # imm = 0x6966
    jne	.LBB11_26
# %bb.25:                               # %next.345
    leaq	sparc_fp_signed_word(%rip), %rdx
    leaq	sparc_fp_left(%rip), %r9
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
.LBB11_26:                              # %bb.conversion
    movzbl	%r12b, %ecx
    movd	%ecx, %xmm0
    addq	$8, %r13
    movd	%r13d, %xmm1
    movq	%r13, %xmm2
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
    movdqu	%xmm0, (%rsi)
    movq	%r14, %xmm0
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
    movq	%xmm0, 16(%rsi)
    leaq	sparc_fp_unary(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$32, 47(%rsp)                   # 1-byte Folded Reload
    leaq	(%r15,%rbx,4), %rcx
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
    leaq	4(%r15,%rbx,4), %rcx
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8(%rsi)
    leaq	sparc_write_single(%rip), %rcx
    leaq	sparc_write_double(%rip), %rdx
    cmoveq	%rcx, %rdx
    leaq	sparc_fp_result(%rip), %r9
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB11_27
    .seh_endproc
                                        # -- End function
    .def	sparc_fp_compare;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function sparc_fp_compare
.LCPI12_0:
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
    .globl	sparc_fp_compare
    .p2align	4
sparc_fp_compare:                       # @sparc_fp_compare
.seh_proc sparc_fp_compare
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
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    movq	160(%rsp), %rcx
    leaq	sparc_fp_compares(%rip), %rdx
    movl	$9, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB12_13
# %bb.1:                                # %next.403
    cmpq	$4, %rdi
    je	.LBB12_2
# %bb.3:                                # %next.403
    cmpq	$6, %rdi
    jne	.LBB12_13
# %bb.4:                                # %next.412
    movq	8(%r14), %rcx
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	$1667458597, %edx               # imm = 0x63636625
    jne	.LBB12_13
# %bb.5:                                # %next.252.i
    movzwl	4(%rcx), %ecx
    addq	$-48, %rcx
    cmpq	$3, %rcx
    ja	.LBB12_13
# %bb.6:                                # %sparc_fcc.exit
    leaq	(%rcx,%rcx,4), %rcx
    leaq	sparc_fcc_names(%rip), %rdi
    addq	%rcx, %rdi
    je	.LBB12_13
# %bb.7:                                # %next.419
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB12_13
# %bb.8:
    addq	$16, %r14
    jmp	.LBB12_9
.LBB12_2:
    leaq	sparc_fcc_names(%rip), %rdi
.LBB12_9:                               # %bb.operands
    movq	8(%r14), %rcx
    movzwl	(%rcx), %edx
    cmpl	$26149, %edx                    # imm = 0x6625
    jne	.LBB12_13
# %bb.10:                               # %next.78.i
    movzbl	8(%rax), %ebp
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB12_13
# %bb.11:                               # %next.87.i
    movq	(%rsi), %r12
    testb	%bpl, %bpl
    je	.LBB12_12
# %bb.14:                               # %bb.single.i
    cmpq	$31, %r12
    jbe	.LBB12_15
    jmp	.LBB12_13
.LBB12_12:                              # %next.93.i
    xorl	%eax, %eax
    cmpq	$64, %r12
    setae	%al
    movl	%r12d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r12
    sete	%cl
    orb	%al, %cl
    jne	.LBB12_13
.LBB12_15:                              # %next.446
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_13
# %bb.16:                               # %next.454
    movq	24(%r14), %rcx
    movzwl	(%rcx), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB12_13
# %bb.17:                               # %next.78.i49
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB12_13
# %bb.18:                               # %next.87.i53
    movq	(%rsi), %r15
    testb	%bpl, %bpl
    je	.LBB12_19
# %bb.21:                               # %bb.single.i63
    cmpq	$32, %r15
    jae	.LBB12_13
# %bb.22:
    leaq	sparc_read_single(%rip), %r14
    movb	$32, %bpl
    jmp	.LBB12_23
.LBB12_19:                              # %next.93.i57
    xorl	%eax, %eax
    cmpq	$64, %r15
    setae	%al
    movl	%r15d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r15
    sete	%cl
    orb	%al, %cl
    je	.LBB12_20
.LBB12_13:
    xorl	%eax, %eax
.LBB12_24:                              # %common.ret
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
.LBB12_20:
    leaq	sparc_read_double(%rip), %r14
    movb	$64, %bpl
.LBB12_23:                              # %next.467
    leaq	sparc_float_registers(%rip), %r13
    leaq	(,%r12,4), %rax
    addq	%r13, %rax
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
    movapd	.LCPI12_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r13,%r12,4), %rax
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
    movdqu	%xmm0, 8(%rsi)
    leaq	sparc_fp_left(%rip), %r9
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_render
    leaq	(,%r15,4), %rcx
    addq	%r13, %rcx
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
    leaq	4(%r13,%r15,4), %rcx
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8(%rsi)
    leaq	sparc_fp_right(%rip), %r9
    movq	%rax, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_render
    movzbl	%bpl, %ecx
    movq	%rcx, (%rsi)
    leaq	sparc_fp_predicates(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB12_24
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_float_branch;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_float_branch         # -- Begin function asmx_sparc_float_branch
    .p2align	4
asmx_sparc_float_branch:                # @asmx_sparc_float_branch
.seh_proc asmx_sparc_float_branch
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rcx
    leaq	sparc_fp_branches(%rip), %rdx
    movl	$9, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB13_28
# %bb.1:                                # %next.522
    movq	8(%rbx), %rcx
    cmpq	$2, %r14
    je	.LBB13_12
# %bb.2:                                # %next.522
    cmpq	$4, %r14
    je	.LBB13_8
# %bb.3:                                # %next.522
    cmpq	$6, %r14
    jne	.LBB13_28
# %bb.4:                                # %next.526
    cmpb	$44, (%rcx)
    jne	.LBB13_28
# %bb.5:                                # %next.534
    movq	%rax, %r15
    movq	16(%rbx), %r14
    leaq	sparc_fp_taken(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB13_7
# %bb.6:                                # %next.544
    leaq	sparc_fp_not_taken(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB13_28
.LBB13_7:                               # %bb.plain.thread
    movq	24(%rbx), %rcx
    addq	$16, %rbx
    movq	%r15, %rax
.LBB13_8:                               # %next.567
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	$1667458597, %edx               # imm = 0x63636625
    jne	.LBB13_28
# %bb.9:                                # %next.252.i
    movzwl	4(%rcx), %ecx
    addq	$-48, %rcx
    cmpq	$3, %rcx
    ja	.LBB13_28
# %bb.21:                               # %sparc_fcc.exit
    leaq	(%rcx,%rcx,4), %rcx
    leaq	sparc_fcc_names(%rip), %r14
    addq	%rcx, %r14
    je	.LBB13_28
# %bb.22:                               # %next.572
    movq	16(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB13_28
# %bb.23:                               # %next.580
    movq	%rax, %r12
    movq	24(%rbx), %rcx
    jmp	.LBB13_13
.LBB13_12:
    movq	%rax, %r12
    leaq	sparc_fcc_names(%rip), %r14
.LBB13_13:                              # %bb.condition
    callq	asmx_native_label
    testq	%rax, %rax
    je	.LBB13_28
# %bb.14:                               # %next.587
    movq	%rax, %rbx
    movq	128(%rsp), %r15
    movzbl	8(%r12), %ecx
    movb	$0, (%rdi)
    movb	$0, (%r15)
    movl	$5, %eax
    testl	%ecx, %ecx
    je	.LBB13_29
# %bb.15:                               # %next.587
    cmpl	$15, %ecx
    jne	.LBB13_24
# %bb.16:
    leaq	sparc_fp_jump(%rip), %rdx
    jmp	.LBB13_25
.LBB13_28:
    xorl	%eax, %eax
.LBB13_29:                              # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB13_24:                              # %next.599
    movzbl	%cl, %eax
    movq	%rax, (%rsi)
    leaq	sparc_fp_mask(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    leaq	sparc_fp_branch(%rip), %rdx
.LBB13_25:                              # %bb.transfer
    movq	%r15, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movl	$5, %eax
    jmp	.LBB13_29
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_sparc_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_sparc_float
.LCPI14_0:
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
    .globl	asmx_lower_sparc_float
    .p2align	4
asmx_lower_sparc_float:                 # @asmx_lower_sparc_float
.seh_proc asmx_lower_sparc_float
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
    movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r15
    leaq	sparc_float_operations(%rip), %rdx
    movl	$17, %r8d
    movq	%r15, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB14_28
# %bb.1:                                # %next.640
    movzbl	16(%rax), %ebp
    xorl	%ecx, %ecx
    cmpb	$2, %bpl
    setb	%cl
    leaq	4(,%rcx,2), %rcx
    cmpq	%rcx, %r14
    jne	.LBB14_15
# %bb.2:                                # %next.655
    movq	16(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB14_15
# %bb.3:                                # %next.663
    movq	8(%rbx), %rcx
    movzwl	(%rcx), %edx
    cmpl	$26149, %edx                    # imm = 0x6625
    jne	.LBB14_15
# %bb.4:                                # %next.78.i
    movq	%rax, %r13
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_15
# %bb.5:                                # %next.87.i
    movq	(%rsi), %rax
    testb	$1, %bpl
    je	.LBB14_6
# %bb.8:                                # %bb.single.i
    cmpq	$31, %rax
    ja	.LBB14_15
# %bb.9:
    leaq	sparc_read_single(%rip), %rdx
    jmp	.LBB14_10
.LBB14_28:                              # %bb.compare
    movq	%r15, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r14, %r9
    callq	sparc_fp_compare
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB14_27
# %bb.29:                               # %next.796
    movq	%r15, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r14, %r9
    callq	sparc_fp_convert
    jmp	.LBB14_27
.LBB14_6:                               # %next.93.i
    xorl	%ecx, %ecx
    cmpq	$64, %rax
    setae	%cl
    movl	%eax, %edx
    andl	$1, %edx
    orl	%edx, %ecx
    cmpq	$-1, %rax
    sete	%dl
    orb	%cl, %dl
    jne	.LBB14_15
# %bb.7:
    leaq	sparc_read_double(%rip), %rdx
.LBB14_10:                              # %next.676
    movl	%ebp, %ecx
    notb	%cl
    movzbl	%cl, %r15d
    andl	$1, %r15d
    shll	$5, %r15d
    addq	$32, %r15
    leaq	sparc_float_registers(%rip), %r12
    leaq	(%r12,%rax,4), %rcx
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
    movapd	.LCPI14_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r12,%rax,4), %rax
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
    movdqu	%xmm0, 8(%rsi)
    leaq	sparc_fp_left(%rip), %r14
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movq	24(%rbx), %rcx
    cmpb	$1, %bpl
    jbe	.LBB14_11
.LBB14_19:                              # %bb.result
    movzwl	(%rcx), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB14_15
# %bb.20:                               # %next.78.i100
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_15
# %bb.21:                               # %next.87.i104
    movq	(%rsi), %rbx
    testb	$1, %bpl
    je	.LBB14_22
# %bb.23:                               # %bb.single.i114
    cmpq	$31, %rbx
    jbe	.LBB14_24
    jmp	.LBB14_15
.LBB14_11:                              # %next.692
    movzwl	(%rcx), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB14_15
# %bb.12:                               # %next.78.i76
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_15
# %bb.13:                               # %next.87.i80
    movq	(%rsi), %r8
    testb	$1, %bpl
    je	.LBB14_14
# %bb.16:                               # %bb.single.i90
    cmpq	$31, %r8
    jbe	.LBB14_17
    jmp	.LBB14_15
.LBB14_22:                              # %next.93.i108
    xorl	%eax, %eax
    cmpq	$64, %rbx
    setae	%al
    movl	%ebx, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %rbx
    sete	%cl
    orb	%al, %cl
    jne	.LBB14_15
.LBB14_24:                              # %next.736
    cmpb	$3, %bpl
    ja	.LBB14_26
# %bb.25:                               # %next.741
    cmpb	$2, %bpl
    leaq	sparc_fp_unary(%rip), %rax
    leaq	sparc_fp_binary(%rip), %rdx
    cmovaeq	%rax, %rdx
    movd	%r15d, %xmm0
    addq	$8, %r13
    movd	%r13d, %xmm1
    movq	%r13, %xmm2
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
    movdqu	%xmm0, (%rsi)
    leaq	sparc_fp_left(%rip), %rax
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
    leaq	sparc_fp_right(%rip), %rax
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
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	sparc_fp_result(%rip), %r14
.LBB14_26:                              # %bb.store
    leaq	(%r12,%rbx,4), %rax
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
    leaq	4(%r12,%rbx,4), %rax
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
    movdqu	%xmm0, 8(%rsi)
    leaq	sparc_write_single(%rip), %rax
    leaq	sparc_write_double(%rip), %rdx
    testb	$1, %bpl
    cmovneq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB14_27
.LBB14_14:                              # %next.93.i84
    xorl	%eax, %eax
    cmpq	$64, %r8
    setae	%al
    movl	%r8d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r8
    sete	%cl
    orb	%al, %cl
    jne	.LBB14_15
.LBB14_17:                              # %next.703
    movq	32(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB14_15
# %bb.18:                               # %next.711
    leaq	sparc_fp_right(%rip), %rax
    movq	%rax, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r9
    callq	asmx_sparc_float_read
    movq	%rax, %rdi
    movq	40(%rbx), %rcx
    jmp	.LBB14_19
.LBB14_15:
    xorl	%eax, %eax
.LBB14_27:                              # %common.ret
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
    .section	.rdata,"dr"
    .globl	sparc_float_registers           # @sparc_float_registers
sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"

    .globl	sparc_float_arguments           # @sparc_float_arguments
sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"

    .globl	sparc_float_call_arguments      # @sparc_float_call_arguments
sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"

    .globl	sparc_float_operations          # @sparc_float_operations
sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"

    .globl	sparc_fp_left                   # @sparc_fp_left
sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"

    .globl	sparc_fp_right                  # @sparc_fp_right
sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"

    .globl	sparc_fp_result                 # @sparc_fp_result
sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"

    .globl	sparc_read_single               # @sparc_read_single
sparc_read_single:
    .asciz	"    mov32 #s, #b\n"

    .globl	sparc_read_double               # @sparc_read_double
sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"

    .globl	sparc_write_single              # @sparc_write_single
sparc_write_single:
    .asciz	"    mov32 #b, #s\n"

    .globl	sparc_write_double              # @sparc_write_double
sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"

    .globl	sparc_fp_binary                 # @sparc_fp_binary
sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"

    .globl	sparc_fp_unary                  # @sparc_fp_unary
sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"

    .globl	sparc_fp_return                 # @sparc_fp_return
sparc_fp_return:
    .asciz	"    ret #s\n"

    .globl	sparc_fp_conversions            # @sparc_fp_conversions
sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "

    .globl	sparc_fp_signed_word            # @sparc_fp_signed_word
sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	sparc_fp_kill                   # @sparc_fp_kill
sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	sparc_fcc_names                 # @sparc_fcc_names
sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"

    .globl	sparc_fcc_clobbers              # @sparc_fcc_clobbers
sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"

    .globl	sparc_fp_compares               # @sparc_fp_compares
sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"

    .globl	sparc_fp_branches               # @sparc_fp_branches
sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"

    .globl	sparc_fp_predicates             # @sparc_fp_predicates
sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"

    .globl	sparc_fp_mask                   # @sparc_fp_mask
sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"

    .globl	sparc_fp_branch                 # @sparc_fp_branch
sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"

    .globl	sparc_fp_jump                   # @sparc_fp_jump
sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	sparc_fp_taken                  # @sparc_fp_taken
sparc_fp_taken:
    .asciz	"pt"

    .globl	sparc_fp_not_taken              # @sparc_fp_not_taken
sparc_fp_not_taken:
    .asciz	"pn"

