    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_lower_arm_tls_pointer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm_tls_pointer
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
    .globl	asmx_lower_arm_tls_pointer
    .p2align	4
asmx_lower_arm_tls_pointer:             # @asmx_lower_arm_tls_pointer
.seh_proc asmx_lower_arm_tls_pointer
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %r14
    movq	%rcx, %rsi
    movq	128(%rsp), %rbx
    movq	160(%rbx), %r15
    movq	(%r8), %rcx
    testq	%r15, %r15
    je	.LBB0_16
# %bb.1:                                # %bb.add_offset
    movq	$-1, %rax
    cmpq	$9, %r9
    jne	.LBB0_31
# %bb.2:                                # %next.78
    movq	%rdx, %rdi
    leaq	arm_tls_add(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_35
# %bb.3:                                # %next.86
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    movq	$-1, %rax
    jne	.LBB0_31
# %bb.4:                                # %next.94
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB0_31
# %bb.5:                                # %next.102
    movq	40(%r14), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB0_31
# %bb.6:                                # %next.110
    movq	56(%r14), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB0_31
# %bb.7:                                # %next.118
    movq	24(%r14), %rcx
    movl	$120, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    cmpq	%r15, %rax
    jne	.LBB0_35
# %bb.8:                                # %next.131
    movq	8(%r14), %rcx
    movl	$120, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB0_35
# %bb.9:                                # %next.141
    cmpb	$120, (%rax)
    jne	.LBB0_35
# %bb.10:                               # %next.147
    movq	%rax, %r13
    movq	48(%r14), %r12
    movq	64(%r14), %r14
    movq	%r14, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB0_35
# %bb.11:                               # %next.156
    movq	%rbx, %rcx
    movq	%r15, %rdx
    callq	asmx_address_register
    testq	%rax, %rax
    je	.LBB0_37
# %bb.12:                               # %bb.low_half
    movq	%rax, %r15
    leaq	arm_tls_low(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_14
# %bb.13:                               # %next.203
    leaq	arm_tls_low_nc(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_35
.LBB0_14:                               # %bb.match_symbol
    movq	(%r15), %rax
    movq	16(%rax), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB0_31
# %bb.15:                               # %next.222
    movq	%r15, %rcx
    callq	asmx_discard_address
    movq	$0, 160(%rbx)
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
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
    movq	%xmm0, 8(%rdi)
    leaq	arm_tls_address(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rdi, %r8
    movq	%r14, %r9
    jmp	.LBB0_27
.LBB0_16:                               # %next.10
    cmpq	$4, %r9
    jne	.LBB0_30
# %bb.17:                               # %next.14
    movq	%rdx, %rdi
    leaq	arm_tls_mrs(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_30
# %bb.18:                               # %next.22
    movq	16(%r14), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB0_31
# %bb.19:                               # %next.30
    movq	24(%r14), %rcx
    movzbl	(%rcx), %edx
    incq	%rcx
    movb	$116, %r9b
    leaq	arm_tls_tpidr+1(%rip), %r8
    .p2align	4
.LBB0_20:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    xorb	%dl, %r9b
    testb	$-33, %r9b
    jne	.LBB0_31
# %bb.21:                               # %next.48
                                        #   in Loop: Header=BB0_20 Depth=1
    movzbl	(%rcx), %edx
    movzbl	(%r8), %r9d
    incq	%r8
    incq	%rcx
    testb	%r9b, %r9b
    jne	.LBB0_20
# %bb.22:                               # %bb.started
    testb	%dl, %dl
    jne	.LBB0_31
# %bb.23:                               # %next.54
    cmpq	$0, 64(%rbx)
    jne	.LBB0_31
# %bb.24:                               # %next.58
    movq	8(%r14), %rcx
    movl	$120, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB0_35
# %bb.25:                               # %next.68
    movq	%rax, %r9
    cmpb	$120, (%rax)
    movq	$-1, %rax
    jne	.LBB0_31
.LBB0_26:                               # %bb.defer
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 160(%rbx)
    leaq	arm_tls_kill(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rdi, %r8
.LBB0_27:                               # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB0_31
.LBB0_30:
    xorl	%eax, %eax
    jmp	.LBB0_31
.LBB0_37:                               # %next.163
    leaq	arm_tls_high(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_35
# %bb.38:                               # %next.171
    movl	$4, %r9d
    movq	%rbx, %rcx
    movq	%r13, %rdx
    movq	%r14, %r8
    callq	asmx_remember_address
    movq	%r13, %r9
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB0_26
    jmp	.LBB0_31
.LBB0_35:
    movq	$-1, %rax
.LBB0_31:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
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
    .globl	arm_tls_mrs                     # @arm_tls_mrs
arm_tls_mrs:
    .asciz	"mrs"

    .globl	arm_tls_tpidr                   # @arm_tls_tpidr
arm_tls_tpidr:
    .asciz	"tpidr_el0"

    .globl	arm_tls_add                     # @arm_tls_add
arm_tls_add:
    .asciz	"add"

    .globl	arm_tls_high                    # @arm_tls_high
arm_tls_high:
    .asciz	"tprel_hi12"

    .globl	arm_tls_low                     # @arm_tls_low
arm_tls_low:
    .asciz	"tprel_lo12"

    .globl	arm_tls_low_nc                  # @arm_tls_low_nc
arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"

    .globl	arm_tls_kill                    # @arm_tls_kill
arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	arm_tls_address                 # @arm_tls_address
arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

