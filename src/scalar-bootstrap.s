    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function scalar_instruction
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
    .globl	scalar_instruction
    .type	scalar_instruction,@function
scalar_instruction:                     # @scalar_instruction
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
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	%rdi, %r15
    movq	scalar_operations@GOTPCREL(%rip), %rbp
    xorl	%r13d, %r13d
    movq	scalar_narrow@GOTPCREL(%rip), %r12
    movq	%rbp, %r14
    jmp	.LBB0_2
    .p2align	4
.LBB0_1:                                # %bb.next
                                        #   in Loop: Header=BB0_2 Depth=1
    leaq	8(%r14), %rbp
    incq	%r13
    cmpb	$0, 8(%r14)
    movq	%rbp, %r14
    je	.LBB0_12
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_8
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpq	$8, %r13
    ja	.LBB0_1
# %bb.4:                                # %next.17
                                        #   in Loop: Header=BB0_2 Depth=1
    movq	%rbp, %rdi
    callq	strlen@PLT
    movq	%rax, %rbx
    movq	%r15, %rdi
    movq	%rbp, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB0_1
# %bb.5:                                # %next.29
                                        #   in Loop: Header=BB0_2 Depth=1
    addq	%r15, %rbx
    movq	%rbx, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_20
# %bb.6:                                # %next.40
                                        #   in Loop: Header=BB0_2 Depth=1
    movq	%rbx, %rdi
    movq	scalar_narrow_signed@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_1
# %bb.7:                                # %bb.narrow_signed
    cmpq	$6, %r13
    movl	$768, %ebx                      # imm = 0x300
    jmp	.LBB0_9
.LBB0_8:                                # %bb.plain
    xorl	%ebx, %ebx
    cmpq	$6, %r13
    setae	%bl
    cmpq	$9, %r13
.LBB0_9:                                # %bb.found
    sbbq	$-1, %rbx
.LBB0_10:                               # %bb.found
    movq	(%rsp), %rax                    # 8-byte Reload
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%rax)
    movl	$1, %eax
.LBB0_11:                               # %common.ret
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
.LBB0_12:                               # %next.72.preheader
    .cfi_def_cfa_offset 64
    movl	$3, %ebx
    movq	scalar_wide_arithmetic@GOTPCREL(%rip), %r14
    .p2align	4
.LBB0_13:                               # %next.72
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_10
# %bb.14:                               # %next.79
                                        #   in Loop: Header=BB0_13 Depth=1
    incq	%rbx
    cmpb	$0, 8(%r14)
    leaq	8(%r14), %r14
    jne	.LBB0_13
# %bb.15:                               # %next.88.preheader
    movq	scalar_memory_operations@GOTPCREL(%rip), %r14
    .p2align	4
.LBB0_16:                               # %next.88
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_19
# %bb.17:                               # %next.95
                                        #   in Loop: Header=BB0_16 Depth=1
    cmpb	$0, 9(%r14)
    leaq	9(%r14), %r14
    jne	.LBB0_16
# %bb.18:
    xorl	%eax, %eax
    jmp	.LBB0_11
.LBB0_19:                               # %bb.memory_found
    movzbl	8(%r14), %ebx
    jmp	.LBB0_10
.LBB0_20:                               # %bb.narrow_unsigned
    cmpq	$6, %r13
    movl	$256, %ebx                      # imm = 0x100
    jmp	.LBB0_9
.Lfunc_end0:
    .size	scalar_instruction, .Lfunc_end0-scalar_instruction
    .cfi_endproc
                                        # -- End function
    .globl	scalar_has_wide_words           # -- Begin function scalar_has_wide_words
    .type	scalar_has_wide_words,@function
scalar_has_wide_words:                  # @scalar_has_wide_words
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
    testq	%rdi, %rdi
    je	.LBB1_1
# %bb.2:                                # %bb.next.preheader
    movq	%rdi, %r14
    movq	scalar_wide_targets@GOTPCREL(%rip), %r15
    xorl	%ebx, %ebx
    movq	%r15, %r13
    jmp	.LBB1_3
    .p2align	4
.LBB1_6:                                # %bb.advance
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	(%r12,%r13), %r15
    incq	%r15
    cmpb	$0, 1(%r13,%r12)
    movq	%r15, %r13
    je	.LBB1_7
.LBB1_3:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	strlen@PLT
    movq	%rax, %r12
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB1_6
# %bb.4:                                # %next.127
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpb	$45, (%r14,%r12)
    jne	.LBB1_6
# %bb.5:
    movl	$1, %ebx
    jmp	.LBB1_7
.LBB1_1:
    xorl	%ebx, %ebx
.LBB1_7:                                # %common.ret
    movq	%rbx, %rax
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
    .size	scalar_has_wide_words, .Lfunc_end1-scalar_has_wide_words
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_divide              # -- Begin function scalar_soft_divide
    .type	scalar_soft_divide,@function
scalar_soft_divide:                     # @scalar_soft_divide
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    testb	$1, %r14b
    jne	.LBB2_1
# %bb.2:                                # %entry
    movq	ir_div_signed_inputs@GOTPCREL(%rip), %rsi
    jmp	.LBB2_3
.LBB2_1:
    movq	ir_div_unsigned_inputs@GOTPCREL(%rip), %rsi
.LBB2_3:                                # %entry
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	ir_div_software@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	ir_div_soft_magnitude@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$5, %r14
    jb	.LBB2_4
# %bb.5:                                # %entry
    movq	ir_div_soft_remainder@GOTPCREL(%rip), %rsi
    jmp	.LBB2_6
.LBB2_4:
    movq	ir_div_soft_quotient@GOTPCREL(%rip), %rsi
.LBB2_6:                                # %entry
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testb	$1, %r14b
    jne	.LBB2_7
# %bb.9:                                # %bb.apply_sign
    cmpq	$5, %r14
    jb	.LBB2_10
# %bb.11:                               # %bb.apply_sign
    movq	ir_div_soft_rem_sign@GOTPCREL(%rip), %rsi
    jmp	.LBB2_12
.LBB2_7:                                # %next.196
    movq	ir_div_soft_result@GOTPCREL(%rip), %rsi
    jmp	.LBB2_8
.LBB2_10:
    movq	ir_div_soft_quot_sign@GOTPCREL(%rip), %rsi
.LBB2_12:                               # %bb.apply_sign
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	ir_div_soft_sign_result@GOTPCREL(%rip), %rsi
.LBB2_8:                                # %next.196
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end2:
    .size	scalar_soft_divide, .Lfunc_end2-scalar_soft_divide
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_mulhi               # -- Begin function scalar_soft_mulhi
    .type	scalar_soft_mulhi,@function
scalar_soft_mulhi:                      # @scalar_soft_mulhi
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	ir_mulhi_software@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$7, %r14
    jne	.LBB3_1
# %bb.2:                                # %entry
    movq	ir_mulhi_lzero@GOTPCREL(%rip), %rsi
    jmp	.LBB3_3
.LBB3_1:
    movq	ir_mulhi_lsign@GOTPCREL(%rip), %rsi
.LBB3_3:                                # %entry
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$8, %r14
    jne	.LBB3_4
# %bb.5:                                # %entry
    movq	ir_mulhi_rsign@GOTPCREL(%rip), %rsi
    jmp	.LBB3_6
.LBB3_4:
    movq	ir_mulhi_rzero@GOTPCREL(%rip), %rsi
.LBB3_6:                                # %entry
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	ir_mulhi_result@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end3:
    .size	scalar_soft_mulhi, .Lfunc_end3-scalar_soft_mulhi
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_scalar
.LCPI4_0:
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
.LCPI4_1:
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
.LCPI4_2:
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
.LCPI4_3:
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
.LCPI4_4:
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
.LCPI4_5:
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
    .globl	asmx_emit_scalar
    .type	asmx_emit_scalar,@function
asmx_emit_scalar:                       # @asmx_emit_scalar
    .cfi_startproc
# %bb.0:                                # %entry
    movl	$1, %eax
    cmpq	$4, %rsi
    jb	.LBB4_38
# %bb.1:                                # %next.297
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r14
    movq	16(%rdi), %r9
    cmpb	$44, (%r9)
    jne	.LBB4_37
# %bb.2:                                # %next.305
    leaq	96(%rcx), %r15
    leaq	128(%rcx), %rbx
    movq	8(%rdx), %r9
    cmpq	$4, %rsi
    je	.LBB4_14
# %bb.3:                                # %next.305
    leaq	32(%rcx), %rbp
    cmpq	$8, %rsi
    je	.LBB4_9
# %bb.4:                                # %next.305
    cmpq	$6, %rsi
    jne	.LBB4_37
# %bb.5:                                # %bb.binary
    movq	32(%rdi), %rsi
    cmpb	$44, (%rsi)
    jne	.LBB4_37
# %bb.6:                                # %next.323
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, %r12
    movq	(%rdi), %rdi
    movq	%r15, %rsi
    callq	scalar_instruction@PLT
    testq	%rax, %rax
    je	.LBB4_24
# %bb.7:                                # %next.332
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    movq	%rbp, %r15
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	96(%rsi), %rbp
    movq	104(%rsi), %rcx
    xorl	%eax, %eax
    movq	%rcx, %rbx
    testb	$64, %cl
    sete	%al
    shll	$4, %eax
    movq	8(%r12,%rax), %rdi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.27:                               # %next.354
    movq	%rbp, 32(%rsp)                  # 8-byte Spill
    xorl	%eax, %eax
    testb	$64, %bl
    sete	%al
    shll	$4, %eax
    movq	24(%rax,%r12), %rdi
    movq	%r15, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.42:                               # %next.368
    movq	16(%r13), %rsi
    movq	%rsi, %xmm1
    leaq	1(%rsi), %rcx
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%edx, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rcx
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r13)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    movq	%rsi, %rax
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
    movq	16(%rsp), %rax                  # 8-byte Reload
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
    movdqu	%xmm1, 96(%rax)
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
    movq	32(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$16, %xmm4
    movdqa	%xmm2, %xmm5
    psrlq	$24, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movapd	%xmm5, 48(%rsp)
    movzwl	%cx, %ecx
    movzbl	48(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	56(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm2, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm2
    movsd	%xmm3, %xmm2                    # xmm2 = xmm3[0],xmm2[1]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm4            # xmm4 = xmm4[0],xmm6[0],xmm4[1],xmm6[1]
    punpcklqdq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0]
    movdqu	%xmm1, 112(%rax)
    testb	$80, %bl
    movq	%rbx, %rbp
    je	.LBB4_47
# %bb.43:                               # %bb.address
    movq	%rsi, %rbx
    movq	ir_scalar_address@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	24(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	%ebp, %r14d
    andl	$15, %r14d
    testb	$64, %bpl
    jne	.LBB4_51
# %bb.44:                               # %next.602
    andl	$32, %ebp
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbp, %rcx
    movq	%rbx, %r8
    callq	asmx_render_load@PLT
    jmp	.LBB4_33
.LBB4_9:                                # %bb.selection
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, %r12
    movq	(%rdi), %rdi
    movq	scalar_select@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_24
# %bb.10:                               # %next.756
    movq	32(%r12), %rax
    cmpb	$44, (%rax)
    movl	$1, %eax
    jne	.LBB4_37
# %bb.11:                               # %next.764
    movq	%r12, %rcx
    movq	48(%r12), %rsi
    cmpb	$44, (%rsi)
    jne	.LBB4_37
# %bb.12:                               # %next.772
    movq	%r13, %rdx
    movq	24(%rcx), %rdi
    movq	%r14, %rsi
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.39:                               # %next.785
    movq	40(%r12), %rdi
    movq	%rbp, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.45:                               # %next.798
    leaq	64(%r14), %rsi
    movq	56(%r12), %rdi
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.53:                               # %next.813
    movq	16(%r13), %rax
    movq	%rax, %xmm1
    leaq	1(%rax), %rdx
    movq	%rdx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rdx, %rsi
    shrq	$40, %rsi
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%esi, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rdx, %rsi
    shrq	$48, %rsi
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%esi, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rdx
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r13)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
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
    movdqu	%xmm1, 96(%r14)
    movd	%ebp, %xmm1
    movq	%rbp, %xmm2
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
    movq	(%rsp), %rax                    # 8-byte Reload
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
    movdqu	%xmm1, 112(%r14)
    movq	ir_scalar_select@GOTPCREL(%rip), %rsi
    movq	%rbx, (%rsp)                    # 8-byte Spill
.LBB4_54:                               # %bb.assign
    movq	%rbx, %rdi
.LBB4_55:                               # %bb.assign
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    jmp	.LBB4_32
.LBB4_14:                               # %bb.move
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, %r12
    movq	(%rdi), %rbx
    movq	scalar_move@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_18
# %bb.15:                               # %bb.direct_move
    movq	24(%r12), %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.22:                               # %next.722
    movq	8(%r12), %rbp
    movq	%rbp, %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB4_37
# %bb.23:                               # %next.733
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 104(%r14)
    movq	ir_scalar_move@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rbx                    # 8-byte Reload
    movq	%rbx, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    jmp	.LBB4_36
.LBB4_18:                               # %next.651
    movq	scalar_move32@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rbp
    testq	%rax, %rax
    jne	.LBB4_20
# %bb.19:                               # %next.659
    movq	scalar_move32s@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_24
.LBB4_20:                               # %bb.narrow_move
    movq	24(%r12), %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    je	.LBB4_25
.LBB4_24:
    movl	$1, %eax
.LBB4_37:
    addq	$72, %rsp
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
.LBB4_38:                               # %common.ret
    retq
.LBB4_25:                               # %next.680
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	16(%r13), %rax
    leaq	1(%rax), %rdx
    movq	%rdx, %rdi
    shrq	$40, %rdi
    movq	%rdx, %rsi
    shrq	$48, %rsi
    movq	%rdx, %xmm0
    shrq	$56, %rdx
    movq	%rax, %xmm1
    shrq	$56, %rax
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edi, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%esi, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r13)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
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
    movdqu	%xmm1, 96(%r14)
    testq	%rbp, %rbp
    jne	.LBB4_29
# %bb.26:                               # %next.680
    movq	ir_sign_extend@GOTPCREL(%rip), %rcx
    jmp	.LBB4_30
.LBB4_29:
    movq	ir_zero_extend@GOTPCREL(%rip), %rcx
.LBB4_30:                               # %next.680
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	ir_narrow_move@GOTPCREL(%rip), %rsi
.LBB4_31:                               # %bb.assign
    movq	%r15, %rdx
.LBB4_32:                               # %bb.assign
    callq	asmx_render@PLT
.LBB4_33:                               # %bb.assign
    movq	%rax, %r14
    movq	8(%r12), %rbx
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB4_37
# %bb.34:                               # %next.852
    movq	ir_scalar_assign@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
.LBB4_35:                               # %bb.write
    movq	(%rsp), %rbx                    # 8-byte Reload
.LBB4_36:                               # %bb.write
    movq	%rbx, %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB4_37
.LBB4_47:                               # %next.391
    testl	$256, %ebp                      # imm = 0x100
    movq	24(%rsp), %r15                  # 8-byte Reload
    jne	.LBB4_56
# %bb.48:                               # %next.395
    cmpq	$6, %rbp
    movq	(%rsp), %rbx                    # 8-byte Reload
    jbe	.LBB4_58
# %bb.49:                               # %bb.mulhi
    movq	%r14, %rdi
    callq	scalar_has_wide_words@PLT
    testq	%rax, %rax
    je	.LBB4_70
# %bb.50:                               # %next.505
    cmpq	$7, %rbp
    movq	%rbx, %rdi
    movq	ir_zero_extend@GOTPCREL(%rip), %rbx
    movq	ir_sign_extend@GOTPCREL(%rip), %r14
    movq	%r14, %rcx
    cmoveq	%rbx, %rcx
    movq	ir_mulhi_left@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    callq	asmx_render@PLT
    cmpq	$8, %rbp
    cmoveq	%r14, %rbx
    movq	ir_mulhi_right@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    jmp	.LBB4_32
.LBB4_51:                               # %bb.write_memory
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	16(%rsp), %rsi                  # 8-byte Reload
    addq	$64, %rsi
    movq	40(%r12), %rdi
    movq	%rsi, %rbp
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    movl	$1, %eax
    jne	.LBB4_37
# %bb.52:                               # %next.630
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    movq	%rbp, %r8
    callq	asmx_render_store@PLT
    jmp	.LBB4_35
.LBB4_56:                               # %bb.narrow_alu
    movq	ir_narrow_inputs@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testb	$1, %bpl
    jne	.LBB4_62
# %bb.57:                               # %bb.narrow_alu
    movq	ir_narrow_plain@GOTPCREL(%rip), %rsi
    jmp	.LBB4_63
.LBB4_58:                               # %next.399
    cmpq	$2, %rbp
    jbe	.LBB4_67
# %bb.59:                               # %bb.divide
    movq	%rbp, 16(%rsp)                  # 8-byte Spill
    movq	ir_div_zero@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rbp
    movq	%r14, %rdi
    callq	scalar_has_wide_words@PLT
    testq	%rax, %rax
    je	.LBB4_71
# %bb.60:                               # %next.429
    testb	$1, 16(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_75
# %bb.61:                               # %next.429
    movq	ir_div_signed@GOTPCREL(%rip), %rsi
    jmp	.LBB4_76
.LBB4_62:
    movq	ir_narrow_shift@GOTPCREL(%rip), %rsi
.LBB4_63:                               # %bb.narrow_alu
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testl	$512, %ebp                      # imm = 0x200
    jne	.LBB4_65
# %bb.64:                               # %bb.narrow_alu
    movq	ir_zero_extend@GOTPCREL(%rip), %rcx
    jmp	.LBB4_66
.LBB4_65:
    movq	ir_sign_extend@GOTPCREL(%rip), %rcx
.LBB4_66:                               # %bb.narrow_alu
    movq	ir_narrow_extend@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    jmp	.LBB4_31
.LBB4_67:                               # %next.403
    testq	%rbp, %rbp
    je	.LBB4_73
# %bb.68:                               # %next.403
    cmpq	$2, %rbp
    jne	.LBB4_74
# %bb.69:                               # %bb.compare
    movq	ir_compare@GOTPCREL(%rip), %rsi
    jmp	.LBB4_54
.LBB4_70:                               # %bb.soft_mulhi
    movq	%rbx, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    callq	scalar_soft_mulhi@PLT
    jmp	.LBB4_33
.LBB4_71:                               # %bb.soft_divide
    movq	%rbp, %rdi
    movq	%r15, %rsi
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    callq	scalar_soft_divide@PLT
    cmpq	$5, %rbx
    jae	.LBB4_80
# %bb.72:
    movq	ir_div_word@GOTPCREL(%rip), %rsi
    jmp	.LBB4_81
.LBB4_73:
    movq	ir_scalar@GOTPCREL(%rip), %rsi
    jmp	.LBB4_54
.LBB4_74:                               # %next.403
    movq	ir_shift@GOTPCREL(%rip), %rsi
    jmp	.LBB4_54
.LBB4_75:
    movq	ir_div_unsigned@GOTPCREL(%rip), %rsi
.LBB4_76:                               # %next.429
    movq	%rbp, %rdi
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	ir_div_operation@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$4, 16(%rsp)                    # 8-byte Folded Reload
    jne	.LBB4_78
# %bb.77:                               # %next.429
    movq	ir_div_negate@GOTPCREL(%rip), %rsi
    jmp	.LBB4_79
.LBB4_78:
    movq	ir_div_word@GOTPCREL(%rip), %rsi
.LBB4_79:                               # %next.429
    cmpq	$5, 16(%rsp)                    # 8-byte Folded Reload
    jb	.LBB4_81
.LBB4_80:                               # %next.429
    movq	ir_div_remainder@GOTPCREL(%rip), %rsi
.LBB4_81:                               # %next.429
    movq	%rax, %rdi
    movq	24(%rsp), %r15                  # 8-byte Reload
    jmp	.LBB4_55
.Lfunc_end4:
    .size	asmx_emit_scalar, .Lfunc_end4-asmx_emit_scalar
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_address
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
.LCPI5_2:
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
.LCPI5_3:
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
.LCPI5_4:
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
.LCPI5_5:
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
    .globl	asmx_emit_address
    .type	asmx_emit_address,@function
asmx_emit_address:                      # @asmx_emit_address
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
    movl	$1, %ebx
    movq	%rsi, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_19
# %bb.1:                                # %next.887
    movq	16(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_19
# %bb.2:                                # %next.895
    movq	%r9, %r12
    movq	%rdx, %r14
    movq	%rsi, %rbp
    movq	%rcx, %r15
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    leaq	104(%rdx), %rsi
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	24(%rdi), %r13
    movq	%r13, %rdi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB5_3
# %bb.6:                                # %bb.known
    movl	$4294967294, %ecx               # imm = 0xFFFFFFFE
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    xorl	%edx, %edx
    cmpq	%rcx, %rax
    sete	%dl
    cmpq	%rdx, %r12
    jne	.LBB5_19
# %bb.7:                                # %next.932
    cmpq	$6, %rbp
    jne	.LBB5_5
# %bb.8:                                # %next.934
    cmpl	%ecx, %eax
    movq	8(%rsp), %rax                   # 8-byte Reload
    jb	.LBB5_19
# %bb.9:                                # %next.938
    movq	%r15, %rsi
    movq	32(%rax), %rcx
    movzbl	(%rcx), %ebp
    cmpl	$45, %ebp
    je	.LBB5_11
# %bb.10:                               # %next.938
    cmpl	$43, %ebp
    jne	.LBB5_19
.LBB5_11:                               # %next.951
    cmpb	$0, 1(%rcx)
    jne	.LBB5_19
# %bb.12:                               # %next.955
    movq	40(%rax), %rdi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_19
# %bb.13:                               # %next.964
    movq	%r15, %rax
    movq	(%r15), %rdx
    movq	%rdx, %rcx
    negq	%rcx
    cmpb	$45, %bpl
    cmovneq	%rdx, %rcx
    jmp	.LBB5_14
.LBB5_3:                                # %next.906
    cmpq	$6, %rbp
    sete	%al
    testq	%r12, %r12
    setne	%cl
    orb	%al, %cl
    jne	.LBB5_19
# %bb.4:                                # %next.910
    leaq	112(%r14), %rsi
    movq	%r13, %rdi
    callq	asmx_find_contract@PLT
    testq	%rax, %rax
    je	.LBB5_19
.LBB5_5:
    xorl	%ecx, %ecx
    movq	%r15, %rax
.LBB5_14:                               # %bb.emit
    leaq	96(%rax), %rbp
    leaq	128(%rax), %r15
    movq	16(%r14), %rdx
    movq	%rdx, %xmm5
    leaq	1(%rdx), %rsi
    movq	%rsi, %xmm2
    pshufd	$68, %xmm2, %xmm0               # xmm0 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI5_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm6
    pandn	%xmm2, %xmm6
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm2, %xmm7                    # xmm7 = xmm2[0],xmm7[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI5_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm0
    andpd	%xmm4, %xmm7
    packuswb	%xmm0, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    por	%xmm7, %xmm6
    movq	%rsi, %rdi
    shrq	$40, %rdi
    movdqa	.LCPI5_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm6
    movd	%edi, %xmm2
    psllq	$40, %xmm2
    movdqa	%xmm0, %xmm3
    pandn	%xmm2, %xmm3
    por	%xmm6, %xmm3
    movq	%rsi, %rdi
    shrq	$48, %rdi
    movdqa	.LCPI5_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%edi, %xmm6
    psllq	$48, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm3, %xmm7
    shrq	$56, %rsi
    movdqa	.LCPI5_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm7
    movd	%esi, %xmm6
    psllq	$56, %xmm6
    por	%xmm7, %xmm6
    movq	%xmm6, 16(%r14)
    movdqa	%xmm5, %xmm7
    psrlq	$8, %xmm7
    pshufd	$68, %xmm5, %xmm6               # xmm6 = xmm5[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$16, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    movdqa	%xmm5, %xmm7
    psrlq	$24, %xmm7
    movdqa	%xmm6, %xmm9
    psrlq	$32, %xmm9
    movsd	%xmm7, %xmm9                    # xmm9 = xmm7[0],xmm9[1]
    andpd	%xmm4, %xmm9
    andpd	%xmm4, %xmm8
    packuswb	%xmm9, %xmm8
    packuswb	%xmm8, %xmm8
    packuswb	%xmm8, %xmm8
    psllq	$8, %xmm8
    movdqa	%xmm1, %xmm7
    pandn	%xmm5, %xmm7
    por	%xmm8, %xmm7
    psrlq	$40, %xmm5
    psrlq	$48, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	.LCPI5_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm7
    shufps	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
    pshuflw	$232, %xmm6, %xmm5              # xmm5 = xmm6[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm5, %xmm5            # xmm5 = xmm5[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm5, %xmm5              # xmm5 = xmm5[0,1,0,2,4,5,6,7]
    pandn	%xmm5, %xmm8
    por	%xmm7, %xmm8
    shrq	$56, %rdx
    pand	%xmm3, %xmm8
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm8, %xmm5
    movq	%rcx, %xmm7
    pshufd	$68, %xmm7, %xmm8               # xmm8 = xmm7[0,1,0,1]
    movdqa	%xmm7, %xmm9
    psrlq	$8, %xmm9
    movdqa	%xmm8, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm9, %xmm6                    # xmm6 = xmm9[0],xmm6[1]
    pandn	%xmm7, %xmm1
    psrlq	$24, %xmm7
    psrlq	$32, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    andpd	%xmm4, %xmm8
    andpd	%xmm4, %xmm6
    packuswb	%xmm8, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm1, %xmm6
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm0, %xmm6
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm6, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm2, %xmm0
    movd	%edx, %xmm1
    psllq	$48, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    shrq	$56, %rcx
    pand	%xmm3, %xmm2
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    punpcklqdq	%xmm0, %xmm5            # xmm5 = xmm5[0],xmm0[0]
    movdqu	%xmm5, 96(%rax)
    testq	%r12, %r12
    jne	.LBB5_15
# %bb.16:                               # %bb.emit
    movq	ir_symbol_address@GOTPCREL(%rip), %rsi
    jmp	.LBB5_17
.LBB5_15:
    movq	ir_tls_address@GOTPCREL(%rip), %rsi
.LBB5_17:                               # %bb.emit
    movq	%r15, %rdi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r13
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	8(%rax), %r12
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    je	.LBB5_19
# %bb.18:                               # %next.1015
    movq	ir_scalar_assign@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    movq	%rbp, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	8(%r14), %rsi
    movq	%r15, %rdi
    callq	fputs@PLT
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
.LBB5_19:                               # %common.ret
    movl	%ebx, %eax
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
    retq
.Lfunc_end5:
    .size	asmx_emit_address, .Lfunc_end5-asmx_emit_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_scalar_return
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
.LCPI6_1:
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
.LCPI6_2:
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
.LCPI6_3:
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
.LCPI6_4:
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
    .globl	asmx_emit_scalar_return
    .type	asmx_emit_scalar_return,@function
asmx_emit_scalar_return:                # @asmx_emit_scalar_return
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
    movq	8(%rcx), %rbx
    movl	$1, %eax
    cmpq	$6, %rdx
    jne	.LBB6_1
# %bb.6:                                # %bb.void_value
    cmpq	$1, %rsi
    jne	.LBB6_9
# %bb.7:
    movq	ir_return_void@GOTPCREL(%rip), %rdi
.LBB6_8:                                # %bb.write_return
    movq	%rbx, %rsi
    callq	fputs@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB6_9
.LBB6_1:                                # %next.1049
    cmpq	$2, %rsi
    jne	.LBB6_9
# %bb.2:                                # %next.1053
    movq	%rdx, %r14
    movq	8(%rdi), %rdi
    movq	%r8, %r15
    movq	%r8, %rsi
    movq	%rcx, %r12
    movq	%rcx, %rdx
    movq	%r9, %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    je	.LBB6_4
# %bb.3:
    movl	$1, %eax
.LBB6_9:                                # %common.ret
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
.LBB6_4:                                # %next.1066
    .cfi_def_cfa_offset 48
    movq	16(%r12), %r8
    leaq	1(%r8), %rcx
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI6_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI6_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI6_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	.LCPI6_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%r12)
    movq	%r15, %rcx
    addq	$96, %r15
    leaq	128(%rcx), %rdi
    movl	$1, %r9d
    movq	%rdi, %r13
    movq	%r15, %rsi
    movq	%r14, %rdx
    callq	asmx_render_cast@PLT
    movq	%rax, %r12
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB6_9
# %bb.5:                                # %next.1091
    movq	%r14, %rdi
    callq	asmx_llvm_type@PLT
    movq	ir_return_value@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%r13, %rdi
    jmp	.LBB6_8
.Lfunc_end6:
    .size	asmx_emit_scalar_return, .Lfunc_end6-asmx_emit_scalar_return
    .cfi_endproc
                                        # -- End function
    .type	scalar_operations,@object       # @scalar_operations
    .section	.rodata,"a",@progbits
    .globl	scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"
    .size	scalar_operations, 153

    .type	scalar_memory_operations,@object # @scalar_memory_operations
    .globl	scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"
    .size	scalar_memory_operations, 100

    .type	scalar_narrow,@object           # @scalar_narrow
    .globl	scalar_narrow
scalar_narrow:
    .asciz	"32"
    .size	scalar_narrow, 3

    .type	scalar_narrow_signed,@object    # @scalar_narrow_signed
    .globl	scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"
    .size	scalar_narrow_signed, 4

    .type	scalar_wide_arithmetic,@object  # @scalar_wide_arithmetic
    .globl	scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"
    .size	scalar_wide_arithmetic, 57

    .type	scalar_wide_targets,@object     # @scalar_wide_targets
    .globl	scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"
    .size	scalar_wide_targets, 97

    .type	ir_zero_extend,@object          # @ir_zero_extend
    .globl	ir_zero_extend
ir_zero_extend:
    .asciz	"zext"
    .size	ir_zero_extend, 5

    .type	ir_sign_extend,@object          # @ir_sign_extend
    .globl	ir_sign_extend
ir_sign_extend:
    .asciz	"sext"
    .size	ir_sign_extend, 5

    .type	ir_scalar,@object               # @ir_scalar
    .globl	ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"
    .size	ir_scalar, 25

    .type	ir_shift,@object                # @ir_shift
    .globl	ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"
    .size	ir_shift, 53

    .type	ir_compare,@object              # @ir_compare
    .globl	ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"
    .size	ir_compare, 61

    .type	ir_narrow_inputs,@object        # @ir_narrow_inputs
    .globl	ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"
    .size	ir_narrow_inputs, 68

    .type	ir_narrow_plain,@object         # @ir_narrow_plain
    .globl	ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"
    .size	ir_narrow_plain, 43

    .type	ir_narrow_shift,@object         # @ir_narrow_shift
    .globl	ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"
    .size	ir_narrow_shift, 81

    .type	ir_narrow_extend,@object        # @ir_narrow_extend
    .globl	ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"
    .size	ir_narrow_extend, 36

    .type	ir_scalar_address,@object       # @ir_scalar_address
    .globl	ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"
    .size	ir_scalar_address, 70

    .type	ir_scalar_assign,@object        # @ir_scalar_assign
    .globl	ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	ir_scalar_assign, 30

    .type	ir_div_zero,@object             # @ir_div_zero
    .globl	ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"
    .size	ir_div_zero, 35

    .type	ir_div_signed,@object           # @ir_div_signed
    .globl	ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"
    .size	ir_div_signed, 138

    .type	ir_div_unsigned,@object         # @ir_div_unsigned
    .globl	ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"
    .size	ir_div_unsigned, 54

    .type	ir_div_operation,@object        # @ir_div_operation
    .globl	ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"
    .size	ir_div_operation, 39

    .type	ir_div_negate,@object           # @ir_div_negate
    .globl	ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"
    .size	ir_div_negate, 172

    .type	ir_div_word,@object             # @ir_div_word
    .globl	ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"
    .size	ir_div_word, 57

    .type	ir_div_remainder,@object        # @ir_div_remainder
    .globl	ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"
    .size	ir_div_remainder, 57

    .type	ir_mulhi_left,@object           # @ir_mulhi_left
    .globl	ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"
    .size	ir_mulhi_left, 35

    .type	ir_mulhi_right,@object          # @ir_mulhi_right
    .globl	ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"
    .size	ir_mulhi_right, 165

    .type	ir_div_unsigned_inputs,@object  # @ir_div_unsigned_inputs
    .globl	ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"
    .size	ir_div_unsigned_inputs, 62

    .type	ir_div_signed_inputs,@object    # @ir_div_signed_inputs
    .globl	ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"
    .size	ir_div_signed_inputs, 224

    .type	ir_div_software,@object         # @ir_div_software
    .globl	ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"
    .size	ir_div_software, 968

    .type	ir_div_soft_quot_sign,@object   # @ir_div_soft_quot_sign
    .globl	ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"
    .size	ir_div_soft_quot_sign, 51

    .type	ir_div_soft_rem_sign,@object    # @ir_div_soft_rem_sign
    .globl	ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"
    .size	ir_div_soft_rem_sign, 43

    .type	ir_div_soft_quotient,@object    # @ir_div_soft_quotient
    .globl	ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"
    .size	ir_div_soft_quotient, 13

    .type	ir_div_soft_remainder,@object   # @ir_div_soft_remainder
    .globl	ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"
    .size	ir_div_soft_remainder, 12

    .type	ir_div_soft_sign_result,@object # @ir_div_soft_sign_result
    .globl	ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"
    .size	ir_div_soft_sign_result, 115

    .type	ir_div_soft_result,@object      # @ir_div_soft_result
    .globl	ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"
    .size	ir_div_soft_result, 45

    .type	ir_div_soft_magnitude,@object   # @ir_div_soft_magnitude
    .globl	ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "
    .size	ir_div_soft_magnitude, 33

    .type	ir_mulhi_software,@object       # @ir_mulhi_software
    .globl	ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"
    .size	ir_mulhi_software, 658

    .type	ir_mulhi_lsign,@object          # @ir_mulhi_lsign
    .globl	ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"
    .size	ir_mulhi_lsign, 82

    .type	ir_mulhi_lzero,@object          # @ir_mulhi_lzero
    .globl	ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_lzero, 35

    .type	ir_mulhi_rsign,@object          # @ir_mulhi_rsign
    .globl	ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"
    .size	ir_mulhi_rsign, 82

    .type	ir_mulhi_rzero,@object          # @ir_mulhi_rzero
    .globl	ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_rzero, 35

    .type	ir_mulhi_result,@object         # @ir_mulhi_result
    .globl	ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"
    .size	ir_mulhi_result, 116

    .type	scalar_move,@object             # @scalar_move
    .globl	scalar_move
scalar_move:
    .asciz	"mov"
    .size	scalar_move, 4

    .type	scalar_move32,@object           # @scalar_move32
    .globl	scalar_move32
scalar_move32:
    .asciz	"mov32"
    .size	scalar_move32, 6

    .type	scalar_move32s,@object          # @scalar_move32s
    .globl	scalar_move32s
scalar_move32s:
    .asciz	"mov32s"
    .size	scalar_move32s, 7

    .type	scalar_select,@object           # @scalar_select
    .globl	scalar_select
scalar_select:
    .asciz	"select"
    .size	scalar_select, 7

    .type	ir_scalar_move,@object          # @ir_scalar_move
    .globl	ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"
    .size	ir_scalar_move, 27

    .type	ir_narrow_move,@object          # @ir_narrow_move
    .globl	ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"
    .size	ir_narrow_move, 67

    .type	ir_scalar_select,@object        # @ir_scalar_select
    .globl	ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"
    .size	ir_scalar_select, 77

    .type	ir_symbol_address,@object       # @ir_symbol_address
    .globl	ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_symbol_address, 69

    .type	ir_tls_address,@object          # @ir_tls_address
    .globl	ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_tls_address, 132

    .type	ir_return_value,@object         # @ir_return_value
    .globl	ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"
    .size	ir_return_value, 18

    .type	ir_return_void,@object          # @ir_return_void
    .globl	ir_return_void
ir_return_void:
    .asciz	"  ret void\n"
    .size	ir_return_void, 12

    .section	".note.GNU-stack","",@progbits
