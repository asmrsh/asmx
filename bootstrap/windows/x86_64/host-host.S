    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_windows_wide;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_windows_wide               # -- Begin function asmx_windows_wide
    .p2align	4
asmx_windows_wide:                      # @asmx_windows_wide
.seh_proc asmx_windows_wide
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	%rcx, %rsi
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rsi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB0_5
# %bb.1:                                # %next.10
    movl	%eax, %edi
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB0_5
# %bb.2:                                # %next.17
    movl	%edi, 40(%rsp)
    movq	%rax, %rbx
    movq	%rax, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rsi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%edi, %eax
    jne	.LBB0_4
# %bb.3:
    movq	%rbx, %rax
    jmp	.LBB0_6
.LBB0_4:                                # %next.32
    movq	%rbx, %rcx
    callq	free
.LBB0_5:                                # %common.ret
    xorl	%eax, %eax
.LBB0_6:                                # %common.ret
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	windows_utf8;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_utf8                    # -- Begin function windows_utf8
    .p2align	4
windows_utf8:                           # @windows_utf8
.seh_proc windows_utf8
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$72, %rsp
    .seh_stackalloc 72
    .seh_endprologue
    movq	%rcx, %rsi
    xorps	%xmm0, %xmm0
    movups	%xmm0, 48(%rsp)
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movq	%rsi, %r8
    movl	$-1, %r9d
    callq	WideCharToMultiByte
    testl	%eax, %eax
    je	.LBB1_4
# %bb.1:                                # %next.50
    movl	%eax, %edi
    movl	%eax, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB1_4
# %bb.2:                                # %next.55
    xorps	%xmm0, %xmm0
    movups	%xmm0, 48(%rsp)
    movl	%edi, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movq	%rsi, %r8
    movl	$-1, %r9d
    movq	%rax, %rsi
    callq	WideCharToMultiByte
    movl	%eax, %ecx
    movq	%rsi, %rax
    cmpl	%edi, %ecx
    je	.LBB1_5
# %bb.3:                                # %next.72
    movq	%rax, %rcx
    callq	free
.LBB1_4:                                # %common.ret
    xorl	%eax, %eax
.LBB1_5:                                # %common.ret
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	wmain;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function wmain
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
    .globl	wmain
    .p2align	4
wmain:                                  # @wmain
.seh_proc wmain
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
    subq	$120, %rsp
    .seh_stackalloc 120
    movapd	%xmm7, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 96
    movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%rdx, %rbx
    movl	%ecx, %esi
    movl	%ecx, %r13d
    leaq	1(%r13), %rcx
    movl	$8, %edx
    callq	calloc
    testq	%rax, %rax
    je	.LBB2_1
# %bb.2:                                # %bb.next.preheader
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movl	%esi, 76(%rsp)                  # 4-byte Spill
    testl	%esi, %esi
    je	.LBB2_10
# %bb.3:                                # %next.92.preheader
    xorl	%esi, %esi
    xorps	%xmm6, %xmm6
    movapd	.LCPI2_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movl	$1, %ebp
    .p2align	4
.LBB2_4:                                # %next.92
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %r14
    movups	%xmm6, 48(%rsp)
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movq	%r14, %r8
    movl	$-1, %r9d
    callq	WideCharToMultiByte
    testl	%eax, %eax
    je	.LBB2_5
# %bb.6:                                # %next.50.i
                                        #   in Loop: Header=BB2_4 Depth=1
    movl	%eax, %r15d
    movl	%eax, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB2_5
# %bb.7:                                # %next.55.i
                                        #   in Loop: Header=BB2_4 Depth=1
    movq	%rax, %r12
    movups	%xmm6, 48(%rsp)
    movl	%r15d, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movq	%r14, %r8
    movl	$-1, %r9d
    callq	WideCharToMultiByte
    cmpl	%r15d, %eax
    jne	.LBB2_8
# %bb.9:                                # %next.102
                                        #   in Loop: Header=BB2_4 Depth=1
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rdi)
    incq	%rsi
    addq	$8, %rdi
    addq	$8, %rbx
    cmpq	%rsi, %r13
    jne	.LBB2_4
.LBB2_10:                               # %bb.launch
    movl	76(%rsp), %ecx                  # 4-byte Reload
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movq	%rdi, %rdx
    callq	main
    movl	%eax, %ebp
    testq	%r13, %r13
    jne	.LBB2_12
    jmp	.LBB2_14
.LBB2_1:
    movl	$1, %ebp
    jmp	.LBB2_15
.LBB2_8:                                # %next.72.i
    movq	%r12, %rcx
    callq	free
.LBB2_5:
    movq	%rsi, %r13
    movq	64(%rsp), %rdi                  # 8-byte Reload
    testq	%r13, %r13
    je	.LBB2_14
.LBB2_12:                               # %next.115.preheader
    leaq	(%rdi,%r13,8), %rsi
    addq	$-8, %rsi
    .p2align	4
.LBB2_13:                               # %next.115
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %rcx
    callq	free
    addq	$-8, %rsi
    decq	%r13
    jne	.LBB2_13
.LBB2_14:                               # %bb.release_argv
    movq	%rdi, %rcx
    callq	free
.LBB2_15:                               # %common.ret
    movl	%ebp, %eax
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$120, %rsp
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
    .def	fopen;
    .scl	2;
    .type	32;
    .endef
    .globl	fopen                           # -- Begin function fopen
    .p2align	4
fopen:                                  # @fopen
.seh_proc fopen
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    leaq	windows_null_path(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    leaq	windows_null_device(%rip), %rbx
    cmoveq	%rsi, %rbx
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rbx, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB3_10
# %bb.1:                                # %next.10.i
    movl	%eax, %ebp
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB3_10
# %bb.2:                                # %next.17.i
    movq	%rax, %rsi
    movl	%ebp, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rbx, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%ebp, %eax
    jne	.LBB3_8
# %bb.3:                                # %next.147
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB3_8
# %bb.4:                                # %next.10.i9
    movl	%eax, %ebp
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB3_8
# %bb.5:                                # %next.17.i15
    movq	%rax, %rbx
    movl	%ebp, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%ebp, %eax
    jne	.LBB3_12
# %bb.6:                                # %next.152
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    callq	_wfopen
    movq	%rax, %rdi
    jmp	.LBB3_13
.LBB3_10:
    xorl	%edi, %edi
    jmp	.LBB3_11
.LBB3_8:
    xorl	%edi, %edi
.LBB3_9:                                # %common.ret.sink.split
    movq	%rsi, %rcx
    callq	free
.LBB3_11:                               # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB3_12:
    xorl	%edi, %edi
.LBB3_13:                               # %bb.release_name.sink.split
    movq	%rbx, %rcx
    callq	free
    jmp	.LBB3_9
    .seh_endproc
                                        # -- End function
    .def	stat;
    .scl	2;
    .type	32;
    .endef
    .globl	stat                            # -- Begin function stat
    .p2align	4
stat:                                   # @stat
.seh_proc stat
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$64, %rsp
    .seh_stackalloc 64
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %r14
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$-1, %edi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%r14, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB4_7
# %bb.1:                                # %next.10.i
    movl	%eax, %ebp
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB4_7
# %bb.2:                                # %next.17.i
    movq	%rax, %rbx
    movl	%ebp, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$-1, %edi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%r14, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%ebp, %eax
    jne	.LBB4_3
# %bb.4:                                # %next.171
    movq	$0, 48(%rsp)
    movl	$33554432, 40(%rsp)             # imm = 0x2000000
    movl	$3, 32(%rsp)
    movq	%rbx, %rcx
    movl	$128, %edx
    movl	$7, %r8d
    xorl	%r9d, %r9d
    callq	CreateFileW
    movq	%rax, %r14
    movq	%rbx, %rcx
    callq	free
    cmpq	$-1, %r14
    je	.LBB4_7
# %bb.5:                                # %next.186
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	GetFileInformationByHandle
    movl	%eax, %ebx
    movq	%r14, %rcx
    callq	CloseHandle
    testl	%ebx, %ebx
    je	.LBB4_7
# %bb.6:                                # %next.196
    movss	28(%rsi), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movss	44(%rsi), %xmm1                 # xmm1 = mem[0],zero,zero,zero
    movss	48(%rsi), %xmm2                 # xmm2 = mem[0],zero,zero,zero
    unpcklps	%xmm1, %xmm2                    # xmm2 = xmm2[0],xmm1[0],xmm2[1],xmm1[1]
    movlhps	%xmm2, %xmm0                    # xmm0 = xmm0[0],xmm2[0]
    movups	%xmm0, (%rsi)
    xorl	%edi, %edi
    jmp	.LBB4_7
.LBB4_3:                                # %next.32.i
    movq	%rbx, %rcx
    callq	free
.LBB4_7:                                # %common.ret
    movl	%edi, %eax
    .seh_startepilogue
    addq	$64, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	windows_make_temp;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_make_temp               # -- Begin function windows_make_temp
    .p2align	4
windows_make_temp:                      # @windows_make_temp
.seh_proc windows_make_temp
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    leaq	windows_temp_path(%rip), %rdx
    movl	$260, %ecx                      # imm = 0x104
    callq	GetTempPathW
    addl	$-260, %eax                     # imm = 0xFEFC
    cmpl	$-260, %eax                     # imm = 0xFEFC
    ja	.LBB5_3
# %bb.1:
    xorl	%eax, %eax
    jmp	.LBB5_2
.LBB5_3:                                # %next.226
    leaq	windows_temp_path(%rip), %rcx
    leaq	windows_prefix(%rip), %rdx
    leaq	windows_temp_file(%rip), %rsi
    xorl	%r8d, %r8d
    movq	%rsi, %r9
    callq	GetTempFileNameW
    movl	%eax, %ecx
    xorl	%eax, %eax
    testl	%ecx, %ecx
    cmovneq	%rsi, %rax
.LBB5_2:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	tmpfile;
    .scl	2;
    .type	32;
    .endef
    .globl	tmpfile                         # -- Begin function tmpfile
    .p2align	4
tmpfile:                                # @tmpfile
.seh_proc tmpfile
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    leaq	windows_temp_path(%rip), %rdx
    movl	$260, %ecx                      # imm = 0x104
    callq	GetTempPathW
    addl	$-260, %eax                     # imm = 0xFEFC
    cmpl	$-259, %eax                     # imm = 0xFEFD
    jb	.LBB6_8
# %bb.1:                                # %next.226.i
    leaq	windows_temp_path(%rip), %rcx
    leaq	windows_prefix(%rip), %rdx
    leaq	windows_temp_file(%rip), %r9
    xorl	%r8d, %r8d
    callq	GetTempFileNameW
    testl	%eax, %eax
    je	.LBB6_8
# %bb.2:                                # %next.245
    movq	$0, 48(%rsp)
    movl	$67109120, 40(%rsp)             # imm = 0x4000100
    movl	$3, 32(%rsp)
    leaq	windows_temp_file(%rip), %rcx
    movl	$-1073741824, %edx              # imm = 0xC0000000
    movl	$7, %r8d
    xorl	%r9d, %r9d
    callq	CreateFileW
    cmpq	$-1, %rax
    je	.LBB6_7
# %bb.3:                                # %next.258
    movq	%rax, %rdi
    movq	%rax, %rcx
    movl	$32898, %edx                    # imm = 0x8082
    callq	_open_osfhandle
    cmpl	$-1, %eax
    je	.LBB6_6
# %bb.4:                                # %next.266
    movl	%eax, %esi
    leaq	windows_temp_mode(%rip), %rdx
    movl	%eax, %ecx
    callq	fdopen
    testq	%rax, %rax
    jne	.LBB6_9
# %bb.5:                                # %next.274
    movl	%esi, %ecx
    callq	_close
    jmp	.LBB6_8
.LBB6_6:                                # %bb.discard_handle
    movq	%rdi, %rcx
    callq	CloseHandle
.LBB6_7:                                # %bb.discard_name
    leaq	windows_temp_file(%rip), %rcx
    callq	DeleteFileW
.LBB6_8:                                # %common.ret
    xorl	%eax, %eax
.LBB6_9:                                # %common.ret
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	mkdtemp;
    .scl	2;
    .type	32;
    .endef
    .globl	mkdtemp                         # -- Begin function mkdtemp
    .p2align	4
mkdtemp:                                # @mkdtemp
.seh_proc mkdtemp
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$72, %rsp
    .seh_stackalloc 72
    .seh_endprologue
    leaq	windows_temp_path(%rip), %rdx
    movl	$260, %ecx                      # imm = 0x104
    callq	GetTempPathW
    addl	$-260, %eax                     # imm = 0xFEFC
    cmpl	$-259, %eax                     # imm = 0xFEFD
    jae	.LBB7_2
.LBB7_11:
    xorl	%esi, %esi
    jmp	.LBB7_12
.LBB7_2:                                # %next.226.i
    leaq	windows_temp_path(%rip), %rcx
    leaq	windows_prefix(%rip), %rdx
    leaq	windows_temp_file(%rip), %r9
    xorl	%esi, %esi
    xorl	%r8d, %r8d
    callq	GetTempFileNameW
    testl	%eax, %eax
    je	.LBB7_12
# %bb.3:                                # %next.290
    leaq	windows_temp_file(%rip), %rcx
    callq	DeleteFileW
    testl	%eax, %eax
    je	.LBB7_11
# %bb.4:                                # %next.295
    leaq	windows_temp_file(%rip), %rcx
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	CreateDirectoryW
    testl	%eax, %eax
    je	.LBB7_12
# %bb.5:                                # %next.301
    xorps	%xmm0, %xmm0
    movups	%xmm0, 48(%rsp)
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    leaq	windows_temp_file(%rip), %r8
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movl	$-1, %r9d
    callq	WideCharToMultiByte
    testl	%eax, %eax
    je	.LBB7_10
# %bb.6:                                # %next.50.i
    movl	%eax, %esi
    movl	%eax, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB7_10
# %bb.7:                                # %next.55.i
    movq	%rax, %rdi
    xorps	%xmm0, %xmm0
    movups	%xmm0, 48(%rsp)
    movl	%esi, 40(%rsp)
    movq	%rax, 32(%rsp)
    leaq	windows_temp_file(%rip), %r8
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$128, %edx
    movl	$-1, %r9d
    callq	WideCharToMultiByte
    cmpl	%esi, %eax
    jne	.LBB7_9
# %bb.8:                                # %next.306
    movq	%rdi, %rcx
    callq	strlen
    incq	%rax
    cmpq	$1024, %rax                     # imm = 0x400
    jbe	.LBB7_13
.LBB7_9:                                # %bb.discard_directory.sink.split
    movq	%rdi, %rcx
    callq	free
.LBB7_10:                               # %bb.discard_directory
    leaq	windows_temp_file(%rip), %rcx
    callq	RemoveDirectoryW
    jmp	.LBB7_11
.LBB7_13:                               # %next.315
    leaq	windows_sdk_directory(%rip), %rsi
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%rax, %r8
    callq	memcpy
    movq	%rdi, %rcx
    callq	free
.LBB7_12:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	unlink;
    .scl	2;
    .type	32;
    .endef
    .globl	unlink                          # -- Begin function unlink
    .p2align	4
unlink:                                 # @unlink
.seh_proc unlink
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%rcx, %rdi
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$-1, %esi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB8_4
# %bb.1:                                # %next.10.i
    movl	%eax, %ebp
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB8_4
# %bb.2:                                # %next.17.i
    movq	%rax, %rbx
    movl	%ebp, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$-1, %esi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%ebp, %eax
    jne	.LBB8_3
# %bb.5:                                # %next.339
    movq	%rbx, %rcx
    callq	_wunlink
    movl	%eax, %esi
.LBB8_3:                                # %common.ret.sink.split
    movq	%rbx, %rcx
    callq	free
.LBB8_4:                                # %common.ret
    movl	%esi, %eax
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	rmdir;
    .scl	2;
    .type	32;
    .endef
    .globl	rmdir                           # -- Begin function rmdir
    .p2align	4
rmdir:                                  # @rmdir
.seh_proc rmdir
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%rcx, %rdi
    movl	$0, 40(%rsp)
    movq	$0, 32(%rsp)
    movl	$-1, %esi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    testl	%eax, %eax
    je	.LBB9_4
# %bb.1:                                # %next.10.i
    movl	%eax, %ebp
    movl	%eax, %ecx
    addq	%rcx, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB9_4
# %bb.2:                                # %next.17.i
    movq	%rax, %rbx
    movl	%ebp, 40(%rsp)
    movq	%rax, 32(%rsp)
    movl	$-1, %esi
    movl	$65001, %ecx                    # imm = 0xFDE9
    movl	$8, %edx
    movq	%rdi, %r8
    movl	$-1, %r9d
    callq	MultiByteToWideChar
    cmpl	%ebp, %eax
    jne	.LBB9_3
# %bb.5:                                # %next.353
    movq	%rbx, %rcx
    callq	_wrmdir
    movl	%eax, %esi
.LBB9_3:                                # %common.ret.sink.split
    movq	%rbx, %rcx
    callq	free
.LBB9_4:                                # %common.ret
    movl	%esi, %eax
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	getline;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function getline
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
    .text
    .globl	getline
    .p2align	4
getline:                                # @getline
.seh_proc getline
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	(%rcx), %rsi
    movq	%rsi, %r15
    testq	%rsi, %rsi
    je	.LBB10_2
# %bb.1:                                # %entry
    movq	(%rbx), %r15
.LBB10_2:                               # %entry
    xorl	%r13d, %r13d
    movapd	.LCPI10_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	$-1, %r12
    jmp	.LBB10_3
    .p2align	4
.LBB10_8:                               # %bb.append
                                        #   in Loop: Header=BB10_3 Depth=1
    movb	%bpl, (%rsi,%r13)
    incq	%r13
    cmpl	$10, %ebp
    je	.LBB10_9
.LBB10_3:                               # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    callq	fgetc
    cmpl	$-1, %eax
    je	.LBB10_10
# %bb.4:                                # %next.378
                                        #   in Loop: Header=BB10_3 Depth=1
    movl	%eax, %ebp
    leaq	2(%r13), %rax
    cmpq	%r15, %rax
    jbe	.LBB10_8
# %bb.5:                                # %next.385
                                        #   in Loop: Header=BB10_3 Depth=1
    testq	%r15, %r15
    js	.LBB10_12
# %bb.6:                                # %next.392
                                        #   in Loop: Header=BB10_3 Depth=1
    addq	%r15, %r15
    cmpq	$129, %r15
    movl	$128, %eax
    cmovbq	%rax, %r15
    movq	%rsi, %rcx
    movq	%r15, %rdx
    callq	realloc
    testq	%rax, %rax
    je	.LBB10_12
# %bb.7:                                # %next.404
                                        #   in Loop: Header=BB10_3 Depth=1
    movq	%rax, %rsi
    movd	%esi, %xmm0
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
    movq	%xmm0, (%r14)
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rbx)
    jmp	.LBB10_8
.LBB10_10:                              # %bb.eof
    testq	%r13, %r13
    je	.LBB10_11
.LBB10_9:                               # %bb.finish
    movb	$0, (%rsi,%r13)
    movq	%r13, %r12
.LBB10_12:                              # %common.ret
    movq	%r12, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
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
.LBB10_11:
    movq	$-1, %r12
    jmp	.LBB10_12
    .seh_endproc
                                        # -- End function
    .bss
    .globl	windows_temp_path               # @windows_temp_path
windows_temp_path:
    .zero	520

    .globl	windows_temp_file               # @windows_temp_file
windows_temp_file:
    .zero	520

    .globl	windows_sdk_directory           # @windows_sdk_directory
windows_sdk_directory:
    .zero	1024

    .section	.rdata,"dr"
    .globl	windows_prefix                  # @windows_prefix
windows_prefix:
    .asciz	"a\000s\000x\000\000"

    .globl	windows_temp_mode               # @windows_temp_mode
windows_temp_mode:
    .asciz	"w+b"

    .globl	windows_null_path               # @windows_null_path
windows_null_path:
    .asciz	"/dev/null"

    .globl	windows_null_device             # @windows_null_device
windows_null_device:
    .asciz	"NUL"

