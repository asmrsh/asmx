    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_prefix_option;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_prefix_option              # -- Begin function asmx_prefix_option
    .p2align	4
asmx_prefix_option:                     # @asmx_prefix_option
.seh_proc asmx_prefix_option
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%rdx, %rcx
    callq	strlen
    movq	%rax, %rbx
    movq	%rsi, %rcx
    callq	strlen
    movq	%rax, %r14
    incq	%r14
    movq	%r14, %rcx
    addq	%rbx, %rcx
    jb	.LBB0_2
# %bb.1:                                # %next.17
    callq	malloc
    testq	%rax, %rax
    je	.LBB0_2
# %bb.4:                                # %next.22
    movq	%rax, %rcx
    movq	%rdi, %rdx
    movq	%rbx, %r8
    movq	%rax, %rdi
    callq	memcpy
    movq	%rdi, %rcx
    addq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    callq	memcpy
    movq	%rdi, %rax
    jmp	.LBB0_3
.LBB0_2:
    xorl	%eax, %eax
.LBB0_3:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_arch_flag;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_arch_flag             # -- Begin function asmx_host_arch_flag
    .p2align	4
asmx_host_arch_flag:                    # @asmx_host_arch_flag
.seh_proc asmx_host_arch_flag
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rsi
    testl	%edx, %edx
    leaq	host_march_prefix(%rip), %rax
    leaq	host_mcpu_prefix(%rip), %rdi
    cmoveq	%rax, %rdi
    movq	%rdi, %rcx
    callq	strlen
    movq	%rax, %rbx
    movq	%rsi, %rcx
    callq	strlen
    movq	%rax, %r14
    incq	%r14
    movq	%r14, %rcx
    addq	%rbx, %rcx
    jb	.LBB1_4
# %bb.2:                                # %next.17.i
    callq	malloc
    testq	%rax, %rax
    je	.LBB1_4
# %bb.3:                                # %next.22.i
    movq	%rax, %rcx
    movq	%rdi, %rdx
    movq	%rbx, %r8
    movq	%rax, %rdi
    callq	memcpy
    movq	%rdi, %rcx
    addq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    callq	memcpy
    movq	%rdi, %rax
    jmp	.LBB1_5
.LBB1_4:
    xorl	%eax, %eax
.LBB1_5:                                # %asmx_prefix_option.exit
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_stat_paths;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_stat_paths            # -- Begin function asmx_host_stat_paths
    .p2align	4
asmx_host_stat_paths:                   # @asmx_host_stat_paths
.seh_proc asmx_host_stat_paths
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
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rsi
    movq	%rdx, %r15
    movq	%r8, %rdx
    callq	stat
    movl	$-1, %ebp
    testl	%eax, %eax
    jne	.LBB2_4
# %bb.1:                                # %next.68
    movzbl	(%r14), %edx
    movzbl	1(%r14), %r13d
    movzbl	2(%r14), %ebx
    movzbl	3(%r14), %r12d
    movzbl	4(%r14), %r14d
    movq	%rsi, %rcx
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	%r13, %r8
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	%rax, %rdi
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	stat
    xorl	%ebp, %ebp
    testl	%eax, %eax
    jne	.LBB2_4
# %bb.2:                                # %next.103
    movq	%rsi, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r13, %r8
    movq	%r14, %r9
    callq	asmx_elf_word
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    jne	.LBB2_4
# %bb.3:                                # %next.117
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%r14, %r9
    callq	asmx_elf_word
    xorl	%ebp, %ebp
    cmpq	%rax, %rdi
    sete	%bpl
.LBB2_4:                                # %common.ret
    movl	%ebp, %eax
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
    .seh_endproc
                                        # -- End function
    .def	asmx_host_copy_stream;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_copy_stream           # -- Begin function asmx_host_copy_stream
    .p2align	4
asmx_host_copy_stream:                  # @asmx_host_copy_stream
.seh_proc asmx_host_copy_stream
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %r14
    movq	%rcx, %rbx
    .p2align	4
.LBB3_1:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    movl	$1, %edx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	fread
    testq	%rax, %rax
    je	.LBB3_4
# %bb.2:                                # %next.147
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	%rax, %r15
    movl	$1, %edx
    movq	%rdi, %rcx
    movq	%rax, %r8
    movq	%r14, %r9
    callq	fwrite
    cmpq	%r15, %rax
    je	.LBB3_1
# %bb.3:                                # %common.ret
    movl	$1, %eax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB3_4:                                # %bb.finished
    movq	%rbx, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	ferror                          # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_host_snapshot;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_snapshot              # -- Begin function asmx_host_snapshot
    .p2align	4
asmx_host_snapshot:                     # @asmx_host_snapshot
.seh_proc asmx_host_snapshot
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %rdi
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB4_7
# %bb.1:                                # %next.172
    movq	%rax, %rsi
    .p2align	4
.LBB4_2:                                # %bb.read.i
                                        # =>This Inner Loop Header: Depth=1
    movl	$1, %edx
    movq	%r14, %rcx
    movq	%rbx, %r8
    movq	%rdi, %r9
    callq	fread
    testq	%rax, %rax
    je	.LBB4_4
# %bb.3:                                # %next.147.i
                                        #   in Loop: Header=BB4_2 Depth=1
    movq	%rax, %r15
    movl	$1, %edx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%rsi, %r9
    callq	fwrite
    cmpq	%r15, %rax
    je	.LBB4_2
    jmp	.LBB4_6
.LBB4_4:                                # %asmx_host_copy_stream.exit
    movq	%rdi, %rcx
    callq	ferror
    testl	%eax, %eax
    jne	.LBB4_6
# %bb.5:                                # %next.183
    movq	%rsi, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    je	.LBB4_8
.LBB4_6:                                # %bb.close_output
    movq	%rsi, %rcx
    callq	fclose
.LBB4_7:                                # %common.ret
    xorl	%esi, %esi
.LBB4_8:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_host_validate_object;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_validate_object       # -- Begin function asmx_host_validate_object
    .p2align	4
asmx_host_validate_object:              # @asmx_host_validate_object
.seh_proc asmx_host_validate_object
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
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rsi
    movq	%rdx, %r14
    movq	%rcx, %r13
    xorl	%edx, %edx
    movl	$2, %r8d
    callq	fseek
    movl	$1, %ebx
    testl	%eax, %eax
    jne	.LBB5_8
# %bb.1:                                # %next.208
    movq	%r13, %rcx
    callq	ftell
    cmpq	$64, %rax
    jl	.LBB5_8
# %bb.2:                                # %next.215
    movq	%rax, %r15
    movq	%r13, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    jne	.LBB5_8
# %bb.3:                                # %next.222
    movq	%r15, %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB5_8
# %bb.4:                                # %next.227
    movq	%rax, %r12
    movl	$1, %edx
    movq	%rax, %rcx
    movq	%r15, %r8
    movq	%r13, %r9
    callq	fread
    movl	$1, %ebx
    cmpq	%r15, %rax
    jne	.LBB5_7
# %bb.5:                                # %next.240
    movq	%rdi, 32(%rsp)
    movq	%r12, %rcx
    movq	%r15, %rdx
    movq	%r14, %r8
    movq	%rsi, %r9
    callq	asmx_validate_native_elf
    testq	%rax, %rax
    je	.LBB5_7
# %bb.6:                                # %next.253
    movq	144(%rsp), %r9
    movq	%rdi, 32(%rsp)
    movq	%r12, %rcx
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_emit_native_elf_data
    movq	%rax, %rbx
.LBB5_7:                                # %bb.release
    movq	%r12, %rcx
    callq	free
.LBB5_8:                                # %common.ret
    movl	%ebx, %eax
    .seh_startepilogue
    addq	$48, %rsp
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
    .def	asmx_host_tokenize;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_host_tokenize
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
    .globl	asmx_host_tokenize
    .p2align	4
asmx_host_tokenize:                     # @asmx_host_tokenize
.seh_proc asmx_host_tokenize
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
    subq	$136, %rsp
    .seh_stackalloc 136
    movaps	%xmm10, 112(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 112
    movaps	%xmm9, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm9, 96
    movaps	%xmm8, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 80
    movaps	%xmm7, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 64
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %r12
    movq	%rdx, %rsi
    movq	%rcx, %r15
    leaq	800(%rdx), %rdi
    leaq	992(%rdx), %rbx
    xorl	%eax, %eax
    cmpq	$4, %r9
    setne	%al
    negq	%rax
    movl	$4294967295, %ebp               # imm = 0xFFFFFFFF
    orq	%rax, %rbp
    movapd	.LCPI6_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI6_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI6_2(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI6_3(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI6_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    .p2align	4
.LBB6_1:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    leaq	8(%rsi), %rdx
    movq	%r15, %r8
    callq	getline
    cmpq	%rax, %rbp
    je	.LBB6_8
# %bb.2:                                # %next.296
                                        #   in Loop: Header=BB6_1 Depth=1
    movq	%rax, %r13
    movq	9184(%rsi), %rax
    incq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    pand	%xmm8, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm8, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm9, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm9, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	%xmm10, %xmm1
    shrq	$56, %rax
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 9184(%rsi)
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 16(%rsi)
    movq	%rsi, %rcx
    xorl	%edx, %edx
    movq	%r14, %r8
    movq	240(%rsp), %r9
    callq	asmx_elf_word
    movq	%r12, 32(%rsp)
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%rbx, %r8
    movq	%rdi, %r9
    callq	asmx_scan_mode
    testq	%rax, %rax
    je	.LBB6_1
# %bb.3:                                # %next.296
    cmpq	$-1, %rax
    je	.LBB6_10
# %bb.4:                                # %next.331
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
    movq	%xmm0, 792(%rsi)
    addq	$24, %rsi
    .p2align	4
.LBB6_5:                                # %bb.resolve
                                        # =>This Inner Loop Header: Depth=1
    movzwl	(%rdi), %ecx
    addq	%rbx, %rcx
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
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
    movq	%xmm0, (%rsi)
    addq	$8, %rsi
    addq	$2, %rdi
    decq	%rax
    jne	.LBB6_5
# %bb.6:
    movl	$1, %eax
    jmp	.LBB6_7
.LBB6_8:                                # %bb.eof
    movq	%r15, %rcx
    callq	ferror
    testl	%eax, %eax
    je	.LBB6_9
.LBB6_10:                               # %bb.error
    movq	$-1, %rax
.LBB6_7:                                # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    movaps	64(%rsp), %xmm7                 # 16-byte Reload
    movaps	80(%rsp), %xmm8                 # 16-byte Reload
    movaps	96(%rsp), %xmm9                 # 16-byte Reload
    movaps	112(%rsp), %xmm10               # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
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
.LBB6_9:
    xorl	%eax, %eax
    jmp	.LBB6_7
    .seh_endproc
                                        # -- End function
    .def	asmx_host_vector_source;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_vector_source         # -- Begin function asmx_host_vector_source
    .p2align	4
asmx_host_vector_source:                # @asmx_host_vector_source
.seh_proc asmx_host_vector_source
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
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %r15
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB7_14
# %bb.1:                                # %next.374
    movq	%rax, %rsi
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    leaq	reserved_vector_name(%rip), %r12
.LBB7_2:                                # %bb.next_line
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
    movq	168(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	%r15, %rcx
    movq	%r14, %rdx
    xorl	%r8d, %r8d
    movq	160(%rsp), %r9
    callq	asmx_host_tokenize
    cmpq	$-1, %rax
    je	.LBB7_13
# %bb.3:                                # %bb.next_line
                                        #   in Loop: Header=BB7_2 Depth=1
    testq	%rax, %rax
    je	.LBB7_12
# %bb.4:                                # %next.393
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	792(%r14), %rdi
    cmpq	$1, %rdi
    movq	%rdi, %r13
    adcq	$0, %r13
    leaq	24(%r14), %rbp
    .p2align	4
.LBB7_5:                                # %bb.scan_names
                                        #   Parent Loop BB7_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rbp), %rcx
    movl	$7, %r8d
    movq	%r12, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB7_13
# %bb.6:                                # %next.408
                                        #   in Loop: Header=BB7_5 Depth=2
    addq	$8, %rbp
    decq	%r13
    jne	.LBB7_5
# %bb.7:                                # %next.415
                                        #   in Loop: Header=BB7_2 Depth=1
    leaq	24(%r14), %rax
    movq	(%rax), %rax
    cmpb	$118, (%rax)
    jne	.LBB7_10
# %bb.8:                                # %next.423
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	%rbx, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    leaq	24(%r14), %r8
    movq	%rdi, %r9
    callq	asmx_vector_expand
    testq	%rax, %rax
    je	.LBB7_10
# %bb.9:                                # %next.434
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    jne	.LBB7_2
    jmp	.LBB7_13
    .p2align	4
.LBB7_10:                               # %bb.copy
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	%r14, %rcx
    xorl	%edx, %edx
    movq	160(%rsp), %r8
    movq	168(%rsp), %r9
    callq	asmx_elf_word
    movq	16(%r14), %r13
    movl	$1, %edx
    movq	%rax, %rcx
    movq	%r13, %r8
    movq	%rsi, %r9
    callq	fwrite
    cmpq	%rax, %r13
    je	.LBB7_2
    jmp	.LBB7_13
.LBB7_12:                               # %bb.finish
    movq	%rsi, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    je	.LBB7_15
.LBB7_13:                               # %bb.close_output
    movq	%rsi, %rcx
    callq	fclose
.LBB7_14:                               # %common.ret
    xorl	%esi, %esi
.LBB7_15:                               # %common.ret
    movq	%rsi, %rax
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
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	reserved_vector_name            # @reserved_vector_name
reserved_vector_name:
    .asciz	"__asmx_"

    .globl	host_march_prefix               # @host_march_prefix
host_march_prefix:
    .asciz	"-march="

    .globl	host_mcpu_prefix                # @host_mcpu_prefix
host_mcpu_prefix:
    .asciz	"-mcpu="

