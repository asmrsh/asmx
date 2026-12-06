    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	sdk_append_flags;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sdk_append_flags                # -- Begin function sdk_append_flags
    .p2align	4
sdk_append_flags:                       # @sdk_append_flags
.seh_proc sdk_append_flags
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
    movq	%rcx, %rbx
    cmpb	$0, (%rdx)
    je	.LBB0_3
# %bb.1:                                # %next.7.preheader
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %r14
    movq	%rdx, %r15
    .p2align	4
.LBB0_2:                                # %next.7
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	append_host_pointer
    movq	%rax, %rbx
    movq	%r15, %rcx
    callq	strlen
    leaq	(%r14,%rax), %r15
    incq	%r15
    cmpb	$0, 1(%r14,%rax)
    movq	%r15, %r14
    jne	.LBB0_2
.LBB0_3:                                # %bb.done
    movq	%rbx, %rax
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
    .def	sdk_run;
    .scl	2;
    .type	32;
    .endef
    .globl	sdk_run                         # -- Begin function sdk_run
    .p2align	4
sdk_run:                                # @sdk_run
.seh_proc sdk_run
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
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	128(%rsp), %r15
    leaq	sdk_quiet(%rip), %rcx
    callq	getenv
    testq	%rax, %rax
    je	.LBB1_1
# %bb.2:                                # %next.37
    leaq	sdk_null(%rip), %rcx
    leaq	sdk_write(%rip), %rdx
    callq	fopen
    testq	%rax, %rax
    je	.LBB1_4
# %bb.3:                                # %bb.run
    movq	%r15, 40(%rsp)
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    movq	%rax, %rsi
    callq	asmx_host_process
    movq	%rax, %rdi
    movq	%rsi, %rcx
    callq	fclose
    movq	%rdi, %rax
    jmp	.LBB1_5
.LBB1_1:                                # %bb.run.thread
    movq	%r15, 40(%rsp)
    movq	$0, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_host_process
    jmp	.LBB1_5
.LBB1_4:                                # %common.ret
    movl	$1, %eax
.LBB1_5:                                # %common.ret
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	sdk_emit_files;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
sdk_emit_files:                         # @sdk_emit_files
.seh_proc sdk_emit_files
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movd	%ecx, %xmm6
    movq	%rcx, %xmm0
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
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movq	%xmm6, 8(%r8)
    leaq	sdk_path(%rip), %rdx
    leaq	sdk_names(%rip), %r15
    movq	%rdi, %rcx
    movq	%r15, %r9
    callq	asmx_render
    leaq	sdk_write(%rip), %rdx
    movq	%rdi, %rcx
    callq	fopen
    testq	%rax, %rax
    je	.LBB2_1
# %bb.2:                                # %next.103
    movq	%rax, %r13
    movq	176(%rsp), %r12
    movl	$8, %r8d
    movq	%rbx, %rcx
    xorl	%edx, %edx
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %r14
    movl	$8, %edx
    movl	$8, %r8d
    movq	%rbx, %rcx
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %rbp
    movl	$1, %r12d
    movl	$1, %edx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%r13, %r9
    callq	fwrite
    movq	%rax, %r14
    movq	%r13, %rcx
    callq	fclose
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.3:                                # %next.103
    cmpq	%r14, %rbp
    jne	.LBB2_11
# %bb.4:                                # %next.140
    movq	%r15, %rcx
    callq	strlen
    movq	%rax, %r13
    leaq	(%rax,%r15), %r9
    incq	%r9
    leaq	1024(%rdi), %r14
    movq	%xmm6, 8(%rsi)
    leaq	sdk_path(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    callq	asmx_render
    leaq	sdk_write(%rip), %rdx
    movq	%r14, %rcx
    callq	fopen
    testq	%rax, %rax
    je	.LBB2_11
# %bb.5:                                # %next.103.1
    movq	%rax, %rbp
    movq	%r13, 32(%rsp)                  # 8-byte Spill
    leaq	16(%rbx), %r14
    movl	$8, %r8d
    movq	%r14, %rcx
    xorl	%edx, %edx
    movq	176(%rsp), %r12
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %r13
    movl	$8, %edx
    movl	$8, %r8d
    movq	%r14, %rcx
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %r14
    movl	$1, %r12d
    movl	$1, %edx
    movq	%r13, %rcx
    movq	%rax, %r8
    movq	%rbp, %r9
    callq	fwrite
    movq	%rax, %r13
    movq	%rbp, %rcx
    callq	fclose
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.6:                                # %next.103.1
    cmpq	%r13, %r14
    jne	.LBB2_11
# %bb.7:                                # %next.140.1
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	strlen
    addq	32(%rsp), %r15                  # 8-byte Folded Reload
    addq	%rax, %r15
    addq	$2, %r15
    leaq	2048(%rdi), %r14
    movq	%xmm6, 8(%rsi)
    leaq	sdk_path(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_render
    leaq	sdk_write(%rip), %rdx
    movq	%r14, %rcx
    callq	fopen
    testq	%rax, %rax
    je	.LBB2_11
# %bb.8:                                # %next.103.2
    movq	%rax, %r13
    addq	$32, %rbx
    movl	$8, %r8d
    movq	%rbx, %rcx
    xorl	%edx, %edx
    movq	176(%rsp), %r12
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %r14
    movl	$8, %edx
    movl	$8, %r8d
    movq	%rbx, %rcx
    movq	%r12, %r9
    callq	asmx_elf_word
    movq	%rax, %rbx
    movl	$1, %r12d
    movl	$1, %edx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%r13, %r9
    callq	fwrite
    movq	%rax, %r14
    movq	%r13, %rcx
    callq	fclose
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.9:                                # %next.103.2
    cmpq	%r14, %rbx
    jne	.LBB2_11
# %bb.10:                               # %next.140.2
    movq	%r15, %rcx
    callq	strlen
    leaq	(%r15,%rax), %r9
    incq	%r9
    addq	$3072, %rdi                     # imm = 0xC00
    movq	%xmm6, 8(%rsi)
    leaq	sdk_path(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    xorl	%r12d, %r12d
    jmp	.LBB2_11
.LBB2_1:
    movl	$1, %r12d
.LBB2_11:                               # %common.ret
    movq	%r12, %rax
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
    .def	sdk_compile;
    .scl	2;
    .type	32;
    .endef
    .globl	sdk_compile                     # -- Begin function sdk_compile
    .p2align	4
sdk_compile:                            # @sdk_compile
.seh_proc sdk_compile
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
    subq	$72, %rsp
    .seh_stackalloc 72
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %r13
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movq	%rcx, %rdi
    movq	184(%rsp), %rbx
    movq	176(%rsp), %r14
    movq	8(%rcx), %r15
    movq	16(%rcx), %rdx
    movq	%r9, %rcx
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    leaq	sdk_no_config(%rip), %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    leaq	sdk_target(%rip), %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rcx
    movq	%r15, %rdx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rbp
    leaq	sdk_base_flags(%rip), %r15
    movq	%r15, %r12
    .p2align	4
.LBB3_1:                                # %next.7.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rcx
    movq	%r12, %rdx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rbp
    movq	%r15, %rcx
    callq	strlen
    leaq	(%r12,%rax), %r15
    incq	%r15
    cmpb	$0, 1(%r12,%rax)
    movq	%r15, %r12
    jne	.LBB3_1
# %bb.2:                                # %sdk_append_flags.exit
    movq	40(%rdi), %rcx
    testq	%rcx, %rcx
    je	.LBB3_3
# %bb.4:                                # %next.216
    leaq	sdk_sysroot(%rip), %rdx
    callq	asmx_prefix_option
    testq	%rax, %rax
    je	.LBB3_5
# %bb.6:                                # %next.224
    movq	%rax, %r12
    movq	%rbp, %rcx
    movq	%rax, %rdx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rbp
    jmp	.LBB3_7
.LBB3_3:
    xorl	%r12d, %r12d
.LBB3_7:                                # %bb.abi
    movzbl	104(%rdi), %eax
    cmpl	$1, %eax
    je	.LBB3_8
# %bb.9:                                # %bb.abi
    cmpl	$3, %eax
    je	.LBB3_12
# %bb.10:                               # %bb.abi
    cmpl	$2, %eax
    jne	.LBB3_14
# %bb.11:                               # %bb.mips
    leaq	sdk_mips(%rip), %rdx
    jmp	.LBB3_13
.LBB3_5:
    movl	$1, %esi
    jmp	.LBB3_24
.LBB3_12:                               # %bb.thumb
    leaq	sdk_thumb(%rip), %rdx
    jmp	.LBB3_13
.LBB3_8:
    leaq	sdk_power(%rip), %rdx
.LBB3_13:                               # %bb.append_abi
    movq	%rbp, %rcx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rbp
.LBB3_14:                               # %bb.defines
    shrq	$13, %r13
    leaq	sdk_defines(%rip), %rdi
    movl	$13, %r15d
    jmp	.LBB3_15
    .p2align	4
.LBB3_17:                               # %bb.advance
                                        #   in Loop: Header=BB3_15 Depth=1
    movq	%rdi, %rcx
    callq	strlen
    addq	%rax, %rdi
    incq	%rdi
    shrq	%r13
    decq	%r15
    je	.LBB3_18
.LBB3_15:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    testb	$1, %r13b
    je	.LBB3_17
# %bb.16:                               # %next.259
                                        #   in Loop: Header=BB3_15 Depth=1
    movq	%rbp, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rbp
    jmp	.LBB3_17
.LBB3_18:                               # %bb.compile
    leaq	sdk_output(%rip), %rdx
    movq	%rbp, %rcx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	64(%rsp), %rdi                  # 8-byte Reload
    leaq	3072(%rdi), %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    movq	%rax, %rcx
    xorl	%edx, %edx
    movq	%r14, %r8
    movq	%rbx, %r9
    callq	append_host_pointer
    leaq	sdk_quiet(%rip), %rcx
    callq	getenv
    testq	%rax, %rax
    je	.LBB3_19
# %bb.20:                               # %next.37.i
    leaq	sdk_null(%rip), %rcx
    leaq	sdk_write(%rip), %rdx
    callq	fopen
    testq	%rax, %rax
    je	.LBB3_21
# %bb.22:                               # %bb.run.i
    leaq	448(%rsi), %rcx
    movq	%rcx, 40(%rsp)
    movq	%rax, 32(%rsp)
    movq	56(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    movq	%rax, %rdi
    callq	asmx_host_process
    movq	%rax, %rsi
    movq	%rdi, %rcx
    callq	fclose
    jmp	.LBB3_23
.LBB3_19:                               # %bb.run.thread.i
    leaq	448(%rsi), %rax
    movq	%rax, 40(%rsp)
    movq	$0, 32(%rsp)
    movq	56(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_host_process
    movq	%rax, %rsi
    jmp	.LBB3_23
.LBB3_21:
    movl	$1, %esi
.LBB3_23:                               # %sdk_run.exit
    movq	%r12, %rcx
    callq	free
.LBB3_24:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$72, %rsp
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
    .def	sdk_validate_imports;
    .scl	2;
    .type	32;
    .endef
    .globl	sdk_validate_imports            # -- Begin function sdk_validate_imports
    .p2align	4
sdk_validate_imports:                   # @sdk_validate_imports
.seh_proc sdk_validate_imports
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rbx
    leaq	sdk_read(%rip), %rdx
    callq	fopen
    testq	%rax, %rax
    je	.LBB4_1
# %bb.2:                                # %bb.next.preheader
    movq	%rax, %rsi
    movq	%rdi, %rcx
    movl	$8192, %edx                     # imm = 0x2000
    movq	%rax, %r8
    callq	fgets
    testq	%rax, %rax
    je	.LBB4_11
# %bb.3:                                # %next.351.preheader
    movq	%rax, %r13
    leaq	sdk_external(%rip), %r14
    leaq	sdk_symbol_end(%rip), %r15
    leaq	sdk_declare(%rip), %r12
    jmp	.LBB4_4
    .p2align	4
.LBB4_9:                                # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$8, %r8d
    movq	%r13, %rcx
    movq	%r12, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB4_6
.LBB4_10:                               # %bb.next.backedge
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rdi, %rcx
    movl	$8192, %edx                     # imm = 0x2000
    movq	%rsi, %r8
    callq	fgets
    movq	%rax, %r13
    testq	%rax, %rax
    je	.LBB4_11
.LBB4_4:                                # %next.351
                                        # =>This Inner Loop Header: Depth=1
    cmpb	$64, (%r13)
    jne	.LBB4_9
# %bb.5:                                # %next.357
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rcx
    movq	%r14, %rdx
    callq	strstr
    testq	%rax, %rax
    je	.LBB4_10
.LBB4_6:                                # %bb.name
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rcx
    movl	$64, %edx
    callq	strchr
    testq	%rax, %rax
    je	.LBB4_10
# %bb.7:                                # %next.380
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r13
    movq	%rax, %rbp
    incq	%r13
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	strcspn
    movb	$0, 1(%rbp,%rax)
    movq	%r13, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB4_10
# %bb.8:
    movl	$1, %edi
    jmp	.LBB4_12
.LBB4_11:                               # %bb.eof
    movq	%rsi, %rcx
    callq	ferror
    movl	%eax, %edi
.LBB4_12:                               # %bb.close
    movq	%rsi, %rcx
    callq	fclose
    movl	%eax, %eax
    orq	%rdi, %rax
    jmp	.LBB4_13
.LBB4_1:
    movl	$1, %eax
.LBB4_13:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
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
    .def	asmx_link_sdk;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_link_sdk:                          # @asmx_link_sdk
.seh_proc asmx_link_sdk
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
    subq	$72, %rsp
    .seh_stackalloc 72
    .seh_endprologue
    movq	%r9, %r12
    movq	%r8, %r14
    movq	%rdx, %rbx
    movq	%rcx, %r13
    movq	184(%rsp), %rsi
    leaq	4128(%rsi), %rbp
    leaq	sdk_folder_template(%rip), %rdx
    xorl	%r15d, %r15d
    movq	%rsi, %rcx
    movq	%rbp, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rcx
    callq	mkdtemp
    testq	%rax, %rax
    je	.LBB5_21
# %bb.1:                                # %next.440
    movq	%rax, %rdi
    movq	%r13, 56(%rsp)                  # 8-byte Spill
    movq	%r14, 64(%rsp)                  # 8-byte Spill
    movq	200(%rsp), %r14
    movq	176(%rsp), %r9
    leaq	32(%rsi), %r13
    movb	$0, 32(%rsi)
    movb	$0, 1056(%rsi)
    movb	$0, 2080(%rsi)
    leaq	3104(%rsi), %r15
    movb	$0, 3104(%rsi)
    movq	%r14, 32(%rsp)
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%rbp, %r8
    callq	sdk_emit_files
    testq	%rax, %rax
    je	.LBB5_3
# %bb.2:
    movq	%r13, %rbx
    movq	%r15, %r14
    jmp	.LBB5_11
.LBB5_3:                                # %next.461
    movq	192(%rsp), %rax
    movq	%r14, 40(%rsp)
    movq	%rax, %r14
    movq	%rax, 32(%rsp)
    movq	%rbx, %rcx
    movq	%r13, %rbx
    movq	%r13, %rdx
    movq	%r12, %r8
    movq	%rbp, %r9
    callq	sdk_compile
    testq	%rax, %rax
    je	.LBB5_5
# %bb.4:
    movq	%r15, %r14
    jmp	.LBB5_11
.LBB5_5:                                # %next.476
    movq	%r14, %r13
    leaq	4584(%rsi), %r8
    movq	64(%rsp), %rax                  # 8-byte Reload
    leaq	104(%rax), %rdx
    movq	%r15, %r14
    movq	%r15, %rcx
    callq	sdk_validate_imports
    testq	%rax, %rax
    je	.LBB5_6
.LBB5_11:                               # %bb.cleanup
    xorl	%r15d, %r15d
.LBB5_12:                               # %bb.cleanup
    cmpb	$0, (%rbx)
    je	.LBB5_14
# %bb.13:                               # %next.590
    movq	%rbx, %rcx
    callq	unlink
.LBB5_14:                               # %bb.next_path
    cmpb	$0, 1056(%rsi)
    je	.LBB5_16
# %bb.15:                               # %next.590.1
    leaq	1056(%rsi), %rcx
    callq	unlink
.LBB5_16:                               # %bb.next_path.1
    cmpb	$0, 2080(%rsi)
    je	.LBB5_18
# %bb.17:                               # %next.590.2
    leaq	2080(%rsi), %rcx
    callq	unlink
.LBB5_18:                               # %bb.next_path.2
    cmpb	$0, 3104(%rsi)
    je	.LBB5_20
# %bb.19:                               # %next.590.3
    movq	%r14, %rcx
    callq	unlink
.LBB5_20:                               # %bb.next_path.3
    movq	%rdi, %rcx
    callq	rmdir
.LBB5_21:                               # %common.ret
    movq	%r15, %rax
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB5_6:                                # %next.489
    xorl	%r15d, %r15d
    movq	56(%rsp), %rcx                  # 8-byte Reload
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    jne	.LBB5_12
# %bb.7:                                # %next.496
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB5_11
# %bb.8:                                # %next.499
    movq	%rax, %r15
    leaq	sdk_link_command(%rip), %rdx
    movq	%rbp, %rcx
    movq	%r13, %r8
    movq	200(%rsp), %r12
    movq	%r12, %r9
    callq	append_host_pointer
    leaq	sdk_link_flags(%rip), %rdx
    movq	%rax, %rcx
    movq	%r13, %r8
    movq	%r12, %r9
    callq	sdk_append_flags
    movq	%rax, %rcx
    movq	%r14, %rdx
    movq	%r13, %r8
    movq	%r12, %r9
    callq	append_host_pointer
    leaq	sdk_output(%rip), %rdx
    movq	%rax, %rcx
    movq	%r13, %r8
    movq	%r12, %r9
    callq	append_host_pointer
    leaq	sdk_stdio(%rip), %rdx
    movq	%rax, %rcx
    movq	%r13, %r8
    movq	%r12, %r9
    callq	append_host_pointer
    movq	%rax, %rcx
    xorl	%edx, %edx
    movq	%r13, %r8
    movq	%r12, %r9
    callq	append_host_pointer
    leaq	4576(%rsi), %rax
    movq	%rax, 32(%rsp)
    leaq	sdk_link_command(%rip), %rcx
    leaq	4128(%rsi), %rdx
    movq	56(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %r8
    movq	%r15, %r9
    callq	sdk_run
    testq	%rax, %rax
    je	.LBB5_9
# %bb.10:                               # %bb.close_output
    movq	%r15, %rcx
    callq	fclose
    jmp	.LBB5_11
.LBB5_9:                                # %next.569
    movq	%r12, %rcx
    callq	fclose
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	64(%rsp), %rax                  # 8-byte Reload
    movq	%xmm0, (%rax)
    jmp	.LBB5_12
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	sdk_folder_template             # @sdk_folder_template
sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"

    .globl	sdk_path                        # @sdk_path
sdk_path:
    .asciz	"#b/#s"

    .globl	sdk_names                       # @sdk_names
sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"

    .globl	sdk_base_flags                  # @sdk_base_flags
sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"

    .globl	sdk_defines                     # @sdk_defines
sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"

    .globl	sdk_no_config                   # @sdk_no_config
sdk_no_config:
    .asciz	"--no-default-config"

    .globl	sdk_target                      # @sdk_target
sdk_target:
    .asciz	"-target"

    .globl	sdk_output                      # @sdk_output
sdk_output:
    .asciz	"-o"

    .globl	sdk_mips                        # @sdk_mips
sdk_mips:
    .asciz	"-mabi=64"

    .globl	sdk_power                       # @sdk_power
sdk_power:
    .asciz	"-mabi=elfv2"

    .globl	sdk_thumb                       # @sdk_thumb
sdk_thumb:
    .asciz	"-mthumb"

    .globl	sdk_sysroot                     # @sdk_sysroot
sdk_sysroot:
    .asciz	"--sysroot="

    .globl	sdk_link_command                # @sdk_link_command
sdk_link_command:
    .asciz	"llvm-link"

    .globl	sdk_link_flags                  # @sdk_link_flags
sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"

    .globl	sdk_stdio                       # @sdk_stdio
sdk_stdio:
    .asciz	"-"

    .globl	sdk_read                        # @sdk_read
sdk_read:
    .asciz	"r"

    .globl	sdk_write                       # @sdk_write
sdk_write:
    .asciz	"wb"

    .globl	sdk_quiet                       # @sdk_quiet
sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	sdk_null                        # @sdk_null
sdk_null:
    .asciz	"/dev/null"

    .globl	sdk_external                    # @sdk_external
sdk_external:
    .asciz	" external "

    .globl	sdk_declare                     # @sdk_declare
sdk_declare:
    .asciz	"declare "

    .globl	sdk_symbol_end                  # @sdk_symbol_end
sdk_symbol_end:
    .asciz	" ()=,"

