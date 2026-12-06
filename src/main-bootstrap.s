    .att_syntax
    .file	"<stdin>"
    .text
    .globl	host_align                      # -- Begin function host_align
    .type	host_align,@function
host_align:                             # @host_align
# %bb.0:                                # %entry
    leaq	15(%rdi), %rax
    andq	$-16, %rax
    retq
.Lfunc_end0:
    .size	host_align, .Lfunc_end0-host_align
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	main,@function
main:                                   # @main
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movl	%edi, 12(%rsp)                  # 4-byte Spill
    callq	asmx_host_assets@PLT
    movq	%rax, %r15
    movl	$1, %edi
    callq	htonl@PLT
    movl	%eax, %ebx
    xorl	%r14d, %r14d
    cmpl	$1, %eax
    sete	%r14b
    movl	$8, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
    movl	$8, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r13
    movl	$16, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r12
    movl	$24, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    cmpl	$1, %ebx
    movd	%ebp, %xmm1
    movq	%rbp, %xmm0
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
    movq	host_os_state@GOTPCREL(%rip), %rcx
    movdqu	%xmm1, 24(%rcx)
    sete	40(%rcx)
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
    movq	host_abi_config@GOTPCREL(%rip), %rax
    movdqu	%xmm1, (%rax)
    movb	$8, 16(%rax)
    sete	17(%rax)
    movq	%rcx, %xmm1
    movl	32(%r15), %eax
    movq	host_stat_layout@GOTPCREL(%rip), %rcx
    movl	%eax, (%rcx)
    sete	4(%rcx)
    movq	host_register_state@GOTPCREL(%rip), %xmm2 # xmm2 = mem[0],zero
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
    movq	host_scanner_state@GOTPCREL(%rip), %rax
    addq	$15, %rax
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
    movq	host_compiler_context@GOTPCREL(%rip), %rax
    movdqu	%xmm2, (%rax)
    movq	host_signature_header@GOTPCREL(%rip), %xmm2 # xmm2 = mem[0],zero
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
    movq	host_vector_config@GOTPCREL(%rip), %xmm3 # xmm3 = mem[0],zero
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
    movdqu	%xmm2, 16(%rax)
    movq	host_copy_buffer@GOTPCREL(%rip), %r9
    movq	%r9, %xmm2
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
    movq	host_compiler_buffer@GOTPCREL(%rip), %rcx
    addq	$15, %rcx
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
    movdqu	%xmm2, 32(%rax)
    movq	host_vector_buffer@GOTPCREL(%rip), %xmm2 # xmm2 = mem[0],zero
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
    movq	host_register_buffer@GOTPCREL(%rip), %xmm3 # xmm3 = mem[0],zero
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
    movdqu	%xmm2, 48(%rax)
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
    movq	host_float_features@GOTPCREL(%rip), %xmm2 # xmm2 = mem[0],zero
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
    movdqu	%xmm1, 64(%rax)
    movq	host_vector_features@GOTPCREL(%rip), %xmm1 # xmm1 = mem[0],zero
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
    movq	%xmm1, 88(%rax)
    movq	host_cli_state@GOTPCREL(%rip), %r8
    addq	$15, %r8
    andq	$-16, %r8
    movl	$8, %edx
    movl	12(%rsp), %edi                  # 4-byte Reload
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rcx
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
    jmp	asmx_host_main@PLT              # TAILCALL
.Lfunc_end1:
    .size	main, .Lfunc_end1-main
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_signature_cli       # -- Begin function asmx_native_signature_cli
    .type	asmx_native_signature_cli,@function
asmx_native_signature_cli:              # @asmx_native_signature_cli
    .cfi_startproc
# %bb.0:                                # %entry
    movq	host_native_state@GOTPCREL(%rip), %rdx
    movq	host_native_word@GOTPCREL(%rip), %rcx
    jmp	asmx_register_native_signature@PLT # TAILCALL
.Lfunc_end2:
    .size	asmx_native_signature_cli, .Lfunc_end2-asmx_native_signature_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_external_data_cli   # -- Begin function asmx_native_external_data_cli
    .type	asmx_native_external_data_cli,@function
asmx_native_external_data_cli:          # @asmx_native_external_data_cli
    .cfi_startproc
# %bb.0:                                # %entry
    movq	host_native_state@GOTPCREL(%rip), %rsi
    jmp	asmx_register_native_external_data@PLT # TAILCALL
.Lfunc_end3:
    .size	asmx_native_external_data_cli, .Lfunc_end3-asmx_native_external_data_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_indirect_cli        # -- Begin function asmx_native_indirect_cli
    .type	asmx_native_indirect_cli,@function
asmx_native_indirect_cli:               # @asmx_native_indirect_cli
    .cfi_startproc
# %bb.0:                                # %entry
    movq	host_native_state@GOTPCREL(%rip), %rsi
    movq	host_copy_buffer@GOTPCREL(%rip), %rdx
    jmp	asmx_register_native_indirect@PLT # TAILCALL
.Lfunc_end4:
    .size	asmx_native_indirect_cli, .Lfunc_end4-asmx_native_indirect_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_option_flags        # -- Begin function asmx_native_option_flags
    .type	asmx_native_option_flags,@function
asmx_native_option_flags:               # @asmx_native_option_flags
# %bb.0:                                # %entry
    movq	host_native_state@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    cmpq	$0, 16(%rax)
    setne	%cl
    xorl	%edx, %edx
    cmpq	$0, 8(%rax)
    setne	%dl
    xorl	%esi, %esi
    cmpq	$0, 56(%rax)
    leal	(%rdx,%rcx,2), %eax
    setne	%sil
    leal	(%rax,%rsi,4), %eax
    retq
.Lfunc_end5:
    .size	asmx_native_option_flags, .Lfunc_end5-asmx_native_option_flags
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_set_system_os,@function
asmx_set_system_os:                     # @asmx_set_system_os
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	host_cli_state@GOTPCREL(%rip), %rax
    addq	$15, %rax
    andq	$-16, %rax
    movq	8(%rax), %rdi
    movq	host_abi_config@GOTPCREL(%rip), %rax
    movq	(%rax), %rsi
    movq	host_os_state@GOTPCREL(%rip), %rbx
    movq	32(%rbx), %rdx
    movzbl	17(%rax), %ecx
    callq	asmx_choose_os_pack@PLT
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
    movq	%xmm0, 8(%rbx)
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end6:
    .size	asmx_set_system_os, .Lfunc_end6-asmx_set_system_os
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_path_status           # -- Begin function asmx_host_path_status
    .type	asmx_host_path_status,@function
asmx_host_path_status:                  # @asmx_host_path_status
    .cfi_startproc
# %bb.0:                                # %entry
    movq	host_stat_buffer@GOTPCREL(%rip), %rdx
    addq	$15, %rdx
    andq	$-16, %rdx
    movq	host_stat_layout@GOTPCREL(%rip), %rcx
    jmp	asmx_host_stat_paths@PLT        # TAILCALL
.Lfunc_end7:
    .size	asmx_host_path_status, .Lfunc_end7-asmx_host_path_status
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_host_compile_diagnostic,@function
asmx_host_compile_diagnostic:           # @asmx_host_compile_diagnostic
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	host_os_state@GOTPCREL(%rip), %rax
    movq	112(%rax), %rsi
    testq	%rsi, %rsi
    je	.LBB8_3
# %bb.1:                                # %next.256
    movq	104(%rax), %rcx
    movq	120(%rax), %rax
    movq	%rax, %xmm0
    movq	host_compiler_buffer@GOTPCREL(%rip), %rbx
    addq	$15, %rbx
    andq	$-16, %rbx
    leaq	8192(%rbx), %rdx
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
    movq	%xmm1, 8200(%rbx)
    movq	%rbx, %rdi
    callq	asmx_render@PLT
    jmp	.LBB8_2
.LBB8_3:                                # %bb.absent
    movq	host_register_state@GOTPCREL(%rip), %rax
    movq	152(%rax), %rbx
.LBB8_2:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end8:
    .size	asmx_host_compile_diagnostic, .Lfunc_end8-asmx_host_compile_diagnostic
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_compile_source        # -- Begin function asmx_host_compile_source
    .type	asmx_host_compile_source,@function
asmx_host_compile_source:               # @asmx_host_compile_source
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
    movq	host_cli_state@GOTPCREL(%rip), %r14
    addq	$15, %r14
    andq	$-16, %r14
    movq	host_abi_config@GOTPCREL(%rip), %r12
    movzbl	16(%r12), %ebx
    movzbl	17(%r12), %r15d
    movq	host_compiler_context@GOTPCREL(%rip), %rdx
    movq	host_native_state@GOTPCREL(%rip), %rcx
    movq	%r14, %rsi
    movq	%rbx, %r8
    movq	%r15, %r9
    callq	asmx_compile_source@PLT
    testq	%rax, %rax
    je	.LBB9_1
# %bb.3:                                # %next.312
    movq	host_register_state@GOTPCREL(%rip), %rcx
    movzbl	160(%rcx), %ecx
    movb	%cl, 105(%r14)
    movq	host_os_state@GOTPCREL(%rip), %rdx
    cmpq	$0, 8(%rdx)
    je	.LBB9_2
# %bb.4:                                # %next.323
    movl	$67100672, %ecx                 # imm = 0x3FFE000
    andq	(%rdx), %rcx
    je	.LBB9_2
# %bb.5:                                # %next.329
    movq	host_compiler_buffer@GOTPCREL(%rip), %r9
    addq	$15, %r9
    andq	$-16, %r9
    movq	8(%r12), %r8
    movq	host_register_state@GOTPCREL(%rip), %rdx
    movq	%rax, %rdi
    movq	%r14, %rsi
    pushq	%r15
    .cfi_adjust_cfa_offset 8
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    callq	asmx_link_sdk@PLT
    addq	$24, %rsp
    .cfi_adjust_cfa_offset -24
    jmp	.LBB9_6
.LBB9_1:
    .cfi_def_cfa_offset 48
    xorl	%eax, %eax
.LBB9_2:                                # %bb.done
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
.LBB9_6:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end9:
    .size	asmx_host_compile_source, .Lfunc_end9-asmx_host_compile_source
    .cfi_endproc
                                        # -- End function
    .type	host_cli_state,@object          # @host_cli_state
    .bss
    .globl	host_cli_state
host_cli_state:
    .zero	575
    .size	host_cli_state, 575

    .type	host_native_state,@object       # @host_native_state
    .globl	host_native_state
host_native_state:
    .zero	312
    .size	host_native_state, 312

    .type	host_native_word,@object        # @host_native_word
    .globl	host_native_word
host_native_word:
    .zero	8
    .size	host_native_word, 8

    .type	host_compiler_context,@object   # @host_compiler_context
    .globl	host_compiler_context
host_compiler_context:
    .zero	96
    .size	host_compiler_context, 96

    .type	host_os_state,@object           # @host_os_state
    .globl	host_os_state
host_os_state:
    .zero	128
    .size	host_os_state, 128

    .type	host_register_state,@object     # @host_register_state
    .globl	host_register_state
host_register_state:
    .zero	176
    .size	host_register_state, 176

    .type	host_scanner_state,@object      # @host_scanner_state
    .globl	host_scanner_state
host_scanner_state:
    .zero	9207
    .size	host_scanner_state, 9207

    .type	host_signature_header,@object   # @host_signature_header
    .globl	host_signature_header
host_signature_header:
    .zero	800
    .size	host_signature_header, 800

    .type	host_vector_config,@object      # @host_vector_config
    .globl	host_vector_config
host_vector_config:
    .zero	4
    .size	host_vector_config, 4

    .type	host_vector_features,@object    # @host_vector_features
    .globl	host_vector_features
host_vector_features:
    .zero	2
    .size	host_vector_features, 2

    .type	host_float_features,@object     # @host_float_features
    .globl	host_float_features
host_float_features:
    .zero	8
    .size	host_float_features, 8

    .type	host_copy_buffer,@object        # @host_copy_buffer
    .globl	host_copy_buffer
host_copy_buffer:
    .zero	8192
    .size	host_copy_buffer, 8192

    .type	host_compiler_buffer,@object    # @host_compiler_buffer
    .globl	host_compiler_buffer
host_compiler_buffer:
    .zero	20527
    .size	host_compiler_buffer, 20527

    .type	host_vector_buffer,@object      # @host_vector_buffer
    .globl	host_vector_buffer
host_vector_buffer:
    .zero	65536
    .size	host_vector_buffer, 65536

    .type	host_register_buffer,@object    # @host_register_buffer
    .globl	host_register_buffer
host_register_buffer:
    .zero	8224
    .size	host_register_buffer, 8224

    .type	host_stat_buffer,@object        # @host_stat_buffer
    .globl	host_stat_buffer
host_stat_buffer:
    .zero	271
    .size	host_stat_buffer, 271

    .type	host_stat_layout,@object        # @host_stat_layout
    .globl	host_stat_layout
host_stat_layout:
    .zero	5
    .size	host_stat_layout, 5

    .type	host_abi_config,@object         # @host_abi_config
    .globl	host_abi_config
host_abi_config:
    .zero	24
    .size	host_abi_config, 24

    .section	".note.GNU-stack","",@progbits
