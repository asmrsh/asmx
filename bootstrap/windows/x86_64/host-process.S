    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	windows_quote_argument;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	windows_quote_argument          # -- Begin function windows_quote_argument
    .p2align	4
windows_quote_argument:                 # @windows_quote_argument
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    movq	%rcx, %r8
    movb	$34, (%rcx)
    movabsq	$6655295901103053916, %r9       # imm = 0x5C5C5C5C5C5C5C5C
    .p2align	4
.LBB0_1:                                # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #     Child Loop BB0_9 Depth 2
                                        #     Child Loop BB0_13 Depth 2
    movzbl	(%rdx), %r10d
    xorl	%eax, %eax
    cmpb	$92, %r10b
    jne	.LBB0_4
    .p2align	4
.LBB0_2:                                # %next.11
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    incq	%rax
    movzbl	1(%rdx), %r10d
    incq	%rdx
    cmpb	$92, %r10b
    je	.LBB0_2
.LBB0_4:                                # %bb.special
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%r11d, %r11d
    cmpb	$34, %r10b
    sete	%r11b
    testb	%r10b, %r10b
    sete	%bl
    movl	%r11d, %ecx
    orb	%bl, %cl
    shlq	%cl, %rax
    leaq	1(%r8), %rsi
    movq	%rax, %rcx
    addq	%r11, %rcx
    je	.LBB0_5
# %bb.6:                                # %next.34.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%rcx, %rdi
    andq	$7, %rdi
    je	.LBB0_7
# %bb.8:                                # %next.34.prol.preheader
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%ebx, %ebx
    .p2align	4
.LBB0_9:                                # %next.34.prol
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movb	$92, 1(%r8)
    incq	%r8
    incq	%rbx
    cmpq	%rbx, %rdi
    jne	.LBB0_9
# %bb.10:                               # %next.34.prol.loopexit.loopexit
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	1(%r8), %rsi
    subq	%rbx, %rcx
    jmp	.LBB0_11
    .p2align	4
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
    movq	%r8, %rax
    movq	%rsi, %r8
    jmp	.LBB0_15
    .p2align	4
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
                                        # implicit-def: $r8
.LBB0_11:                               # %next.34.prol.loopexit
                                        #   in Loop: Header=BB0_1 Depth=1
    addq	%rax, %r11
    decq	%r11
    movq	%r8, %rax
    movq	%rsi, %r8
    cmpq	$7, %r11
    jb	.LBB0_15
# %bb.12:                               # %next.34.preheader51
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%eax, %eax
    .p2align	4
.LBB0_13:                               # %next.34
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r9, (%rsi,%rax)
    addq	$8, %rax
    cmpq	%rax, %rcx
    jne	.LBB0_13
# %bb.14:                               # %bb.write_byte.loopexit
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	(%rsi,%rax), %r8
    addq	%rsi, %rax
    decq	%rax
.LBB0_15:                               # %bb.write_byte
                                        #   in Loop: Header=BB0_1 Depth=1
    testb	%r10b, %r10b
    je	.LBB0_17
# %bb.16:                               # %next.42
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	%r10b, (%r8)
    incq	%rdx
    jmp	.LBB0_1
.LBB0_17:                               # %bb.finish
    movb	$34, (%r8)
    addq	$2, %rax
    popq	%rbx
    popq	%rdi
    popq	%rsi
    retq
                                        # -- End function
    .def	windows_command_line;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_command_line            # -- Begin function windows_command_line
    .p2align	4
windows_command_line:                   # @windows_command_line
.seh_proc windows_command_line
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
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
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    movq	(%rcx), %rcx
    testq	%rcx, %rcx
    je	.LBB1_1
# %bb.4:                                # %next.61.preheader
    leaq	8(%rsi), %r14
    movl	$1, %edi
    xorl	%ebx, %ebx
    .p2align	4
.LBB1_6:                                # %next.61
                                        # =>This Inner Loop Header: Depth=1
    callq	strlen
    cmpq	$131072, %rax                   # imm = 0x20000
    ja	.LBB1_31
# %bb.7:                                # %next.68
                                        #   in Loop: Header=BB1_6 Depth=1
    leaq	(%rdi,%rax,2), %rdi
    addq	$3, %rdi
    cmpq	$262144, %rdi                   # imm = 0x40000
    ja	.LBB1_31
# %bb.5:                                # %bb.measure
                                        #   in Loop: Header=BB1_6 Depth=1
    movq	(%r14), %rcx
    addq	$8, %r14
    testq	%rcx, %rcx
    jne	.LBB1_6
    jmp	.LBB1_2
.LBB1_1:
    movl	$1, %edi
.LBB1_2:                                # %bb.allocate
    movq	%rdi, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB1_3
# %bb.8:                                # %next.86
    movq	%rax, %rdi
    movq	(%rsi), %rax
    movq	%rdi, %r11
    testq	%rax, %rax
    je	.LBB1_30
# %bb.9:                                # %next.92.preheader
    movabsq	$6655295901103053916, %rdx      # imm = 0x5C5C5C5C5C5C5C5C
    movq	%rsi, %r8
    movq	%rdi, %r11
    jmp	.LBB1_10
    .p2align	4
.LBB1_29:                               # %windows_quote_argument.exit
                                        #   in Loop: Header=BB1_10 Depth=1
    movb	$34, (%r9)
    addq	$2, %r11
    movq	8(%r8), %rax
    addq	$8, %r8
    testq	%rax, %rax
    je	.LBB1_30
.LBB1_10:                               # %next.92
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_13 Depth 2
                                        #       Child Loop BB1_14 Depth 3
                                        #       Child Loop BB1_21 Depth 3
                                        #       Child Loop BB1_25 Depth 3
    cmpq	%rsi, %r8
    je	.LBB1_12
# %bb.11:                               # %next.97
                                        #   in Loop: Header=BB1_10 Depth=1
    movb	$32, (%r11)
    incq	%r11
.LBB1_12:                               # %bb.encode
                                        #   in Loop: Header=BB1_10 Depth=1
    movb	$34, (%r11)
    movq	%r11, %r9
    .p2align	4
.LBB1_13:                               # %bb.next.i
                                        #   Parent Loop BB1_10 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB1_14 Depth 3
                                        #       Child Loop BB1_21 Depth 3
                                        #       Child Loop BB1_25 Depth 3
    movzbl	(%rax), %r10d
    xorl	%r11d, %r11d
    cmpb	$92, %r10b
    jne	.LBB1_16
    .p2align	4
.LBB1_14:                               # %next.11.i
                                        #   Parent Loop BB1_10 Depth=1
                                        #     Parent Loop BB1_13 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    incq	%r11
    movzbl	1(%rax), %r10d
    incq	%rax
    cmpb	$92, %r10b
    je	.LBB1_14
.LBB1_16:                               # %bb.special.i
                                        #   in Loop: Header=BB1_13 Depth=2
    xorl	%ebx, %ebx
    cmpb	$34, %r10b
    sete	%bl
    testb	%r10b, %r10b
    sete	%bpl
    movl	%ebx, %ecx
    orb	%bpl, %cl
    shlq	%cl, %r11
    leaq	1(%r9), %r14
    movq	%r11, %rcx
    addq	%rbx, %rcx
    je	.LBB1_17
# %bb.18:                               # %next.34.i.preheader
                                        #   in Loop: Header=BB1_13 Depth=2
    movq	%rcx, %r15
    andq	$7, %r15
    je	.LBB1_19
# %bb.20:                               # %next.34.i.prol.preheader
                                        #   in Loop: Header=BB1_13 Depth=2
    xorl	%r12d, %r12d
    .p2align	4
.LBB1_21:                               # %next.34.i.prol
                                        #   Parent Loop BB1_10 Depth=1
                                        #     Parent Loop BB1_13 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    movb	$92, 1(%r9)
    incq	%r9
    incq	%r12
    cmpq	%r12, %r15
    jne	.LBB1_21
# %bb.22:                               # %next.34.i.prol.loopexit.loopexit
                                        #   in Loop: Header=BB1_13 Depth=2
    leaq	1(%r9), %r14
    subq	%r12, %rcx
    jmp	.LBB1_23
    .p2align	4
.LBB1_17:                               #   in Loop: Header=BB1_13 Depth=2
    movq	%r9, %r11
    movq	%r14, %r9
    jmp	.LBB1_27
    .p2align	4
.LBB1_19:                               #   in Loop: Header=BB1_13 Depth=2
                                        # implicit-def: $r9
.LBB1_23:                               # %next.34.i.prol.loopexit
                                        #   in Loop: Header=BB1_13 Depth=2
    addq	%r11, %rbx
    decq	%rbx
    movq	%r9, %r11
    movq	%r14, %r9
    cmpq	$7, %rbx
    jb	.LBB1_27
# %bb.24:                               # %next.34.i.preheader38
                                        #   in Loop: Header=BB1_13 Depth=2
    xorl	%r11d, %r11d
    .p2align	4
.LBB1_25:                               # %next.34.i
                                        #   Parent Loop BB1_10 Depth=1
                                        #     Parent Loop BB1_13 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    movq	%rdx, (%r14,%r11)
    addq	$8, %r11
    cmpq	%r11, %rcx
    jne	.LBB1_25
# %bb.26:                               # %bb.write_byte.i.loopexit
                                        #   in Loop: Header=BB1_13 Depth=2
    leaq	(%r14,%r11), %r9
    addq	%r14, %r11
    decq	%r11
.LBB1_27:                               # %bb.write_byte.i
                                        #   in Loop: Header=BB1_13 Depth=2
    testb	%r10b, %r10b
    je	.LBB1_29
# %bb.28:                               # %next.42.i
                                        #   in Loop: Header=BB1_13 Depth=2
    movb	%r10b, (%r9)
    incq	%rax
    jmp	.LBB1_13
.LBB1_30:                               # %bb.finish
    movb	$0, (%r11)
    movq	%rdi, %rcx
    callq	asmx_windows_wide
    movq	%rax, %rbx
    movq	%rdi, %rcx
    callq	free
    jmp	.LBB1_31
.LBB1_3:
    xorl	%ebx, %ebx
.LBB1_31:                               # %common.ret
    movq	%rbx, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	windows_duplicate_stdio;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_duplicate_stdio         # -- Begin function windows_duplicate_stdio
    .p2align	4
windows_duplicate_stdio:                # @windows_duplicate_stdio
.seh_proc windows_duplicate_stdio
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rsi
    testq	%rcx, %rcx
    je	.LBB2_2
# %bb.1:                                # %next.124
    callq	fileno
    movl	%eax, %ecx
    callq	_get_osfhandle
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_6:                                # %next.137
    movl	$2, 48(%rsp)
    movl	$1, 40(%rsp)
    movl	$0, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rax, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	DuplicateHandle
    movl	%eax, %eax
    jmp	.LBB2_5
.LBB2_2:                                # %bb.standard
    movl	$-10, %ecx
    subl	%edx, %ecx
    callq	GetStdHandle
    testq	%rax, %rax
    jne	.LBB2_6
.LBB2_4:
    xorl	%eax, %eax
.LBB2_5:                                # %common.ret
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_process;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_host_process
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
    .globl	asmx_host_process
    .p2align	4
asmx_host_process:                      # @asmx_host_process
.seh_proc asmx_host_process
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
    subq	$96, %rsp
    .seh_stackalloc 96
    movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%r9, %r12
    movq	%r8, %rbx
    movq	%rdx, %rcx
    callq	windows_command_line
    testq	%rax, %rax
    je	.LBB3_1
# %bb.2:                                # %next.163
    movq	%rax, %rsi
    leaq	windows_process_storage+15(%rip), %rdi
    andq	$-16, %rdi
    movl	$136, %r8d
    movq	%rdi, %rcx
    xorl	%edx, %edx
    callq	memset
    movl	$112, (%rdi)
    movl	$256, 60(%rdi)                  # imm = 0x100
    callq	GetCurrentProcess
    movq	%rax, %r15
    testq	%rbx, %rbx
    je	.LBB3_4
# %bb.3:                                # %next.124.i
    movq	%rbx, %rcx
    callq	fileno
    movl	%eax, %ecx
    callq	_get_osfhandle
    jmp	.LBB3_5
.LBB3_1:
    movq	$-1, %r14
    jmp	.LBB3_36
.LBB3_4:                                # %bb.standard.i
    movl	$-10, %ecx
    callq	GetStdHandle
.LBB3_5:                                # %bb.duplicate.i
    leaq	80(%rdi), %rbx
    movq	$-1, %r14
    testq	%rax, %rax
    je	.LBB3_29
# %bb.6:                                # %windows_duplicate_stdio.exit
    movl	$2, 48(%rsp)
    movl	$1, 40(%rsp)
    movl	$0, 32(%rsp)
    movq	%r15, %rcx
    movq	%rax, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	DuplicateHandle
    testl	%eax, %eax
    je	.LBB3_29
# %bb.7:                                # %next.192
    testq	%r12, %r12
    je	.LBB3_9
# %bb.8:                                # %next.124.i49
    movq	%r12, %rcx
    callq	fileno
    movl	%eax, %ecx
    callq	_get_osfhandle
    testq	%rax, %rax
    jne	.LBB3_11
    jmp	.LBB3_29
.LBB3_9:                                # %bb.standard.i60
    movl	$-11, %ecx
    callq	GetStdHandle
    testq	%rax, %rax
    je	.LBB3_29
.LBB3_11:                               # %windows_duplicate_stdio.exit62
    leaq	88(%rdi), %r9
    movl	$2, 48(%rsp)
    movl	$1, 40(%rsp)
    movl	$0, 32(%rsp)
    movq	%r15, %rcx
    movq	%rax, %rdx
    movq	%r15, %r8
    callq	DuplicateHandle
    testl	%eax, %eax
    je	.LBB3_29
# %bb.12:                               # %next.204
    movq	192(%rsp), %rcx
    testq	%rcx, %rcx
    je	.LBB3_14
# %bb.13:                               # %next.124.i64
    callq	fileno
    movl	%eax, %ecx
    callq	_get_osfhandle
    testq	%rax, %rax
    jne	.LBB3_16
    jmp	.LBB3_29
.LBB3_14:                               # %bb.standard.i75
    movl	$-12, %ecx
    callq	GetStdHandle
    testq	%rax, %rax
    je	.LBB3_29
.LBB3_16:                               # %windows_duplicate_stdio.exit77
    leaq	96(%rdi), %r9
    movl	$2, 48(%rsp)
    movl	$1, 40(%rsp)
    movl	$0, 32(%rsp)
    movq	%r15, %rcx
    movq	%rax, %rdx
    movq	%r15, %r8
    callq	DuplicateHandle
    testl	%eax, %eax
    je	.LBB3_29
# %bb.17:                               # %next.216
    movq	200(%rsp), %r12
    movq	$0, (%r12)
    xorl	%ecx, %ecx
    movl	$1, %edx
    xorl	%r8d, %r8d
    movq	%r12, %r9
    callq	InitializeProcThreadAttributeList
    movq	(%r12), %rcx
    testq	%rcx, %rcx
    je	.LBB3_29
# %bb.18:                               # %next.228
    callq	malloc
    testq	%rax, %rax
    je	.LBB3_29
# %bb.19:                               # %next.233
    movq	%rax, %r15
    movq	%rax, %rcx
    movl	$1, %edx
    xorl	%r8d, %r8d
    movq	%r12, %r9
    callq	InitializeProcThreadAttributeList
    testl	%eax, %eax
    je	.LBB3_20
# %bb.21:                               # %next.242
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 104(%rdi)
    xorps	%xmm6, %xmm6
    movups	%xmm6, 40(%rsp)
    movq	$24, 32(%rsp)
    movl	$131074, %r8d                   # imm = 0x20002
    movq	%r15, %rcx
    xorl	%edx, %edx
    movq	%rbx, %r9
    callq	UpdateProcThreadAttribute
    movq	$-1, %r14
    testl	%eax, %eax
    je	.LBB3_27
# %bb.22:                               # %next.257
    leaq	112(%rdi), %rax
    movq	%rax, 72(%rsp)
    movq	%rdi, 64(%rsp)
    movups	%xmm6, 48(%rsp)
    movl	$524288, 40(%rsp)               # imm = 0x80000
    movl	$1, 32(%rsp)
    xorl	%ecx, %ecx
    movq	%rsi, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	CreateProcessW
    testl	%eax, %eax
    je	.LBB3_27
# %bb.23:                               # %next.273
    movq	120(%rdi), %rcx
    callq	CloseHandle
    movq	112(%rdi), %r13
    movq	%r13, %rcx
    movl	$-1, %edx
    callq	WaitForSingleObject
    movq	$-1, %r14
    testl	%eax, %eax
    jne	.LBB3_26
# %bb.24:                               # %next.286
    movq	%r13, %rcx
    movq	%r12, %rdx
    callq	GetExitCodeProcess
    testl	%eax, %eax
    je	.LBB3_26
# %bb.25:                               # %next.293
    movd	(%r12), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r14d
.LBB3_26:                               # %bb.release_child
    movq	%r13, %rcx
    callq	CloseHandle
.LBB3_27:                               # %bb.release_attributes
    movq	%r15, %rcx
    callq	DeleteProcThreadAttributeList
    jmp	.LBB3_28
.LBB3_20:
    movq	$-1, %r14
.LBB3_28:                               # %bb.release_list
    movq	%r15, %rcx
    callq	free
.LBB3_29:                               # %bb.release_stdio
    movq	(%rbx), %rcx
    testq	%rcx, %rcx
    je	.LBB3_31
# %bb.30:                               # %next.307
    callq	CloseHandle
.LBB3_31:                               # %bb.next_handle
    movq	88(%rdi), %rcx
    testq	%rcx, %rcx
    je	.LBB3_33
# %bb.32:                               # %next.307.1
    callq	CloseHandle
.LBB3_33:                               # %bb.next_handle.1
    movq	96(%rdi), %rcx
    testq	%rcx, %rcx
    je	.LBB3_35
# %bb.34:                               # %next.307.2
    callq	CloseHandle
.LBB3_35:                               # %bb.next_handle.2
    movq	%rsi, %rcx
    callq	free
.LBB3_36:                               # %common.ret
    movq	%r14, %rax
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$96, %rsp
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
    .def	asmx_host_replace;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_replace               # -- Begin function asmx_host_replace
    .p2align	4
asmx_host_replace:                      # @asmx_host_replace
.seh_proc asmx_host_replace
# %bb.0:                                # %entry
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%r9, 40(%rsp)
    movq	$0, 32(%rsp)
                                        # implicit-def: $rcx
    xorl	%r9d, %r9d
    callq	asmx_host_process
    cmpq	$-1, %rax
    je	.LBB4_2
# %bb.1:                                # %next.340
    movl	%eax, %ecx
    callq	_exit
.LBB4_2:                                # %bb.failed
    movl	$1, %eax
    .seh_startepilogue
    addq	$56, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .bss
    .globl	windows_process_storage         # @windows_process_storage
windows_process_storage:
    .zero	160

