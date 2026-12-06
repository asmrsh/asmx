    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	driver_diagnostic;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	driver_diagnostic               # -- Begin function driver_diagnostic
    .p2align	4
driver_diagnostic:                      # @driver_diagnostic
# %bb.0:                                # %entry
    pushq	%rsi
    subq	$32, %rsp
    movq	%rcx, %rsi
    leaq	driver_write_mode(%rip), %rdx
    movl	$2, %ecx
    callq	fdopen
    testq	%rax, %rax
    je	.LBB0_1
# %bb.2:                                # %next.7
    movq	%rsi, %rcx
    movq	%rax, %rdx
    movq	%rax, %rsi
    callq	fputs
    movq	%rsi, %rcx
    addq	$32, %rsp
    popq	%rsi
    jmp	fflush                          # TAILCALL
.LBB0_1:                                # %bb.done
    addq	$32, %rsp
    popq	%rsi
    retq
                                        # -- End function
    .def	asmx_host_main;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_host_main
.LCPI1_0:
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
    .globl	asmx_host_main
    .p2align	4
asmx_host_main:                         # @asmx_host_main
.seh_proc asmx_host_main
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
    movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r8, %rdi
    movq	176(%rsp), %rsi
    movq	%r9, 32(%rsp)
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_cli
    testq	%rax, %rax
    je	.LBB1_39
# %bb.1:                                # %entry
    cmpq	$2, %rax
    je	.LBB1_4
# %bb.2:                                # %entry
    cmpq	$3, %rax
    jne	.LBB1_6
# %bb.3:                                # %bb.print_version
    leaq	driver_version(%rip), %rcx
    jmp	.LBB1_5
.LBB1_4:                                # %bb.print_help
    leaq	driver_usage(%rip), %rcx
.LBB1_5:                                # %common.ret
    callq	puts
    xorl	%eax, %eax
    jmp	.LBB1_43
.LBB1_6:                                # %next.42
    movzbl	72(%rsi), %ebx
    movzbl	73(%rsi), %ebp
    callq	asmx_native_option_flags
    movl	%eax, %ecx
    testb	$1, %cl
    jne	.LBB1_10
# %bb.7:                                # %bb.positional_arity
    testb	%bl, %bl
    setne	%al
    cmpb	%al, %bpl
    jne	.LBB1_39
# %bb.8:                                # %next.62
    cmpb	$1, %bl
    jne	.LBB1_23
# %bb.9:                                # %next.66
    movb	$1, %al
    cmpq	$6, 64(%rsi)
    jbe	.LBB1_11
    jmp	.LBB1_39
.LBB1_10:                               # %next.51
    testb	%bpl, %bpl
    setne	%al
    testb	%bl, %bl
    sete	%dl
    orb	%al, %dl
    movb	$1, %al
    jne	.LBB1_39
.LBB1_11:                               # %next.81
    testb	$2, %cl
    je	.LBB1_14
# %bb.12:                               # %next.85
    cmpb	$16, %bl
    ja	.LBB1_39
# %bb.13:                               # %next.85
    movzbl	%bl, %ecx
    movl	$65550, %edx                    # imm = 0x1000E
    btl	%ecx, %edx
    jae	.LBB1_39
.LBB1_14:                               # %bb.source_arch
    movq	32(%rsi), %rcx
    testq	%rcx, %rcx
    je	.LBB1_18
# %bb.15:                               # %next.100
    testb	%al, %al
    je	.LBB1_39
# %bb.16:                               # %next.102
    movl	%ebx, %eax
    andb	$-2, %al
    cmpb	$6, %al
    sete	%al
    cmpb	$16, %bl
    sete	%dl
    orb	%al, %dl
    movzbl	%dl, %edx
    callq	asmx_host_arch_flag
    testq	%rax, %rax
    je	.LBB1_39
# %bb.17:                               # %next.118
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 96(%rsi)
.LBB1_18:                               # %bb.paths
    movq	(%rsi), %rbx
    testq	%rbx, %rbx
    je	.LBB1_39
# %bb.19:                               # %next.125
    movq	8(%rsi), %r14
    movq	56(%rsi), %r15
    leaq	driver_ir(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_24
# %bb.20:                               # %bb.target_flags
    movq	24(%rsi), %r15
    testq	%r14, %r14
    jne	.LBB1_28
# %bb.21:                               # %next.159
    testq	%r15, %r15
    jne	.LBB1_39
# %bb.22:
    xorl	%r14d, %r14d
    jmp	.LBB1_33
.LBB1_23:                               # %bb.external_signatures
    testb	%bl, %bl
    sete	%dl
    movl	%ecx, %r8d
    andl	$4, %r8d
    shrl	$2, %r8d
    testb	%r8b, %dl
    je	.LBB1_11
    jmp	.LBB1_39
.LBB1_24:                               # %next.137
    testq	%r14, %r14
    je	.LBB1_39
# %bb.25:                               # %next.139
    leaq	driver_obj(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_27
# %bb.26:                               # %next.147
    leaq	driver_asm(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_39
.LBB1_27:                               # %bb.target_flags.thread
    movq	24(%rsi), %r15
.LBB1_28:                               # %bb.normalize
    movq	%r14, %rcx
    callq	asmx_target_triple
    movq	%rax, %r14
    movd	%r14d, %xmm0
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    cmpb	$0, 74(%rsi)
    jne	.LBB1_30
# %bb.29:                               # %next.171
    callq	asmx_set_system_os
.LBB1_30:                               # %bb.classify
    movq	%r14, %rcx
    callq	asmx_target_class
    movb	%al, 104(%rsi)
    testq	%r15, %r15
    je	.LBB1_33
# %bb.31:                               # %next.179
    cmpl	$1, %eax
    sete	%cl
    cmpl	$4, %eax
    sete	%al
    orb	%cl, %al
    movzbl	%al, %edx
    movq	%r15, %rcx
    callq	asmx_host_arch_flag
    testq	%rax, %rax
    je	.LBB1_39
# %bb.32:                               # %next.193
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
    movq	%xmm0, 88(%rsi)
.LBB1_33:                               # %bb.open_input
    movq	48(%rsi), %r15
    testq	%r15, %r15
    je	.LBB1_36
# %bb.34:                               # %next.200
    movq	%rbx, %rcx
    movq	%r15, %rdx
    callq	asmx_host_path_status
    cmpl	$-1, %eax
    je	.LBB1_39
# %bb.35:                               # %next.200
    testl	%eax, %eax
    jne	.LBB1_44
.LBB1_36:                               # %bb.read_source
    leaq	driver_read_mode(%rip), %rdx
    movq	%rbx, %rcx
    callq	fopen
    testq	%rax, %rax
    je	.LBB1_39
# %bb.37:                               # %next.219
    movq	%rax, %r13
    movq	%rax, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    je	.LBB1_46
# %bb.38:                               # %bb.close_input
    movq	%r13, %rcx
    callq	fclose
.LBB1_39:                               # %bb.unsupported
    leaq	driver_quiet(%rip), %rcx
    callq	getenv
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	.LBB1_43
# %bb.40:                               # %next.326
    leaq	driver_write_mode(%rip), %rdx
    movl	$2, %ecx
    callq	fdopen
    testq	%rax, %rax
    je	.LBB1_42
# %bb.41:                               # %next.7.i
    leaq	driver_unsupported(%rip), %rcx
    movl	$76, %edx
    movl	$1, %r8d
    movq	%rax, %r9
    movq	%rax, %rsi
    callq	fwrite
    movq	%rsi, %rcx
    callq	fflush
.LBB1_42:
    movl	$125, %eax
.LBB1_43:                               # %common.ret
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
.LBB1_44:                               # %bb.same_file
    leaq	driver_same_file(%rip), %rcx
.LBB1_45:                               # %common.ret
    callq	driver_diagnostic
    movl	$1, %eax
    jmp	.LBB1_43
.LBB1_46:                               # %next.226
    movq	184(%rsp), %r12
    movl	$8192, %r8d                     # imm = 0x2000
    movq	%r13, %rcx
    movq	%r12, %rdx
    callq	asmx_host_snapshot
    movq	%rax, %rbp
    movq	%r13, %rcx
    callq	fclose
    testq	%rbp, %rbp
    je	.LBB1_39
# %bb.47:                               # %next.237
    movq	%rbp, %rcx
    callq	asmx_host_compile_source
    testq	%rax, %rax
    je	.LBB1_52
# %bb.48:                               # %next.242
    movq	%rax, %r13
    movq	%rax, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    callq	fseek
    testl	%eax, %eax
    jne	.LBB1_60
# %bb.49:                               # %next.249
    testq	%r14, %r14
    jne	.LBB1_59
# %bb.50:                               # %bb.copy_ir
    leaq	driver_write_mode(%rip), %rdx
    testq	%r15, %r15
    je	.LBB1_55
# %bb.51:                               # %next.271
    movq	%r15, %rcx
    callq	fopen
    jmp	.LBB1_56
.LBB1_52:                               # %bb.invalid_source
    leaq	driver_quiet(%rip), %rcx
    callq	getenv
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	.LBB1_43
# %bb.53:                               # %next.311
    callq	asmx_host_compile_diagnostic
    testq	%rax, %rax
    je	.LBB1_39
# %bb.54:                               # %next.314
    movq	%rax, %rcx
    jmp	.LBB1_45
.LBB1_55:                               # %bb.stdout
    movl	$1, %ecx
    callq	fdopen
.LBB1_56:                               # %bb.copy
    movq	%rax, %rsi
    testq	%rax, %rax
    je	.LBB1_60
# %bb.57:                               # %next.282
    movl	$8192, %r9d                     # imm = 0x2000
    movq	%r13, %rcx
    movq	%rsi, %rdx
    movq	%r12, %r8
    callq	asmx_host_copy_stream
    testl	%eax, %eax
    jne	.LBB1_60
# %bb.58:                               # %next.292
    movq	%rsi, %rcx
    callq	fflush
    movl	%eax, %ecx
    xorl	%eax, %eax
    testl	%ecx, %ecx
    je	.LBB1_43
    jmp	.LBB1_60
.LBB1_59:                               # %next.251
    movq	88(%rsi), %r8
    leaq	112(%rsi), %r9
    movq	%rdi, 32(%rsp)
    movq	%r13, %rcx
    movq	%rsi, %rdx
    callq	asmx_host_codegen
    movq	16(%rsi), %rbx
.LBB1_60:                               # %bb.io_error
    movq	%rbx, %rcx
    callq	perror
    movl	$1, %eax
    jmp	.LBB1_43
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	driver_usage                    # @driver_usage
driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"

    .globl	driver_version                  # @driver_version
driver_version:
    .asciz	"asmx 0.1.0"

    .globl	driver_quiet                    # @driver_quiet
driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	driver_unsupported              # @driver_unsupported
driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"

    .globl	driver_same_file                # @driver_same_file
driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"

    .globl	driver_read_mode                # @driver_read_mode
driver_read_mode:
    .asciz	"r"

    .globl	driver_write_mode               # @driver_write_mode
driver_write_mode:
    .asciz	"wb"

    .globl	driver_ir                       # @driver_ir
driver_ir:
    .asciz	"ir"

    .globl	driver_asm                      # @driver_asm
driver_asm:
    .asciz	"asm"

    .globl	driver_obj                      # @driver_obj
driver_obj:
    .asciz	"obj"

