    .att_syntax
    .file	"<stdin>"
    .text
    .globl	sparc_fp_name                   # -- Begin function sparc_fp_name
    .type	sparc_fp_name,@function
sparc_fp_name:                          # @sparc_fp_name
# %bb.0:                                # %entry
    leaq	(,%rdi,4), %rax
    addq	sparc_float_registers@GOTPCREL(%rip), %rax
    retq
.Lfunc_end0:
    .size	sparc_fp_name, .Lfunc_end0-sparc_fp_name
                                        # -- End function
    .globl	asmx_sparc_fp_argument          # -- Begin function asmx_sparc_fp_argument
    .type	asmx_sparc_fp_argument,@function
asmx_sparc_fp_argument:                 # @asmx_sparc_fp_argument
# %bb.0:                                # %entry
    cmpq	$4, %rsi
    jne	.LBB1_1
# %bb.3:                                # %bb.single_argument
    movq	sparc_float_registers@GOTPCREL(%rip), %rax
    leaq	(%rax,%rdi,8), %rax
    addq	$4, %rax
    retq
.LBB1_1:                                # %next.14
    leaq	(%rdi,%rdi,4), %rax
    leaq	(%rdi,%rax,2), %rax
    addq	sparc_float_arguments@GOTPCREL(%rip), %rax
    retq
.Lfunc_end1:
    .size	asmx_sparc_fp_argument, .Lfunc_end1-asmx_sparc_fp_argument
                                        # -- End function
    .globl	asmx_sparc_fp_call_name         # -- Begin function asmx_sparc_fp_call_name
    .type	asmx_sparc_fp_call_name,@function
asmx_sparc_fp_call_name:                # @asmx_sparc_fp_call_name
# %bb.0:                                # %entry
    leaq	(%rdi,%rdi,2), %rax
    shlq	$2, %rax
    addq	sparc_float_call_arguments@GOTPCREL(%rip), %rax
    retq
.Lfunc_end2:
    .size	asmx_sparc_fp_call_name, .Lfunc_end2-asmx_sparc_fp_call_name
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_sparc_fp_call_argument,@function
asmx_sparc_fp_call_argument:            # @asmx_sparc_fp_call_argument
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rcx, %rax
    movq	%rdx, %r8
    movq	%rsi, %rdx
    leaq	(%r8,%r8,2), %rcx
    shlq	$2, %rcx
    addq	sparc_float_call_arguments@GOTPCREL(%rip), %rcx
    shlq	$3, %r8
    xorl	%esi, %esi
    movq	sparc_float_registers@GOTPCREL(%rip), %r9
    cmpq	$4, %rax
    sete	%sil
    leaq	(%r8,%rsi,4), %rax
    jne	.LBB3_1
# %bb.2:                                # %entry
    movq	sparc_read_single@GOTPCREL(%rip), %rsi
    jmp	.LBB3_3
.LBB3_1:
    movq	sparc_read_double@GOTPCREL(%rip), %rsi
.LBB3_3:                                # %entry
    leaq	(%rax,%r9), %r8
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r9,%rax), %rax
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
    movdqu	%xmm0, 8(%rdx)
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end3:
    .size	asmx_sparc_fp_call_argument, .Lfunc_end3-asmx_sparc_fp_call_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_fp_register          # -- Begin function asmx_sparc_fp_register
    .type	asmx_sparc_fp_register,@function
asmx_sparc_fp_register:                 # @asmx_sparc_fp_register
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
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB4_6
# %bb.1:                                # %next.78
    movq	%rdx, %r14
    movq	%rsi, %rbx
    addq	$2, %rdi
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB4_6
# %bb.2:                                # %next.87
    movq	(%r14), %rax
    cmpq	$32, %rbx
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
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	asmx_sparc_fp_register, .Lfunc_end4-asmx_sparc_fp_register
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	sparc_fp_pair,@function
sparc_fp_pair:                          # @sparc_fp_pair
# %bb.0:                                # %entry
    movq	sparc_float_registers@GOTPCREL(%rip), %rax
    leaq	(%rax,%rsi,4), %rcx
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%rax,%rsi,4), %rax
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
    movdqu	%xmm0, 8(%rdi)
    retq
.Lfunc_end5:
    .size	sparc_fp_pair, .Lfunc_end5-sparc_fp_pair
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_sparc_float_read,@function
asmx_sparc_float_read:                  # @asmx_sparc_float_read
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    movq	sparc_float_registers@GOTPCREL(%rip), %rsi
    leaq	(%rsi,%rax,4), %r9
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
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
    leaq	4(%rsi,%rax,4), %rax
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
    movdqu	%xmm0, 8(%rdx)
    cmpq	$32, %rcx
    jne	.LBB6_1
# %bb.2:                                # %entry
    movq	sparc_read_single@GOTPCREL(%rip), %rsi
    movq	%r8, %rcx
    jmp	asmx_render@PLT                 # TAILCALL
.LBB6_1:
    movq	sparc_read_double@GOTPCREL(%rip), %rsi
    movq	%r8, %rcx
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end6:
    .size	asmx_sparc_float_read, .Lfunc_end6-asmx_sparc_float_read
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_sparc_float_write,@function
asmx_sparc_float_write:                 # @asmx_sparc_float_write
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    movq	sparc_float_registers@GOTPCREL(%rip), %rsi
    leaq	(%rsi,%rax,4), %r9
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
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
    leaq	4(%rsi,%rax,4), %rax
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
    movdqu	%xmm0, 8(%rdx)
    cmpq	$32, %rcx
    jne	.LBB7_1
# %bb.2:                                # %entry
    movq	sparc_write_single@GOTPCREL(%rip), %rsi
    movq	%r8, %rcx
    jmp	asmx_render@PLT                 # TAILCALL
.LBB7_1:
    movq	sparc_write_double@GOTPCREL(%rip), %rsi
    movq	%r8, %rcx
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end7:
    .size	asmx_sparc_float_write, .Lfunc_end7-asmx_sparc_float_write
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_sparc_float_return,@function
asmx_sparc_float_return:                # @asmx_sparc_float_return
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
    movq	%rsi, %rbx
    movq	sparc_float_registers@GOTPCREL(%rip), %rax
    leaq	4(%rax), %rcx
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
    movq	%rcx, %xmm2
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
    movdqu	%xmm0, 8(%rsi)
    cmpq	$4, %rdx
    jne	.LBB8_1
# %bb.2:                                # %entry
    movq	sparc_read_single@GOTPCREL(%rip), %rsi
    jmp	.LBB8_3
.LBB8_1:
    movq	sparc_read_double@GOTPCREL(%rip), %rsi
.LBB8_3:                                # %entry
    movq	sparc_fp_result@GOTPCREL(%rip), %r14
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	sparc_fp_return@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end8:
    .size	asmx_sparc_float_return, .Lfunc_end8-asmx_sparc_float_return
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_clobbers       # -- Begin function asmx_sparc_float_clobbers
    .type	asmx_sparc_float_clobbers,@function
asmx_sparc_float_clobbers:              # @asmx_sparc_float_clobbers
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %rbx
    movq	%rdi, %rax
    xorl	%r15d, %r15d
    movq	sparc_float_registers@GOTPCREL(%rip), %r12
    movq	sparc_fp_kill@GOTPCREL(%rip), %r14
    .p2align	4
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    leaq	(%r15,%r12), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    addq	$4, %r15
    cmpq	$256, %r15                      # imm = 0x100
    jne	.LBB9_1
# %bb.2:                                # %next.234
    movq	sparc_fcc_clobbers@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end9:
    .size	asmx_sparc_float_clobbers, .Lfunc_end9-asmx_sparc_float_clobbers
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fcc                       # -- Begin function sparc_fcc
    .type	sparc_fcc,@function
sparc_fcc:                              # @sparc_fcc
# %bb.0:                                # %entry
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1667458597, %eax               # imm = 0x63636625
    jne	.LBB10_2
# %bb.1:                                # %next.252
    movzwl	4(%rdi), %eax
    addq	$-48, %rax
    cmpq	$4, %rax
    jb	.LBB10_4
.LBB10_2:
    xorl	%eax, %eax
    retq
.LBB10_4:                               # %next.260
    leaq	(%rax,%rax,4), %rax
    addq	sparc_fcc_names@GOTPCREL(%rip), %rax
    retq
.Lfunc_end10:
    .size	sparc_fcc, .Lfunc_end10-sparc_fcc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	sparc_fp_convert,@function
sparc_fp_convert:                       # @sparc_fp_convert
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$4, %rcx
    jne	.LBB11_8
# %bb.1:                                # %next.278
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	sparc_fp_conversions@GOTPCREL(%rip), %rsi
    movl	$21, %edx
    movq	%r8, %r13
    movq	%r8, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB11_9
# %bb.2:                                # %next.287
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB11_9
# %bb.3:                                # %next.301
    movq	8(%r14), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    # imm = 0x6625
    jne	.LBB11_9
# %bb.4:                                # %next.78.i
    movzbl	18(%rax), %ebp
    movzbl	19(%rax), %r15d
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movzbl	20(%rax), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB11_9
# %bb.5:                                # %next.87.i
    movb	%r15b, 14(%rsp)                 # 1-byte Spill
    movq	(%rbx), %r15
    cmpb	$32, %bpl
    jne	.LBB11_13
# %bb.6:                                # %bb.single.i
    cmpq	$31, %r15
    jbe	.LBB11_15
    jmp	.LBB11_9
.LBB11_8:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB11_13:                              # %next.93.i
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    xorl	%eax, %eax
    cmpq	$64, %r15
    setae	%al
    movl	%r15d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r15
    sete	%cl
    orb	%al, %cl
    jne	.LBB11_9
.LBB11_15:                              # %next.314
    movq	24(%r14), %rdi
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB11_9
# %bb.16:                               # %next.78.i43
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB11_9
# %bb.17:                               # %next.87.i47
    movq	(%rbx), %r14
    cmpb	$32, 14(%rsp)                   # 1-byte Folded Reload
    jne	.LBB11_22
# %bb.18:                               # %bb.single.i57
    cmpq	$31, %r14
    movq	%r12, %rdi
    jbe	.LBB11_24
.LBB11_9:
    xorl	%eax, %eax
.LBB11_33:
    addq	$24, %rsp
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB11_22:                              # %next.93.i51
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    xorl	%eax, %eax
    cmpq	$64, %r14
    setae	%al
    movl	%r14d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r14
    sete	%cl
    orb	%al, %cl
    movq	%r12, %rdi
    jne	.LBB11_9
.LBB11_24:                              # %next.327
    movq	sparc_float_registers@GOTPCREL(%rip), %r12
    leaq	(%r12,%r15,4), %rax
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
    leaq	4(%r12,%r15,4), %rax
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
    movdqu	%xmm0, 8(%rbx)
    cmpb	$32, %bpl
    jne	.LBB11_26
# %bb.25:                               # %next.327
    movq	sparc_read_single@GOTPCREL(%rip), %rsi
    jmp	.LBB11_27
.LBB11_26:
    movq	sparc_read_double@GOTPCREL(%rip), %rsi
.LBB11_27:                              # %next.327
    movzbl	14(%rsp), %ebp                  # 1-byte Folded Reload
    movq	sparc_fp_left@GOTPCREL(%rip), %rcx
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movzwl	(%r13), %ecx
    cmpl	$26982, %ecx                    # imm = 0x6966
    jne	.LBB11_29
# %bb.28:                               # %next.345
    movq	sparc_fp_signed_word@GOTPCREL(%rip), %rsi
    movq	sparc_fp_left@GOTPCREL(%rip), %rcx
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
.LBB11_29:                              # %bb.conversion
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movzbl	15(%rsp), %edx                  # 1-byte Folded Reload
    movd	%edx, %xmm0
    addq	$8, %rcx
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
    movapd	.LCPI11_0(%rip), %xmm4          # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm3
    andpd	%xmm4, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rbx)
    movq	sparc_fp_left@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    andpd	%xmm4, %xmm2
    andpd	%xmm4, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 16(%rbx)
    movq	sparc_fp_unary@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    leaq	(%r12,%r14,4), %rcx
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
    movapd	.LCPI11_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r12,%r14,4), %rcx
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
    movdqu	%xmm0, 8(%rbx)
    cmpb	$32, %bpl
    jne	.LBB11_31
# %bb.30:                               # %bb.conversion
    movq	sparc_write_single@GOTPCREL(%rip), %rsi
    jmp	.LBB11_32
.LBB11_31:
    movq	sparc_write_double@GOTPCREL(%rip), %rsi
.LBB11_32:                              # %bb.conversion
    movq	sparc_fp_result@GOTPCREL(%rip), %rcx
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB11_33
.Lfunc_end11:
    .size	sparc_fp_convert, .Lfunc_end11-sparc_fp_convert
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	sparc_fp_compare,@function
sparc_fp_compare:                       # @sparc_fp_compare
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
    movq	%rcx, %r14
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r15
    movq	sparc_fp_compares@GOTPCREL(%rip), %rsi
    movl	$9, %edx
    movq	%r8, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB12_13
# %bb.1:                                # %next.403
    cmpq	$4, %r14
    je	.LBB12_2
# %bb.3:                                # %next.403
    cmpq	$6, %r14
    jne	.LBB12_13
# %bb.4:                                # %next.412
    movq	8(%r12), %rcx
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
    leaq	(%rcx,%rcx,4), %r14
    addq	sparc_fcc_names@GOTPCREL(%rip), %r14
    je	.LBB12_13
# %bb.7:                                # %next.419
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB12_13
# %bb.8:
    addq	$16, %r12
    jmp	.LBB12_9
.LBB12_2:
    movq	sparc_fcc_names@GOTPCREL(%rip), %r14
.LBB12_9:                               # %bb.operands
    movq	8(%r12), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    # imm = 0x6625
    jne	.LBB12_13
# %bb.10:                               # %next.78.i
    movzbl	8(%rax), %r13d
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB12_13
# %bb.11:                               # %next.87.i
    movq	(%rbx), %rbp
    testb	%r13b, %r13b
    je	.LBB12_12
# %bb.14:                               # %bb.single.i
    cmpq	$31, %rbp
    jbe	.LBB12_15
    jmp	.LBB12_13
.LBB12_12:                              # %next.93.i
    xorl	%eax, %eax
    cmpq	$64, %rbp
    setae	%al
    movl	%ebp, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %rbp
    sete	%cl
    orb	%al, %cl
    jne	.LBB12_13
.LBB12_15:                              # %next.446
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_13
# %bb.16:                               # %next.454
    movq	24(%r12), %rdi
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB12_13
# %bb.17:                               # %next.78.i49
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB12_13
# %bb.18:                               # %next.87.i53
    movq	(%rbx), %r12
    testb	%r13b, %r13b
    je	.LBB12_19
# %bb.21:                               # %bb.single.i63
    cmpq	$32, %r12
    jae	.LBB12_13
# %bb.22:
    movq	sparc_read_single@GOTPCREL(%rip), %rdx
    movb	$32, 7(%rsp)                    # 1-byte Folded Spill
    jmp	.LBB12_23
.LBB12_19:                              # %next.93.i57
    xorl	%eax, %eax
    cmpq	$64, %r12
    setae	%al
    movl	%r12d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r12
    sete	%cl
    orb	%al, %cl
    je	.LBB12_20
.LBB12_13:
    xorl	%eax, %eax
.LBB12_24:                              # %common.ret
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
.LBB12_20:
    .cfi_def_cfa_offset 64
    movq	sparc_read_double@GOTPCREL(%rip), %rdx
    movb	$64, 7(%rsp)                    # 1-byte Folded Spill
.LBB12_23:                              # %next.467
    movq	sparc_float_registers@GOTPCREL(%rip), %r13
    leaq	(,%rbp,4), %rax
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
    leaq	4(%r13,%rbp,4), %rax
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
    movdqu	%xmm0, 8(%rbx)
    movq	sparc_fp_left@GOTPCREL(%rip), %rcx
    movq	%r15, %rdi
    movq	%rdx, %r15
    movq	%rdx, %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    leaq	(,%r12,4), %rcx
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
    movapd	.LCPI12_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    leaq	4(%r13,%r12,4), %rcx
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
    movdqu	%xmm0, 8(%rbx)
    movq	sparc_fp_right@GOTPCREL(%rip), %rcx
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movzbl	7(%rsp), %ecx                   # 1-byte Folded Reload
    movq	%rcx, (%rbx)
    movq	sparc_fp_predicates@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB12_24
.Lfunc_end12:
    .size	sparc_fp_compare, .Lfunc_end12-sparc_fp_compare
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_branch         # -- Begin function asmx_sparc_float_branch
    .type	asmx_sparc_float_branch,@function
asmx_sparc_float_branch:                # @asmx_sparc_float_branch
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
    movq	%r8, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdx), %rdi
    movq	sparc_fp_branches@GOTPCREL(%rip), %rsi
    movl	$9, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB13_28
# %bb.1:                                # %next.522
    movq	8(%r12), %rdi
    cmpq	$2, %r13
    je	.LBB13_12
# %bb.2:                                # %next.522
    cmpq	$4, %r13
    je	.LBB13_8
# %bb.3:                                # %next.522
    cmpq	$6, %r13
    jne	.LBB13_28
# %bb.4:                                # %next.526
    cmpb	$44, (%rdi)
    jne	.LBB13_28
# %bb.5:                                # %next.534
    movq	%rax, %rbp
    movq	16(%r12), %r13
    movq	sparc_fp_taken@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB13_7
# %bb.6:                                # %next.544
    movq	sparc_fp_not_taken@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB13_28
.LBB13_7:                               # %bb.plain.thread
    movq	24(%r12), %rdi
    addq	$16, %r12
    movq	%rbp, %rax
.LBB13_8:                               # %next.567
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1667458597, %ecx               # imm = 0x63636625
    jne	.LBB13_28
# %bb.9:                                # %next.252.i
    movzwl	4(%rdi), %ecx
    addq	$-48, %rcx
    cmpq	$3, %rcx
    ja	.LBB13_28
# %bb.21:                               # %sparc_fcc.exit
    leaq	(%rcx,%rcx,4), %r13
    addq	sparc_fcc_names@GOTPCREL(%rip), %r13
    je	.LBB13_28
# %bb.22:                               # %next.572
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB13_28
# %bb.23:                               # %next.580
    movq	%rax, %rbp
    movq	24(%r12), %rdi
    jmp	.LBB13_13
.LBB13_12:
    movq	%rax, %rbp
    movq	sparc_fcc_names@GOTPCREL(%rip), %r13
.LBB13_13:                              # %bb.condition
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB13_28
# %bb.14:                               # %next.587
    movq	%rax, %r12
    movzbl	8(%rbp), %ecx
    movb	$0, (%r15)
    movb	$0, (%rbx)
    movl	$5, %eax
    testl	%ecx, %ecx
    je	.LBB13_29
# %bb.15:                               # %next.587
    cmpl	$15, %ecx
    jne	.LBB13_24
# %bb.16:
    movq	sparc_fp_jump@GOTPCREL(%rip), %rsi
    jmp	.LBB13_25
.LBB13_28:
    xorl	%eax, %eax
.LBB13_29:                              # %common.ret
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
.LBB13_24:                              # %next.599
    .cfi_def_cfa_offset 64
    movzbl	%cl, %eax
    movq	%rax, (%r14)
    movq	sparc_fp_mask@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	sparc_fp_branch@GOTPCREL(%rip), %rsi
.LBB13_25:                              # %bb.transfer
    movq	%rbx, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movl	$5, %eax
    jmp	.LBB13_29
.Lfunc_end13:
    .size	asmx_sparc_float_branch, .Lfunc_end13-asmx_sparc_float_branch
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_sparc_float,@function
asmx_lower_sparc_float:                 # @asmx_lower_sparc_float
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
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    movq	sparc_float_operations@GOTPCREL(%rip), %rsi
    movl	$17, %edx
    movq	%r13, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB14_35
# %bb.1:                                # %next.640
    movzbl	16(%rax), %ebp
    xorl	%ecx, %ecx
    cmpb	$2, %bpl
    setb	%cl
    leaq	4(,%rcx,2), %rcx
    cmpq	%rcx, %r12
    jne	.LBB14_15
# %bb.2:                                # %next.655
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB14_15
# %bb.3:                                # %next.663
    movq	8(%r15), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    # imm = 0x6625
    jne	.LBB14_15
# %bb.4:                                # %next.78.i
    movq	%rax, %r12
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB14_15
# %bb.5:                                # %next.87.i
    movq	(%rbx), %rax
    testb	$1, %bpl
    je	.LBB14_6
# %bb.8:                                # %bb.single.i
    cmpq	$31, %rax
    ja	.LBB14_15
# %bb.9:
    movq	sparc_read_single@GOTPCREL(%rip), %rsi
    jmp	.LBB14_10
.LBB14_35:                              # %bb.compare
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    movq	%r13, %r8
    callq	sparc_fp_compare@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB14_34
# %bb.36:                               # %next.796
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    movq	%r13, %r8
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
    jmp	sparc_fp_convert@PLT            # TAILCALL
.LBB14_6:                               # %next.93.i
    .cfi_def_cfa_offset 64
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
    movq	sparc_read_double@GOTPCREL(%rip), %rsi
.LBB14_10:                              # %next.676
    movl	%ebp, %ecx
    notb	%cl
    movzbl	%cl, %r13d
    andl	$1, %r13d
    shll	$5, %r13d
    addq	$32, %r13
    movq	sparc_float_registers@GOTPCREL(%rip), %rdx
    leaq	(%rdx,%rax,4), %rcx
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
    leaq	4(%rdx,%rax,4), %rax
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
    movdqu	%xmm0, 8(%rbx)
    movq	sparc_fp_left@GOTPCREL(%rip), %rcx
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movq	24(%r15), %rdi
    cmpb	$1, %bpl
    jbe	.LBB14_11
.LBB14_19:                              # %bb.result
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB14_15
# %bb.20:                               # %next.78.i100
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB14_15
# %bb.21:                               # %next.87.i104
    movq	(%rbx), %r15
    testb	$1, %bpl
    je	.LBB14_22
# %bb.23:                               # %bb.single.i114
    cmpq	$31, %r15
    movapd	.LCPI14_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    jbe	.LBB14_24
    jmp	.LBB14_15
.LBB14_11:                              # %next.692
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    # imm = 0x6625
    jne	.LBB14_15
# %bb.12:                               # %next.78.i76
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB14_15
# %bb.13:                               # %next.87.i80
    movq	(%rbx), %rdx
    testb	$1, %bpl
    je	.LBB14_14
# %bb.16:                               # %bb.single.i90
    cmpq	$31, %rdx
    jbe	.LBB14_17
    jmp	.LBB14_15
.LBB14_22:                              # %next.93.i108
    xorl	%eax, %eax
    cmpq	$64, %r15
    setae	%al
    movl	%r15d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r15
    sete	%cl
    orb	%al, %cl
    movapd	.LCPI14_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    jne	.LBB14_15
.LBB14_24:                              # %next.736
    cmpb	$3, %bpl
    jbe	.LBB14_26
# %bb.25:
    movq	sparc_fp_left@GOTPCREL(%rip), %rcx
    jmp	.LBB14_30
.LBB14_14:                              # %next.93.i84
    xorl	%eax, %eax
    cmpq	$64, %rdx
    setae	%al
    movl	%edx, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %rdx
    sete	%cl
    orb	%al, %cl
    jne	.LBB14_15
.LBB14_17:                              # %next.703
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB14_15
# %bb.18:                               # %next.711
    movq	sparc_fp_right@GOTPCREL(%rip), %r8
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rcx
    callq	asmx_sparc_float_read@PLT
    movq	%rax, %r14
    movq	40(%r15), %rdi
    jmp	.LBB14_19
.LBB14_15:
    xorl	%eax, %eax
.LBB14_34:                              # %common.ret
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
.LBB14_26:                              # %next.741
    .cfi_def_cfa_offset 64
    cmpb	$2, %bpl
    jb	.LBB14_27
# %bb.28:                               # %next.741
    movq	sparc_fp_unary@GOTPCREL(%rip), %rsi
    jmp	.LBB14_29
.LBB14_27:
    movq	sparc_fp_binary@GOTPCREL(%rip), %rsi
.LBB14_29:                              # %next.741
    movd	%r13d, %xmm0
    addq	$8, %r12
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rbx)
    movq	sparc_fp_left@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movq	sparc_fp_right@GOTPCREL(%rip), %xmm1 # xmm1 = mem[0],zero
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
    movdqu	%xmm0, 16(%rbx)
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movapd	.LCPI14_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%rax, %r14
    movq	sparc_fp_result@GOTPCREL(%rip), %rcx
.LBB14_30:                              # %bb.store
    movq	sparc_float_registers@GOTPCREL(%rip), %rdx
    leaq	(%rdx,%r15,4), %rax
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
    leaq	4(%rdx,%r15,4), %rax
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
    movdqu	%xmm0, 8(%rbx)
    testb	$1, %bpl
    je	.LBB14_31
# %bb.32:                               # %bb.store
    movq	sparc_write_single@GOTPCREL(%rip), %rsi
    jmp	.LBB14_33
.LBB14_31:
    movq	sparc_write_double@GOTPCREL(%rip), %rsi
.LBB14_33:                              # %bb.store
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB14_34
.Lfunc_end14:
    .size	asmx_lower_sparc_float, .Lfunc_end14-asmx_lower_sparc_float
    .cfi_endproc
                                        # -- End function
    .type	sparc_float_registers,@object   # @sparc_float_registers
    .section	.rodata,"a",@progbits
    .globl	sparc_float_registers
sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"
    .size	sparc_float_registers, 256

    .type	sparc_float_arguments,@object   # @sparc_float_arguments
    .globl	sparc_float_arguments
sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"
    .size	sparc_float_arguments, 66

    .type	sparc_float_call_arguments,@object # @sparc_float_call_arguments
    .globl	sparc_float_call_arguments
sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"
    .size	sparc_float_call_arguments, 72

    .type	sparc_float_operations,@object  # @sparc_float_operations
    .globl	sparc_float_operations
sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"
    .size	sparc_float_operations, 273

    .type	sparc_fp_left,@object           # @sparc_fp_left
    .globl	sparc_fp_left
sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"
    .size	sparc_fp_left, 21

    .type	sparc_fp_right,@object          # @sparc_fp_right
    .globl	sparc_fp_right
sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"
    .size	sparc_fp_right, 22

    .type	sparc_fp_result,@object         # @sparc_fp_result
    .globl	sparc_fp_result
sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"
    .size	sparc_fp_result, 23

    .type	sparc_read_single,@object       # @sparc_read_single
    .globl	sparc_read_single
sparc_read_single:
    .asciz	"    mov32 #s, #b\n"
    .size	sparc_read_single, 18

    .type	sparc_read_double,@object       # @sparc_read_double
    .globl	sparc_read_double
sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"
    .size	sparc_read_double, 38

    .type	sparc_write_single,@object      # @sparc_write_single
    .globl	sparc_write_single
sparc_write_single:
    .asciz	"    mov32 #b, #s\n"
    .size	sparc_write_single, 18

    .type	sparc_write_double,@object      # @sparc_write_double
    .globl	sparc_write_double
sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"
    .size	sparc_write_double, 38

    .type	sparc_fp_binary,@object         # @sparc_fp_binary
    .globl	sparc_fp_binary
sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"
    .size	sparc_fp_binary, 43

    .type	sparc_fp_unary,@object          # @sparc_fp_unary
    .globl	sparc_fp_unary
sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"
    .size	sparc_fp_unary, 39

    .type	sparc_fp_return,@object         # @sparc_fp_return
    .globl	sparc_fp_return
sparc_fp_return:
    .asciz	"    ret #s\n"
    .size	sparc_fp_return, 12

    .type	sparc_fp_conversions,@object    # @sparc_fp_conversions
    .globl	sparc_fp_conversions
sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "
    .size	sparc_fp_conversions, 211

    .type	sparc_fp_signed_word,@object    # @sparc_fp_signed_word
    .globl	sparc_fp_signed_word
sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"
    .size	sparc_fp_signed_word, 19

    .type	sparc_fp_kill,@object           # @sparc_fp_kill
    .globl	sparc_fp_kill
sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	sparc_fp_kill, 19

    .type	sparc_fcc_names,@object         # @sparc_fcc_names
    .globl	sparc_fcc_names
sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"
    .size	sparc_fcc_names, 20

    .type	sparc_fcc_clobbers,@object      # @sparc_fcc_clobbers
    .globl	sparc_fcc_clobbers
sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"
    .size	sparc_fcc_clobbers, 81

    .type	sparc_fp_compares,@object       # @sparc_fp_compares
    .globl	sparc_fp_compares
sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"
    .size	sparc_fp_compares, 37

    .type	sparc_fp_branches,@object       # @sparc_fp_branches
    .globl	sparc_fp_branches
sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"
    .size	sparc_fp_branches, 145

    .type	sparc_fp_predicates,@object     # @sparc_fp_predicates
    .globl	sparc_fp_predicates
sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"
    .size	sparc_fp_predicates, 374

    .type	sparc_fp_mask,@object           # @sparc_fp_mask
    .globl	sparc_fp_mask
sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"
    .size	sparc_fp_mask, 145

    .type	sparc_fp_branch,@object         # @sparc_fp_branch
    .globl	sparc_fp_branch
sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"
    .size	sparc_fp_branch, 41

    .type	sparc_fp_jump,@object           # @sparc_fp_jump
    .globl	sparc_fp_jump
sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_fp_jump, 20

    .type	sparc_fp_taken,@object          # @sparc_fp_taken
    .globl	sparc_fp_taken
sparc_fp_taken:
    .asciz	"pt"
    .size	sparc_fp_taken, 3

    .type	sparc_fp_not_taken,@object      # @sparc_fp_not_taken
    .globl	sparc_fp_not_taken
sparc_fp_not_taken:
    .asciz	"pn"
    .size	sparc_fp_not_taken, 3

    .section	".note.GNU-stack","",@progbits
