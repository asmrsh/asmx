    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	host_align;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	host_align                      # -- Begin function host_align
    .p2align	4
host_align:                             # @host_align
# %bb.0:                                # %entry
    leaq	15(%rcx), %rax
    andq	$-16, %rax
    retq
                                        # -- End function
    .def	main;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function main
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
    .globl	main
    .p2align	4
main:                                   # @main
.seh_proc main
# %bb.0:                                # %entry
    pushq	%rbp
    .seh_pushreg %rbp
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
    subq	$104, %rsp
    .seh_stackalloc 104
    leaq	96(%rsp), %rbp
    .seh_setframe %rbp, 96
    movaps	%xmm7, -16(%rbp)                # 16-byte Spill
    .seh_savexmm %xmm7, 80
    movaps	%xmm6, -32(%rbp)                # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%rdx, -40(%rbp)                 # 8-byte Spill
    movl	%ecx, %edi
    callq	__main
    callq	asmx_host_assets
    movq	%rax, %r14
    movl	$1, %ecx
    callq	htonl
    movl	%eax, %r13d
    xorl	%ebx, %ebx
    cmpl	$1, %eax
    sete	%bl
    movl	$8, %r8d
    movq	%r14, %rcx
    xorl	%edx, %edx
    movq	%rbx, %r9
    callq	asmx_elf_word
    movq	%rax, %rsi
    movl	$8, %edx
    movl	$8, %r8d
    movq	%r14, %rcx
    movq	%rbx, %r9
    callq	asmx_elf_word
    movq	%rax, %r12
    movl	$16, %edx
    movl	$8, %r8d
    movq	%r14, %rcx
    movq	%rbx, %r9
    callq	asmx_elf_word
    movq	%rax, %r15
    movl	$24, %edx
    movl	$8, %r8d
    movq	%r14, %rcx
    movq	%rbx, %r9
    callq	asmx_elf_word
    cmpl	$1, %r13d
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
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, host_os_state+24(%rip)
    sete	host_os_state+40(%rip)
    movd	%r15d, %xmm1
    movq	%r15, %xmm2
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, host_abi_config(%rip)
    movb	$8, host_abi_config+16(%rip)
    sete	host_abi_config+17(%rip)
    leaq	host_os_state(%rip), %rax
    movq	%rax, %xmm1
    movl	32(%r14), %eax
    movl	%eax, host_stat_layout(%rip)
    sete	host_stat_layout+4(%rip)
    leaq	host_register_state(%rip), %rax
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    leaq	host_scanner_state+15(%rip), %rax
    movq	%rax, %xmm3
                                        # kill: def $eax killed $eax killed $rax
    andl	$-16, %eax
    movd	%eax, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    pshufd	$68, %xmm3, %xmm6               # xmm6 = xmm3[0,1,0,1]
    movdqa	%xmm6, %xmm7
    psrlq	$40, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    andpd	%xmm0, %xmm6
    andpd	%xmm0, %xmm7
    packuswb	%xmm6, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    punpckldq	%xmm7, %xmm4            # xmm4 = xmm4[0],xmm7[0],xmm4[1],xmm7[1]
    punpcklqdq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0]
    movdqu	%xmm2, host_compiler_context(%rip)
    leaq	host_signature_header(%rip), %rax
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    leaq	host_vector_config(%rip), %rax
    movq	%rax, %xmm3
    movdqa	%xmm3, %xmm4
    psrlq	$32, %xmm4
    pshufd	$68, %xmm3, %xmm5               # xmm5 = xmm3[0,1,0,1]
    movdqa	%xmm5, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm4, %xmm6                    # xmm6 = xmm4[0],xmm6[1]
    movdqa	%xmm3, %xmm4
    psrlq	$48, %xmm4
    psrlq	$56, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    andpd	%xmm0, %xmm5
    andpd	%xmm0, %xmm6
    packuswb	%xmm5, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm3            # xmm3 = xmm3[0],xmm6[0],xmm3[1],xmm6[1]
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, host_compiler_context+16(%rip)
    leaq	host_copy_buffer(%rip), %rax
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    leaq	host_compiler_buffer+15(%rip), %rcx
    movq	%rcx, %xmm3
                                        # kill: def $ecx killed $ecx killed $rcx
    andl	$-16, %ecx
    movd	%ecx, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    pshufd	$68, %xmm3, %xmm6               # xmm6 = xmm3[0,1,0,1]
    movdqa	%xmm6, %xmm7
    psrlq	$40, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    andpd	%xmm0, %xmm6
    andpd	%xmm0, %xmm7
    packuswb	%xmm6, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    punpckldq	%xmm7, %xmm4            # xmm4 = xmm4[0],xmm7[0],xmm4[1],xmm7[1]
    punpcklqdq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0]
    movdqu	%xmm2, host_compiler_context+32(%rip)
    leaq	host_vector_buffer(%rip), %rcx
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    leaq	host_register_buffer(%rip), %rcx
    movq	%rcx, %xmm3
    movdqa	%xmm3, %xmm4
    psrlq	$32, %xmm4
    pshufd	$68, %xmm3, %xmm5               # xmm5 = xmm3[0,1,0,1]
    movdqa	%xmm5, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm4, %xmm6                    # xmm6 = xmm4[0],xmm6[1]
    movdqa	%xmm3, %xmm4
    psrlq	$48, %xmm4
    psrlq	$56, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    andpd	%xmm0, %xmm5
    andpd	%xmm0, %xmm6
    packuswb	%xmm5, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm3            # xmm3 = xmm3[0],xmm6[0],xmm3[1],xmm6[1]
    punpcklqdq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0]
    movdqu	%xmm2, host_compiler_context+48(%rip)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    leaq	host_float_features(%rip), %rcx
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, host_compiler_context+64(%rip)
    leaq	host_vector_features(%rip), %rcx
    movq	%rcx, %xmm1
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movq	%xmm1, host_compiler_context+88(%rip)
    leaq	host_cli_state+15(%rip), %rcx
    andq	$-16, %rcx
    movq	%rax, 40(%rsp)
    movq	%rcx, 32(%rsp)
    movl	$8, %r8d
    movl	%edi, %ecx
    movq	-40(%rbp), %rdx                 # 8-byte Reload
    movq	%rbx, %r9
    callq	asmx_host_main
    movaps	-32(%rbp), %xmm6                # 16-byte Reload
    movaps	-16(%rbp), %xmm7                # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_native_signature_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_signature_cli       # -- Begin function asmx_native_signature_cli
    .p2align	4
asmx_native_signature_cli:              # @asmx_native_signature_cli
# %bb.0:                                # %entry
    leaq	host_native_state(%rip), %r8
    leaq	host_native_word(%rip), %r9
    jmp	asmx_register_native_signature  # TAILCALL
                                        # -- End function
    .def	asmx_native_external_data_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_external_data_cli   # -- Begin function asmx_native_external_data_cli
    .p2align	4
asmx_native_external_data_cli:          # @asmx_native_external_data_cli
# %bb.0:                                # %entry
    leaq	host_native_state(%rip), %rdx
    jmp	asmx_register_native_external_data # TAILCALL
                                        # -- End function
    .def	asmx_native_indirect_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_indirect_cli        # -- Begin function asmx_native_indirect_cli
    .p2align	4
asmx_native_indirect_cli:               # @asmx_native_indirect_cli
# %bb.0:                                # %entry
    leaq	host_native_state(%rip), %rdx
    leaq	host_copy_buffer(%rip), %r8
    jmp	asmx_register_native_indirect   # TAILCALL
                                        # -- End function
    .def	asmx_native_option_flags;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_option_flags        # -- Begin function asmx_native_option_flags
    .p2align	4
asmx_native_option_flags:               # @asmx_native_option_flags
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$0, host_native_state+16(%rip)
    setne	%al
    xorl	%ecx, %ecx
    cmpq	$0, host_native_state+8(%rip)
    setne	%cl
    xorl	%edx, %edx
    cmpq	$0, host_native_state+56(%rip)
    leal	(%rcx,%rax,2), %eax
    setne	%dl
    leal	(%rax,%rdx,4), %eax
    retq
                                        # -- End function
    .def	asmx_set_system_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_set_system_os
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
    .globl	asmx_set_system_os
    .p2align	4
asmx_set_system_os:                     # @asmx_set_system_os
.seh_proc asmx_set_system_os
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    leaq	host_cli_state+15(%rip), %rax
    andq	$-16, %rax
    movq	8(%rax), %rcx
    movq	host_abi_config(%rip), %rdx
    movq	host_os_state+32(%rip), %r8
    movzbl	host_abi_config+17(%rip), %r9d
    callq	asmx_choose_os_pack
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, host_os_state+8(%rip)
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_path_status;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_path_status           # -- Begin function asmx_host_path_status
    .p2align	4
asmx_host_path_status:                  # @asmx_host_path_status
# %bb.0:                                # %entry
    leaq	host_stat_buffer+15(%rip), %r8
    andq	$-16, %r8
    leaq	host_stat_layout(%rip), %r9
    jmp	asmx_host_stat_paths            # TAILCALL
                                        # -- End function
    .def	asmx_host_compile_diagnostic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_host_compile_diagnostic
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
.LCPI8_1:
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
.LCPI8_2:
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
.LCPI8_3:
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
    .globl	asmx_host_compile_diagnostic
    .p2align	4
asmx_host_compile_diagnostic:           # @asmx_host_compile_diagnostic
.seh_proc asmx_host_compile_diagnostic
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	host_os_state+112(%rip), %rdx
    testq	%rdx, %rdx
    je	.LBB8_3
# %bb.1:                                # %next.256
    movq	host_os_state+120(%rip), %rax
    movq	%rax, %xmm0
    movq	host_os_state+104(%rip), %r9
    leaq	host_compiler_buffer+15(%rip), %rsi
    andq	$-16, %rsi
    leaq	8192(%rsi), %r8
    movdqa	%xmm0, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm0, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	.LCPI8_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm4
    andpd	%xmm2, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI8_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movdqa	.LCPI8_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm0
    por	%xmm2, %xmm0
    shrq	$56, %rax
    pand	.LCPI8_3(%rip), %xmm0
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, 8200(%rsi)
    movq	%rsi, %rcx
    callq	asmx_render
    jmp	.LBB8_2
.LBB8_3:                                # %bb.absent
    movq	host_register_state+152(%rip), %rsi
.LBB8_2:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_compile_source;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_compile_source        # -- Begin function asmx_host_compile_source
    .p2align	4
asmx_host_compile_source:               # @asmx_host_compile_source
.seh_proc asmx_host_compile_source
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$64, %rsp
    .seh_stackalloc 64
    .seh_endprologue
    leaq	host_cli_state+15(%rip), %rsi
    andq	$-16, %rsi
    movzbl	host_abi_config+16(%rip), %edi
    movzbl	host_abi_config+17(%rip), %ebx
    movq	%rbx, 40(%rsp)
    movq	%rdi, 32(%rsp)
    leaq	host_compiler_context(%rip), %r8
    leaq	host_native_state(%rip), %r9
    movq	%rsi, %rdx
    callq	asmx_compile_source
    testq	%rax, %rax
    je	.LBB9_1
# %bb.2:                                # %next.312
    movzbl	host_register_state+160(%rip), %ecx
    movb	%cl, 105(%rsi)
    cmpq	$0, host_os_state+8(%rip)
    je	.LBB9_5
# %bb.3:                                # %next.323
    movl	$67100672, %r9d                 # imm = 0x3FFE000
    andq	host_os_state(%rip), %r9
    je	.LBB9_5
# %bb.4:                                # %next.329
    leaq	host_compiler_buffer+15(%rip), %rcx
    andq	$-16, %rcx
    movq	host_abi_config+8(%rip), %rdx
    movq	%rbx, 56(%rsp)
    movq	%rdi, 48(%rsp)
    movq	%rcx, 40(%rsp)
    movq	%rdx, 32(%rsp)
    leaq	host_register_state(%rip), %r8
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_link_sdk
    jmp	.LBB9_5
.LBB9_1:
    xorl	%eax, %eax
.LBB9_5:                                # %bb.done
    .seh_startepilogue
    addq	$64, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .bss
    .globl	host_cli_state                  # @host_cli_state
host_cli_state:
    .zero	575

    .globl	host_native_state               # @host_native_state
host_native_state:
    .zero	312

    .globl	host_native_word                # @host_native_word
host_native_word:
    .zero	8

    .globl	host_compiler_context           # @host_compiler_context
    .p2align	3, 0x0
host_compiler_context:
    .zero	96

    .globl	host_os_state                   # @host_os_state
    .p2align	3, 0x0
host_os_state:
    .zero	128

    .globl	host_register_state             # @host_register_state
host_register_state:
    .zero	176

    .globl	host_scanner_state              # @host_scanner_state
host_scanner_state:
    .zero	9207

    .globl	host_signature_header           # @host_signature_header
host_signature_header:
    .zero	800

    .globl	host_vector_config              # @host_vector_config
host_vector_config:
    .zero	4

    .globl	host_vector_features            # @host_vector_features
host_vector_features:
    .zero	2

    .globl	host_float_features             # @host_float_features
host_float_features:
    .zero	8

    .globl	host_copy_buffer                # @host_copy_buffer
host_copy_buffer:
    .zero	8192

    .globl	host_compiler_buffer            # @host_compiler_buffer
host_compiler_buffer:
    .zero	20527

    .globl	host_vector_buffer              # @host_vector_buffer
host_vector_buffer:
    .zero	65536

    .globl	host_register_buffer            # @host_register_buffer
host_register_buffer:
    .zero	8224

    .globl	host_stat_buffer                # @host_stat_buffer
host_stat_buffer:
    .zero	271

    .globl	host_stat_layout                # @host_stat_layout
    .p2align	2, 0x0
host_stat_layout:
    .zero	5

    .globl	host_abi_config                 # @host_abi_config
    .p2align	3, 0x0
host_abi_config:
    .zero	24

