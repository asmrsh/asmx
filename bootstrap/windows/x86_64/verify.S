    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	append_host_pointer;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	append_host_pointer             # -- Begin function append_host_pointer
    .p2align	4
append_host_pointer:                    # @append_host_pointer
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    movq	%r8, %rax
    cmpq	$2, %r8
    movl	$1, %r10d
    cmovaeq	%r8, %r10
    jae	.LBB0_2
# %bb.1:
    xorl	%r8d, %r8d
    jmp	.LBB0_5
.LBB0_2:                                # %entry.new
    movq	%r10, %r11
    andq	$-2, %r11
    leaq	-1(%rax), %rsi
    xorl	%r8d, %r8d
    .p2align	4
.LBB0_3:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	%r8, %rdi
    xorq	$-2, %rdi
    addq	%rax, %rdi
    leaq	1(%r8), %rbx
    testq	%r9, %r9
    movq	%rsi, %r14
    cmoveq	%r8, %r14
    movb	%dl, (%r14,%rcx)
    cmovneq	%rdi, %rbx
    movb	%dh, (%rbx,%rcx)
    shrq	$16, %rdx
    addq	$2, %r8
    addq	$-2, %rsi
    cmpq	%r11, %r8
    jne	.LBB0_3
# %bb.4:                                # %next.25.unr-lcssa
    testb	$1, %r10b
    je	.LBB0_6
.LBB0_5:                                # %bb.next.epil.preheader
    movq	%r8, %r10
    notq	%r10
    addq	%rax, %r10
    testq	%r9, %r9
    cmoveq	%r8, %r10
    movb	%dl, (%r10,%rcx)
.LBB0_6:                                # %next.25
    addq	%rcx, %rax
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    retq
                                        # -- End function
    .def	asmx_verify_native;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_verify_native              # -- Begin function asmx_verify_native
    .p2align	4
asmx_verify_native:                     # @asmx_verify_native
.seh_proc asmx_verify_native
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
    subq	$88, %rsp
    .seh_stackalloc 88
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %rsi
    movq	%rdx, %r15
    movq	%rcx, %r14
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	.LBB1_100
# %bb.1:                                # %next.44
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB1_2
# %bb.3:                                # %next.47
    movq	%rax, %rdi
    movq	%rsi, 56(%rsp)                  # 8-byte Spill
    leaq	verify_null(%rip), %rcx
    leaq	verify_write(%rip), %rdx
    callq	fopen
    testq	%rax, %rax
    je	.LBB1_101
# %bb.4:                                # %next.56
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	%r15, 48(%rsp)                  # 8-byte Spill
    movq	%r14, 72(%rsp)                  # 8-byte Spill
    movq	%rdi, 80(%rsp)                  # 8-byte Spill
    movq	200(%rsp), %r13
    movq	192(%rsp), %rbp
    movl	$1, %ecx
    callq	htonl
    movl	%eax, %r12d
    cmpq	$1, %r13
    movq	%r13, %r15
    adcq	$0, %r15
    movq	%r15, %r14
    decq	%r14
    je	.LBB1_5
# %bb.6:                                # %next.56.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    xorl	%eax, %eax
    movq	48(%rsp), %rcx                  # 8-byte Reload
    .p2align	4
.LBB1_7:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rax), %rdi
    cmpl	$1, %r12d
    movq	%rax, %r10
    cmoveq	%r8, %r10
    movb	%cl, (%r10,%rbp)
    cmoveq	%r9, %rdi
    movb	%ch, (%rdi,%rbp)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %r8
    cmpq	%rdx, %rax
    jne	.LBB1_7
# %bb.8:                                # %append_host_pointer.exit.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_9
    jmp	.LBB1_10
.LBB1_2:
    movl	$1, %eax
    jmp	.LBB1_100
.LBB1_5:
    xorl	%eax, %eax
    movq	48(%rsp), %rcx                  # 8-byte Reload
.LBB1_9:                                # %bb.next.i.epil.preheader
    movq	%rax, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rax, %rdx
    movb	%cl, (%rdx,%rbp)
.LBB1_10:                               # %append_host_pointer.exit
    movq	%r13, %rdi
    addq	%rbp, %rdi
    testq	%r14, %r14
    je	.LBB1_11
# %bb.12:                               # %append_host_pointer.exit.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_no_config(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_13:                               # %bb.next.i72
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_13
# %bb.14:                               # %append_host_pointer.exit85.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_15
    jmp	.LBB1_16
.LBB1_11:
    leaq	verify_no_config(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_15:                               # %bb.next.i72.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_16:                               # %append_host_pointer.exit85
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_17
# %bb.18:                               # %append_host_pointer.exit85.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_target(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_19:                               # %bb.next.i88
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_19
# %bb.20:                               # %append_host_pointer.exit101.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_21
    jmp	.LBB1_22
.LBB1_17:
    leaq	verify_target(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_21:                               # %bb.next.i88.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_22:                               # %append_host_pointer.exit101
    addq	%r13, %rdi
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_native_triple
    testq	%r14, %r14
    je	.LBB1_23
# %bb.24:                               # %append_host_pointer.exit101.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_25:                               # %bb.next.i104
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_25
# %bb.26:                               # %append_host_pointer.exit117.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_27
    jmp	.LBB1_28
.LBB1_23:
    xorl	%ecx, %ecx
.LBB1_27:                               # %bb.next.i104.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_28:                               # %append_host_pointer.exit117
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_29
# %bb.30:                               # %append_host_pointer.exit117.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_object(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_31:                               # %bb.next.i120
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_31
# %bb.32:                               # %append_host_pointer.exit133.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_33
    jmp	.LBB1_34
.LBB1_29:
    leaq	verify_object(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_33:                               # %bb.next.i120.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_34:                               # %append_host_pointer.exit133
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_35
# %bb.36:                               # %append_host_pointer.exit133.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_language(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_37:                               # %bb.next.i136
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_37
# %bb.38:                               # %append_host_pointer.exit149.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_39
    jmp	.LBB1_40
.LBB1_35:
    leaq	verify_language(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_39:                               # %bb.next.i136.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_40:                               # %append_host_pointer.exit149
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_41
# %bb.42:                               # %append_host_pointer.exit149.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_assembler(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_43:                               # %bb.next.i152
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_43
# %bb.44:                               # %append_host_pointer.exit165.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_45
    jmp	.LBB1_46
.LBB1_41:
    leaq	verify_assembler(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_45:                               # %bb.next.i152.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_46:                               # %append_host_pointer.exit165
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_47
# %bb.48:                               # %append_host_pointer.exit165.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_warnings(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_49:                               # %bb.next.i168
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_49
# %bb.50:                               # %append_host_pointer.exit181.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_51
    jmp	.LBB1_52
.LBB1_47:
    leaq	verify_warnings(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_51:                               # %bb.next.i168.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_52:                               # %append_host_pointer.exit181
    addq	%r13, %rdi
    movq	56(%rsp), %rcx                  # 8-byte Reload
    cmpq	$5, %rcx
    jne	.LBB1_54
# %bb.53:
    leaq	verify_thumb(%rip), %rax
    testq	%r14, %r14
    jne	.LBB1_60
    jmp	.LBB1_59
.LBB1_54:                               # %next.145
    movq	%rcx, %rax
    andq	$-2, %rax
    cmpq	$6, %rax
    jne	.LBB1_56
# %bb.55:
    leaq	verify_power(%rip), %rax
    testq	%r14, %r14
    je	.LBB1_59
.LBB1_60:                               # %bb.next.i184.preheader.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_61:                               # %bb.next.i184
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_61
# %bb.62:                               # %append_host_pointer.exit197.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_63
    jmp	.LBB1_64
.LBB1_56:                               # %next.151
    movq	%rcx, %rax
    andq	$-4, %rax
    cmpq	$12, %rax
    jne	.LBB1_65
# %bb.57:                               # %bb.mips_abi
    cmpq	$14, %rcx
    leaq	verify_mips(%rip), %rcx
    leaq	verify_mips_o32(%rip), %rax
    cmovbq	%rcx, %rax
    testq	%r14, %r14
    jne	.LBB1_60
.LBB1_59:
    xorl	%ecx, %ecx
.LBB1_63:                               # %bb.next.i184.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_64:                               # %append_host_pointer.exit197
    addq	%r13, %rdi
.LBB1_65:                               # %bb.cpu
    testq	%rbx, %rbx
    je	.LBB1_73
# %bb.66:                               # %bb.next.i200.preheader
    testq	%r14, %r14
    je	.LBB1_67
# %bb.68:                               # %bb.next.i200.preheader.new
    movq	%r15, %rcx
    andq	$-2, %rcx
    leaq	-1(%r13), %rdx
    xorl	%eax, %eax
    .p2align	4
.LBB1_69:                               # %bb.next.i200
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r8
    xorq	$-2, %r8
    addq	%r13, %r8
    leaq	1(%rax), %rsi
    cmpl	$1, %r12d
    movq	%rax, %r9
    cmoveq	%rdx, %r9
    movb	%bl, (%r9,%rdi)
    cmoveq	%r8, %rsi
    movb	%bh, (%rsi,%rdi)
    shrq	$16, %rbx
    addq	$2, %rax
    addq	$-2, %rdx
    cmpq	%rcx, %rax
    jne	.LBB1_69
# %bb.70:                               # %append_host_pointer.exit213.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_71
    jmp	.LBB1_72
.LBB1_67:
    xorl	%eax, %eax
.LBB1_71:                               # %bb.next.i200.epil.preheader
    movq	%rax, %rcx
    notq	%rcx
    addq	%r13, %rcx
    cmpl	$1, %r12d
    cmovneq	%rax, %rcx
    movb	%bl, (%rcx,%rdi)
.LBB1_72:                               # %append_host_pointer.exit213
    addq	%r13, %rdi
.LBB1_73:                               # %bb.files
    testq	%r14, %r14
    je	.LBB1_74
# %bb.75:                               # %bb.files.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_output(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_76:                               # %bb.next.i216
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_76
# %bb.77:                               # %append_host_pointer.exit229.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_78
    jmp	.LBB1_79
.LBB1_74:
    leaq	verify_output(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_78:                               # %bb.next.i216.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_79:                               # %append_host_pointer.exit229
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_80
# %bb.81:                               # %append_host_pointer.exit229.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_82:                               # %bb.next.i232
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_82
# %bb.83:                               # %append_host_pointer.exit245.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_84
    jmp	.LBB1_85
.LBB1_80:
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_84:                               # %bb.next.i232.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_85:                               # %append_host_pointer.exit245
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_86
# %bb.87:                               # %append_host_pointer.exit245.new
    movq	%r15, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_88:                               # %bb.next.i248
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rsi
    cmpl	$1, %r12d
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rdi)
    cmoveq	%r9, %rsi
    movb	%ah, (%rsi,%rdi)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB1_88
# %bb.89:                               # %append_host_pointer.exit261.unr-lcssa
    testb	$1, %r15b
    jne	.LBB1_90
    jmp	.LBB1_91
.LBB1_86:
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
.LBB1_90:                               # %bb.next.i248.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %r12d
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rdi)
.LBB1_91:                               # %append_host_pointer.exit261
    addq	%r13, %rdi
    movl	%r15d, %eax
    andl	$3, %eax
    cmpq	$4, %r13
    jae	.LBB1_93
# %bb.92:
    xorl	%ecx, %ecx
    jmp	.LBB1_96
.LBB1_93:                               # %append_host_pointer.exit261.new
    andq	$-4, %r15
    leaq	-1(%r13), %rdx
    xorl	%ecx, %ecx
    .p2align	4
.LBB1_94:                               # %bb.next.i264
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r8
    xorq	$-2, %r8
    addq	%r13, %r8
    leaq	1(%rcx), %r9
    movq	%rcx, %r10
    xorq	$-3, %r10
    addq	%r13, %r10
    leaq	2(%rcx), %r11
    movq	%rcx, %rsi
    xorq	$-4, %rsi
    addq	%r13, %rsi
    leaq	3(%rcx), %rbx
    cmpl	$1, %r12d
    movq	%rcx, %r14
    cmoveq	%rdx, %r14
    movb	$0, (%rdi,%r14)
    cmoveq	%r8, %r9
    cmoveq	%r10, %r11
    movb	$0, (%rdi,%r9)
    movb	$0, (%rdi,%r11)
    cmoveq	%rsi, %rbx
    movb	$0, (%rdi,%rbx)
    addq	$4, %rcx
    addq	$-4, %rdx
    cmpq	%r15, %rcx
    jne	.LBB1_94
# %bb.95:                               # %append_host_pointer.exit277.unr-lcssa
    testq	%rax, %rax
    je	.LBB1_98
.LBB1_96:                               # %bb.next.i264.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    .p2align	4
.LBB1_97:                               # %bb.next.i264.epil
                                        # =>This Inner Loop Header: Depth=1
    cmpl	$1, %r12d
    movq	%rcx, %r8
    cmoveq	%rdx, %r8
    movb	$0, (%rdi,%r8)
    incq	%rcx
    decq	%rdx
    decq	%rax
    jne	.LBB1_97
.LBB1_98:                               # %append_host_pointer.exit277
    leaq	128(%rbp), %rax
    movq	%rax, 40(%rsp)
    movq	64(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, 32(%rsp)
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	80(%rsp), %rdi                  # 8-byte Reload
    movq	%rdi, %r9
    callq	asmx_host_process
    movq	%rax, %rbx
    movq	%rsi, %rcx
    callq	fclose
    testq	%rbx, %rbx
    je	.LBB1_99
.LBB1_101:                              # %bb.close_failed
    movq	%rdi, %rcx
    callq	fclose
    movl	$1, %eax
    jmp	.LBB1_100
.LBB1_99:                               # %next.242
    movq	208(%rsp), %rax
    leaq	136(%rbp), %r8
    addq	$208, %rbp
    movq	%rax, 32(%rsp)
    movq	%rdi, %rcx
    movq	56(%rsp), %rdx                  # 8-byte Reload
    movq	%rbp, %r9
    callq	asmx_host_validate_object
    movl	%eax, %esi
    movq	%rdi, %rcx
    callq	fclose
    orl	%esi, %eax
.LBB1_100:                              # %common.ret
    .seh_startepilogue
    addq	$88, %rsp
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
    .def	asmx_host_codegen;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_codegen               # -- Begin function asmx_host_codegen
    .p2align	4
asmx_host_codegen:                      # @asmx_host_codegen
.seh_proc asmx_host_codegen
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
    subq	$88, %rsp
    .seh_stackalloc 88
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, 48(%rsp)                   # 8-byte Spill
    movq	%rcx, 80(%rsp)                  # 8-byte Spill
    movq	192(%rsp), %r13
    movq	8(%rdx), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	16(%rdx), %rdi
    movq	48(%rdx), %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    movq	56(%rdx), %r15
    movl	$1, %ecx
    callq	htonl
    movl	%eax, %ebp
    cmpq	$1, %r13
    movq	%r13, %r14
    adcq	$0, %r14
    movq	%r14, %r12
    decq	%r12
    movq	%rdi, 72(%rsp)                  # 8-byte Spill
    je	.LBB2_4
# %bb.1:                                # %entry.new
    movq	%r14, %rcx
    andq	$-2, %rcx
    leaq	-1(%r13), %r8
    xorl	%eax, %eax
    movq	%rdi, %rdx
    .p2align	4
.LBB2_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rax), %rbx
    cmpl	$1, %ebp
    movq	%rax, %r10
    cmoveq	%r8, %r10
    movb	%dl, (%r10,%rsi)
    cmoveq	%r9, %rbx
    movb	%dh, (%rbx,%rsi)
    shrq	$16, %rdx
    addq	$2, %rax
    addq	$-2, %r8
    cmpq	%rcx, %rax
    jne	.LBB2_2
# %bb.3:                                # %append_host_pointer.exit.unr-lcssa
    testb	$1, %r14b
    movq	%r15, %rcx
    jne	.LBB2_5
    jmp	.LBB2_6
.LBB2_4:
    xorl	%eax, %eax
    movq	%rdi, %rdx
    movq	%r15, %rcx
.LBB2_5:                                # %bb.next.i.epil.preheader
    movq	%rax, %r8
    notq	%r8
    addq	%r13, %r8
    cmpl	$1, %ebp
    cmovneq	%rax, %r8
    movb	%dl, (%r8,%rsi)
.LBB2_6:                                # %append_host_pointer.exit
    leaq	(%rsi,%r13), %rbx
    testq	%r12, %r12
    je	.LBB2_10
# %bb.7:                                # %append_host_pointer.exit.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_no_config(%rip), %rax
    xorl	%r11d, %r11d
    .p2align	4
.LBB2_8:                                # %bb.next.i119
                                        # =>This Inner Loop Header: Depth=1
    movq	%r11, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%r11), %rdi
    cmpl	$1, %ebp
    movq	%r11, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %r11
    addq	$-2, %r8
    cmpq	%rdx, %r11
    jne	.LBB2_8
# %bb.9:                                # %append_host_pointer.exit132.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_11
    jmp	.LBB2_12
.LBB2_10:
    leaq	verify_no_config(%rip), %rax
    xorl	%r11d, %r11d
.LBB2_11:                               # %bb.next.i119.epil.preheader
    movq	%r11, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%r11, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_12:                               # %append_host_pointer.exit132
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_16
# %bb.13:                               # %append_host_pointer.exit132.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_target(%rip), %rax
    xorl	%r11d, %r11d
    .p2align	4
.LBB2_14:                               # %bb.next.i135
                                        # =>This Inner Loop Header: Depth=1
    movq	%r11, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%r11), %rdi
    cmpl	$1, %ebp
    movq	%r11, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %r11
    addq	$-2, %r8
    cmpq	%rdx, %r11
    jne	.LBB2_14
# %bb.15:                               # %append_host_pointer.exit148.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_17
    jmp	.LBB2_18
.LBB2_16:
    leaq	verify_target(%rip), %rax
    xorl	%r11d, %r11d
.LBB2_17:                               # %bb.next.i135.epil.preheader
    movq	%r11, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%r11, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_18:                               # %append_host_pointer.exit148
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_22
# %bb.19:                               # %append_host_pointer.exit148.new
    movq	%r14, %r11
    andq	$-2, %r11
    leaq	-1(%r13), %r8
    xorl	%eax, %eax
    movq	40(%rsp), %rdx                  # 8-byte Reload
    .p2align	4
.LBB2_20:                               # %bb.next.i151
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rax), %rdi
    cmpl	$1, %ebp
    movq	%rax, %r10
    cmoveq	%r8, %r10
    movb	%dl, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%dh, (%rdi,%rbx)
    shrq	$16, %rdx
    addq	$2, %rax
    addq	$-2, %r8
    cmpq	%r11, %rax
    jne	.LBB2_20
# %bb.21:                               # %append_host_pointer.exit164.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_23
    jmp	.LBB2_24
.LBB2_22:
    xorl	%eax, %eax
    movq	40(%rsp), %rdx                  # 8-byte Reload
.LBB2_23:                               # %bb.next.i151.epil.preheader
    movq	%rax, %r8
    notq	%r8
    addq	%r13, %r8
    cmpl	$1, %ebp
    cmovneq	%rax, %r8
    movb	%dl, (%r8,%rbx)
.LBB2_24:                               # %append_host_pointer.exit164
    addq	%r13, %rbx
    leaq	output_object_mode(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_28
# %bb.25:                               # %bb.next.i199.preheader
    testq	%r12, %r12
    movq	56(%rsp), %r11                  # 8-byte Reload
    je	.LBB2_32
# %bb.26:                               # %bb.next.i199.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_object(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_27:                               # %bb.next.i199
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_27
    jmp	.LBB2_39
.LBB2_28:                               # %bb.next.i167.preheader
    testq	%r12, %r12
    je	.LBB2_33
# %bb.29:                               # %bb.next.i167.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_assembly(%rip), %rax
    xorl	%r11d, %r11d
    .p2align	4
.LBB2_30:                               # %bb.next.i167
                                        # =>This Inner Loop Header: Depth=1
    movq	%r11, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%r11), %rdi
    cmpl	$1, %ebp
    movq	%r11, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %r11
    addq	$-2, %r8
    cmpq	%rdx, %r11
    jne	.LBB2_30
# %bb.31:                               # %append_host_pointer.exit180.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_34
    jmp	.LBB2_35
.LBB2_32:
    leaq	verify_object(%rip), %rax
    jmp	.LBB2_43
.LBB2_33:
    leaq	output_assembly(%rip), %rax
    xorl	%r11d, %r11d
.LBB2_34:                               # %bb.next.i167.epil.preheader
    movq	%r11, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%r11, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_35:                               # %append_host_pointer.exit180
    addq	%r13, %rbx
    leaq	output_ir_mode(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_40
# %bb.36:                               # %bb.next.i183.preheader
    testq	%r12, %r12
    movq	56(%rsp), %r11                  # 8-byte Reload
    je	.LBB2_42
# %bb.37:                               # %bb.next.i183.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_llvm(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_38:                               # %bb.next.i183
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_38
.LBB2_39:                               # %append_host_pointer.exit212.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_44
    jmp	.LBB2_45
.LBB2_40:
    movq	56(%rsp), %r11                  # 8-byte Reload
    testq	%r12, %r12
    jne	.LBB2_46
.LBB2_41:
    leaq	verify_language(%rip), %rax
    xorl	%ecx, %ecx
    jmp	.LBB2_49
.LBB2_42:
    leaq	output_llvm(%rip), %rax
.LBB2_43:                               # %bb.next.i199.epil.preheader
    xorl	%ecx, %ecx
.LBB2_44:                               # %bb.next.i199.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_45:                               # %append_host_pointer.exit212
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_41
.LBB2_46:                               # %bb.flags.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_language(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_47:                               # %bb.next.i215
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_47
# %bb.48:                               # %append_host_pointer.exit228.unr-lcssa
    testb	$1, %r14b
    je	.LBB2_50
.LBB2_49:                               # %bb.next.i215.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_50:                               # %append_host_pointer.exit228
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_54
# %bb.51:                               # %append_host_pointer.exit228.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_ir_mode(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_52:                               # %bb.next.i231
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_52
# %bb.53:                               # %append_host_pointer.exit244.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_55
    jmp	.LBB2_56
.LBB2_54:
    leaq	output_ir_mode(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_55:                               # %bb.next.i231.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_56:                               # %append_host_pointer.exit244
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_60
# %bb.57:                               # %append_host_pointer.exit244.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_optimization(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_58:                               # %bb.next.i247
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_58
# %bb.59:                               # %append_host_pointer.exit260.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_61
    jmp	.LBB2_62
.LBB2_60:
    leaq	output_optimization(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_61:                               # %bb.next.i247.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_62:                               # %append_host_pointer.exit260
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_66
# %bb.63:                               # %append_host_pointer.exit260.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_warning(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_64:                               # %bb.next.i263
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_64
# %bb.65:                               # %append_host_pointer.exit276.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_67
    jmp	.LBB2_68
.LBB2_66:
    leaq	output_warning(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_67:                               # %bb.next.i263.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_68:                               # %append_host_pointer.exit276
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_72
# %bb.69:                               # %append_host_pointer.exit276.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_significance(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_70:                               # %bb.next.i279
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_70
# %bb.71:                               # %append_host_pointer.exit292.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_73
    jmp	.LBB2_74
.LBB2_72:
    leaq	output_significance(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_73:                               # %bb.next.i279.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_74:                               # %append_host_pointer.exit292
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_78
# %bb.75:                               # %append_host_pointer.exit292.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_identification(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_76:                               # %bb.next.i295
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_76
# %bb.77:                               # %append_host_pointer.exit308.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_79
    jmp	.LBB2_80
.LBB2_78:
    leaq	output_identification(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_79:                               # %bb.next.i295.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_80:                               # %append_host_pointer.exit308
    addq	%r13, %rbx
    cmpb	$0, 105(%r11)
    je	.LBB2_87
# %bb.81:                               # %next.434
    leaq	output_aarch64(%rip), %rdx
    movl	$7, %r8d
    movq	40(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB2_83
# %bb.82:                               # %next.443
    leaq	output_arm64(%rip), %rdx
    movl	$5, %r8d
    movq	%r15, %rcx
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB2_91
.LBB2_83:                               # %bb.next.i311.preheader
    testq	%r12, %r12
    je	.LBB2_88
# %bb.84:                               # %bb.next.i311.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_atomic_inline(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_85:                               # %bb.next.i311
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_85
# %bb.86:                               # %append_host_pointer.exit324.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_89
    jmp	.LBB2_90
.LBB2_87:
    movq	40(%rsp), %r15                  # 8-byte Reload
    jmp	.LBB2_91
.LBB2_88:
    leaq	output_atomic_inline(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_89:                               # %bb.next.i311.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_90:                               # %append_host_pointer.exit324
    addq	%r13, %rbx
.LBB2_91:                               # %bb.target_class
    movq	%r15, %rcx
    callq	asmx_target_class
    cmpl	$1, %eax
    je	.LBB2_101
# %bb.92:                               # %bb.target_class
    cmpl	$2, %eax
    movq	64(%rsp), %r11                  # 8-byte Reload
    je	.LBB2_97
# %bb.93:                               # %bb.target_class
    cmpl	$3, %eax
    jne	.LBB2_128
# %bb.94:                               # %bb.next.i407.preheader
    testq	%r12, %r12
    je	.LBB2_124
# %bb.95:                               # %bb.next.i407.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_thumb(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_96:                               # %bb.next.i407
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_96
    jmp	.LBB2_121
.LBB2_97:                               # %bb.next.i343.preheader
    testq	%r12, %r12
    je	.LBB2_104
# %bb.98:                               # %bb.next.i343.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_mips(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_99:                               # %bb.next.i343
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_99
# %bb.100:                              # %append_host_pointer.exit356.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_105
    jmp	.LBB2_106
.LBB2_101:                              # %bb.next.i327.preheader
    testq	%r12, %r12
    movq	64(%rsp), %r11                  # 8-byte Reload
    je	.LBB2_123
# %bb.102:                              # %bb.next.i327.preheader.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_power(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_103:                              # %bb.next.i327
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_103
    jmp	.LBB2_121
.LBB2_104:
    leaq	verify_mips(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_105:                              # %bb.next.i343.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_106:                              # %append_host_pointer.exit356
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_110
# %bb.107:                              # %append_host_pointer.exit356.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_mips_calls(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_108:                              # %bb.next.i359
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_108
# %bb.109:                              # %append_host_pointer.exit372.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_111
    jmp	.LBB2_112
.LBB2_110:
    leaq	output_mips_calls(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_111:                              # %bb.next.i359.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_112:                              # %append_host_pointer.exit372
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_116
# %bb.113:                              # %append_host_pointer.exit372.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_mips_pic(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_114:                              # %bb.next.i375
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_114
# %bb.115:                              # %append_host_pointer.exit388.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_117
    jmp	.LBB2_118
.LBB2_116:
    leaq	output_mips_pic(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_117:                              # %bb.next.i375.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_118:                              # %append_host_pointer.exit388
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_122
# %bb.119:                              # %append_host_pointer.exit388.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	output_mips_data(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_120:                              # %bb.next.i391
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_120
.LBB2_121:                              # %append_host_pointer.exit420.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_126
    jmp	.LBB2_127
.LBB2_122:
    leaq	output_mips_data(%rip), %rax
    jmp	.LBB2_125
.LBB2_123:
    leaq	verify_power(%rip), %rax
    jmp	.LBB2_125
.LBB2_124:
    leaq	verify_thumb(%rip), %rax
.LBB2_125:                              # %bb.next.i407.epil.preheader
    xorl	%ecx, %ecx
.LBB2_126:                              # %bb.next.i407.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_127:                              # %append_host_pointer.exit420
    addq	%r13, %rbx
.LBB2_128:                              # %bb.cpu
    cmpq	$0, 48(%rsp)                    # 8-byte Folded Reload
    je	.LBB2_136
# %bb.129:                              # %bb.next.i423.preheader
    testq	%r12, %r12
    je	.LBB2_133
# %bb.130:                              # %bb.next.i423.preheader.new
    movq	%r14, %r10
    andq	$-2, %r10
    leaq	-1(%r13), %rdx
    xorl	%eax, %eax
    movq	48(%rsp), %rcx                  # 8-byte Reload
    .p2align	4
.LBB2_131:                              # %bb.next.i423
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r8
    xorq	$-2, %r8
    addq	%r13, %r8
    leaq	1(%rax), %rdi
    cmpl	$1, %ebp
    movq	%rax, %r9
    cmoveq	%rdx, %r9
    movb	%cl, (%r9,%rbx)
    cmoveq	%r8, %rdi
    movb	%ch, (%rdi,%rbx)
    shrq	$16, %rcx
    addq	$2, %rax
    addq	$-2, %rdx
    cmpq	%r10, %rax
    jne	.LBB2_131
# %bb.132:                              # %append_host_pointer.exit436.unr-lcssa
    movq	%rcx, 48(%rsp)                  # 8-byte Spill
    testb	$1, %r14b
    jne	.LBB2_134
    jmp	.LBB2_135
.LBB2_133:
    xorl	%eax, %eax
.LBB2_134:                              # %bb.next.i423.epil.preheader
    movq	%rax, %rcx
    notq	%rcx
    addq	%r13, %rcx
    cmpl	$1, %ebp
    cmovneq	%rax, %rcx
    movq	48(%rsp), %rax                  # 8-byte Reload
    movb	%al, (%rcx,%rbx)
.LBB2_135:                              # %append_host_pointer.exit436
    addq	%r13, %rbx
.LBB2_136:                              # %bb.paths
    testq	%r12, %r12
    je	.LBB2_140
# %bb.137:                              # %bb.paths.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_138:                              # %bb.next.i439
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_138
# %bb.139:                              # %append_host_pointer.exit452.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_141
    jmp	.LBB2_142
.LBB2_140:
    leaq	verify_stdio(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_141:                              # %bb.next.i439.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_142:                              # %append_host_pointer.exit452
    addq	%r13, %rbx
    testq	%r12, %r12
    je	.LBB2_146
# %bb.143:                              # %append_host_pointer.exit452.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    leaq	verify_output(%rip), %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_144:                              # %bb.next.i455
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_144
# %bb.145:                              # %append_host_pointer.exit468.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_147
    jmp	.LBB2_148
.LBB2_146:
    leaq	verify_output(%rip), %rax
    xorl	%ecx, %ecx
.LBB2_147:                              # %bb.next.i455.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_148:                              # %append_host_pointer.exit468
    addq	%r13, %rbx
    testq	%r11, %r11
    leaq	verify_stdio(%rip), %rax
    cmovneq	%r11, %rax
    testq	%r12, %r12
    je	.LBB2_152
# %bb.149:                              # %append_host_pointer.exit468.new
    movq	%r14, %rdx
    andq	$-2, %rdx
    leaq	-1(%r13), %r8
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_150:                              # %bb.next.i471
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r9
    xorq	$-2, %r9
    addq	%r13, %r9
    leaq	1(%rcx), %rdi
    cmpl	$1, %ebp
    movq	%rcx, %r10
    cmoveq	%r8, %r10
    movb	%al, (%r10,%rbx)
    cmoveq	%r9, %rdi
    movb	%ah, (%rdi,%rbx)
    shrq	$16, %rax
    addq	$2, %rcx
    addq	$-2, %r8
    cmpq	%rdx, %rcx
    jne	.LBB2_150
# %bb.151:                              # %append_host_pointer.exit484.unr-lcssa
    testb	$1, %r14b
    jne	.LBB2_153
    jmp	.LBB2_154
.LBB2_152:
    xorl	%ecx, %ecx
.LBB2_153:                              # %bb.next.i471.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    cmpl	$1, %ebp
    cmovneq	%rcx, %rdx
    movb	%al, (%rdx,%rbx)
.LBB2_154:                              # %append_host_pointer.exit484
    addq	%r13, %rbx
    movl	%r14d, %eax
    andl	$3, %eax
    cmpq	$4, %r13
    jae	.LBB2_156
# %bb.155:
    xorl	%ecx, %ecx
    jmp	.LBB2_159
.LBB2_156:                              # %append_host_pointer.exit484.new
    andq	$-4, %r14
    leaq	-1(%r13), %rdx
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_157:                              # %bb.next.i487
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r8
    xorq	$-2, %r8
    addq	%r13, %r8
    leaq	1(%rcx), %r9
    movq	%rcx, %r10
    xorq	$-3, %r10
    addq	%r13, %r10
    leaq	2(%rcx), %r11
    movq	%rcx, %rdi
    xorq	$-4, %rdi
    addq	%r13, %rdi
    leaq	3(%rcx), %r15
    cmpl	$1, %ebp
    movq	%rcx, %r12
    cmoveq	%rdx, %r12
    movb	$0, (%rbx,%r12)
    cmoveq	%r8, %r9
    cmoveq	%r10, %r11
    movb	$0, (%rbx,%r9)
    movb	$0, (%rbx,%r11)
    cmoveq	%rdi, %r15
    movb	$0, (%rbx,%r15)
    addq	$4, %rcx
    addq	$-4, %rdx
    cmpq	%r14, %rcx
    jne	.LBB2_157
# %bb.158:                              # %append_host_pointer.exit500.unr-lcssa
    testq	%rax, %rax
    je	.LBB2_161
.LBB2_159:                              # %bb.next.i487.epil.preheader
    movq	%rcx, %rdx
    notq	%rdx
    addq	%r13, %rdx
    .p2align	4
.LBB2_160:                              # %bb.next.i487.epil
                                        # =>This Inner Loop Header: Depth=1
    cmpl	$1, %ebp
    movq	%rcx, %r8
    cmoveq	%rdx, %r8
    movb	$0, (%rbx,%r8)
    incq	%rcx
    decq	%rdx
    decq	%rax
    jne	.LBB2_160
.LBB2_161:                              # %append_host_pointer.exit500
    leaq	256(%rsi), %r9
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %rdx
    movq	80(%rsp), %r8                   # 8-byte Reload
    .seh_startepilogue
    addq	$88, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_host_replace               # TAILCALL
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	verify_no_config                # @verify_no_config
verify_no_config:
    .asciz	"--no-default-config"

    .globl	verify_target                   # @verify_target
verify_target:
    .asciz	"-target"

    .globl	verify_object                   # @verify_object
verify_object:
    .asciz	"-c"

    .globl	verify_language                 # @verify_language
verify_language:
    .asciz	"-x"

    .globl	verify_assembler                # @verify_assembler
verify_assembler:
    .asciz	"assembler"

    .globl	verify_warnings                 # @verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"

    .globl	verify_thumb                    # @verify_thumb
verify_thumb:
    .asciz	"-mthumb"

    .globl	verify_power                    # @verify_power
verify_power:
    .asciz	"-mabi=elfv2"

    .globl	verify_mips                     # @verify_mips
verify_mips:
    .asciz	"-mabi=64"

    .globl	verify_mips_o32                 # @verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"

    .globl	verify_output                   # @verify_output
verify_output:
    .asciz	"-o"

    .globl	verify_stdio                    # @verify_stdio
verify_stdio:
    .asciz	"-"

    .globl	verify_null                     # @verify_null
verify_null:
    .asciz	"/dev/null"

    .globl	verify_write                    # @verify_write
verify_write:
    .asciz	"wb"

    .globl	output_assembly                 # @output_assembly
output_assembly:
    .asciz	"-S"

    .globl	output_llvm                     # @output_llvm
output_llvm:
    .asciz	"-emit-llvm"

    .globl	output_object_mode              # @output_object_mode
output_object_mode:
    .asciz	"obj"

    .globl	output_ir_mode                  # @output_ir_mode
output_ir_mode:
    .asciz	"ir"

    .globl	output_optimization             # @output_optimization
output_optimization:
    .asciz	"-O2"

    .globl	output_warning                  # @output_warning
output_warning:
    .asciz	"-Wno-override-module"

    .globl	output_significance             # @output_significance
output_significance:
    .asciz	"-fno-addrsig"

    .globl	output_identification           # @output_identification
output_identification:
    .asciz	"-fno-ident"

    .globl	output_mips_calls               # @output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"

    .globl	output_mips_pic                 # @output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"

    .globl	output_mips_data                # @output_mips_data
output_mips_data:
    .asciz	"-G0"

    .globl	output_atomic_inline            # @output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"

    .globl	output_aarch64                  # @output_aarch64
output_aarch64:
    .asciz	"aarch64"

    .globl	output_arm64                    # @output_arm64
output_arm64:
    .asciz	"arm64"

