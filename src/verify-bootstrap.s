    .att_syntax
    .file	"<stdin>"
    .text
    .globl	append_host_pointer             # -- Begin function append_host_pointer
    .type	append_host_pointer,@function
append_host_pointer:                    # @append_host_pointer
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rbx
    movq	%rdx, %rax
    movq	%rsi, %rdx
    cmpq	$2, %rax
    movl	$1, %r8d
    cmovaeq	%rax, %r8
    jae	.LBB0_2
# %bb.1:
    xorl	%esi, %esi
    jmp	.LBB0_5
.LBB0_2:                                # %entry.new
    movq	%r8, %r9
    andq	$-2, %r9
    leaq	-1(%rax), %r10
    xorl	%esi, %esi
    .p2align	4
.LBB0_3:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %r11
    xorq	$-2, %r11
    addq	%rax, %r11
    leaq	1(%rsi), %rbx
    testq	%rcx, %rcx
    movq	%r10, %r14
    cmoveq	%rsi, %r14
    movb	%dl, (%r14,%rdi)
    cmovneq	%r11, %rbx
    movb	%dh, (%rbx,%rdi)
    shrq	$16, %rdx
    addq	$2, %rsi
    addq	$-2, %r10
    cmpq	%r9, %rsi
    jne	.LBB0_3
# %bb.4:                                # %next.25.unr-lcssa
    testb	$1, %r8b
    je	.LBB0_6
.LBB0_5:                                # %bb.next.epil.preheader
    movq	%rsi, %r8
    notq	%r8
    addq	%rax, %r8
    testq	%rcx, %rcx
    cmoveq	%rsi, %r8
    movb	%dl, (%r8,%rdi)
.LBB0_6:                                # %next.25
    addq	%rdi, %rax
    popq	%rbx
    popq	%r14
    retq
.Lfunc_end0:
    .size	append_host_pointer, .Lfunc_end0-append_host_pointer
                                        # -- End function
    .globl	asmx_verify_native              # -- Begin function asmx_verify_native
    .type	asmx_verify_native,@function
asmx_verify_native:                     # @asmx_verify_native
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
    movq	%r9, %r13
    movq	%r8, %rbp
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movq	%rsi, %r12
    movq	%rdi, %r15
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	.LBB1_102
# %bb.1:                                # %next.44
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    callq	tmpfile@PLT
    testq	%rax, %rax
    je	.LBB1_2
# %bb.3:                                # %next.47
    movq	%rax, %r14
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
    movq	verify_null@GOTPCREL(%rip), %rdi
    movq	verify_write@GOTPCREL(%rip), %rsi
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB1_103
# %bb.4:                                # %next.56
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	%r12, 8(%rsp)                   # 8-byte Spill
    movq	%r15, 40(%rsp)                  # 8-byte Spill
    movq	%r14, 48(%rsp)                  # 8-byte Spill
    movl	$1, %edi
    callq	htonl@PLT
    movl	%eax, %r15d
    cmpq	$1, %r13
    movq	%r13, %r14
    adcq	$0, %r14
    movq	%r14, %r12
    decq	%r12
    je	.LBB1_5
# %bb.6:                                # %next.56.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    xorl	%eax, %eax
    movq	8(%rsp), %rcx                   # 8-byte Reload
    .p2align	4
.LBB1_7:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rax), %rbx
    cmpl	$1, %r15d
    movq	%rax, %r8
    cmoveq	%rsi, %r8
    movb	%cl, (%r8,%rbp)
    cmoveq	%rdi, %rbx
    movb	%ch, (%rbx,%rbp)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rsi
    cmpq	%rdx, %rax
    jne	.LBB1_7
# %bb.8:                                # %append_host_pointer.exit.unr-lcssa
    testb	$1, %r14b
    jne	.LBB1_9
    jmp	.LBB1_10
.LBB1_2:
    movl	$1, %eax
    jmp	.LBB1_102
.LBB1_5:
    xorl	%eax, %eax
    movq	8(%rsp), %rcx                   # 8-byte Reload
.LBB1_9:                                # %bb.next.i.epil.preheader
    movq	%rax, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rax, %rdx
    movb	%cl, (%rdx,%rbp)
.LBB1_10:                               # %append_host_pointer.exit
    movq	%r13, %rbx
    addq	%rbp, %rbx
    testq	%r12, %r12
    movq	%rbp, (%rsp)                    # 8-byte Spill
    je	.LBB1_11
# %bb.12:                               # %append_host_pointer.exit.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_no_config@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_13:                               # %bb.next.i72
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_13
# %bb.14:                               # %append_host_pointer.exit85.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_15
    jmp	.LBB1_16
.LBB1_11:
    movq	verify_no_config@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_15:                               # %bb.next.i72.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_16:                               # %append_host_pointer.exit85
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_17
# %bb.18:                               # %append_host_pointer.exit85.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_target@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_19:                               # %bb.next.i88
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_19
# %bb.20:                               # %append_host_pointer.exit101.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_21
    jmp	.LBB1_22
.LBB1_17:
    movq	verify_target@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_21:                               # %bb.next.i88.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_22:                               # %append_host_pointer.exit101
    addq	%r13, %rbx
    movq	24(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_native_triple@PLT
    testq	%r12, %r12
    je	.LBB1_23
# %bb.24:                               # %append_host_pointer.exit101.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_25:                               # %bb.next.i104
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_25
# %bb.26:                               # %append_host_pointer.exit117.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_27
    jmp	.LBB1_28
.LBB1_23:
    xorl	%ecx, %ecx
.LBB1_27:                               # %bb.next.i104.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_28:                               # %append_host_pointer.exit117
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_29
# %bb.30:                               # %append_host_pointer.exit117.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_object@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_31:                               # %bb.next.i120
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_31
# %bb.32:                               # %append_host_pointer.exit133.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_33
    jmp	.LBB1_34
.LBB1_29:
    movq	verify_object@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_33:                               # %bb.next.i120.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_34:                               # %append_host_pointer.exit133
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_35
# %bb.36:                               # %append_host_pointer.exit133.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_language@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_37:                               # %bb.next.i136
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_37
# %bb.38:                               # %append_host_pointer.exit149.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_39
    jmp	.LBB1_40
.LBB1_35:
    movq	verify_language@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_39:                               # %bb.next.i136.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_40:                               # %append_host_pointer.exit149
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_41
# %bb.42:                               # %append_host_pointer.exit149.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_assembler@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_43:                               # %bb.next.i152
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_43
# %bb.44:                               # %append_host_pointer.exit165.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_45
    jmp	.LBB1_46
.LBB1_41:
    movq	verify_assembler@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_45:                               # %bb.next.i152.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_46:                               # %append_host_pointer.exit165
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_47
# %bb.48:                               # %append_host_pointer.exit165.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_warnings@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_49:                               # %bb.next.i168
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_49
# %bb.50:                               # %append_host_pointer.exit181.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_51
    jmp	.LBB1_52
.LBB1_47:
    movq	verify_warnings@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_51:                               # %bb.next.i168.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_52:                               # %append_host_pointer.exit181
    addq	%r13, %rbx
    movq	24(%rsp), %rcx                  # 8-byte Reload
    cmpq	$5, %rcx
    jne	.LBB1_54
# %bb.53:
    movq	verify_thumb@GOTPCREL(%rip), %rax
    jmp	.LBB1_60
.LBB1_54:                               # %next.145
    movq	%rcx, %rax
    andq	$-2, %rax
    cmpq	$6, %rax
    jne	.LBB1_56
# %bb.55:
    movq	verify_power@GOTPCREL(%rip), %rax
.LBB1_60:                               # %bb.next.i184.preheader
    testq	%r12, %r12
    je	.LBB1_61
# %bb.62:                               # %bb.next.i184.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_63:                               # %bb.next.i184
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_63
# %bb.64:                               # %append_host_pointer.exit197.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_65
    jmp	.LBB1_66
.LBB1_61:
    xorl	%ecx, %ecx
.LBB1_65:                               # %bb.next.i184.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_66:                               # %append_host_pointer.exit197
    addq	%r13, %rbx
.LBB1_67:                               # %bb.cpu
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB1_75
# %bb.68:                               # %bb.next.i200.preheader
    testq	%r12, %r12
    je	.LBB1_69
# %bb.70:                               # %bb.next.i200.preheader.new
    movq	%r14, %r9
    andq	$-2, %r9
    leaq	-1(%r13), %rdx
    xorl	%eax, %eax
    movq	16(%rsp), %rcx                  # 8-byte Reload
    .p2align	4
.LBB1_71:                               # %bb.next.i200
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rsi
    xorq	$-2, %rsi
    addq	%r13, %rsi
    leaq	1(%rax), %rdi
    cmpl	$1, %r15d
    movq	%rax, %r8
    cmoveq	%rdx, %r8
    movb	%cl, (%r8,%rbx)
    cmoveq	%rsi, %rdi
    movb	%ch, (%rdi,%rbx)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rdx
    cmpq	%r9, %rax
    jne	.LBB1_71
# %bb.72:                               # %append_host_pointer.exit213.unr-lcssa
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    testb	$1, %r14b
    jne	.LBB1_73
    jmp	.LBB1_74
.LBB1_56:                               # %next.151
    movq	%rcx, %rax
    andq	$-4, %rax
    cmpq	$12, %rax
    jne	.LBB1_67
# %bb.57:                               # %bb.mips_abi
    cmpq	$14, %rcx
    jae	.LBB1_58
# %bb.59:                               # %bb.mips_abi
    movq	verify_mips@GOTPCREL(%rip), %rax
    jmp	.LBB1_60
.LBB1_69:
    xorl	%eax, %eax
.LBB1_73:                               # %bb.next.i200.epil.preheader
    movq	%rax, %rcx
    notq	%rcx
    addq	%r13, %rcx
    cmpl	$1, %r15d
    cmovneq	%rax, %rcx
    movq	16(%rsp), %rax                  # 8-byte Reload
    movb	%al, (%rcx,%rbx)
.LBB1_74:                               # %append_host_pointer.exit213
    addq	%r13, %rbx
.LBB1_75:                               # %bb.files
    testq	%r12, %r12
    je	.LBB1_76
# %bb.77:                               # %bb.files.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_output@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_78:                               # %bb.next.i216
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_78
# %bb.79:                               # %append_host_pointer.exit229.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_80
    jmp	.LBB1_81
.LBB1_76:
    movq	verify_output@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_80:                               # %bb.next.i216.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_81:                               # %append_host_pointer.exit229
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_82
# %bb.83:                               # %append_host_pointer.exit229.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_84:                               # %bb.next.i232
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r13, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_84
# %bb.85:                               # %append_host_pointer.exit245.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_86
    jmp	.LBB1_87
.LBB1_82:
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_86:                               # %bb.next.i232.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_87:                               # %append_host_pointer.exit245
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB1_88
# %bb.89:                               # %append_host_pointer.exit245.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %rsi
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    movq	8(%rsp), %rdi                   # 8-byte Reload
    .p2align	4
.LBB1_90:                               # %bb.next.i248
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rbp
    cmpl	$1, %r15d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%r9, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB1_90
# %bb.91:                               # %append_host_pointer.exit261.unr-lcssa
    testb	$1, %r14b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB1_92
    jmp	.LBB1_93
.LBB1_88:
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    movq	8(%rsp), %rdi                   # 8-byte Reload
.LBB1_92:                               # %bb.next.i248.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r15d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB1_93:                               # %append_host_pointer.exit261
    addq	%r13, %rbx
    movl	%r14d, %eax
    andl	$3, %eax
    cmpq	$4, %r13
    jae	.LBB1_95
# %bb.94:
    xorl	%ecx, %ecx
    jmp	.LBB1_98
.LBB1_95:                               # %append_host_pointer.exit261.new
    andq	$-4, %r14
    leaq	-1(%r13), %rdx
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_96:                               # %bb.next.i264
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rsi
    xorq	$-2, %rsi
    addq	%r13, %rsi
    leaq	1(%rcx), %rdi
    movq	%rcx, %r8
    xorq	$-3, %r8
    addq	%r13, %r8
    leaq	2(%rcx), %r9
    movq	%rcx, %r10
    xorq	$-4, %r10
    addq	%r13, %r10
    leaq	3(%rcx), %r11
    cmpl	$1, %r15d
    movq	%rcx, %r12
    cmoveq	%rdx, %r12
    movb	$0, (%rbx,%r12)
    cmoveq	%rsi, %rdi
    cmoveq	%r8, %r9
    movb	$0, (%rbx,%rdi)
    movb	$0, (%rbx,%r9)
    cmoveq	%r10, %r11
    movb	$0, (%rbx,%r11)
    addq	$4, %rcx
    addq	$-4, %rdx
    cmpq	%r14, %rcx
    jne	.LBB1_96
# %bb.97:                               # %append_host_pointer.exit277.unr-lcssa
    testq	%rax, %rax
    movq	8(%rsp), %rdi                   # 8-byte Reload
    je	.LBB1_100
.LBB1_98:                               # %bb.next.i264.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    .p2align	4
.LBB1_99:                               # %bb.next.i264.epil
                                        # =>This Inner Loop Header: Depth=1
    cmpl	$1, %r15d
    movq	%rcx, %rsi
    cmoveq	%rdx, %rsi
    movb	$0, (%rbx,%rsi)
    incq	%rcx
    decq	%rdx
    decq	%rax
    jne	.LBB1_99
.LBB1_100:                              # %append_host_pointer.exit277
    leaq	128(%rbp), %r9
    movq	%rbp, %rsi
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	48(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %r8
    callq	asmx_host_process@PLT
    movq	%rax, %rbx
    movq	%r15, %rdi
    callq	fclose@PLT
    testq	%rbx, %rbx
    je	.LBB1_101
.LBB1_103:                              # %bb.close_failed
    movq	%r14, %rdi
    callq	fclose@PLT
    movl	$1, %eax
    jmp	.LBB1_102
.LBB1_101:                              # %next.242
    movq	112(%rsp), %r8
    leaq	136(%rbp), %rdx
    addq	$208, %rbp
    movq	%r14, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rcx
    callq	asmx_host_validate_object@PLT
    movl	%eax, %ebx
    movq	%r14, %rdi
    callq	fclose@PLT
    orl	%ebx, %eax
.LBB1_102:                              # %common.ret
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
.LBB1_58:
    .cfi_def_cfa_offset 112
    movq	verify_mips_o32@GOTPCREL(%rip), %rax
    jmp	.LBB1_60
.Lfunc_end1:
    .size	asmx_verify_native, .Lfunc_end1-asmx_verify_native
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_codegen               # -- Begin function asmx_host_codegen
    .type	asmx_host_codegen,@function
asmx_host_codegen:                      # @asmx_host_codegen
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rdi, 64(%rsp)                  # 8-byte Spill
    movq	8(%rsi), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	16(%rsi), %rbx
    movq	48(%rsi), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	%rsi, 40(%rsp)                  # 8-byte Spill
    movq	56(%rsi), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movl	$1, %edi
    callq	htonl@PLT
    movl	%eax, %r14d
    cmpq	$1, %r12
    movq	%r12, %r13
    adcq	$0, %r13
    movq	%r13, %r15
    decq	%r15
    movq	%rbx, 56(%rsp)                  # 8-byte Spill
    je	.LBB2_4
# %bb.1:                                # %entry.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    xorl	%eax, %eax
    movq	%rbx, %rcx
    .p2align	4
.LBB2_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rax), %rbx
    cmpl	$1, %r14d
    movq	%rax, %r8
    cmoveq	%rsi, %r8
    movb	%cl, (%r8,%rbp)
    cmoveq	%rdi, %rbx
    movb	%ch, (%rbx,%rbp)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rsi
    cmpq	%rdx, %rax
    jne	.LBB2_2
# %bb.3:                                # %append_host_pointer.exit.unr-lcssa
    testb	$1, %r13b
    movq	24(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_5
    jmp	.LBB2_6
.LBB2_4:
    xorl	%eax, %eax
    movq	%rbx, %rcx
    movq	24(%rsp), %rdi                  # 8-byte Reload
.LBB2_5:                                # %bb.next.i.epil.preheader
    movq	%rax, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rax, %rdx
    movb	%cl, (%rdx,%rbp)
.LBB2_6:                                # %append_host_pointer.exit
    leaq	(%r12,%rbp), %rbx
    testq	%r15, %r15
    movq	%rbp, (%rsp)                    # 8-byte Spill
    je	.LBB2_10
# %bb.7:                                # %append_host_pointer.exit.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_no_config@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_8:                                # %bb.next.i119
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r12, %r9
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%r9, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_8
# %bb.9:                                # %append_host_pointer.exit132.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_11
    jmp	.LBB2_12
.LBB2_10:
    movq	verify_no_config@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_11:                               # %bb.next.i119.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_12:                               # %append_host_pointer.exit132
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_16
# %bb.13:                               # %append_host_pointer.exit132.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_target@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_14:                               # %bb.next.i135
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r12, %r9
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%r9, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_14
# %bb.15:                               # %append_host_pointer.exit148.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_17
    jmp	.LBB2_18
.LBB2_16:
    movq	verify_target@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_17:                               # %bb.next.i135.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_18:                               # %append_host_pointer.exit148
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_22
# %bb.19:                               # %append_host_pointer.exit148.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    xorl	%eax, %eax
    movq	16(%rsp), %rcx                  # 8-byte Reload
    .p2align	4
.LBB2_20:                               # %bb.next.i151
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r9
    xorq	$-2, %r9
    addq	%r12, %r9
    leaq	1(%rax), %rbp
    cmpl	$1, %r14d
    movq	%rax, %r8
    cmoveq	%rsi, %r8
    movb	%cl, (%r8,%rbx)
    cmoveq	%r9, %rbp
    movb	%ch, (%rbp,%rbx)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rsi
    cmpq	%rdx, %rax
    jne	.LBB2_20
# %bb.21:                               # %append_host_pointer.exit164.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_23
    jmp	.LBB2_24
.LBB2_22:
    xorl	%eax, %eax
    movq	16(%rsp), %rcx                  # 8-byte Reload
.LBB2_23:                               # %bb.next.i151.epil.preheader
    movq	%rax, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rax, %rdx
    movb	%cl, (%rdx,%rbx)
.LBB2_24:                               # %append_host_pointer.exit164
    addq	%r12, %rbx
    movq	output_object_mode@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_28
# %bb.25:                               # %bb.next.i199.preheader
    testq	%r15, %r15
    movq	40(%rsp), %r9                   # 8-byte Reload
    je	.LBB2_32
# %bb.26:                               # %bb.next.i199.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_object@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_27:                               # %bb.next.i199
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_27
    jmp	.LBB2_39
.LBB2_28:                               # %bb.next.i167.preheader
    testq	%r15, %r15
    je	.LBB2_33
# %bb.29:                               # %bb.next.i167.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_assembly@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    movq	24(%rsp), %rdi                  # 8-byte Reload
    .p2align	4
.LBB2_30:                               # %bb.next.i167
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r12, %r9
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%r9, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_30
# %bb.31:                               # %append_host_pointer.exit180.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_34
    jmp	.LBB2_35
.LBB2_32:
    movq	verify_object@GOTPCREL(%rip), %rax
    jmp	.LBB2_43
.LBB2_33:
    movq	output_assembly@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    movq	24(%rsp), %rdi                  # 8-byte Reload
.LBB2_34:                               # %bb.next.i167.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_35:                               # %append_host_pointer.exit180
    addq	%r12, %rbx
    movq	output_ir_mode@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_40
# %bb.36:                               # %bb.next.i183.preheader
    testq	%r15, %r15
    movq	40(%rsp), %r9                   # 8-byte Reload
    je	.LBB2_42
# %bb.37:                               # %bb.next.i183.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_llvm@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_38:                               # %bb.next.i183
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_38
.LBB2_39:                               # %append_host_pointer.exit212.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_44
    jmp	.LBB2_45
.LBB2_40:
    movq	40(%rsp), %r9                   # 8-byte Reload
    testq	%r15, %r15
    jne	.LBB2_46
.LBB2_41:
    movq	verify_language@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    jmp	.LBB2_49
.LBB2_42:
    movq	output_llvm@GOTPCREL(%rip), %rax
.LBB2_43:                               # %bb.next.i199.epil.preheader
    xorl	%ecx, %ecx
.LBB2_44:                               # %bb.next.i199.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_45:                               # %append_host_pointer.exit212
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_41
.LBB2_46:                               # %bb.flags.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_language@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_47:                               # %bb.next.i215
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_47
# %bb.48:                               # %append_host_pointer.exit228.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    je	.LBB2_50
.LBB2_49:                               # %bb.next.i215.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_50:                               # %append_host_pointer.exit228
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_54
# %bb.51:                               # %append_host_pointer.exit228.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_ir_mode@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_52:                               # %bb.next.i231
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_52
# %bb.53:                               # %append_host_pointer.exit244.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_55
    jmp	.LBB2_56
.LBB2_54:
    movq	output_ir_mode@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_55:                               # %bb.next.i231.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_56:                               # %append_host_pointer.exit244
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_60
# %bb.57:                               # %append_host_pointer.exit244.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_optimization@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_58:                               # %bb.next.i247
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_58
# %bb.59:                               # %append_host_pointer.exit260.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_61
    jmp	.LBB2_62
.LBB2_60:
    movq	output_optimization@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_61:                               # %bb.next.i247.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_62:                               # %append_host_pointer.exit260
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_66
# %bb.63:                               # %append_host_pointer.exit260.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_warning@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_64:                               # %bb.next.i263
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_64
# %bb.65:                               # %append_host_pointer.exit276.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_67
    jmp	.LBB2_68
.LBB2_66:
    movq	output_warning@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_67:                               # %bb.next.i263.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_68:                               # %append_host_pointer.exit276
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_72
# %bb.69:                               # %append_host_pointer.exit276.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_significance@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_70:                               # %bb.next.i279
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_70
# %bb.71:                               # %append_host_pointer.exit292.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_73
    jmp	.LBB2_74
.LBB2_72:
    movq	output_significance@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_73:                               # %bb.next.i279.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_74:                               # %append_host_pointer.exit292
    addq	%r12, %rbx
    testq	%r15, %r15
    movq	%r13, 8(%rsp)                   # 8-byte Spill
    je	.LBB2_78
# %bb.75:                               # %append_host_pointer.exit292.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_identification@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_76:                               # %bb.next.i295
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_76
# %bb.77:                               # %append_host_pointer.exit308.unr-lcssa
    movq	%r15, %r13
    testb	$1, 8(%rsp)                     # 1-byte Folded Reload
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_79
    jmp	.LBB2_80
.LBB2_78:
    movq	%r15, %r13
    movq	output_identification@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_79:                               # %bb.next.i295.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_80:                               # %append_host_pointer.exit308
    addq	%r12, %rbx
    cmpb	$0, 105(%r9)
    je	.LBB2_88
# %bb.81:                               # %next.434
    movq	output_aarch64@GOTPCREL(%rip), %rsi
    movl	$7, %edx
    movq	16(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB2_84
# %bb.82:                               # %next.443
    movq	output_arm64@GOTPCREL(%rip), %rsi
    movl	$5, %edx
    movq	%r15, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB2_84
# %bb.83:
    movq	%r15, %rdi
    jmp	.LBB2_89
.LBB2_84:                               # %bb.next.i311.preheader
    movq	%r13, %r15
    testq	%r13, %r13
    je	.LBB2_90
# %bb.85:                               # %bb.next.i311.preheader.new
    movq	8(%rsp), %r13                   # 8-byte Reload
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_atomic_inline@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_86:                               # %bb.next.i311
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_86
# %bb.87:                               # %append_host_pointer.exit324.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_91
    jmp	.LBB2_92
.LBB2_88:
    movq	16(%rsp), %rdi                  # 8-byte Reload
.LBB2_89:                               # %bb.target_class
    movq	%r13, %r15
    movq	8(%rsp), %r13                   # 8-byte Reload
    jmp	.LBB2_93
.LBB2_90:
    movq	output_atomic_inline@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    movq	8(%rsp), %r13                   # 8-byte Reload
.LBB2_91:                               # %bb.next.i311.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_92:                               # %append_host_pointer.exit324
    addq	%r12, %rbx
    movq	16(%rsp), %rdi                  # 8-byte Reload
.LBB2_93:                               # %bb.target_class
    callq	asmx_target_class@PLT
    cmpl	$1, %eax
    je	.LBB2_103
# %bb.94:                               # %bb.target_class
    cmpl	$2, %eax
    je	.LBB2_99
# %bb.95:                               # %bb.target_class
    cmpl	$3, %eax
    jne	.LBB2_130
# %bb.96:                               # %bb.next.i407.preheader
    testq	%r15, %r15
    je	.LBB2_126
# %bb.97:                               # %bb.next.i407.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_thumb@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_98:                               # %bb.next.i407
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_98
    jmp	.LBB2_123
.LBB2_99:                               # %bb.next.i343.preheader
    testq	%r15, %r15
    je	.LBB2_106
# %bb.100:                              # %bb.next.i343.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_mips@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_101:                              # %bb.next.i343
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_101
# %bb.102:                              # %append_host_pointer.exit356.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_107
    jmp	.LBB2_108
.LBB2_103:                              # %bb.next.i327.preheader
    testq	%r15, %r15
    je	.LBB2_125
# %bb.104:                              # %bb.next.i327.preheader.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_power@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_105:                              # %bb.next.i327
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_105
    jmp	.LBB2_123
.LBB2_106:
    movq	verify_mips@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_107:                              # %bb.next.i343.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_108:                              # %append_host_pointer.exit356
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_112
# %bb.109:                              # %append_host_pointer.exit356.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_mips_calls@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_110:                              # %bb.next.i359
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_110
# %bb.111:                              # %append_host_pointer.exit372.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_113
    jmp	.LBB2_114
.LBB2_112:
    movq	output_mips_calls@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_113:                              # %bb.next.i359.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_114:                              # %append_host_pointer.exit372
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_118
# %bb.115:                              # %append_host_pointer.exit372.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_mips_pic@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_116:                              # %bb.next.i375
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_116
# %bb.117:                              # %append_host_pointer.exit388.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_119
    jmp	.LBB2_120
.LBB2_118:
    movq	output_mips_pic@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_119:                              # %bb.next.i375.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_120:                              # %append_host_pointer.exit388
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_124
# %bb.121:                              # %append_host_pointer.exit388.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	output_mips_data@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_122:                              # %bb.next.i391
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_122
.LBB2_123:                              # %append_host_pointer.exit420.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_128
    jmp	.LBB2_129
.LBB2_124:
    movq	output_mips_data@GOTPCREL(%rip), %rax
    jmp	.LBB2_127
.LBB2_125:
    movq	verify_power@GOTPCREL(%rip), %rax
    jmp	.LBB2_127
.LBB2_126:
    movq	verify_thumb@GOTPCREL(%rip), %rax
.LBB2_127:                              # %bb.next.i407.epil.preheader
    xorl	%ecx, %ecx
.LBB2_128:                              # %bb.next.i407.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_129:                              # %append_host_pointer.exit420
    addq	%r12, %rbx
.LBB2_130:                              # %bb.cpu
    cmpq	$0, 32(%rsp)                    # 8-byte Folded Reload
    je	.LBB2_138
# %bb.131:                              # %bb.next.i423.preheader
    testq	%r15, %r15
    je	.LBB2_135
# %bb.132:                              # %bb.next.i423.preheader.new
    movq	%r13, %r9
    andq	$-2, %r9
    leaq	-1(%r12), %rdx
    xorl	%eax, %eax
    movq	32(%rsp), %rcx                  # 8-byte Reload
    .p2align	4
.LBB2_133:                              # %bb.next.i423
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rsi
    xorq	$-2, %rsi
    addq	%r12, %rsi
    leaq	1(%rax), %rdi
    cmpl	$1, %r14d
    movq	%rax, %r8
    cmoveq	%rdx, %r8
    movb	%cl, (%r8,%rbx)
    cmoveq	%rsi, %rdi
    movb	%ch, (%rdi,%rbx)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rdx
    cmpq	%r9, %rax
    jne	.LBB2_133
# %bb.134:                              # %append_host_pointer.exit436.unr-lcssa
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    testb	$1, %r13b
    jne	.LBB2_136
    jmp	.LBB2_137
.LBB2_135:
    xorl	%eax, %eax
.LBB2_136:                              # %bb.next.i423.epil.preheader
    movq	%rax, %rcx
    notq	%rcx
    addq	%r12, %rcx
    cmpl	$1, %r14d
    cmovneq	%rax, %rcx
    movq	32(%rsp), %rax                  # 8-byte Reload
    movb	%al, (%rcx,%rbx)
.LBB2_137:                              # %append_host_pointer.exit436
    addq	%r12, %rbx
.LBB2_138:                              # %bb.paths
    testq	%r15, %r15
    je	.LBB2_142
# %bb.139:                              # %bb.paths.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_140:                              # %bb.next.i439
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_140
# %bb.141:                              # %append_host_pointer.exit452.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_143
    jmp	.LBB2_144
.LBB2_142:
    movq	verify_stdio@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_143:                              # %bb.next.i439.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_144:                              # %append_host_pointer.exit452
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_148
# %bb.145:                              # %append_host_pointer.exit452.new
    movq	%r13, %rdx
    andq	$-2, %rdx
    leaq	-1(%r12), %rsi
    movq	verify_output@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_146:                              # %bb.next.i455
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rdi
    xorq	$-2, %rdi
    addq	%r12, %rdi
    leaq	1(%rcx), %rbp
    cmpl	$1, %r14d
    movq	%rcx, %r8
    cmoveq	%rsi, %r8
    movb	%al, (%r8,%rbx)
    cmoveq	%rdi, %rbp
    movb	%ah, (%rbp,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %rsi
    cmpq	%rdx, %rcx
    jne	.LBB2_146
# %bb.147:                              # %append_host_pointer.exit468.unr-lcssa
    testb	$1, %r13b
    movq	(%rsp), %rbp                    # 8-byte Reload
    jne	.LBB2_149
    jmp	.LBB2_150
.LBB2_148:
    movq	verify_output@GOTPCREL(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_149:                              # %bb.next.i455.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    cmpl	$1, %r14d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_150:                              # %append_host_pointer.exit468
    movq	48(%rsp), %rdx                  # 8-byte Reload
    testq	%rdx, %rdx
    jne	.LBB2_152
# %bb.151:                              # %append_host_pointer.exit468
    movq	verify_stdio@GOTPCREL(%rip), %rdx
.LBB2_152:                              # %append_host_pointer.exit468
    addq	%r12, %rbx
    testq	%r15, %r15
    je	.LBB2_156
# %bb.153:                              # %append_host_pointer.exit468.new
    movq	%r13, %r9
    andq	$-2, %r9
    movq	%rdx, %rcx
    leaq	-1(%r12), %rdx
    xorl	%eax, %eax
    .p2align	4
.LBB2_154:                              # %bb.next.i471
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rsi
    xorq	$-2, %rsi
    addq	%r12, %rsi
    leaq	1(%rax), %rdi
    cmpl	$1, %r14d
    movq	%rax, %r8
    cmoveq	%rdx, %r8
    movb	%cl, (%r8,%rbx)
    cmoveq	%rsi, %rdi
    movb	%ch, (%rdi,%rbx)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rdx
    cmpq	%r9, %rax
    jne	.LBB2_154
# %bb.155:                              # %append_host_pointer.exit484.unr-lcssa
    testb	$1, %r13b
    movq	%rcx, %rdx
    jne	.LBB2_157
    jmp	.LBB2_158
.LBB2_156:
    xorl	%eax, %eax
.LBB2_157:                              # %bb.next.i471.epil.preheader
    movq	%rax, %rcx
    notq	%rcx
    addq	%r12, %rcx
    cmpl	$1, %r14d
    cmovneq	%rax, %rcx
    movb	%dl, (%rcx,%rbx)
.LBB2_158:                              # %append_host_pointer.exit484
    addq	%r12, %rbx
    movl	%r13d, %eax
    andl	$3, %eax
    cmpq	$4, %r12
    jae	.LBB2_160
# %bb.159:
    xorl	%ecx, %ecx
    jmp	.LBB2_163
.LBB2_160:                              # %append_host_pointer.exit484.new
    andq	$-4, %r13
    leaq	-1(%r12), %rdx
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_161:                              # %bb.next.i487
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %rsi
    xorq	$-2, %rsi
    addq	%r12, %rsi
    leaq	1(%rcx), %rdi
    movq	%rcx, %r8
    xorq	$-3, %r8
    addq	%r12, %r8
    leaq	2(%rcx), %r9
    movq	%rcx, %r10
    xorq	$-4, %r10
    addq	%r12, %r10
    leaq	3(%rcx), %r11
    cmpl	$1, %r14d
    movq	%rcx, %r15
    cmoveq	%rdx, %r15
    movb	$0, (%rbx,%r15)
    cmoveq	%rsi, %rdi
    cmoveq	%r8, %r9
    movb	$0, (%rbx,%rdi)
    movb	$0, (%rbx,%r9)
    cmoveq	%r10, %r11
    movb	$0, (%rbx,%r11)
    addq	$4, %rcx
    addq	$-4, %rdx
    cmpq	%r13, %rcx
    jne	.LBB2_161
# %bb.162:                              # %append_host_pointer.exit500.unr-lcssa
    testq	%rax, %rax
    je	.LBB2_165
.LBB2_163:                              # %bb.next.i487.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r12, %rdx
    .p2align	4
.LBB2_164:                              # %bb.next.i487.epil
                                        # =>This Inner Loop Header: Depth=1
    cmpl	$1, %r14d
    movq	%rcx, %rsi
    cmoveq	%rdx, %rsi
    movb	$0, (%rbx,%rsi)
    incq	%rcx
    decq	%rdx
    decq	%rax
    jne	.LBB2_164
.LBB2_165:                              # %append_host_pointer.exit500
    leaq	256(%rbp), %rcx
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    movq	64(%rsp), %rdx                  # 8-byte Reload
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
    jmp	asmx_host_replace@PLT           # TAILCALL
.Lfunc_end2:
    .size	asmx_host_codegen, .Lfunc_end2-asmx_host_codegen
    .cfi_endproc
                                        # -- End function
    .type	verify_no_config,@object        # @verify_no_config
    .section	.rodata,"a",@progbits
    .globl	verify_no_config
verify_no_config:
    .asciz	"--no-default-config"
    .size	verify_no_config, 20

    .type	verify_target,@object           # @verify_target
    .globl	verify_target
verify_target:
    .asciz	"-target"
    .size	verify_target, 8

    .type	verify_object,@object           # @verify_object
    .globl	verify_object
verify_object:
    .asciz	"-c"
    .size	verify_object, 3

    .type	verify_language,@object         # @verify_language
    .globl	verify_language
verify_language:
    .asciz	"-x"
    .size	verify_language, 3

    .type	verify_assembler,@object        # @verify_assembler
    .globl	verify_assembler
verify_assembler:
    .asciz	"assembler"
    .size	verify_assembler, 10

    .type	verify_warnings,@object         # @verify_warnings
    .globl	verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"
    .size	verify_warnings, 24

    .type	verify_thumb,@object            # @verify_thumb
    .globl	verify_thumb
verify_thumb:
    .asciz	"-mthumb"
    .size	verify_thumb, 8

    .type	verify_power,@object            # @verify_power
    .globl	verify_power
verify_power:
    .asciz	"-mabi=elfv2"
    .size	verify_power, 12

    .type	verify_mips,@object             # @verify_mips
    .globl	verify_mips
verify_mips:
    .asciz	"-mabi=64"
    .size	verify_mips, 9

    .type	verify_mips_o32,@object         # @verify_mips_o32
    .globl	verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"
    .size	verify_mips_o32, 9

    .type	verify_output,@object           # @verify_output
    .globl	verify_output
verify_output:
    .asciz	"-o"
    .size	verify_output, 3

    .type	verify_stdio,@object            # @verify_stdio
    .globl	verify_stdio
verify_stdio:
    .asciz	"-"
    .size	verify_stdio, 2

    .type	verify_null,@object             # @verify_null
    .globl	verify_null
verify_null:
    .asciz	"/dev/null"
    .size	verify_null, 10

    .type	verify_write,@object            # @verify_write
    .globl	verify_write
verify_write:
    .asciz	"wb"
    .size	verify_write, 3

    .type	output_assembly,@object         # @output_assembly
    .globl	output_assembly
output_assembly:
    .asciz	"-S"
    .size	output_assembly, 3

    .type	output_llvm,@object             # @output_llvm
    .globl	output_llvm
output_llvm:
    .asciz	"-emit-llvm"
    .size	output_llvm, 11

    .type	output_object_mode,@object      # @output_object_mode
    .globl	output_object_mode
output_object_mode:
    .asciz	"obj"
    .size	output_object_mode, 4

    .type	output_ir_mode,@object          # @output_ir_mode
    .globl	output_ir_mode
output_ir_mode:
    .asciz	"ir"
    .size	output_ir_mode, 3

    .type	output_optimization,@object     # @output_optimization
    .globl	output_optimization
output_optimization:
    .asciz	"-O2"
    .size	output_optimization, 4

    .type	output_warning,@object          # @output_warning
    .globl	output_warning
output_warning:
    .asciz	"-Wno-override-module"
    .size	output_warning, 21

    .type	output_significance,@object     # @output_significance
    .globl	output_significance
output_significance:
    .asciz	"-fno-addrsig"
    .size	output_significance, 13

    .type	output_identification,@object   # @output_identification
    .globl	output_identification
output_identification:
    .asciz	"-fno-ident"
    .size	output_identification, 11

    .type	output_mips_calls,@object       # @output_mips_calls
    .globl	output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"
    .size	output_mips_calls, 14

    .type	output_mips_pic,@object         # @output_mips_pic
    .globl	output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"
    .size	output_mips_pic, 9

    .type	output_mips_data,@object        # @output_mips_data
    .globl	output_mips_data
output_mips_data:
    .asciz	"-G0"
    .size	output_mips_data, 4

    .type	output_atomic_inline,@object    # @output_atomic_inline
    .globl	output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"
    .size	output_atomic_inline, 21

    .type	output_aarch64,@object          # @output_aarch64
    .globl	output_aarch64
output_aarch64:
    .asciz	"aarch64"
    .size	output_aarch64, 8

    .type	output_arm64,@object            # @output_arm64
    .globl	output_arm64
output_arm64:
    .asciz	"arm64"
    .size	output_arm64, 6

    .section	".note.GNU-stack","",@progbits
