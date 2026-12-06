    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_native_data_section        # -- Begin function asmx_native_data_section
    .type	asmx_native_data_section,@function
asmx_native_data_section:               # @asmx_native_data_section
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
    cmpb	$46, (%rdi)
    jne	.LBB0_6
# %bb.1:                                # %next.11.preheader
    movq	%rdi, %rbx
    movq	native_data_sections@GOTPCREL(%rip), %r14
    leaq	9(%r14), %r12
    jmp	.LBB0_2
    .p2align	4
.LBB0_5:                                # %bb.advance
                                        #   in Loop: Header=BB0_2 Depth=1
    movq	%r12, %r14
    cmpb	$0, (%r12)
    leaq	9(%r12), %r12
    je	.LBB0_6
.LBB0_2:                                # %next.11
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    callq	strlen@PLT
    movq	%rax, %r15
    movq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB0_5
# %bb.3:                                # %next.23
                                        #   in Loop: Header=BB0_2 Depth=1
    movzbl	(%rbx,%r15), %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    je	.LBB0_7
# %bb.4:                                # %next.23
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpl	$46, %ecx
    jne	.LBB0_5
    jmp	.LBB0_7
.LBB0_6:
    xorl	%eax, %eax
.LBB0_7:                                # %common.ret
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
    retq
.Lfunc_end0:
    .size	asmx_native_data_section, .Lfunc_end0-asmx_native_data_section
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_data_line           # -- Begin function asmx_native_data_line
    .type	asmx_native_data_line,@function
asmx_native_data_line:                  # @asmx_native_data_line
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
    movq	%rdx, %rbx
    movq	%rsi, %r12
    movq	%rdi, %r15
    movq	(%rdi), %r14
    movq	native_data_section_directive@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.52
    cmpq	$2, %r12
    jae	.LBB1_9
.LBB1_2:                                # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB1_28
.LBB1_3:                                # %bb.direct_section
    movq	%rbx, (%rsp)                    # 8-byte Spill
    cmpb	$46, (%r14)
    jne	.LBB1_16
# %bb.4:                                # %next.11.i33.preheader
    movq	native_data_sections@GOTPCREL(%rip), %r13
    leaq	9(%r13), %rbx
    jmp	.LBB1_6
    .p2align	4
.LBB1_5:                                # %bb.advance.i39
                                        #   in Loop: Header=BB1_6 Depth=1
    movq	%rbx, %r13
    cmpb	$0, (%rbx)
    leaq	9(%rbx), %rbx
    je	.LBB1_16
.LBB1_6:                                # %next.11.i33
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    movq	%r14, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB1_5
# %bb.7:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    movzbl	(%r14,%rbp), %eax
    testl	%eax, %eax
    je	.LBB1_15
# %bb.8:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    cmpl	$46, %eax
    jne	.LBB1_5
    jmp	.LBB1_15
.LBB1_9:                                # %next.56
    movq	8(%r15), %r14
    cmpb	$46, (%r14)
    jne	.LBB1_23
# %bb.10:                               # %next.11.i.preheader
    movq	native_data_sections@GOTPCREL(%rip), %r15
    leaq	9(%r15), %r13
    jmp	.LBB1_12
    .p2align	4
.LBB1_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB1_12 Depth=1
    movq	%r13, %r15
    cmpb	$0, (%r13)
    leaq	9(%r13), %r13
    je	.LBB1_23
.LBB1_12:                               # %next.11.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	strlen@PLT
    movq	%rax, %r12
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB1_11
# %bb.13:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    movzbl	(%r14,%r12), %eax
    testl	%eax, %eax
    je	.LBB1_15
# %bb.14:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    cmpl	$46, %eax
    jne	.LBB1_11
.LBB1_15:                               # %common.ret.loopexit69
    movl	$1, %eax
    jmp	.LBB1_28
.LBB1_16:                               # %next.86
    cmpq	$0, (%rsp)                      # 8-byte Folded Reload
    je	.LBB1_27
# %bb.17:                               # %next.88
    movq	native_data_text_section@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
# %bb.18:                               # %next.96
    cmpq	$2, %r12
    jne	.LBB1_20
# %bb.19:                               # %next.100
    movq	8(%r15), %rcx
    movl	$1, %eax
    cmpb	$58, (%rcx)
    je	.LBB1_28
.LBB1_20:                               # %next.113.preheader
    movq	native_data_directives@GOTPCREL(%rip), %rbx
    movq	%rbx, %r15
    .p2align	4
.LBB1_21:                               # %next.113
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_15
# %bb.22:                               # %next.120
                                        #   in Loop: Header=BB1_21 Depth=1
    movq	%rbx, %rdi
    callq	strlen@PLT
    leaq	(%r15,%rax), %rbx
    incq	%rbx
    cmpb	$0, 1(%r15,%rax)
    movq	%rbx, %r15
    jne	.LBB1_21
    jmp	.LBB1_2
.LBB1_23:                               # %next.63
    testq	%rbx, %rbx
    je	.LBB1_27
# %bb.24:                               # %next.65
    movq	native_data_stack@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
# %bb.25:                               # %next.73
    movq	native_data_stack_quoted@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
    jmp	.LBB1_2
.LBB1_27:
    xorl	%eax, %eax
.LBB1_28:                               # %common.ret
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
.Lfunc_end1:
    .size	asmx_native_data_line, .Lfunc_end1-asmx_native_data_line
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_data_address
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
    .globl	asmx_lower_data_address
    .type	asmx_lower_data_address,@function
asmx_lower_data_address:                # @asmx_lower_data_address
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$4, %rcx
    jne	.LBB2_3
# %bb.1:                                # %next.141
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
    movq	%rdx, %r15
    movq	%r8, %r13
    movq	%rdi, %r12
    movq	%rsi, %rbx
    cmpq	$2, %r8
    jne	.LBB2_4
# %bb.2:                                # %next.141
    movq	native_data_a64_adr@GOTPCREL(%rip), %rsi
    jmp	.LBB2_5
.LBB2_3:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB2_4:
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	native_data_rv_adr@GOTPCREL(%rip), %rsi
.LBB2_5:                                # %next.141
    movq	(%r15), %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_12
# %bb.6:                                # %next.158
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_12
# %bb.7:                                # %next.166
    movq	24(%r15), %r14
    movq	%r14, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB2_12
# %bb.8:                                # %next.173
    movq	8(%r15), %rdi
    cmpq	$2, %r13
    jne	.LBB2_15
# %bb.9:                                # %bb.a64
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    jne	.LBB2_10
.LBB2_12:
    xorl	%eax, %eax
.LBB2_19:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.LBB2_15:                               # %next.177
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB2_12
.LBB2_10:                               # %next.188
    movq	%r12, %rdi
    cmpb	$48, (%rax)
    jne	.LBB2_17
# %bb.11:                               # %bb.skip
    movb	$0, (%rdi)
    jmp	.LBB2_18
.LBB2_17:                               # %next.194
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbx)
    movq	native_data_address@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
.LBB2_18:
    movl	$1, %eax
    jmp	.LBB2_19
.Lfunc_end2:
    .size	asmx_lower_data_address, .Lfunc_end2-asmx_lower_data_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_character           # -- Begin function native_data_character
    .type	native_data_character,@function
native_data_character:                  # @native_data_character
# %bb.0:                                # %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %eax
    retq
.Lfunc_end3:
    .size	native_data_character, .Lfunc_end3-native_data_character
                                        # -- End function
    .globl	asmx_arm_page_begin             # -- Begin function asmx_arm_page_begin
    .type	asmx_arm_page_begin,@function
asmx_arm_page_begin:                    # @asmx_arm_page_begin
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
    movq	%rcx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r12
    cmpq	$7, %rsi
    je	.LBB4_2
# %bb.1:                                # %entry
    cmpq	$4, %r14
    jne	.LBB4_13
.LBB4_2:                                # %next.236
    movq	%rdx, %r15
    movq	(%r12), %rdi
    movq	native_data_adrp@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.3:                                # %next.246
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_13
# %bb.4:                                # %next.254
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.5:                                # %next.264
    cmpb	$48, (%rax)
    jne	.LBB4_6
.LBB4_13:
    xorl	%eax, %eax
.LBB4_14:                               # %common.ret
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
.LBB4_6:                                # %next.270
    .cfi_def_cfa_offset 48
    leaq	24(%r12), %rcx
    cmpq	$7, %r14
    jne	.LBB4_7
# %bb.8:                                # %next.272
    movq	(%rcx), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB4_13
# %bb.9:                                # %next.280
    movq	%rax, %r13
    movq	32(%r12), %rdi
    movq	native_data_got@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.10:                               # %next.290
    movq	40(%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB4_13
# %bb.11:                               # %next.298
    addq	$48, %r12
    movq	%r12, %rcx
    jmp	.LBB4_12
.LBB4_7:
    movq	%rax, %r13
.LBB4_12:                               # %bb.save_symbol
    movq	(%rcx), %r12
    movq	%r12, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.15:                               # %next.307
    movq	%r12, %rdi
    callq	strlen@PLT
    leaq	1(%rax), %rdx
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	memcpy@PLT
    cmpq	$7, %r14
    sete	40(%rbx)
    movq	%r13, %rax
    jmp	.LBB4_14
.Lfunc_end4:
    .size	asmx_arm_page_begin, .Lfunc_end4-asmx_arm_page_begin
    .cfi_endproc
                                        # -- End function
    .globl	native_data_lo_address          # -- Begin function native_data_lo_address
    .type	native_data_lo_address,@function
native_data_lo_address:                 # @native_data_lo_address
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
    movq	%r8, %r12
    movq	%rcx, %rbx
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdi,%rsi,8), %rdi
    movl	$120, %esi
    movq	%r8, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.1:                                # %next.343
    movq	%r13, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.2:                                # %next.350
    movq	8(%r15,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_9
# %bb.3:                                # %next.361
    movq	16(%r15,%r14,8), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_9
# %bb.4:                                # %next.372
    movq	24(%r15,%r14,8), %rdi
    cmpb	$0, 40(%r12)
    jne	.LBB5_5
# %bb.6:                                # %next.372
    movq	native_data_lo12@GOTPCREL(%rip), %rsi
    jmp	.LBB5_7
.LBB5_5:
    movq	native_data_got_lo12@GOTPCREL(%rip), %rsi
.LBB5_7:                                # %next.372
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_9
# %bb.8:                                # %next.392
    movq	32(%r15,%r14,8), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_9
# %bb.10:                               # %next.403
    movq	40(%r15,%r14,8), %rdi
    movq	%rbx, %rsi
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
    jmp	asmx_streq@PLT                  # TAILCALL
.LBB5_9:                                # %common.ret
    .cfi_def_cfa_offset 48
    xorl	%eax, %eax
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
.Lfunc_end5:
    .size	native_data_lo_address, .Lfunc_end5-native_data_lo_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_arm_page_pair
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
    .globl	asmx_arm_page_pair
    .type	asmx_arm_page_pair,@function
asmx_arm_page_pair:                     # @asmx_arm_page_pair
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	(%rdx), %rbp
    cmpb	$0, 40(%rsi)
    je	.LBB6_9
# %bb.1:                                # %bb.got_load
    cmpq	$11, %r15
    jne	.LBB6_24
# %bb.2:                                # %next.493
    movq	%r9, %r15
    movq	%rdi, %r12
    movq	native_data_ldr@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.3:                                # %next.501
    movq	32(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.4:                                # %next.343.i117
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.5:                                # %next.350.i120
    movq	40(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.6:                                # %next.361.i130
    movq	48(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.7:                                # %next.372.i139
    movq	56(%r13), %rdi
    cmpb	$0, 40(%r14)
    jne	.LBB6_41
# %bb.8:                                # %next.372.i139
    movq	native_data_lo12@GOTPCREL(%rip), %rsi
    jmp	.LBB6_42
.LBB6_9:                                # %next.428
    movq	%r9, %r12
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	native_data_a64_add@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_18
# %bb.10:                               # %next.436
    cmpq	$9, %r15
    jne	.LBB6_24
# %bb.11:                               # %next.440
    movq	24(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.12:                               # %next.343.i
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.13:                               # %next.350.i
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.14:                               # %next.361.i
    movq	40(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.15:                               # %next.372.i
    movq	48(%r13), %rdi
    cmpb	$0, 40(%r14)
    jne	.LBB6_55
# %bb.16:                               # %next.372.i
    movq	native_data_lo12@GOTPCREL(%rip), %rsi
    jmp	.LBB6_56
.LBB6_18:                               # %bb.transfer
    cmpq	$11, %r15
    jne	.LBB6_24
# %bb.19:                               # %next.575.preheader
    movq	native_data_a64_memory@GOTPCREL(%rip), %r15
    .p2align	4
.LBB6_20:                               # %next.575
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB6_30
# %bb.21:                               # %next.582
                                        #   in Loop: Header=BB6_20 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	.LBB6_20
    jmp	.LBB6_24
.LBB6_30:                               # %bb.read_transfer
    movzbl	6(%r15), %r15d
    movq	32(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.31:                               # %next.343.i192
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.32:                               # %next.350.i195
    movq	40(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.33:                               # %next.361.i205
    movq	48(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.34:                               # %next.372.i214
    movq	56(%r13), %rdi
    cmpb	$0, 40(%r14)
    jne	.LBB6_68
# %bb.35:                               # %next.372.i214
    movq	native_data_lo12@GOTPCREL(%rip), %rsi
    jmp	.LBB6_69
.LBB6_41:
    movq	native_data_got_lo12@GOTPCREL(%rip), %rsi
.LBB6_42:                               # %next.372.i139
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.43:                               # %next.392.i151
    movq	64(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.44:                               # %native_data_lo_address.exit165
    movq	72(%r13), %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.45:                               # %next.513
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.46:                               # %next.521
    movq	24(%r13), %rax
    cmpb	$91, (%rax)
    jne	.LBB6_24
# %bb.47:                               # %next.529
    movq	80(%r13), %rax
    cmpb	$93, (%rax)
    jne	.LBB6_24
# %bb.48:                               # %next.537
    movq	8(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.49:                               # %next.547
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	.LBB6_24
# %bb.88:                               # %next.553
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r14)
    movq	native_data_address@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    jmp	.LBB6_89
.LBB6_55:
    movq	native_data_got_lo12@GOTPCREL(%rip), %rsi
.LBB6_56:                               # %next.372.i
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.57:                               # %next.392.i
    movq	56(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.58:                               # %native_data_lo_address.exit
    movq	64(%r13), %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.59:                               # %next.452
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.60:                               # %next.460
    movq	8(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.61:                               # %next.470
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	.LBB6_92
# %bb.62:                               # %next.476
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r14)
    movq	native_data_address@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %rdx
    movq	%r12, %rcx
.LBB6_89:                               # %next.727
    callq	asmx_render@PLT
.LBB6_90:                               # %next.727
    movq	%rax, 16(%rsp)                  # 8-byte Spill
.LBB6_91:                               # %next.727
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB6_93
.LBB6_92:                               # %bb.kill_page
    movq	native_data_page_kill@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB6_93
.LBB6_68:
    movq	native_data_got_lo12@GOTPCREL(%rip), %rsi
.LBB6_69:                               # %next.372.i214
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.70:                               # %next.392.i226
    movq	64(%r13), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_24
# %bb.71:                               # %native_data_lo_address.exit240
    movq	72(%r13), %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_24
# %bb.72:                               # %next.602
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_24
# %bb.73:                               # %next.610
    movq	24(%r13), %rax
    cmpb	$91, (%rax)
    jne	.LBB6_24
# %bb.74:                               # %next.618
    movq	80(%r13), %rax
    cmpb	$93, (%rax)
    jne	.LBB6_24
# %bb.75:                               # %next.626
    movl	%r15d, %ebp
    andl	$7, %ebp
    movq	8(%r13), %rdi
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    cmpb	$2, %cl
    jae	.LBB6_95
# %bb.76:                               # %bb.integer_transfer
    movzbl	%al, %esi
    cmpb	$119, %al
    sete	%al
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	%r14, %rdx
    callq	asmx_arm_register@PLT
    jmp	.LBB6_98
.LBB6_95:                               # %next.639
    testq	%rbp, %rbp
    jne	.LBB6_24
# %bb.97:                               # %next.641
    xorl	%esi, %esi
    cmpb	$115, %al
    sete	%sil
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    xorq	$5, %rsi
    movq	%r14, %rdx
    callq	asmx_arm_float_register@PLT
.LBB6_98:                               # %bb.native_width
    movq	%rax, %r13
    testq	%rax, %rax
    je	.LBB6_24
# %bb.99:                               # %next.661
    movzbl	(%r13), %eax
    movb	%al, 7(%rsp)                    # 1-byte Spill
    cmpb	$48, %al
    jne	.LBB6_103
# %bb.100:                              # %next.661
    movl	%r15d, %eax
    andl	$8, %eax
    jne	.LBB6_103
.LBB6_24:
    xorl	%eax, %eax
.LBB6_93:                               # %common.ret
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
.LBB6_103:                              # %next.672
    .cfi_def_cfa_offset 80
    cmpb	$0, 8(%rsp)                     # 1-byte Folded Reload
    je	.LBB6_105
# %bb.104:                              # %next.672
    movq	native_data_width32@GOTPCREL(%rip), %rax
    jmp	.LBB6_106
.LBB6_105:
    movq	native_data_width64@GOTPCREL(%rip), %rax
.LBB6_106:                              # %next.672
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    cmpq	$3, %rbp
    ja	.LBB6_24
# %bb.107:                              # %next.672
    leaq	.LJTI6_0(%rip), %rax
    movslq	(%rax,%rbp,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB6_108:                              # %bb.byte
    movq	native_data_width8@GOTPCREL(%rip), %rax
    jmp	.LBB6_111
.LBB6_109:                              # %bb.half
    movq	native_data_width16@GOTPCREL(%rip), %rax
    jmp	.LBB6_111
.LBB6_110:                              # %bb.signed
    movq	native_data_signed32@GOTPCREL(%rip), %rax
.LBB6_111:                              # %bb.emit
    movq	%rax, 8(%rsp)                   # 8-byte Spill
.LBB6_112:                              # %bb.emit
    movq	native_data_address_temp@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r14)
    movq	%r15, %r12
    andq	$8, %r12
    jne	.LBB6_114
# %bb.113:                              # %bb.emit
    movq	native_data_page_load@GOTPCREL(%rip), %rsi
    jmp	.LBB6_115
.LBB6_114:
    movq	native_data_page_store@GOTPCREL(%rip), %rsi
.LBB6_115:                              # %bb.emit
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    cmpb	$118, 7(%rsp)                   # 1-byte Folded Reload
    jne	.LBB6_118
# %bb.116:                              # %bb.emit
    testq	%r12, %r12
    jne	.LBB6_118
# %bb.117:                              # %next.717
    movl	$2, %ecx
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %rsi
    movq	%r13, %rdx
    callq	asmx_arm_vector_low@PLT
    jmp	.LBB6_90
.LBB6_118:                              # %bb.join
    testb	$8, %r15b
    je	.LBB6_91
    jmp	.LBB6_92
.Lfunc_end6:
    .size	asmx_arm_page_pair, .Lfunc_end6-asmx_arm_page_pair
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_112-.LJTI6_0
    .long	.LBB6_108-.LJTI6_0
    .long	.LBB6_109-.LJTI6_0
    .long	.LBB6_110-.LJTI6_0
                                        # -- End function
    .text
    .globl	asmx_lower_arm_address          # -- Begin function asmx_lower_arm_address
    .type	asmx_lower_arm_address,@function
asmx_lower_arm_address:                 # @asmx_lower_arm_address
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
    movq	%r8, %r14
    movq	%rcx, %r13
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, (%rsp)                    # 8-byte Spill
    leaq	256(%rsi), %r12
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	asmx_arm_page_begin@PLT
    testq	%rax, %rax
    je	.LBB7_4
# %bb.1:                                # %next.764
    movq	%rax, %rbp
    movzbl	40(%rbx), %ecx
    movq	%r14, %rdi
    movq	%rax, %rsi
    movq	%r12, %rdx
    callq	asmx_remember_address@PLT
    testq	%rax, %rax
    je	.LBB7_20
# %bb.2:                                # %next.777
    movq	native_data_page_kill@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
.LBB7_3:                                # %common.ret
    movl	$1, %eax
    jmp	.LBB7_21
.LBB7_4:                                # %bb.maybe_low
    cmpq	$0, 64(%r14)
    je	.LBB7_13
# %bb.5:                                # %next.792
    movq	%r13, %rax
    orq	$2, %rax
    cmpq	$11, %rax
    jne	.LBB7_14
# %bb.6:                                # %next.801
    xorl	%eax, %eax
    cmpq	$11, %r13
    sete	%al
    movq	24(%r15,%rax,8), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB7_20
# %bb.7:                                # %next.814
    movq	%rax, %rbp
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	asmx_address_register@PLT
    testq	%rax, %rax
    je	.LBB7_20
# %bb.8:                                # %next.821
    movq	%rax, %r12
    movq	(%rax), %rax
    movq	16(%rax), %rcx
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	32(%rax), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	8(%r15), %rdi
    xorl	%esi, %esi
    cmpb	$119, (%rdi)
    setne	%sil
    addq	$119, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB7_11
# %bb.9:                                # %next.844
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	asmx_address_register@PLT
    testq	%rax, %rax
    je	.LBB7_11
# %bb.10:                               # %next.844
    cmpq	%r12, %rax
    jne	.LBB7_20
.LBB7_11:                               # %bb.apply
    movq	8(%rsp), %rax                   # 8-byte Reload
    movb	%al, 40(%rbx)
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    movq	16(%rsp), %r9                   # 8-byte Reload
    callq	asmx_arm_page_pair@PLT
    testq	%rax, %rax
    je	.LBB7_20
# %bb.12:                               # %next.877
    movq	%r12, %rdi
    callq	asmx_discard_address@PLT
    jmp	.LBB7_3
.LBB7_14:                               # %bb.ordinary_alu
    cmpq	$4, %r13
    jb	.LBB7_20
# %bb.15:                               # %next.884
    movq	(%r15), %r12
    movq	native_data_page_safe@GOTPCREL(%rip), %r13
    .p2align	4
.LBB7_16:                               # %next.891
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB7_18
# %bb.17:                               # %bb.look_alu
                                        #   in Loop: Header=BB7_16 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	.LBB7_16
    jmp	.LBB7_20
.LBB7_18:                               # %bb.checked_alu
    movq	8(%r15), %rdi
    xorl	%esi, %esi
    cmpb	$119, (%rdi)
    setne	%sil
    addq	$119, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB7_20
# %bb.19:                               # %next.917
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	asmx_address_register@PLT
    testq	%rax, %rax
    je	.LBB7_13
.LBB7_20:                               # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB7_21
.LBB7_13:
    xorl	%eax, %eax
.LBB7_21:                               # %common.ret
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
.Lfunc_end7:
    .size	asmx_lower_arm_address, .Lfunc_end7-asmx_lower_arm_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_text                # -- Begin function native_data_text
    .type	native_data_text,@function
native_data_text:                       # @native_data_text
# %bb.0:                                # %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rcx
    retq
.Lfunc_end8:
    .size	native_data_text, .Lfunc_end8-native_data_text
                                        # -- End function
    .globl	native_external_data            # -- Begin function native_external_data
    .type	native_external_data,@function
native_external_data:                   # @native_external_data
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
    movq	%rdx, %rbx
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    leaq	56(%rdi), %r13
    movq	(%rsi), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    leaq	104(%rsi), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    addq	$120, %rsi
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    xorl	%ebp, %ebp
    movq	$-1, %r15
    jmp	.LBB9_1
    .p2align	4
.LBB9_7:                                # %next.980
                                        #   in Loop: Header=BB9_1 Depth=1
    orq	%r14, %rbp
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB9_8
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r13), %r13
    testq	%r13, %r13
    je	.LBB9_2
# %bb.3:                                # %next.952
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	8(%r13), %r12
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_get_native_signature@PLT
    testq	%rax, %rax
    jne	.LBB9_8
# %bb.4:                                # %next.961
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	16(%r13), %r14
    xorl	%esi, %esi
    testq	%r14, %r14
    sete	%sil
    orl	$-2, %esi
    movq	%r12, %rdi
    movl	$1, %edx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    callq	asmx_reference_function@PLT
    testl	%eax, %eax
    je	.LBB9_8
# %bb.5:                                # %next.980
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	native_thread_external@GOTPCREL(%rip), %rsi
    testq	%r14, %r14
    jne	.LBB9_7
# %bb.6:                                # %next.980
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	native_section_external@GOTPCREL(%rip), %rsi
    jmp	.LBB9_7
.LBB9_2:
    movq	%rbp, %r15
.LBB9_8:                                # %common.ret
    movq	%r15, %rax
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
.Lfunc_end9:
    .size	native_external_data, .Lfunc_end9-native_external_data
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function native_data_blob
.LCPI10_0:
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
.LCPI10_1:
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
.LCPI10_2:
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
.LCPI10_3:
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
.LCPI10_4:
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
.LCPI10_5:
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
    .text
    .globl	native_data_blob
    .type	native_data_blob,@function
native_data_blob:                       # @native_data_blob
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
    movq	%r8, %rbx
    movq	%rcx, %rax
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	%rdi, %r14
    movq	16(%rdx), %rcx
    movq	40(%rdx), %r12
    testb	$1, %cl
    jne	.LBB10_1
# %bb.2:                                # %entry
    movq	native_section_const@GOTPCREL(%rip), %rsi
    jmp	.LBB10_3
.LBB10_1:
    movq	native_section_global@GOTPCREL(%rip), %rsi
.LBB10_3:                               # %entry
    leaq	8192(%rbx), %r8
    movq	%r12, %xmm2
    movq	%rsi, %xmm0
    testl	$1024, %ecx                     # imm = 0x400
    jne	.LBB10_4
# %bb.5:                                # %entry
    movq	native_section_public@GOTPCREL(%rip), %rcx
    jmp	.LBB10_6
.LBB10_4:
    movq	native_thread_local@GOTPCREL(%rip), %rcx
.LBB10_6:                               # %entry
    movq	8(%rdx), %rdi
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	32(%rdx), %rbp
    movq	64(%rdx), %r13
    movd	%eax, %xmm1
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
    movapd	.LCPI10_0(%rip), %xmm7          # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm1            # xmm1 = xmm1[0],xmm6[0],xmm1[1],xmm6[1]
    movdqa	%xmm2, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm2, %xmm4               # xmm4 = xmm2[0,1,0,1]
    movdqa	%xmm4, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    movdqa	%xmm2, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm4, %xmm6
    psrlq	$32, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    andpd	%xmm7, %xmm6
    andpd	%xmm7, %xmm5
    packuswb	%xmm6, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    movdqa	.LCPI10_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm3, %xmm6
    pandn	%xmm2, %xmm6
    por	%xmm5, %xmm6
    psrlq	$40, %xmm2
    psrlq	$48, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movdqa	.LCPI10_2(%rip), %xmm5          # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm6
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm2              # xmm2 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm2, %xmm2            # xmm2 = xmm2[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm2, %xmm2              # xmm2 = xmm2[0,1,0,2,4,5,6,7]
    pandn	%xmm2, %xmm5
    por	%xmm6, %xmm5
    movq	%r12, %rax
    shrq	$56, %rax
    movdqa	.LCPI10_3(%rip), %xmm2          # xmm2 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm5
    movd	%eax, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    punpcklqdq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0]
    movdqu	%xmm1, 8192(%rbx)
    pshufd	$68, %xmm0, %xmm4               # xmm4 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm5
    psrlq	$8, %xmm5
    movdqa	%xmm4, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm5, %xmm1                    # xmm1 = xmm5[0],xmm1[1]
    pandn	%xmm0, %xmm3
    psrlq	$24, %xmm0
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm1
    packuswb	%xmm4, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm3, %xmm1
    movq	%rsi, %rax
    shrq	$40, %rax
    movdqa	.LCPI10_4(%rip), %xmm0          # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%eax, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm0
    por	%xmm1, %xmm0
    movq	%rsi, %rax
    shrq	$48, %rax
    movdqa	.LCPI10_5(%rip), %xmm1          # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rsi
    pand	%xmm2, %xmm1
    movd	%esi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8208(%rbx)
    movq	native_section_header@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r8, %rdx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	fputs@PLT
    movl	$1, %r15d
    cmpl	$-1, %eax
    je	.LBB10_12
# %bb.7:                                # %next.1066
    cmpq	$8, 16(%rsp)                    # 8-byte Folded Reload
    jne	.LBB10_8
# %bb.9:                                # %bb.zero
    movq	native_section_zero@GOTPCREL(%rip), %rdi
    movq	%r14, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    jne	.LBB10_10
    jmp	.LBB10_12
.LBB10_8:                               # %next.1070
    addq	8(%rsp), %rbp                   # 8-byte Folded Reload
    movq	%r14, %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	asmx_emit_native_hex@PLT
    testq	%rax, %rax
    jne	.LBB10_12
.LBB10_10:                              # %bb.align
    cmpq	$1, %r13
    adcq	$0, %r13
    leaq	-1(%r13), %rax
    testq	%rax, %r13
    jne	.LBB10_12
# %bb.11:                               # %next.1102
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
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%rbx)
    movq	native_section_align@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	fputs@PLT
    xorl	%r15d, %r15d
    cmpl	$-1, %eax
    sete	%r15b
.LBB10_12:                              # %common.ret
    movq	%r15, %rax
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
.Lfunc_end10:
    .size	native_data_blob, .Lfunc_end10-native_data_blob
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_hex            # -- Begin function asmx_emit_native_hex
    .type	asmx_emit_native_hex,@function
asmx_emit_native_hex:                   # @asmx_emit_native_hex
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    testq	%rdx, %rdx
    je	.LBB11_1
# %bb.2:                                # %next.1128
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %r13
    movq	native_section_open@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	fputs@PLT
    movl	$1, %ecx
    cmpl	$-1, %eax
    je	.LBB11_10
# %bb.3:                                # %bb.byte.preheader
    xorl	%ebp, %ebp
    movq	native_section_hex@GOTPCREL(%rip), %r14
    movq	%r15, %rax
    .p2align	4
.LBB11_4:                               # %bb.byte
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r13,%rbp), %ecx
    movl	%ecx, %edx
    shrl	$4, %edx
    andl	$15, %ecx
    movzbl	(%rdx,%r14), %edx
    movzbl	(%rcx,%r14), %ecx
    movb	$92, (%rax)
    movb	%dl, 1(%rax)
    movb	%cl, 2(%rax)
    addq	$3, %rax
    incq	%rbp
    movq	%rax, %rcx
    subq	%r15, %rcx
    cmpq	$240, %rcx
    setb	%cl
    cmpq	%r12, %rbp
    setb	%dl
    testb	%dl, %cl
    jne	.LBB11_4
# %bb.5:                                # %bb.flush
                                        #   in Loop: Header=BB11_4 Depth=1
    movb	$0, (%rax)
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB11_6
# %bb.7:                                # %next.1184
                                        #   in Loop: Header=BB11_4 Depth=1
    movq	%r15, %rax
    cmpq	%r12, %rbp
    jb	.LBB11_4
# %bb.8:
    movq	native_section_close@GOTPCREL(%rip), %rdi
    jmp	.LBB11_9
.LBB11_1:
    movq	native_section_zero@GOTPCREL(%rip), %rdi
.LBB11_9:                               # %bb.finish
    movq	%rbx, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	.LBB11_10
.LBB11_6:
    movl	$1, %ecx
.LBB11_10:                              # %bb.done
    movq	%rcx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.Lfunc_end11:
    .size	asmx_emit_native_hex, .Lfunc_end11-asmx_emit_native_hex
                                        # -- End function
    .globl	native_data_symbol              # -- Begin function native_data_symbol
    .type	native_data_symbol,@function
native_data_symbol:                     # @native_data_symbol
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
    movq	%r9, 24(%rsp)                   # 8-byte Spill
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %r15
    movq	%rdi, %rbx
    movq	96(%rsp), %rax
    movzbl	8240(%rax), %ebp
    movzbl	8241(%rax), %r14d
    xorl	%r12d, %r12d
    movl	$4, %edx
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB12_15
# %bb.1:                                # %next.1219
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	asmx_elf_string@PLT
    movl	$1, %r12d
    testq	%rax, %rax
    je	.LBB12_15
# %bb.2:                                # %next.1228
    movq	%rax, %r13
    testb	%bpl, %bpl
    je	.LBB12_3
# %bb.4:                                # %bb.elf64
    movzbl	4(%rbx), %r15d
    movzbl	5(%rbx), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    movl	$8, %esi
    movl	$8, %edx
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
    movl	$16, %esi
    movl	$8, %edx
    jmp	.LBB12_5
.LBB12_3:                               # %next.1230
    movzbl	12(%rbx), %r15d
    movzbl	13(%rbx), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    movl	$4, %esi
    movl	$4, %edx
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
    movl	$8, %esi
    movl	$4, %edx
.LBB12_5:                               # %bb.metadata
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rsi
    movzbl	%r15b, %eax
    movl	%eax, %ebx
    shrl	$4, %ebx
    andq	$15, %rax
    sete	%dl
    cmpq	$6, %rax
    sete	%cl
    orb	%dl, %cl
    cmpb	$36, (%r13)
    jne	.LBB12_9
# %bb.6:                                # %bb.metadata
    testq	%rbx, %rbx
    jne	.LBB12_9
# %bb.7:                                # %bb.metadata
    testb	%cl, %cl
    je	.LBB12_9
# %bb.8:
    xorl	%r12d, %r12d
.LBB12_15:                              # %common.ret
    movq	%r12, %rax
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
.LBB12_16:                              # %common.ret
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
.LBB12_9:                               # %next.1291
    .cfi_def_cfa_offset 96
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	16(%rdx), %r14
    xorl	%edx, %edx
    cmpl	$2, %eax
    setb	%dl
    testl	$1024, %r14d                    # imm = 0x400
    movzbl	%cl, %eax
    cmovnel	%eax, %edx
    cmpb	$47, %r15b
    ja	.LBB12_15
# %bb.10:                               # %next.1291
    testb	%dl, %dl
    je	.LBB12_15
# %bb.11:                               # %next.1313
    movzbl	15(%rsp), %r15d                 # 1-byte Folded Reload
    testb	$1, %r15b
    jne	.LBB12_15
# %bb.12:                               # %next.1324
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	40(%rax), %rax
    subq	%rbp, %rax
    setb	%cl
    cmpq	%rax, %rsi
    seta	%al
    orb	%cl, %al
    jne	.LBB12_15
# %bb.13:                               # %next.1339
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	native_section_reserved@GOTPCREL(%rip), %rsi
    movl	$10, %edx
    movq	%r13, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB12_15
# %bb.14:                               # %next.1348
    xorl	%esi, %esi
    testl	$1024, %r14d                    # imm = 0x400
    sete	%sil
    movq	24(%rsp), %rax                  # 8-byte Reload
    leaq	104(%rax), %rcx
    leaq	120(%rax), %r8
    orl	$-2, %esi
    movq	%r13, %rdi
    movl	$1, %edx
    callq	asmx_reference_function@PLT
    testl	%eax, %eax
    je	.LBB12_15
# %bb.17:                               # %next.1366
    andb	$3, %r15b
    movq	native_section_public@GOTPCREL(%rip), %r10
    movq	%r10, %rax
    cmpq	$2, %rbx
    jne	.LBB12_19
# %bb.18:                               # %next.1366
    movq	native_section_weak@GOTPCREL(%rip), %rax
.LBB12_19:                              # %next.1366
    testq	%rbx, %rbx
    cmoveq	native_section_local@GOTPCREL(%rip), %rax
    movq	native_section_hidden@GOTPCREL(%rip), %r11
    cmoveq	%r10, %r11
    cmpb	$2, %r15b
    cmovneq	%r10, %r11
    testl	$1024, %r14d                    # imm = 0x400
    je	.LBB12_21
# %bb.20:                               # %next.1366
    movq	native_thread_alias@GOTPCREL(%rip), %r10
.LBB12_21:                              # %next.1366
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	104(%rsp), %rsi
    movq	%r13, %rdx
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%rbp, %r9
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%r11
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    callq	native_data_alias@PLT
    addq	$72, %rsp
    .cfi_adjust_cfa_offset -72
    jmp	.LBB12_16
.Lfunc_end12:
    .size	native_data_symbol, .Lfunc_end12-native_data_symbol
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function native_data_alias
.LCPI13_0:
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
    .globl	native_data_alias
    .type	native_data_alias,@function
native_data_alias:                      # @native_data_alias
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
    movq	%r9, %r12
    movq	%r8, %r13
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	8192(%rsi), %r15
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
    movapd	.LCPI13_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	48(%rsp), %xmm1                 # xmm1 = mem[0],zero,zero,zero
    movq	48(%rsp), %xmm2                 # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 8192(%rsi)
    movd	56(%rsp), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movq	56(%rsp), %xmm1                 # xmm1 = mem[0],zero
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
    movd	64(%rsp), %xmm1                 # xmm1 = mem[0],zero,zero,zero
    movq	64(%rsp), %xmm2                 # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 8208(%rsi)
    movq	native_alias_head@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rdx
    callq	asmx_render@PLT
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
    movapd	.LCPI13_0(%rip), %xmm5          # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8200(%rbx)
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%rbx)
    movq	native_alias_tail@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	(%r14), %rsi
    movq	%rbx, %rdi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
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
.Lfunc_end13:
    .size	native_data_alias, .Lfunc_end13-native_data_alias
    .cfi_endproc
                                        # -- End function
    .globl	native_data_symbols             # -- Begin function native_data_symbols
    .type	native_data_symbols,@function
native_data_symbols:                    # @native_data_symbols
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r15
    movq	152(%rsp), %rcx
    movzbl	8240(%rcx), %r12d
    xorl	%eax, %eax
    testb	%r12b, %r12b
    setne	%al
    leaq	16(,%rax,8), %rbx
    movl	$1, %eax
    cmpq	%rbx, 72(%r8)
    jne	.LBB14_21
# %bb.1:                                # %next.1495
    movq	%rdi, %rbp
    movq	%r9, 72(%rsp)                   # 8-byte Spill
    movzbl	8241(%rcx), %eax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	40(%r8), %r14
    movq	48(%r8), %rcx
    movq	32(%r8), %r13
    addq	%rdi, %r13
    movq	%rsi, 56(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%r15, %r8
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB14_20
# %bb.2:                                # %next.1520
    cmpq	$3, 8(%r15)
    jne	.LBB14_20
# %bb.3:                                # %next.1526
    xorl	%eax, %eax
    testb	%r12b, %r12b
    sete	%cl
    testq	%r14, %r14
    je	.LBB14_19
# %bb.4:                                # %next.1542.lr.ph
    movq	40(%r15), %rdx
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movq	32(%r15), %rdx
    addq	%rbp, %rdx
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rdx), %rdx
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movb	%cl, %al
    leaq	6(,%rax,8), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    xorl	%eax, %eax
    testb	%r12b, %r12b
    sete	%al
    leaq	4(,%rax,8), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    jmp	.LBB14_6
    .p2align	4
.LBB14_5:                               # %bb.advance
                                        #   in Loop: Header=BB14_6 Depth=1
    addq	%rbx, %r13
    testq	%r14, %r14
    je	.LBB14_19
.LBB14_6:                               # %next.1542
                                        # =>This Inner Loop Header: Depth=1
    subq	%rbx, %r14
    jb	.LBB14_20
# %bb.7:                                # %next.1550
                                        #   in Loop: Header=BB14_6 Depth=1
    movl	$2, %edx
    movq	%r13, %rdi
    movq	80(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB14_12
# %bb.8:                                # %next.1560
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	%rax, %r12
    cmpq	64(%rsp), %rax                  # 8-byte Folded Reload
    jae	.LBB14_5
# %bb.9:                                # %next.1565
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	72(%rsp), %rax                  # 8-byte Reload
    cmpb	$0, (%r12,%rax)
    je	.LBB14_5
# %bb.10:                               # %next.1570
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	%rbp, %rdi
    movq	56(%rsp), %rsi                  # 8-byte Reload
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %rcx
    movq	%r15, %r8
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB14_20
# %bb.11:                               # %next.1583
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	152(%rsp), %rax
    movq	%rax, (%rsp)
    movq	%r13, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	144(%rsp), %r9
    callq	native_data_symbol@PLT
    testq	%rax, %rax
    je	.LBB14_5
    jmp	.LBB14_20
    .p2align	4
.LBB14_12:                              # %bb.undefined
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	48(%rsp), %rax                  # 8-byte Reload
    movzbl	(%rax,%r13), %eax
    andb	$15, %al
    cmpb	$6, %al
    jne	.LBB14_5
# %bb.13:                               # %next.1611
                                        #   in Loop: Header=BB14_6 Depth=1
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB14_20
# %bb.14:                               # %next.1620
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%rax, %rdx
    callq	asmx_elf_string@PLT
    testq	%rax, %rax
    je	.LBB14_20
# %bb.15:                               # %next.1629
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	144(%rsp), %rcx
    movq	144(%rcx), %rsi
    movq	%rax, %rdi
    callq	asmx_find_native_external_data@PLT
    testq	%rax, %rax
    je	.LBB14_5
# %bb.16:                               # %next.1638
                                        #   in Loop: Header=BB14_6 Depth=1
    movq	$1, 16(%rax)
    jmp	.LBB14_5
.LBB14_20:
    movl	$1, %eax
.LBB14_21:                              # %common.ret
    addq	$88, %rsp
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
.LBB14_19:
    .cfi_def_cfa_offset 144
    xorl	%eax, %eax
    jmp	.LBB14_21
.Lfunc_end14:
    .size	native_data_symbols, .Lfunc_end14-native_data_symbols
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_native_elf_data
.LCPI15_0:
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
.LCPI15_1:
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
.LCPI15_2:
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
.LCPI15_3:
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
    .globl	asmx_emit_native_elf_data
    .type	asmx_emit_native_elf_data,@function
asmx_emit_native_elf_data:              # @asmx_emit_native_elf_data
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
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbp
    cmpq	$2, (%rdx)
    movq	%r8, %r13
    sete	8240(%r8)
    movq	%rcx, %r12
    cmpq	$2, 8(%rdx)
    sete	8241(%r8)
    movq	%rdi, %rbx
    addq	$8248, %r8                      # imm = 0x2038
    movq	56(%rdx), %r14
    movq	64(%rdx), %rcx
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB15_19
# %bb.1:                                # %next.1685
    movq	8288(%r13), %rax
    movq	%rax, (%rsp)                    # 8-byte Spill
    movq	8280(%r13), %rax
    addq	%rbx, %rax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movl	$1, %r15d
    movl	$1, %esi
    movq	%r14, %rdi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB15_62
# %bb.2:                                # %bb.sections.preheader
    movq	%r14, %rcx
    movq	%rax, %r14
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    cmpq	$2, %rcx
    jb	.LBB15_20
# %bb.3:                                # %next.1703.lr.ph
    movq	%r14, 8(%rsp)                   # 8-byte Spill
    leaq	8328(%r13), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movl	$1, %r15d
    movq	native_data_sections@GOTPCREL(%rip), %rax
    addq	$9, %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movl	$1, %r14d
    movq	$0, 72(%rsp)                    # 8-byte Folded Spill
    movq	$0, 64(%rsp)                    # 8-byte Folded Spill
    movq	%r12, 48(%rsp)                  # 8-byte Spill
    movq	%r13, 16(%rsp)                  # 8-byte Spill
    movq	%rbp, 56(%rsp)                  # 8-byte Spill
    jmp	.LBB15_7
.LBB15_4:                               #   in Loop: Header=BB15_7 Depth=1
    movl	$1, %r15d
    movq	48(%rsp), %r12                  # 8-byte Reload
    movq	16(%rsp), %r13                  # 8-byte Reload
.LBB15_5:                               # %bb.next_section
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	%rbp, %rbx
    movq	56(%rsp), %rbp                  # 8-byte Reload
.LBB15_6:                               # %bb.next_section
                                        #   in Loop: Header=BB15_7 Depth=1
    incq	%r14
    cmpq	24(%rsp), %r14                  # 8-byte Folded Reload
    je	.LBB15_27
.LBB15_7:                               # %next.1703
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_14 Depth 2
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%r14, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB15_26
# %bb.8:                                # %next.1716
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	8256(%r13), %rax
    cmpq	$8, %rax
    je	.LBB15_10
# %bb.9:                                # %next.1716
                                        #   in Loop: Header=BB15_7 Depth=1
    cmpq	$1, %rax
    jne	.LBB15_6
.LBB15_10:                              # %next.1727
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	%rbx, %rbp
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	(%rax), %rdx
    movq	96(%rsp), %rdi                  # 8-byte Reload
    movq	(%rsp), %rsi                    # 8-byte Reload
    callq	asmx_elf_string@PLT
    testq	%rax, %rax
    je	.LBB15_26
# %bb.11:                               # %next.1738
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	%rax, %rbx
    cmpb	$46, (%rax)
    jne	.LBB15_5
# %bb.12:                               # %next.11.i.preheader
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	88(%rsp), %r13                  # 8-byte Reload
    movq	native_data_sections@GOTPCREL(%rip), %r12
    jmp	.LBB15_14
    .p2align	4
.LBB15_13:                              # %bb.advance.i
                                        #   in Loop: Header=BB15_14 Depth=2
    movq	%r13, %r12
    cmpb	$0, (%r13)
    leaq	9(%r13), %r13
    je	.LBB15_4
.LBB15_14:                              # %next.11.i
                                        #   Parent Loop BB15_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %r15
    movq	%rbx, %rdi
    movq	%r12, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB15_13
# %bb.15:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    movzbl	(%rbx,%r15), %eax
    testl	%eax, %eax
    je	.LBB15_17
# %bb.16:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    cmpl	$46, %eax
    jne	.LBB15_13
.LBB15_17:                              # %next.1743
                                        #   in Loop: Header=BB15_7 Depth=1
    movq	16(%rsp), %r13                  # 8-byte Reload
    movq	8264(%r13), %r15
    movl	%r15d, %eax
    andl	$6, %eax
    cmpl	$2, %eax
    movq	48(%rsp), %r12                  # 8-byte Reload
    jne	.LBB15_50
# %bb.18:                               # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    movl	$12, %edx
    movq	%rbx, %rdi
    movq	native_section_relro@GOTPCREL(%rip), %rsi
    callq	strncmp@PLT
    andl	$1024, %r15d                    # imm = 0x400
    orq	%r15, 64(%rsp)                  # 8-byte Folded Spill
    cmpl	$1, %eax
    movl	$0, %eax
    adcb	$1, %al
    testq	%r15, %r15
    movzbl	%al, %eax
    movl	$3, %ecx
    cmovnel	%ecx, %eax
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movb	%al, (%r14,%rcx)
    incq	72(%rsp)                        # 8-byte Folded Spill
    movl	$1, %r15d
    jmp	.LBB15_5
.LBB15_19:
    movl	$1, %r15d
    jmp	.LBB15_62
.LBB15_20:
    xorl	%ebx, %ebx
    xorl	%ebp, %ebp
.LBB15_21:                              # %bb.externals
    movq	144(%r12), %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    callq	native_external_data@PLT
    movl	$1, %r15d
    testq	%rax, %rax
    js	.LBB15_61
# %bb.22:                               # %next.1984
    orq	%rbp, %rax
    je	.LBB15_40
# %bb.23:                               # %next.1989
    movq	136(%r12), %rax
    movq	8(%rax), %rdi
    testq	%rdi, %rdi
    je	.LBB15_25
# %bb.24:                               # %next.1995
    movq	native_thread_target@GOTPCREL(%rip), %rsi
    callq	strstr@PLT
    testq	%rax, %rax
    je	.LBB15_61
.LBB15_25:                              # %bb.tls_declaration
    movq	(%r12), %rsi
    movq	native_thread_intrinsic@GOTPCREL(%rip), %rdi
    callq	fputs@PLT
    xorl	%r15d, %r15d
    cmpl	$-1, %eax
    sete	%r15b
    jmp	.LBB15_61
.LBB15_26:
    movq	8(%rsp), %r14                   # 8-byte Reload
    xorl	%ebx, %ebx
    jmp	.LBB15_61
.LBB15_27:                              # %bb.relocation_check
    cmpq	$0, 72(%rsp)                    # 8-byte Folded Reload
    je	.LBB15_41
# %bb.28:                               # %next.1780
    movl	$8, %esi
    movq	24(%rsp), %rdi                  # 8-byte Reload
    callq	calloc@PLT
    movq	%rax, (%rsp)                    # 8-byte Spill
    testq	%rax, %rax
    movq	8(%rsp), %r14                   # 8-byte Reload
    je	.LBB15_48
# %bb.29:                               # %next.1791.lr.ph
    movq	%rbx, %r13
    movl	$1, %r15d
    movl	$1, %ebx
    jmp	.LBB15_32
.LBB15_30:                              # %next.1838
                                        #   in Loop: Header=BB15_32 Depth=1
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rcx,%rax,8)
.LBB15_31:                              # %bb.next_relocation
                                        #   in Loop: Header=BB15_32 Depth=1
    incq	%rbx
    cmpq	%rbx, 24(%rsp)                  # 8-byte Folded Reload
    je	.LBB15_51
.LBB15_32:                              # %next.1791
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB15_47
# %bb.33:                               # %next.1804
                                        #   in Loop: Header=BB15_32 Depth=1
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	8256(%rax), %rax
    cmpq	$9, %rax
    je	.LBB15_35
# %bb.34:                               # %next.1804
                                        #   in Loop: Header=BB15_32 Depth=1
    cmpq	$4, %rax
    jne	.LBB15_31
.LBB15_35:                              # %next.1815
                                        #   in Loop: Header=BB15_32 Depth=1
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	8304(%rax), %rax
    cmpq	24(%rsp), %rax                  # 8-byte Folded Reload
    jae	.LBB15_47
# %bb.36:                               # %next.1822
                                        #   in Loop: Header=BB15_32 Depth=1
    movzbl	(%rax,%r14), %ecx
    testl	%ecx, %ecx
    je	.LBB15_31
# %bb.37:                               # %next.1822
                                        #   in Loop: Header=BB15_32 Depth=1
    cmpl	$3, %ecx
    je	.LBB15_47
# %bb.38:                               # %next.1831
                                        #   in Loop: Header=BB15_32 Depth=1
    movq	(%rsp), %rcx                    # 8-byte Reload
    cmpq	$0, (%rcx,%rax,8)
    je	.LBB15_30
# %bb.39:
    movq	%rcx, %rbx
    jmp	.LBB15_61
.LBB15_40:
    xorl	%r15d, %r15d
    jmp	.LBB15_61
.LBB15_41:
    movq	%rbx, %r13
    movq	$0, (%rsp)                      # 8-byte Folded Spill
    movq	8(%rsp), %r14                   # 8-byte Reload
.LBB15_42:                              # %next.1931.lr.ph
    movl	$1, %r15d
    movl	$1, %ebx
    jmp	.LBB15_44
    .p2align	4
.LBB15_43:                              # %bb.next_table
                                        #   in Loop: Header=BB15_44 Depth=1
    incq	%rbx
    cmpq	%rbx, 24(%rsp)                  # 8-byte Folded Reload
    je	.LBB15_49
.LBB15_44:                              # %next.1931
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	80(%rsp), %r8                   # 8-byte Reload
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB15_47
# %bb.45:                               # %next.1944
                                        #   in Loop: Header=BB15_44 Depth=1
    movq	16(%rsp), %rax                  # 8-byte Reload
    cmpq	$2, 8336(%rax)
    jne	.LBB15_43
# %bb.46:                               # %next.1950
                                        #   in Loop: Header=BB15_44 Depth=1
    movq	%r13, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	80(%rsp), %r8                   # 8-byte Reload
    movq	%r14, %r9
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r12
    .cfi_adjust_cfa_offset 8
    callq	native_data_symbols@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testq	%rax, %rax
    je	.LBB15_43
.LBB15_47:
    movq	(%rsp), %rbx                    # 8-byte Reload
    jmp	.LBB15_61
.LBB15_48:
    xorl	%ebx, %ebx
    jmp	.LBB15_61
.LBB15_49:
    movq	(%rsp), %rbx                    # 8-byte Reload
    movq	16(%rsp), %r13                  # 8-byte Reload
    movq	64(%rsp), %rbp                  # 8-byte Reload
    jmp	.LBB15_21
.LBB15_50:
    movq	8(%rsp), %r14                   # 8-byte Reload
    xorl	%ebx, %ebx
    jmp	.LBB15_60
.LBB15_51:                              # %bb.emit
    movq	(%r12), %rbx
    movq	(%rsp), %rax                    # 8-byte Reload
    leaq	8(%rax), %r14
    movl	$1, %r15d
    jmp	.LBB15_52
.LBB15_58:                              # %next.1888
                                        #   in Loop: Header=BB15_52 Depth=1
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    movq	%r10, %r8
    callq	native_data_blob@PLT
    testq	%rax, %rax
    jne	.LBB15_59
.LBB15_56:                              # %bb.next_blob
                                        #   in Loop: Header=BB15_52 Depth=1
    incq	%r15
    addq	$8, %r14
    cmpq	%r15, 24(%rsp)                  # 8-byte Folded Reload
    je	.LBB15_57
.LBB15_52:                              # %next.1851
                                        # =>This Inner Loop Header: Depth=1
    movq	8(%rsp), %rax                   # 8-byte Reload
    movzbl	(%rax,%r15), %r12d
    testb	%r12b, %r12b
    je	.LBB15_56
# %bb.53:                               # %next.1856
                                        #   in Loop: Header=BB15_52 Depth=1
    movq	%r13, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%r15, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB15_59
# %bb.54:                               # %next.1869
                                        #   in Loop: Header=BB15_52 Depth=1
    movq	16(%rsp), %r10                  # 8-byte Reload
    movq	8264(%r10), %rcx
    xorl	%eax, %eax
    cmpb	$2, %r12b
    sete	%al
    notq	%rax
    andq	%rcx, %rax
    movq	%rax, %xmm0
    movdqa	.LCPI15_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm3
    movq	%rcx, %xmm2
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm4, %xmm0                    # xmm0 = xmm4[0],xmm0[1]
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movapd	.LCPI15_0(%rip), %xmm4          # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm5
    andpd	%xmm4, %xmm0
    packuswb	%xmm5, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI15_2(%rip), %xmm2          # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    pand	.LCPI15_3(%rip), %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 8264(%r10)
    movq	(%r14), %r9
    testq	%r9, %r9
    je	.LBB15_58
# %bb.55:                               # %bb.emit_relocated
                                        #   in Loop: Header=BB15_52 Depth=1
    andl	$1, %eax
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	%r13, %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	%r15, %r8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	72(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_native_relocated@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    testq	%rax, %rax
    je	.LBB15_56
.LBB15_59:
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	(%rsp), %rbx                    # 8-byte Reload
.LBB15_60:                              # %common.ret.sink.split
    movl	$1, %r15d
.LBB15_61:                              # %common.ret.sink.split
    movq	%rbx, %rdi
    callq	free@PLT
    movq	%r14, %rdi
    callq	free@PLT
.LBB15_62:                              # %common.ret
    movq	%r15, %rax
    addq	$104, %rsp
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
.LBB15_57:
    .cfi_def_cfa_offset 160
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	48(%rsp), %r12                  # 8-byte Reload
    jmp	.LBB15_42
.Lfunc_end15:
    .size	asmx_emit_native_elf_data, .Lfunc_end15-asmx_emit_native_elf_data
    .cfi_endproc
                                        # -- End function
    .type	native_data_sections,@object    # @native_data_sections
    .section	.rodata,"a",@progbits
    .globl	native_data_sections
native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"
    .size	native_data_sections, 73

    .type	native_section_header,@object   # @native_section_header
    .globl	native_section_header
native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "
    .size	native_section_header, 40

    .type	native_section_global,@object   # @native_section_global
    .globl	native_section_global
native_section_global:
    .asciz	"global"
    .size	native_section_global, 7

    .type	native_section_const,@object    # @native_section_const
    .globl	native_section_const
native_section_const:
    .asciz	"constant"
    .size	native_section_const, 9

    .type	native_section_open,@object     # @native_section_open
    .globl	native_section_open
native_section_open:
    .asciz	"c\""
    .size	native_section_open, 3

    .type	native_section_close,@object    # @native_section_close
    .globl	native_section_close
native_section_close:
    .asciz	"\""
    .size	native_section_close, 2

    .type	native_section_zero,@object     # @native_section_zero
    .globl	native_section_zero
native_section_zero:
    .asciz	"zeroinitializer"
    .size	native_section_zero, 16

    .type	native_section_align,@object    # @native_section_align
    .globl	native_section_align
native_section_align:
    .asciz	", align #0\n"
    .size	native_section_align, 12

    .type	native_section_hex,@object      # @native_section_hex
    .globl	native_section_hex
native_section_hex:
    .ascii	"0123456789ABCDEF"
    .size	native_section_hex, 16

    .type	native_section_public,@object   # @native_section_public
    .globl	native_section_public
native_section_public:
    .zero	1
    .size	native_section_public, 1

    .type	native_section_local,@object    # @native_section_local
    .globl	native_section_local
native_section_local:
    .asciz	"private"
    .size	native_section_local, 8

    .type	native_section_weak,@object     # @native_section_weak
    .globl	native_section_weak
native_section_weak:
    .asciz	"weak"
    .size	native_section_weak, 5

    .type	native_section_hidden,@object   # @native_section_hidden
    .globl	native_section_hidden
native_section_hidden:
    .asciz	" hidden"
    .size	native_section_hidden, 8

    .type	native_section_reserved,@object # @native_section_reserved
    .globl	native_section_reserved
native_section_reserved:
    .asciz	"asmx.data."
    .size	native_section_reserved, 11

    .type	native_section_relro,@object    # @native_section_relro
    .globl	native_section_relro
native_section_relro:
    .asciz	".data.rel.ro"
    .size	native_section_relro, 13

    .type	native_thread_local,@object     # @native_thread_local
    .globl	native_thread_local
native_thread_local:
    .asciz	"thread_local "
    .size	native_thread_local, 14

    .type	native_thread_alias,@object     # @native_thread_alias
    .globl	native_thread_alias
native_thread_alias:
    .asciz	" thread_local"
    .size	native_thread_alias, 14

    .type	native_thread_intrinsic,@object # @native_thread_intrinsic
    .globl	native_thread_intrinsic
native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"
    .size	native_thread_intrinsic, 47

    .type	native_thread_target,@object    # @native_thread_target
    .globl	native_thread_target
native_thread_target:
    .asciz	"-linux-"
    .size	native_thread_target, 8

    .type	native_alias_head,@object       # @native_alias_head
    .globl	native_alias_head
native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."
    .size	native_alias_head, 69

    .type	native_alias_tail,@object       # @native_alias_tail
    .globl	native_alias_tail
native_alias_tail:
    .asciz	"#1, i64 #3)\n"
    .size	native_alias_tail, 13

    .type	native_section_external,@object # @native_section_external
    .globl	native_section_external
native_section_external:
    .asciz	"@#s = external global i8\n"
    .size	native_section_external, 26

    .type	native_thread_external,@object  # @native_thread_external
    .globl	native_thread_external
native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"
    .size	native_thread_external, 39

    .type	native_data_text_section,@object # @native_data_text_section
    .globl	native_data_text_section
native_data_text_section:
    .asciz	".text"
    .size	native_data_text_section, 6

    .type	native_data_section_directive,@object # @native_data_section_directive
    .globl	native_data_section_directive
native_data_section_directive:
    .asciz	".section"
    .size	native_data_section_directive, 9

    .type	native_data_stack,@object       # @native_data_stack
    .globl	native_data_stack
native_data_stack:
    .asciz	".note.GNU-stack"
    .size	native_data_stack, 16

    .type	native_data_stack_quoted,@object # @native_data_stack_quoted
    .globl	native_data_stack_quoted
native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""
    .size	native_data_stack_quoted, 18

    .type	native_data_a64_adr,@object     # @native_data_a64_adr
    .globl	native_data_a64_adr
native_data_a64_adr:
    .asciz	"adr"
    .size	native_data_a64_adr, 4

    .type	native_data_rv_adr,@object      # @native_data_rv_adr
    .globl	native_data_rv_adr
native_data_rv_adr:
    .asciz	"lla"
    .size	native_data_rv_adr, 4

    .type	native_data_address,@object     # @native_data_address
    .globl	native_data_address
native_data_address:
    .asciz	"    addr #b, #s\n"
    .size	native_data_address, 17

    .type	native_data_adrp,@object        # @native_data_adrp
    .globl	native_data_adrp
native_data_adrp:
    .asciz	"adrp"
    .size	native_data_adrp, 5

    .type	native_data_a64_add,@object     # @native_data_a64_add
    .globl	native_data_a64_add
native_data_a64_add:
    .asciz	"add"
    .size	native_data_a64_add, 4

    .type	native_data_lo12,@object        # @native_data_lo12
    .globl	native_data_lo12
native_data_lo12:
    .asciz	"lo12"
    .size	native_data_lo12, 5

    .type	native_data_got,@object         # @native_data_got
    .globl	native_data_got
native_data_got:
    .asciz	"got"
    .size	native_data_got, 4

    .type	native_data_got_lo12,@object    # @native_data_got_lo12
    .globl	native_data_got_lo12
native_data_got_lo12:
    .asciz	"got_lo12"
    .size	native_data_got_lo12, 9

    .type	native_data_ldr,@object         # @native_data_ldr
    .globl	native_data_ldr
native_data_ldr:
    .asciz	"ldr"
    .size	native_data_ldr, 4

    .type	native_data_page_safe,@object   # @native_data_page_safe
    .globl	native_data_page_safe
native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"
    .size	native_data_page_safe, 41

    .type	native_data_a64_memory,@object  # @native_data_a64_memory
    .globl	native_data_a64_memory
native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"
    .size	native_data_a64_memory, 57

    .type	native_data_address_temp,@object # @native_data_address_temp
    .globl	native_data_address_temp
native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"
    .size	native_data_address_temp, 34

    .type	native_data_page_kill,@object   # @native_data_page_kill
    .globl	native_data_page_kill
native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	native_data_page_kill, 19

    .type	native_data_page_load,@object   # @native_data_page_load
    .globl	native_data_page_load
native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"
    .size	native_data_page_load, 39

    .type	native_data_page_store,@object  # @native_data_page_store
    .globl	native_data_page_store
native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"
    .size	native_data_page_store, 40

    .type	native_data_width8,@object      # @native_data_width8
    .globl	native_data_width8
native_data_width8:
    .asciz	"8"
    .size	native_data_width8, 2

    .type	native_data_width16,@object     # @native_data_width16
    .globl	native_data_width16
native_data_width16:
    .asciz	"16"
    .size	native_data_width16, 3

    .type	native_data_width32,@object     # @native_data_width32
    .globl	native_data_width32
native_data_width32:
    .asciz	"32"
    .size	native_data_width32, 3

    .type	native_data_signed32,@object    # @native_data_signed32
    .globl	native_data_signed32
native_data_signed32:
    .asciz	"32s"
    .size	native_data_signed32, 4

    .type	native_data_width64,@object     # @native_data_width64
    .globl	native_data_width64
native_data_width64:
    .asciz	"64"
    .size	native_data_width64, 3

    .type	native_data_directives,@object  # @native_data_directives
    .globl	native_data_directives
native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"
    .size	native_data_directives, 232

    .section	".note.GNU-stack","",@progbits
