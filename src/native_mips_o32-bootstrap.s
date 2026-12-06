    .att_syntax
    .file	"<stdin>"
    .text
    .globl	o32_register                    # -- Begin function o32_register
    .type	o32_register,@function
o32_register:                           # @o32_register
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
    cmpb	$36, (%rdi)
    jne	.LBB0_9
# %bb.1:                                # %next.7
    movq	%rsi, %r15
    movq	%rdi, %r14
    incq	%r14
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %rbx
    testq	%rax, %rax
    jne	.LBB0_10
# %bb.2:                                # %next.17
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_3
# %bb.7:                                # %next.24
    movq	(%r15), %r12
    testq	%r12, %r12
    je	.LBB0_10
# %bb.8:                                # %next.28
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB0_11
.LBB0_9:
    xorl	%ebx, %ebx
.LBB0_10:                               # %common.ret
    movq	%rbx, %rax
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
.LBB0_3:                                # %next.47.preheader
    .cfi_def_cfa_offset 48
    movq	o32_aliases@GOTPCREL(%rip), %r15
    addq	$8, %r15
    movl	$2, %r12d
    xorl	%ebx, %ebx
    jmp	.LBB0_4
    .p2align	4
.LBB0_6:                                # %bb.advance
                                        #   in Loop: Header=BB0_4 Depth=1
    incq	%r12
    addq	$4, %r15
    cmpq	$26, %r12
    je	.LBB0_10
.LBB0_4:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	.LBB0_6
# %bb.5:                                # %next.51
                                        #   in Loop: Header=BB0_4 Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_6
.LBB0_11:                               # %bb.found
    shlq	$2, %r12
    addq	o32_names@GOTPCREL(%rip), %r12
    movq	%r12, %rbx
    jmp	.LBB0_10
.Lfunc_end0:
    .size	o32_register, .Lfunc_end0-o32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_pointer_mask      # -- Begin function asmx_mips_o32_pointer_mask
    .type	asmx_mips_o32_pointer_mask,@function
asmx_mips_o32_pointer_mask:             # @asmx_mips_o32_pointer_mask
# %bb.0:                                # %entry
    testq	%rdi, %rdi
    je	.LBB1_1
# %bb.3:                                # %next.77
    movq	(%rdi), %rsi
    testq	%rsi, %rsi
    je	.LBB1_1
# %bb.4:                                # %next.84.lr.ph
    cmpq	$1, %rsi
    jne	.LBB1_6
# %bb.5:
    xorl	%eax, %eax
    xorl	%edx, %edx
    jmp	.LBB1_9
.LBB1_1:
    xorl	%eax, %eax
.LBB1_2:                                # %bb.done
    retq
.LBB1_6:                                # %next.84.lr.ph.new
    movq	%rsi, %r8
    andq	$-2, %r8
    leaq	25(%rdi), %r9
    xorl	%eax, %eax
    xorl	%edx, %edx
    .p2align	4
.LBB1_7:                                # %next.84
                                        # =>This Inner Loop Header: Depth=1
    xorl	%r10d, %r10d
    cmpb	$3, -1(%r9)
    sete	%r10b
    movl	%edx, %ecx
    andb	$62, %cl
    shlq	%cl, %r10
    movq	%rax, %r11
    orq	%r10, %r11
    xorl	%eax, %eax
    cmpb	$3, (%r9)
    sete	%al
    leal	1(%rdx), %ecx
                                        # kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rax
    orq	%r11, %rax
    addq	$2, %rdx
    addq	$2, %r9
    cmpq	%rdx, %r8
    jne	.LBB1_7
# %bb.8:                                # %bb.done.loopexit.unr-lcssa
    testb	$1, %sil
    je	.LBB1_2
.LBB1_9:                                # %next.84.epil.preheader
    movq	%rax, %rsi
    xorl	%eax, %eax
    cmpb	$3, 24(%rdi,%rdx)
    sete	%al
    movl	%edx, %ecx
    shlq	%cl, %rax
    orq	%rsi, %rax
    retq
.Lfunc_end1:
    .size	asmx_mips_o32_pointer_mask, .Lfunc_end1-asmx_mips_o32_pointer_mask
                                        # -- End function
    .globl	o32_scalar_register             # -- Begin function o32_scalar_register
    .type	o32_scalar_register,@function
o32_scalar_register:                    # @o32_scalar_register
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
    cmpb	$36, (%rdi)
    jne	.LBB2_12
# %bb.1:                                # %next.7.i
    movq	%rdx, %rbx
    movq	%rsi, %r15
    movq	%rdi, %r14
    incq	%r14
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	o32_zero_value@GOTPCREL(%rip), %rax
    testq	%rcx, %rcx
    je	.LBB2_2
.LBB2_10:                               # %next.111
    movzbl	1(%rax), %ecx
    addq	$-52, %rcx
    cmpq	$3, %rcx
    ja	.LBB2_13
# %bb.11:                               # %next.119
    btq	%rcx, %rbx
    jb	.LBB2_12
    jmp	.LBB2_13
.LBB2_2:                                # %next.17.i
    movq	%rax, %r13
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB2_3
# %bb.7:                                # %next.24.i
    movq	(%r15), %r12
    testq	%r12, %r12
    movq	%r13, %rax
    je	.LBB2_10
# %bb.8:                                # %next.28.i
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB2_9
    jmp	.LBB2_12
.LBB2_3:                                # %next.47.i.preheader
    movq	o32_aliases@GOTPCREL(%rip), %r15
    addq	$8, %r15
    movl	$2, %r12d
    jmp	.LBB2_4
    .p2align	4
.LBB2_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_4 Depth=1
    incq	%r12
    addq	$4, %r15
    cmpq	$26, %r12
    je	.LBB2_12
.LBB2_4:                                # %next.47.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	.LBB2_6
# %bb.5:                                # %next.51.i
                                        #   in Loop: Header=BB2_4 Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_6
.LBB2_9:                                # %o32_register.exit
    shlq	$2, %r12
    addq	o32_names@GOTPCREL(%rip), %r12
    movq	%r12, %rax
    jne	.LBB2_10
.LBB2_12:                               # %bb.invalid
    xorl	%eax, %eax
.LBB2_13:                               # %common.ret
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
.Lfunc_end2:
    .size	o32_scalar_register, .Lfunc_end2-o32_scalar_register
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	o32_memory,@function
o32_memory:                             # @o32_memory
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rcx, %rax
    andq	$-2, %rax
    cmpq	$6, %rax
    jne	.LBB3_7
# %bb.1:                                # %next.144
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
    movq	%r8, %r13
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movq	(%rdx), %rdi
    movq	o32_memory_codes@GOTPCREL(%rip), %rsi
    movl	$6, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB3_45
# %bb.2:                                # %next.155
    movq	8(%r15), %rbp
    cmpb	$36, (%rbp)
    jne	.LBB3_45
# %bb.3:                                # %next.7.i.i
    movzbl	4(%rax), %ecx
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    movzbl	5(%rax), %eax
    movq	%rax, (%rsp)                    # 8-byte Spill
    incq	%rbp
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %r14
    testq	%rax, %rax
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    je	.LBB3_13
.LBB3_4:                                # %next.111.i
    movzbl	1(%r14), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB3_10
# %bb.5:                                # %next.119.i
    btq	%rax, %r13
    jb	.LBB3_45
.LBB3_10:                               # %next.176
    cmpb	$48, (%r14)
    jne	.LBB3_17
# %bb.11:                               # %next.176
    movq	(%rsp), %rax                    # 8-byte Reload
                                        # kill: def $eax killed $eax killed $rax
    andl	$2, %eax
    je	.LBB3_45
.LBB3_17:                               # %next.187
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_45
# %bb.18:                               # %next.195
    xorl	%eax, %eax
    cmpq	$6, %r12
    setne	%al
    movq	24(%r15,%rax,8), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB3_45
# %bb.19:                               # %next.206
    leaq	24(,%rax,8), %rax
    movq	16(%r15,%rax), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB3_45
# %bb.20:                               # %next.217
    movq	8(%r15,%rax), %rdi
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rsi
    callq	o32_register@PLT
    testq	%rax, %rax
    je	.LBB3_45
# %bb.21:                               # %next.229
    movq	%rax, %r13
    cmpq	$6, %r12
    jne	.LBB3_33
# %bb.22:
    movq	o32_zero_value@GOTPCREL(%rip), %r12
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	24(%rsp), %rdi                  # 8-byte Reload
    jmp	.LBB3_34
.LBB3_7:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB3_13:                               # %next.17.i.i
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_23
# %bb.14:                               # %next.24.i.i
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB3_4
# %bb.15:                               # %next.28.i.i
    leaq	-2(%rbx), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbx, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB3_27
    jmp	.LBB3_45
.LBB3_23:                               # %next.47.i.i.preheader
    movq	o32_aliases@GOTPCREL(%rip), %r14
    addq	$8, %r14
    movl	$2, %ebx
    xorl	%eax, %eax
    jmp	.LBB3_25
    .p2align	4
.LBB3_24:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB3_25 Depth=1
    incq	%rbx
    addq	$4, %r14
    cmpq	$26, %rbx
    je	.LBB3_46
.LBB3_25:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	.LBB3_24
# %bb.26:                               # %next.51.i.i
                                        #   in Loop: Header=BB3_25 Depth=1
    movq	%rbp, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB3_24
.LBB3_27:                               # %o32_register.exit.i
    shlq	$2, %rbx
    addq	o32_names@GOTPCREL(%rip), %rbx
    movq	%rbx, %r14
    jne	.LBB3_4
.LBB3_45:
    xorl	%eax, %eax
.LBB3_46:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB3_33:                               # %next.232
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	24(%r15), %r12
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	24(%rsp), %rdi                  # 8-byte Reload
    je	.LBB3_45
.LBB3_34:                               # %bb.endian
    movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx def $rcx
    shrl	%ecx
    andl	$1, %eax
    movq	8(%rsp), %rdx                   # 8-byte Reload
    testq	%rdx, %rdx
    cmoveq	%rdx, %rax
    xorl	%r15d, %r15d
    cmpq	$1, %rdx
    setne	%r15b
    shll	$4, %r15d
    addq	$16, %r15
    movq	%rax, %rbp
    testl	%eax, %ecx
    je	.LBB3_36
# %bb.35:                               # %next.255
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_native_byte_swap@PLT
    movq	%rax, %rdi
    movq	o32_memory_bytes@GOTPCREL(%rip), %r14
.LBB3_36:                               # %bb.access
    movq	8(%rsp), %rax                   # 8-byte Reload
    leaq	(%rax,%rax,2), %rcx
    addq	o32_memory_widths@GOTPCREL(%rip), %rcx
    testb	$2, (%rsp)                      # 1-byte Folded Reload
    jne	.LBB3_38
# %bb.37:                               # %bb.access
    movq	o32_memory_load@GOTPCREL(%rip), %rsi
    jmp	.LBB3_39
.LBB3_38:
    movq	o32_memory_store@GOTPCREL(%rip), %rsi
.LBB3_39:                               # %bb.access
    movq	%r14, %xmm0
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
    movq	%r14, %rax
    shrq	$40, %rax
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%r14, %rax
    shrq	$48, %rax
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    movq	%r14, %rax
    shrq	$56, %rax
    pand	.LCPI3_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    movdqu	%xmm1, 8(%rbx)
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
    movq	%xmm1, 24(%rbx)
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testb	$2, (%rsp)                      # 1-byte Folded Reload
    jne	.LBB3_46
# %bb.40:                               # %next.297
    testq	%rbp, %rbp
    je	.LBB3_42
# %bb.41:                               # %next.299
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_native_byte_swap@PLT
    movq	o32_swapped_value@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
.LBB3_42:                               # %bb.signed_load
    testb	$1, (%rsp)                      # 1-byte Folded Reload
    je	.LBB3_44
# %bb.43:                               # %next.320
    cmpb	$1, 8(%rsp)                     # 1-byte Folded Reload
    setne	%al
    shlb	$3, %al
    orb	$16, %al
    movzbl	%al, %eax
    movq	%rax, (%rbx)
    movq	o32_sign_load@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
.LBB3_44:
    movl	$1, %eax
    jmp	.LBB3_46
.Lfunc_end3:
    .size	o32_memory, .Lfunc_end3-o32_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_reorder           # -- Begin function asmx_mips_o32_reorder
    .type	asmx_mips_o32_reorder,@function
asmx_mips_o32_reorder:                  # @asmx_mips_o32_reorder
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$2, %rsi
    jne	.LBB4_1
# %bb.3:                                # %next.344
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rbx
    movq	%rdx, %r14
    movq	(%rdi), %rdi
    movq	o32_set@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_4
# %bb.5:                                # %next.354
    movq	8(%rbx), %rbx
    movq	o32_noreorder@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB4_10
# %bb.6:                                # %next.364
    movq	o32_reorder@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_9
# %bb.7:                                # %next.372
    movq	o32_push@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_9
# %bb.8:                                # %next.380
    movq	o32_pop@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	%r14, %rax
    testq	%rcx, %rcx
    je	.LBB4_10
.LBB4_9:                                # %bb.unknown_order
    xorl	%eax, %eax
    jmp	.LBB4_10
.LBB4_1:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r14
    movq	%rdx, %rax
    retq
.LBB4_4:
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%r14, %rax
.LBB4_10:
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r14
    retq
.Lfunc_end4:
    .size	asmx_mips_o32_reorder, .Lfunc_end4-asmx_mips_o32_reorder
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	o32_trap,@function
o32_trap:                               # @o32_trap
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_12
# %bb.1:                                # %next.406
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
    movq	%r8, %r15
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %rbp
    movq	(%rdx), %rdi
    movq	o32_traps@GOTPCREL(%rip), %rsi
    movl	$17, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB5_53
# %bb.2:                                # %next.417
    movzbl	16(%rax), %edx
    cmpq	$6, %r13
    jne	.LBB5_6
# %bb.3:                                # %next.425
    testb	$2, %dl
    jne	.LBB5_53
# %bb.4:                                # %next.427
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_53
# %bb.5:                                # %next.435
    movq	40(%r12), %rdi
    movq	%rbx, %rsi
    movq	%rdx, %r13
    movq	%rax, %r14
    callq	asmx_literal@PLT
    movq	%rax, %rcx
    movq	%r14, %rax
    movq	%r13, %rdx
    testq	%rcx, %rcx
    je	.LBB5_53
.LBB5_6:                                # %bb.operands
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_53
# %bb.7:                                # %next.452
    movq	8(%r12), %r13
    cmpb	$36, (%r13)
    jne	.LBB5_53
# %bb.8:                                # %next.7.i.i
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rbp, (%rsp)                    # 8-byte Spill
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    incq	%r13
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %rbp
    testq	%rax, %rax
    je	.LBB5_23
.LBB5_9:                                # %next.111.i
    movzbl	1(%rbp), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB5_18
# %bb.10:                               # %next.119.i
    btq	%rax, %r15
    jb	.LBB5_53
.LBB5_18:                               # %next.463
    movq	24(%r12), %r12
    movq	8(%rsp), %r14                   # 8-byte Reload
    testb	$2, %r14b
    jne	.LBB5_28
# %bb.19:                               # %next.467
    cmpb	$36, (%r12)
    jne	.LBB5_53
# %bb.20:                               # %next.7.i.i68
    incq	%r12
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %r13
    testq	%rax, %rax
    je	.LBB5_44
.LBB5_21:                               # %next.111.i72
    movzbl	1(%r13), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    jbe	.LBB5_42
# %bb.22:
    movq	8(%rsp), %r14                   # 8-byte Reload
    jmp	.LBB5_30
.LBB5_12:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB5_23:                               # %next.17.i.i
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_32
# %bb.24:                               # %next.24.i.i
    movq	(%rbx), %r14
    testq	%r14, %r14
    je	.LBB5_9
# %bb.25:                               # %next.28.i.i
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB5_36
    jmp	.LBB5_53
.LBB5_28:                               # %bb.constant
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_53
# %bb.29:                               # %next.483
    movq	(%rbx), %rcx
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
    movq	%xmm0, (%rbx)
    movq	o32_narrow_immediate@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, (%rsp)                    # 8-byte Spill
    movq	o32_immediate@GOTPCREL(%rip), %r13
.LBB5_30:                               # %bb.operands_ready
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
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
    movq	%r13, %xmm2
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
    movq	%r13, %rax
    shrq	$40, %rax
    movdqa	.LCPI5_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm4
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm4, %xmm1
    movq	%r13, %rax
    shrq	$48, %rax
    movdqa	.LCPI5_1(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %r13
    pand	.LCPI5_2(%rip), %xmm2
    movd	%r13d, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rbx)
    testb	$1, %r14b
    jne	.LBB5_39
# %bb.31:
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	(%rsp), %rdi                    # 8-byte Reload
    jmp	.LBB5_40
.LBB5_32:                               # %next.47.i.i.preheader
    movq	o32_aliases@GOTPCREL(%rip), %rbp
    addq	$8, %rbp
    movl	$2, %r14d
    xorl	%eax, %eax
    jmp	.LBB5_34
.LBB5_33:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB5_34 Depth=1
    incq	%r14
    addq	$4, %rbp
    cmpq	$26, %r14
    je	.LBB5_54
.LBB5_34:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbp)
    je	.LBB5_33
# %bb.35:                               # %next.51.i.i
                                        #   in Loop: Header=BB5_34 Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB5_33
.LBB5_36:                               # %o32_register.exit.i
    shlq	$2, %r14
    addq	o32_names@GOTPCREL(%rip), %r14
    movq	%r14, %rbp
    jne	.LBB5_9
    jmp	.LBB5_53
.LBB5_39:                               # %next.510
    movq	o32_sign_left@GOTPCREL(%rip), %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	o32_sign_right@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%rax, %rdi
    movq	o32_left@GOTPCREL(%rip), %xmm0  # xmm0 = mem[0],zero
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
    movq	o32_right@GOTPCREL(%rip), %xmm1 # xmm1 = mem[0],zero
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
    movq	16(%rsp), %rax                  # 8-byte Reload
.LBB5_40:                               # %bb.condition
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
    movq	%xmm0, (%rbx)
    movq	o32_conditional_trap@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB5_54
.LBB5_42:                               # %next.119.i81
    btq	%rax, %r15
    movq	8(%rsp), %r14                   # 8-byte Reload
    jb	.LBB5_53
    jmp	.LBB5_30
.LBB5_44:                               # %next.17.i.i83
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_48
# %bb.45:                               # %next.24.i.i86
    movq	(%rbx), %r14
    testq	%r14, %r14
    je	.LBB5_21
# %bb.46:                               # %next.28.i.i90
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB5_52
    jmp	.LBB5_53
.LBB5_48:                               # %next.47.i.i100.preheader
    movq	o32_aliases@GOTPCREL(%rip), %r13
    addq	$8, %r13
    movl	$2, %r14d
    xorl	%eax, %eax
    jmp	.LBB5_50
.LBB5_49:                               # %bb.advance.i.i110
                                        #   in Loop: Header=BB5_50 Depth=1
    incq	%r14
    addq	$4, %r13
    cmpq	$26, %r14
    je	.LBB5_54
.LBB5_50:                               # %next.47.i.i100
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r13)
    je	.LBB5_49
# %bb.51:                               # %next.51.i.i107
                                        #   in Loop: Header=BB5_50 Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB5_49
.LBB5_52:                               # %o32_register.exit.i95
    shlq	$2, %r14
    addq	o32_names@GOTPCREL(%rip), %r14
    movq	%r14, %r13
    jne	.LBB5_21
.LBB5_53:
    xorl	%eax, %eax
.LBB5_54:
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
.Lfunc_end5:
    .size	o32_trap, .Lfunc_end5-o32_trap
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	o32_branches,@function
o32_branches:                           # @o32_branches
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
    movq	%r8, %r15
    movq	%rdx, %rbp
    movq	%rsi, %r13
    movq	%rdi, %r12
    movq	(%rdx), %rbx
    cmpq	$2, %rcx
    jne	.LBB6_1
# %bb.40:                               # %bb.unconditional
    movq	o32_jump@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_43
# %bb.41:                               # %next.676
    movq	8(%rbp), %rdi
    movb	$0, (%r12)
    movq	o32_branch_jump@GOTPCREL(%rip), %rbx
.LBB6_42:                               # %bb.label
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB6_43
# %bb.45:                               # %next.686
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movl	$3, %ebx
    jmp	.LBB6_44
.LBB6_1:                                # %next.564
    movq	%rcx, %r14
    movq	%r9, 24(%rsp)                   # 8-byte Spill
    movq	%r12, 16(%rsp)                  # 8-byte Spill
    movq	o32_ne@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %r12
    testq	%rax, %rax
    jne	.LBB6_9
# %bb.2:                                # %next.572
    movq	o32_eq@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_3
.LBB6_9:                                # %bb.two_registers
    cmpq	$6, %r14
    jne	.LBB6_43
# %bb.10:                               # %next.607
    movq	32(%rbp), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_43
# %bb.11:                               # %next.615
    movq	24(%rbp), %r14
    cmpb	$36, (%r14)
    jne	.LBB6_43
# %bb.12:                               # %next.7.i.i
    movq	%r13, (%rsp)                    # 8-byte Spill
    movq	%r15, 8(%rsp)                   # 8-byte Spill
    incq	%r14
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %r13
    testq	%rax, %rax
    je	.LBB6_13
.LBB6_21:                               # %next.111.i
    movzbl	1(%r13), %ecx
    addq	$-52, %rcx
    movl	$40, %eax
    cmpq	$3, %rcx
    ja	.LBB6_23
# %bb.22:                               # %next.119.i
    movq	24(%rsp), %rdx                  # 8-byte Reload
    btq	%rcx, %rdx
    jb	.LBB6_43
    jmp	.LBB6_23
.LBB6_3:                                # %next.580
    movq	o32_nez@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_4
# %bb.7:                                # %bb.one_register
    cmpq	$4, %r14
    jne	.LBB6_43
# %bb.8:
    movq	%r13, (%rsp)                    # 8-byte Spill
    movq	%r15, 8(%rsp)                   # 8-byte Spill
    movl	$1, %r12d
    jmp	.LBB6_6
.LBB6_4:                                # %next.588
    movq	%rax, %r12
    movq	o32_eqz@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    xorl	%ebx, %ebx
    cmpq	$4, %r14
    jne	.LBB6_44
# %bb.5:                                # %next.588
    movq	%r13, (%rsp)                    # 8-byte Spill
    movq	%r15, 8(%rsp)                   # 8-byte Spill
    testq	%rax, %rax
    je	.LBB6_44
.LBB6_6:
    movq	o32_zero_value@GOTPCREL(%rip), %r13
    movl	$24, %eax
.LBB6_23:                               # %bb.left_operand
    movq	16(%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_43
# %bb.24:                               # %next.636
    movq	8(%rbp), %r15
    cmpb	$36, (%r15)
    jne	.LBB6_43
# %bb.25:                               # %next.7.i.i61
    movq	(%rbp,%rax), %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    incq	%r15
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %rbx
    testq	%rax, %rax
    je	.LBB6_26
.LBB6_34:                               # %next.111.i65
    movzbl	1(%rbx), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB6_36
# %bb.35:                               # %next.119.i74
    movq	24(%rsp), %rcx                  # 8-byte Reload
    btq	%rax, %rcx
    jb	.LBB6_43
.LBB6_36:                               # %next.647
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movq	(%rsp), %r13                    # 8-byte Reload
    movdqu	%xmm0, (%r13)
    testq	%r12, %r12
    jne	.LBB6_37
# %bb.38:                               # %next.647
    movq	o32_branch_eq@GOTPCREL(%rip), %rsi
    jmp	.LBB6_39
.LBB6_13:                               # %next.17.i.i
    movq	%r14, %rdi
    movq	(%rsp), %rbx                    # 8-byte Reload
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_14
# %bb.18:                               # %next.24.i.i
    movq	(%rbx), %r15
    testq	%r15, %r15
    je	.LBB6_21
# %bb.19:                               # %next.28.i.i
    leaq	-2(%r15), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r15, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB6_20
    jmp	.LBB6_43
.LBB6_14:                               # %next.47.i.i.preheader
    movq	o32_aliases@GOTPCREL(%rip), %r13
    addq	$8, %r13
    movl	$2, %r15d
    xorl	%ebx, %ebx
    jmp	.LBB6_15
.LBB6_17:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB6_15 Depth=1
    incq	%r15
    addq	$4, %r13
    cmpq	$26, %r15
    je	.LBB6_44
.LBB6_15:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r13)
    je	.LBB6_17
# %bb.16:                               # %next.51.i.i
                                        #   in Loop: Header=BB6_15 Depth=1
    movq	%r14, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_17
.LBB6_20:                               # %o32_register.exit.i
    shlq	$2, %r15
    addq	o32_names@GOTPCREL(%rip), %r15
    movq	%r15, %r13
    jne	.LBB6_21
    jmp	.LBB6_43
.LBB6_26:                               # %next.17.i.i76
    movq	%r15, %rdi
    movq	(%rsp), %r14                    # 8-byte Reload
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_27
# %bb.31:                               # %next.24.i.i79
    movq	(%r14), %r15
    testq	%r15, %r15
    je	.LBB6_34
# %bb.32:                               # %next.28.i.i83
    leaq	-2(%r15), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r15, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB6_33
    jmp	.LBB6_43
.LBB6_37:
    movq	o32_branch_ne@GOTPCREL(%rip), %rsi
.LBB6_39:                               # %next.647
    movq	8(%rsp), %r15                   # 8-byte Reload
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	o32_branch_conditional@GOTPCREL(%rip), %rbx
    movq	32(%rsp), %rdi                  # 8-byte Reload
    jmp	.LBB6_42
.LBB6_27:                               # %next.47.i.i93.preheader
    movq	%r15, %rbp
    movq	o32_aliases@GOTPCREL(%rip), %r14
    addq	$8, %r14
    movl	$2, %r15d
    xorl	%ebx, %ebx
    jmp	.LBB6_28
.LBB6_30:                               # %bb.advance.i.i103
                                        #   in Loop: Header=BB6_28 Depth=1
    incq	%r15
    addq	$4, %r14
    cmpq	$26, %r15
    je	.LBB6_44
.LBB6_28:                               # %next.47.i.i93
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	.LBB6_30
# %bb.29:                               # %next.51.i.i100
                                        #   in Loop: Header=BB6_28 Depth=1
    movq	%rbp, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_30
.LBB6_33:                               # %o32_register.exit.i88
    shlq	$2, %r15
    addq	o32_names@GOTPCREL(%rip), %r15
    movq	%r15, %rbx
    jne	.LBB6_34
.LBB6_43:
    xorl	%ebx, %ebx
.LBB6_44:                               # %common.ret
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
.Lfunc_end6:
    .size	o32_branches, .Lfunc_end6-o32_branches
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_mips_o32,@function
asmx_lower_mips_o32:                    # @asmx_lower_mips_o32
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
    movq	%r8, %r15
    movq	%rcx, %r12
    movq	%rdx, %r13
    movq	%rsi, %r10
    movq	96(%rsp), %r11
    cmpq	$2, %rcx
    je	.LBB7_13
# %bb.1:                                # %next.709
    movq	%r12, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB7_11
# %bb.2:                                # %next.718
    movq	%rdi, %rbp
    movq	(%r13), %rdi
    movq	o32_operations@GOTPCREL(%rip), %rsi
    movl	$17, %edx
    movq	%r10, %r14
    callq	asmx_x86_find@PLT
    movq	96(%rsp), %r11
    movq	%rbp, %rdi
    movq	%r14, %r10
    testq	%rax, %rax
    je	.LBB7_11
# %bb.3:                                # %next.729
    cmpq	$6, %r12
    sete	%cl
    movzbl	16(%rax), %ebx
    leaq	-4(%rbx), %rdi
    leal	-1(%rbx), %edx
    cmpb	$10, %dl
    setb	%dl
    cmpq	$6, %rdi
    setae	%sil
    andb	%dl, %sil
    cmpb	%sil, %cl
    je	.LBB7_17
# %bb.4:                                # %next.752
    movq	16(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_17
# %bb.5:                                # %next.760
    movq	8(%r13), %r12
    cmpb	$36, (%r12)
    jne	.LBB7_17
# %bb.6:                                # %next.7.i.i
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    incq	%r12
    movq	o32_zero_name@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movq	o32_zero_value@GOTPCREL(%rip), %rcx
    testq	%rax, %rax
    je	.LBB7_23
# %bb.7:
    movq	%r14, %rsi
    movq	96(%rsp), %rdx
.LBB7_8:                                # %next.111.i
    movzbl	1(%rcx), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	.LBB7_20
# %bb.9:                                # %next.119.i
    btq	%rax, %rdx
    jb	.LBB7_17
.LBB7_20:                               # %next.771
    movzbl	(%rcx), %eax
    cmpb	$10, %bl
    ja	.LBB7_27
# %bb.21:                               # %next.771
    cmpb	$48, %al
    je	.LBB7_17
.LBB7_27:                               # %next.782
    movb	%al, 15(%rsp)                   # 1-byte Spill
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	24(%r13), %r15
    movl	%ebx, %r12d
    andl	$-2, %r12d
    cmpq	$2, %r12
    jne	.LBB7_38
# %bb.28:                               # %bb.move_immediate
    movq	%r15, %rdi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB7_17
# %bb.29:                               # %next.918
    cmpl	$3, %ebx
    jne	.LBB7_44
# %bb.30:
    movq	o32_sixteen@GOTPCREL(%rip), %r13
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rdx
    movq	%rbp, %rdi
    jmp	.LBB7_42
.LBB7_11:                               # %bb.memory
    movq	%r15, 16(%rsp)                  # 8-byte Spill
    movq	104(%rsp), %r9
    movq	%rdi, %rbp
    movq	%r10, %rsi
    movq	%r13, %rdx
    movq	%r12, %rcx
    movq	%r11, %r8
    movq	%r10, %r14
    movq	%r13, %r15
    movq	%r11, %r13
    callq	o32_memory@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB7_62
# %bb.12:                               # %next.1019
    movq	%rbp, %rdi
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    movq	%r13, %r8
    callq	o32_trap@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    movq	%r14, %r10
    movq	%rbp, %rdi
    movq	%r13, %r11
    movq	%r15, %r13
    movq	16(%rsp), %r15                  # 8-byte Reload
    jne	.LBB7_62
.LBB7_13:                               # %bb.branch
    testq	%rbx, %rbx
    je	.LBB7_15
.LBB7_17:
    xorl	%eax, %eax
.LBB7_62:                               # %common.ret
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
.LBB7_15:                               # %next.1034
    .cfi_def_cfa_offset 96
    movq	%r12, %rbx
    xorq	$2, %rbx
    movq	%r10, %rsi
    movq	%r13, %rdx
    movq	%r12, %rcx
    movq	%r15, %r8
    movq	%r11, %r9
    movq	%r10, %r14
    callq	o32_branches@PLT
    orq	%rax, %rbx
    jne	.LBB7_62
# %bb.16:                               # %next.1053
    movq	%r14, %rsi
    movl	$2, %ecx
    movl	$14, %r8d
    movq	%r15, %rdi
    movq	%r13, %rdx
    callq	asmx_lower_other@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    shll	$2, %eax
    jmp	.LBB7_62
.LBB7_23:                               # %next.17.i.i
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
    movq	%r12, %rdi
    movq	%r14, %rbx
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB7_31
# %bb.24:                               # %next.24.i.i
    movq	(%rbx), %r15
    testq	%r15, %r15
    movq	%rbx, %rsi
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	o32_zero_value@GOTPCREL(%rip), %rcx
    movq	96(%rsp), %rdx
    je	.LBB7_8
# %bb.25:                               # %next.28.i.i
    leaq	-2(%r15), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r15, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	.LBB7_36
    jmp	.LBB7_17
.LBB7_31:                               # %next.47.i.i.preheader
    movq	o32_aliases@GOTPCREL(%rip), %rbx
    addq	$8, %rbx
    movl	$2, %r15d
    xorl	%eax, %eax
    jmp	.LBB7_33
.LBB7_32:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB7_33 Depth=1
    incq	%r15
    addq	$4, %rbx
    cmpq	$26, %r15
    je	.LBB7_62
.LBB7_33:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	.LBB7_32
# %bb.34:                               # %next.51.i.i
                                        #   in Loop: Header=BB7_33 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    movq	96(%rsp), %rdx
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB7_32
# %bb.35:
    movq	%r14, %rsi
    movq	24(%rsp), %rbx                  # 8-byte Reload
.LBB7_36:                               # %o32_register.exit.i
    shlq	$2, %r15
    addq	o32_names@GOTPCREL(%rip), %r15
    movq	%r15, %rcx
    jne	.LBB7_8
    jmp	.LBB7_17
.LBB7_38:                               # %next.791
    movq	%r15, %rdi
    callq	o32_scalar_register@PLT
    testq	%rax, %rax
    je	.LBB7_17
# %bb.39:                               # %next.800
    movq	%rax, %r15
    cmpq	$1, %rbx
    je	.LBB7_44
# %bb.40:                               # %next.800
    cmpl	$10, %ebx
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rdx
    jne	.LBB7_51
# %bb.41:
    movq	%rbp, %rdi
    movq	%r15, %r13
    movq	o32_zero_value@GOTPCREL(%rip), %r15
.LBB7_42:                               # %bb.binary_result
    movd	%r13d, %xmm1
    movq	%r13, %xmm0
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
    movq	%xmm1, 24(%rdx)
    cmpb	$10, %bl
    ja	.LBB7_49
# %bb.43:
    movq	%r15, %rcx
    movq	%rbx, %r15
    movq	o32_binary@GOTPCREL(%rip), %rsi
    jmp	.LBB7_45
.LBB7_44:
    movq	%r15, %rcx
    movq	%rbx, %r15
    movq	o32_move@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rdx
    movq	%rbp, %rdi
.LBB7_45:                               # %bb.render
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
    movq	24(%rsp), %rax                  # 8-byte Reload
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
    movdqu	%xmm1, (%rdx)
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
    movq	%xmm0, 16(%rdx)
    xorl	%ecx, %ecx
    movq	%rdx, %rbx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$9, %r15d
    jne	.LBB7_62
# %bb.46:                               # %next.954
    movq	o32_complement@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    jmp	.LBB7_61
.LBB7_49:                               # %bb.overflow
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
    movq	%xmm1, 16(%rdx)
    cmpl	$13, %ebx
    jne	.LBB7_58
# %bb.50:                               # %bb.overflow
    movq	o32_sub_overflow@GOTPCREL(%rip), %rsi
    jmp	.LBB7_59
.LBB7_51:                               # %next.808
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB7_17
# %bb.52:                               # %next.816
    movq	40(%r13), %r13
    cmpl	$2, 32(%rsp)                    # 4-byte Folded Reload
    jb	.LBB7_55
# %bb.53:                               # %switch.early.test
    cmpb	$12, %bl
    ja	.LBB7_65
# %bb.54:                               # %switch.early.test
    movl	$4480, %eax                     # imm = 0x1180
    btl	%ebx, %eax
    jae	.LBB7_65
.LBB7_55:                               # %bb.immediate_rhs
    movq	%r13, %rdi
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB7_17
# %bb.56:                               # %next.855
    cmpl	$4, %ebx
    movq	%rbp, %rdi
    je	.LBB7_68
# %bb.57:                               # %next.861
    movq	%r14, %rdx
    movq	(%r14), %rcx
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
    movq	%xmm0, (%r14)
    movq	o32_narrow_immediate@GOTPCREL(%rip), %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	o32_immediate@GOTPCREL(%rip), %r13
    jmp	.LBB7_66
.LBB7_58:
    movq	o32_add_overflow@GOTPCREL(%rip), %rsi
.LBB7_59:                               # %bb.overflow
    movzbl	15(%rsp), %ebx                  # 1-byte Folded Reload
    xorl	%ecx, %ecx
    movq	%rdx, %r14
    callq	asmx_render@PLT
    movq	o32_trap_overflow@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$48, %bl
    je	.LBB7_62
# %bb.60:                               # %next.993
    movq	o32_overflow_result@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    movq	24(%rsp), %rcx                  # 8-byte Reload
.LBB7_61:                               # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB7_62
.LBB7_65:                               # %next.839
    movq	%r13, %rdi
    movq	%rdx, %rsi
    movq	96(%rsp), %rdx
    callq	o32_scalar_register@PLT
    movq	%rax, %r13
    testq	%rax, %rax
    movq	%rbp, %rdi
    je	.LBB7_17
.LBB7_66:                               # %bb.signed_inputs
    cmpl	$6, %r12d
    jne	.LBB7_68
# %bb.67:                               # %next.885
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 16(%r14)
    movq	o32_sign_left@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	o32_sign_right@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rdx
    movq	%rax, %rdi
    movq	o32_left@GOTPCREL(%rip), %r15
    movq	o32_right@GOTPCREL(%rip), %r13
    movq	16(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB7_42
.LBB7_68:
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%r14, %rdx
    jmp	.LBB7_42
.Lfunc_end7:
    .size	asmx_lower_mips_o32, .Lfunc_end7-asmx_lower_mips_o32
    .cfi_endproc
                                        # -- End function
    .type	o32_operations,@object          # @o32_operations
    .section	.rodata,"a",@progbits
    .globl	o32_operations
o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"
    .size	o32_operations, 477

    .type	o32_traps,@object               # @o32_traps
    .globl	o32_traps
o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"
    .size	o32_traps, 205

    .type	o32_aliases,@object             # @o32_aliases
    .globl	o32_aliases
o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"
    .size	o32_aliases, 104

    .type	o32_names,@object               # @o32_names
    .globl	o32_names
o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"
    .size	o32_names, 104

    .type	o32_zero_name,@object           # @o32_zero_name
    .globl	o32_zero_name
o32_zero_name:
    .asciz	"zero"
    .size	o32_zero_name, 5

    .type	o32_zero_value,@object          # @o32_zero_value
    .globl	o32_zero_value
o32_zero_value:
    .asciz	"0"
    .size	o32_zero_value, 2

    .type	o32_sixteen,@object             # @o32_sixteen
    .globl	o32_sixteen
o32_sixteen:
    .asciz	"16"
    .size	o32_sixteen, 3

    .type	o32_immediate,@object           # @o32_immediate
    .globl	o32_immediate
o32_immediate:
    .asciz	"__asmx_o32_imm"
    .size	o32_immediate, 15

    .type	o32_left,@object                # @o32_left
    .globl	o32_left
o32_left:
    .asciz	"__asmx_o32_left"
    .size	o32_left, 16

    .type	o32_right,@object               # @o32_right
    .globl	o32_right
o32_right:
    .asciz	"__asmx_o32_right"
    .size	o32_right, 17

    .type	o32_complement,@object          # @o32_complement
    .globl	o32_complement
o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"
    .size	o32_complement, 22

    .type	o32_narrow_immediate,@object    # @o32_narrow_immediate
    .globl	o32_narrow_immediate
o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"
    .size	o32_narrow_immediate, 30

    .type	o32_move,@object                # @o32_move
    .globl	o32_move
o32_move:
    .asciz	"    #a #b, #c\n"
    .size	o32_move, 15

    .type	o32_binary,@object              # @o32_binary
    .globl	o32_binary
o32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	o32_binary, 19

    .type	o32_sign_left,@object           # @o32_sign_left
    .globl	o32_sign_left
o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"
    .size	o32_sign_left, 32

    .type	o32_sign_right,@object          # @o32_sign_right
    .globl	o32_sign_right
o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"
    .size	o32_sign_right, 33

    .type	o32_jump,@object                # @o32_jump
    .globl	o32_jump
o32_jump:
    .asciz	"b"
    .size	o32_jump, 2

    .type	o32_eq,@object                  # @o32_eq
    .globl	o32_eq
o32_eq:
    .asciz	"beq"
    .size	o32_eq, 4

    .type	o32_ne,@object                  # @o32_ne
    .globl	o32_ne
o32_ne:
    .asciz	"bne"
    .size	o32_ne, 4

    .type	o32_eqz,@object                 # @o32_eqz
    .globl	o32_eqz
o32_eqz:
    .asciz	"beqz"
    .size	o32_eqz, 5

    .type	o32_nez,@object                 # @o32_nez
    .globl	o32_nez
o32_nez:
    .asciz	"bnez"
    .size	o32_nez, 5

    .type	o32_branch_jump,@object         # @o32_branch_jump
    .globl	o32_branch_jump
o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	o32_branch_jump, 20

    .type	o32_branch_eq,@object           # @o32_branch_eq
    .globl	o32_branch_eq
o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_eq, 37

    .type	o32_branch_ne,@object           # @o32_branch_ne
    .globl	o32_branch_ne
o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_ne, 37

    .type	o32_branch_conditional,@object  # @o32_branch_conditional
    .globl	o32_branch_conditional
o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"
    .size	o32_branch_conditional, 41

    .type	o32_set,@object                 # @o32_set
    .globl	o32_set
o32_set:
    .asciz	".set"
    .size	o32_set, 5

    .type	o32_noreorder,@object           # @o32_noreorder
    .globl	o32_noreorder
o32_noreorder:
    .asciz	"noreorder"
    .size	o32_noreorder, 10

    .type	o32_reorder,@object             # @o32_reorder
    .globl	o32_reorder
o32_reorder:
    .asciz	"reorder"
    .size	o32_reorder, 8

    .type	o32_push,@object                # @o32_push
    .globl	o32_push
o32_push:
    .asciz	"push"
    .size	o32_push, 5

    .type	o32_pop,@object                 # @o32_pop
    .globl	o32_pop
o32_pop:
    .asciz	"pop"
    .size	o32_pop, 4

    .type	o32_memory_codes,@object        # @o32_memory_codes
    .globl	o32_memory_codes
o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"
    .size	o32_memory_codes, 49

    .type	o32_memory_widths,@object       # @o32_memory_widths
    .globl	o32_memory_widths
o32_memory_widths:
    .asciz	"8\000\00016\00032"
    .size	o32_memory_widths, 9

    .type	o32_memory_load,@object         # @o32_memory_load
    .globl	o32_memory_load
o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"
    .size	o32_memory_load, 23

    .type	o32_memory_store,@object        # @o32_memory_store
    .globl	o32_memory_store
o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	o32_memory_store, 24

    .type	o32_memory_bytes,@object        # @o32_memory_bytes
    .globl	o32_memory_bytes
o32_memory_bytes:
    .asciz	"__asmx_endian_value"
    .size	o32_memory_bytes, 20

    .type	o32_swapped_value,@object       # @o32_swapped_value
    .globl	o32_swapped_value
o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"
    .size	o32_swapped_value, 35

    .type	o32_sign_load,@object           # @o32_sign_load
    .globl	o32_sign_load
o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"
    .size	o32_sign_load, 44

    .type	o32_conditional_trap,@object    # @o32_conditional_trap
    .globl	o32_conditional_trap
o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_conditional_trap, 66

    .type	o32_add_overflow,@object        # @o32_add_overflow
    .globl	o32_add_overflow
o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"
    .size	o32_add_overflow, 139

    .type	o32_sub_overflow,@object        # @o32_sub_overflow
    .globl	o32_sub_overflow
o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"
    .size	o32_sub_overflow, 124

    .type	o32_trap_overflow,@object       # @o32_trap_overflow
    .globl	o32_trap_overflow
o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_trap_overflow, 147

    .type	o32_overflow_result,@object     # @o32_overflow_result
    .globl	o32_overflow_result
o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"
    .size	o32_overflow_result, 33

    .section	".note.GNU-stack","",@progbits
