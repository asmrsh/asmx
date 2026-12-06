    .att_syntax
    .file	"<stdin>"
    .text
    .globl	sdk_append_flags                # -- Begin function sdk_append_flags
    .type	sdk_append_flags,@function
sdk_append_flags:                       # @sdk_append_flags
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r15
    cmpb	$0, (%rsi)
    je	.LBB0_3
# %bb.1:                                # %next.7.preheader
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rsi, %r13
    .p2align	4
.LBB0_2:                                # %next.7
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r15
    movq	%r13, %rdi
    callq	strlen@PLT
    leaq	(%r12,%rax), %r13
    incq	%r13
    cmpb	$0, 1(%r12,%rax)
    movq	%r13, %r12
    jne	.LBB0_2
.LBB0_3:                                # %bb.done
    movq	%r15, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	sdk_append_flags, .Lfunc_end0-sdk_append_flags
    .cfi_endproc
                                        # -- End function
    .globl	sdk_run                         # -- Begin function sdk_run
    .type	sdk_run,@function
sdk_run:                                # @sdk_run
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%r8, %rbx
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    movq	sdk_quiet@GOTPCREL(%rip), %rdi
    callq	getenv@PLT
    testq	%rax, %rax
    je	.LBB1_5
# %bb.1:                                # %next.37
    movq	sdk_null@GOTPCREL(%rip), %rdi
    movq	sdk_write@GOTPCREL(%rip), %rsi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.2:                                # %bb.run
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%rbx, %r9
    movq	%rax, %rbx
    callq	asmx_host_process@PLT
    movq	%rax, %r14
    movq	%rbx, %rdi
    callq	fclose@PLT
    movq	%r14, %rax
    jmp	.LBB1_4
.LBB1_5:                                # %bb.run.thread
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    movq	%rbx, %r9
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_host_process@PLT           # TAILCALL
.LBB1_3:                                # %common.ret
    .cfi_def_cfa_offset 48
    movl	$1, %eax
.LBB1_4:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	sdk_run, .Lfunc_end1-sdk_run
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function sdk_emit_files
.LCPI2_0:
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
    .globl	sdk_emit_files
    .type	sdk_emit_files,@function
sdk_emit_files:                         # @sdk_emit_files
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r15
    movq	%rcx, %r13
    movq	%rdx, %rbx
    movq	%rsi, %r14
    movd	%edi, %xmm4
    movq	%rdi, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 32(%rsp)                 # 16-byte Spill
    movq	%xmm4, 8(%rdx)
    movq	sdk_path@GOTPCREL(%rip), %rsi
    movq	sdk_names@GOTPCREL(%rip), %rbp
    movq	%r14, %rdi
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movq	sdk_write@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB2_1
# %bb.2:                                # %next.103
    movq	%rax, %r12
    movq	%r14, 8(%rsp)                   # 8-byte Spill
    movl	$8, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r14
    movl	$8, %esi
    movl	$8, %edx
    movq	%r13, 16(%rsp)                  # 8-byte Spill
    movq	%r13, %rdi
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    movl	$1, %r13d
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rax, %rdx
    movq	%r12, %rcx
    callq	fwrite@PLT
    movq	%rax, %r14
    movq	%r12, %rdi
    callq	fclose@PLT
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.3:                                # %next.103
    cmpq	%r14, %r15
    jne	.LBB2_11
# %bb.4:                                # %next.140
    movq	%rbp, %rdi
    callq	strlen@PLT
    movq	%rax, %r15
    leaq	(%rax,%rbp), %r12
    incq	%r12
    movq	8(%rsp), %rax                   # 8-byte Reload
    leaq	1024(%rax), %r14
    movapd	32(%rsp), %xmm0                 # 16-byte Reload
    movlpd	%xmm0, 8(%rbx)
    movq	sdk_path@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	sdk_write@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB2_11
# %bb.5:                                # %next.103.1
    movq	%rax, %rbp
    movq	%r12, 48(%rsp)                  # 8-byte Spill
    movq	%r15, (%rsp)                    # 8-byte Spill
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	16(%rax), %r14
    movl	$8, %edx
    movq	%r14, %rdi
    xorl	%esi, %esi
    movq	24(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r12
    movl	$8, %esi
    movl	$8, %edx
    movq	%r14, %rdi
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    movl	$1, %r13d
    movl	$1, %esi
    movq	%r12, %rdi
    movq	%rax, %rdx
    movq	%rbp, %rcx
    callq	fwrite@PLT
    movq	%rax, %r14
    movq	%rbp, %rdi
    callq	fclose@PLT
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.6:                                # %next.103.1
    cmpq	%r14, %r15
    jne	.LBB2_11
# %bb.7:                                # %next.140.1
    movq	48(%rsp), %rdi                  # 8-byte Reload
    callq	strlen@PLT
    movq	(%rsp), %rcx                    # 8-byte Reload
    addq	sdk_names@GOTPCREL(%rip), %rcx
    leaq	(%rax,%rcx), %r15
    addq	$2, %r15
    movq	8(%rsp), %rax                   # 8-byte Reload
    leaq	2048(%rax), %r14
    movapd	32(%rsp), %xmm0                 # 16-byte Reload
    movlpd	%xmm0, 8(%rbx)
    movq	sdk_path@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
    movq	sdk_write@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB2_11
# %bb.8:                                # %next.103.2
    movq	%rax, %rbp
    movq	%r15, (%rsp)                    # 8-byte Spill
    movq	16(%rsp), %r12                  # 8-byte Reload
    addq	$32, %r12
    movl	$8, %edx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	24(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r14
    movl	$8, %esi
    movl	$8, %edx
    movq	%r12, %rdi
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    movl	$1, %r13d
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rax, %rdx
    movq	%rbp, %rcx
    callq	fwrite@PLT
    movq	%rax, %r14
    movq	%rbp, %rdi
    callq	fclose@PLT
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.9:                                # %next.103.2
    cmpq	%r14, %r15
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	(%rsp), %r15                    # 8-byte Reload
    jne	.LBB2_11
# %bb.10:                               # %next.140.2
    movq	%r15, %rdi
    callq	strlen@PLT
    leaq	(%r15,%rax), %rcx
    incq	%rcx
    addq	$3072, %r14                     # imm = 0xC00
    movapd	32(%rsp), %xmm0                 # 16-byte Reload
    movlpd	%xmm0, 8(%rbx)
    movq	sdk_path@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    xorl	%r13d, %r13d
    jmp	.LBB2_11
.LBB2_1:
    movl	$1, %r13d
.LBB2_11:                               # %common.ret
    movq	%r13, %rax
    addq	$56, %rsp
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
.Lfunc_end2:
    .size	sdk_emit_files, .Lfunc_end2-sdk_emit_files
    .cfi_endproc
                                        # -- End function
    .globl	sdk_compile                     # -- Begin function sdk_compile
    .type	sdk_compile,@function
sdk_compile:                            # @sdk_compile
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r15
    movq	%r8, %r12
    movq	%rdx, %r14
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    movq	8(%rdi), %rbx
    movq	%rdi, (%rsp)                    # 8-byte Spill
    movq	16(%rdi), %rsi
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    movq	%rcx, %rdi
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%r8, %rdx
    movq	%r9, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_no_config@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_target@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r13
    movq	sdk_base_flags@GOTPCREL(%rip), %rbx
    movq	%rbx, %rbp
    .p2align	4
.LBB3_1:                                # %next.7.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r13
    movq	%rbx, %rdi
    callq	strlen@PLT
    leaq	(%rax,%rbp), %rbx
    incq	%rbx
    cmpb	$0, 1(%rbp,%rax)
    movq	%rbx, %rbp
    jne	.LBB3_1
# %bb.2:                                # %sdk_append_flags.exit
    movq	(%rsp), %rbx                    # 8-byte Reload
    movq	40(%rbx), %rdi
    testq	%rdi, %rdi
    je	.LBB3_3
# %bb.4:                                # %next.216
    movq	sdk_sysroot@GOTPCREL(%rip), %rsi
    callq	asmx_prefix_option@PLT
    testq	%rax, %rax
    je	.LBB3_5
# %bb.6:                                # %next.224
    movq	%r13, %rdi
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	%rax, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r13
    jmp	.LBB3_7
.LBB3_3:
    movq	$0, 16(%rsp)                    # 8-byte Folded Spill
.LBB3_7:                                # %bb.abi
    movzbl	104(%rbx), %eax
    cmpl	$1, %eax
    je	.LBB3_8
# %bb.9:                                # %bb.abi
    cmpl	$3, %eax
    je	.LBB3_12
# %bb.10:                               # %bb.abi
    cmpl	$2, %eax
    jne	.LBB3_14
# %bb.11:                               # %bb.mips
    movq	sdk_mips@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_5:
    movl	$1, %ebx
    jmp	.LBB3_24
.LBB3_12:                               # %bb.thumb
    movq	sdk_thumb@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_8:
    movq	sdk_power@GOTPCREL(%rip), %rsi
.LBB3_13:                               # %bb.append_abi
    movq	%r13, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r13
.LBB3_14:                               # %bb.defines
    movq	8(%rsp), %rax                   # 8-byte Reload
    addq	$448, %rax                      # imm = 0x1C0
    movq	%rax, (%rsp)                    # 8-byte Spill
    shrq	$13, %r14
    movq	sdk_defines@GOTPCREL(%rip), %rbx
    movl	$13, %ebp
    jmp	.LBB3_15
    .p2align	4
.LBB3_17:                               # %bb.advance
                                        #   in Loop: Header=BB3_15 Depth=1
    movq	%rbx, %rdi
    callq	strlen@PLT
    addq	%rax, %rbx
    incq	%rbx
    shrq	%r14
    decq	%rbp
    je	.LBB3_18
.LBB3_15:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    testb	$1, %r14b
    je	.LBB3_17
# %bb.16:                               # %next.259
                                        #   in Loop: Header=BB3_15 Depth=1
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %r13
    jmp	.LBB3_17
.LBB3_18:                               # %bb.compile
    movq	sdk_output@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	32(%rsp), %rbx                  # 8-byte Reload
    leaq	3072(%rbx), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_quiet@GOTPCREL(%rip), %rdi
    callq	getenv@PLT
    testq	%rax, %rax
    je	.LBB3_19
# %bb.20:                               # %next.37.i
    movq	sdk_null@GOTPCREL(%rip), %rdi
    movq	sdk_write@GOTPCREL(%rip), %rsi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB3_21
# %bb.22:                               # %bb.run.i
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    movq	%rax, %r8
    movq	(%rsp), %r9                     # 8-byte Reload
    movq	%rax, %r14
    callq	asmx_host_process@PLT
    movq	%rax, %rbx
    movq	%r14, %rdi
    callq	fclose@PLT
    jmp	.LBB3_23
.LBB3_19:                               # %bb.run.thread.i
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    movq	(%rsp), %r9                     # 8-byte Reload
    callq	asmx_host_process@PLT
    movq	%rax, %rbx
    jmp	.LBB3_23
.LBB3_21:
    movl	$1, %ebx
.LBB3_23:                               # %sdk_run.exit
    movq	16(%rsp), %rdi                  # 8-byte Reload
    callq	free@PLT
.LBB3_24:                               # %common.ret
    movq	%rbx, %rax
    addq	$40, %rsp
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
.Lfunc_end3:
    .size	sdk_compile, .Lfunc_end3-sdk_compile
    .cfi_endproc
                                        # -- End function
    .globl	sdk_validate_imports            # -- Begin function sdk_validate_imports
    .type	sdk_validate_imports,@function
sdk_validate_imports:                   # @sdk_validate_imports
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
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	sdk_read@GOTPCREL(%rip), %rsi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB4_1
# %bb.2:                                # %bb.next.preheader
    movq	%rax, %rbx
    movq	%r14, %rdi
    movl	$8192, %esi                     # imm = 0x2000
    movq	%rax, %rdx
    callq	fgets@PLT
    testq	%rax, %rax
    je	.LBB4_11
# %bb.3:                                # %next.351.preheader
    movq	%rax, %r13
    movq	sdk_declare@GOTPCREL(%rip), %rbp
    jmp	.LBB4_4
    .p2align	4
.LBB4_9:                                # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$8, %edx
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB4_6
.LBB4_10:                               # %bb.next.backedge
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%r14, %rdi
    movl	$8192, %esi                     # imm = 0x2000
    movq	%rbx, %rdx
    callq	fgets@PLT
    movq	%rax, %r13
    testq	%rax, %rax
    je	.LBB4_11
.LBB4_4:                                # %next.351
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$64, (%r13)
    jne	.LBB4_9
# %bb.5:                                # %next.357
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rdi
    movq	sdk_external@GOTPCREL(%rip), %rsi
    callq	strstr@PLT
    testq	%rax, %rax
    je	.LBB4_10
.LBB4_6:                                # %bb.name
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rdi
    movl	$64, %esi
    callq	strchr@PLT
    testq	%rax, %rax
    je	.LBB4_10
# %bb.7:                                # %next.380
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r13
    movq	%rax, %r12
    incq	%r13
    movq	%r13, %rdi
    movq	sdk_symbol_end@GOTPCREL(%rip), %rsi
    callq	strcspn@PLT
    movb	$0, 1(%r12,%rax)
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB4_10
# %bb.8:
    movl	$1, %r14d
    jmp	.LBB4_12
.LBB4_11:                               # %bb.eof
    movq	%rbx, %rdi
    callq	ferror@PLT
    movl	%eax, %r14d
.LBB4_12:                               # %bb.close
    movq	%rbx, %rdi
    callq	fclose@PLT
    movl	%eax, %eax
    orq	%r14, %rax
    jmp	.LBB4_13
.LBB4_1:
    movl	$1, %eax
.LBB4_13:                               # %common.ret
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
.Lfunc_end4:
    .size	sdk_validate_imports, .Lfunc_end4-sdk_validate_imports
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_link_sdk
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
    .globl	asmx_link_sdk
    .type	asmx_link_sdk,@function
asmx_link_sdk:                          # @asmx_link_sdk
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, %rbp
    movq	%rcx, %r12
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, %r15
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    leaq	4128(%r9), %r14
    movq	sdk_folder_template@GOTPCREL(%rip), %rsi
    xorl	%r13d, %r13d
    movq	%r9, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    callq	mkdtemp@PLT
    testq	%rax, %rax
    je	.LBB5_22
# %bb.1:                                # %next.440
    movq	104(%rsp), %r8
    leaq	32(%rbx), %r13
    movb	$0, 32(%rbx)
    movb	$0, 1056(%rbx)
    movb	$0, 2080(%rbx)
    movb	$0, 3104(%rbx)
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%r13, %rsi
    movq	%r14, %rdx
    movq	%rbp, %rcx
    movq	%r8, %rbp
    callq	sdk_emit_files@PLT
    testq	%rax, %rax
    je	.LBB5_3
# %bb.2:
    leaq	3104(%rbx), %r15
    xorl	%ebp, %ebp
    movq	%r13, %rdi
    jmp	.LBB5_13
.LBB5_3:                                # %next.461
    movq	96(%rsp), %rax
    movq	%r15, %rdi
    movq	%rax, %r15
    movq	%r13, %rsi
    movq	%r12, %rdx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%rbp, %r9
    callq	sdk_compile@PLT
    testq	%rax, %rax
    movq	%r13, %rdi
    je	.LBB5_5
# %bb.4:
    leaq	3104(%rbx), %r15
    xorl	%ebp, %ebp
    jmp	.LBB5_13
.LBB5_5:                                # %next.476
    movq	%r15, %r13
    movq	%rdi, %r12
    leaq	4584(%rbx), %rdx
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	104(%rax), %rsi
    leaq	3104(%rbx), %rdi
    movq	%rdi, %r15
    callq	sdk_validate_imports@PLT
    testq	%rax, %rax
    je	.LBB5_6
.LBB5_11:                               # %bb.cleanup
    xorl	%ebp, %ebp
.LBB5_12:                               # %bb.cleanup
    movq	%r12, %rdi
    jmp	.LBB5_13
.LBB5_6:                                # %next.489
    xorl	%ebp, %ebp
    movq	8(%rsp), %rdi                   # 8-byte Reload
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    testl	%eax, %eax
    movq	%r12, %rdi
    je	.LBB5_7
.LBB5_13:                               # %bb.cleanup
    cmpb	$0, (%rdi)
    je	.LBB5_15
# %bb.14:                               # %next.590
    callq	unlink@PLT
.LBB5_15:                               # %bb.next_path
    cmpb	$0, 1056(%rbx)
    movq	%rbp, %r13
    je	.LBB5_17
# %bb.16:                               # %next.590.1
    leaq	1056(%rbx), %rdi
    callq	unlink@PLT
.LBB5_17:                               # %bb.next_path.1
    cmpb	$0, 2080(%rbx)
    je	.LBB5_19
# %bb.18:                               # %next.590.2
    leaq	2080(%rbx), %rdi
    callq	unlink@PLT
.LBB5_19:                               # %bb.next_path.2
    cmpb	$0, 3104(%rbx)
    je	.LBB5_21
# %bb.20:                               # %next.590.3
    movq	%r15, %rdi
    callq	unlink@PLT
.LBB5_21:                               # %bb.next_path.3
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	rmdir@PLT
.LBB5_22:                               # %common.ret
    movq	%r13, %rax
    addq	$40, %rsp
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
.LBB5_7:                                # %next.496
    .cfi_def_cfa_offset 96
    callq	tmpfile@PLT
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB5_11
# %bb.8:                                # %next.499
    movq	sdk_link_command@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    movq	104(%rsp), %r14
    movq	%r14, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_link_flags@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	sdk_append_flags@PLT
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_output@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_stdio@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	append_host_pointer@PLT
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	append_host_pointer@PLT
    movq	sdk_link_command@GOTPCREL(%rip), %rdi
    leaq	4128(%rbx), %rsi
    movq	8(%rsp), %rbp                   # 8-byte Reload
    movq	%rbp, %rdx
    movq	24(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rcx
    leaq	4576(%rbx), %r8
    callq	sdk_run@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.10:                               # %bb.close_output
    movq	%r14, %rdi
    callq	fclose@PLT
    jmp	.LBB5_11
.LBB5_9:                                # %next.569
    movq	%rbp, %rdi
    callq	fclose@PLT
    movd	%r14d, %xmm0
    movq	%r14, %rbp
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%xmm0, (%rax)
    jmp	.LBB5_12
.Lfunc_end5:
    .size	asmx_link_sdk, .Lfunc_end5-asmx_link_sdk
    .cfi_endproc
                                        # -- End function
    .type	sdk_folder_template,@object     # @sdk_folder_template
    .section	.rodata,"a",@progbits
    .globl	sdk_folder_template
sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"
    .size	sdk_folder_template, 21

    .type	sdk_path,@object                # @sdk_path
    .globl	sdk_path
sdk_path:
    .asciz	"#b/#s"
    .size	sdk_path, 6

    .type	sdk_names,@object               # @sdk_names
    .globl	sdk_names
sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"
    .size	sdk_names, 48

    .type	sdk_base_flags,@object          # @sdk_base_flags
    .globl	sdk_base_flags
sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"
    .size	sdk_base_flags, 75

    .type	sdk_defines,@object             # @sdk_defines
    .globl	sdk_defines
sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"
    .size	sdk_defines, 255

    .type	sdk_no_config,@object           # @sdk_no_config
    .globl	sdk_no_config
sdk_no_config:
    .asciz	"--no-default-config"
    .size	sdk_no_config, 20

    .type	sdk_target,@object              # @sdk_target
    .globl	sdk_target
sdk_target:
    .asciz	"-target"
    .size	sdk_target, 8

    .type	sdk_output,@object              # @sdk_output
    .globl	sdk_output
sdk_output:
    .asciz	"-o"
    .size	sdk_output, 3

    .type	sdk_mips,@object                # @sdk_mips
    .globl	sdk_mips
sdk_mips:
    .asciz	"-mabi=64"
    .size	sdk_mips, 9

    .type	sdk_power,@object               # @sdk_power
    .globl	sdk_power
sdk_power:
    .asciz	"-mabi=elfv2"
    .size	sdk_power, 12

    .type	sdk_thumb,@object               # @sdk_thumb
    .globl	sdk_thumb
sdk_thumb:
    .asciz	"-mthumb"
    .size	sdk_thumb, 8

    .type	sdk_sysroot,@object             # @sdk_sysroot
    .globl	sdk_sysroot
sdk_sysroot:
    .asciz	"--sysroot="
    .size	sdk_sysroot, 11

    .type	sdk_link_command,@object        # @sdk_link_command
    .globl	sdk_link_command
sdk_link_command:
    .asciz	"llvm-link"
    .size	sdk_link_command, 10

    .type	sdk_link_flags,@object          # @sdk_link_flags
    .globl	sdk_link_flags
sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"
    .size	sdk_link_flags, 20

    .type	sdk_stdio,@object               # @sdk_stdio
    .globl	sdk_stdio
sdk_stdio:
    .asciz	"-"
    .size	sdk_stdio, 2

    .type	sdk_read,@object                # @sdk_read
    .globl	sdk_read
sdk_read:
    .asciz	"r"
    .size	sdk_read, 2

    .type	sdk_write,@object               # @sdk_write
    .globl	sdk_write
sdk_write:
    .asciz	"wb"
    .size	sdk_write, 3

    .type	sdk_quiet,@object               # @sdk_quiet
    .globl	sdk_quiet
sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	sdk_quiet, 24

    .type	sdk_null,@object                # @sdk_null
    .globl	sdk_null
sdk_null:
    .asciz	"/dev/null"
    .size	sdk_null, 10

    .type	sdk_external,@object            # @sdk_external
    .globl	sdk_external
sdk_external:
    .asciz	" external "
    .size	sdk_external, 11

    .type	sdk_declare,@object             # @sdk_declare
    .globl	sdk_declare
sdk_declare:
    .asciz	"declare "
    .size	sdk_declare, 9

    .type	sdk_symbol_end,@object          # @sdk_symbol_end
    .globl	sdk_symbol_end
sdk_symbol_end:
    .asciz	" ()=,"
    .size	sdk_symbol_end, 6

    .section	".note.GNU-stack","",@progbits
