    .att_syntax
    .file	"<stdin>"
    .text
    .globl	driver_diagnostic               # -- Begin function driver_diagnostic
    .type	driver_diagnostic,@function
driver_diagnostic:                      # @driver_diagnostic
# %bb.0:                                # %entry
    pushq	%rbx
    movq	%rdi, %rbx
    movq	driver_write_mode@GOTPCREL(%rip), %rsi
    movl	$2, %edi
    callq	fdopen@PLT
    testq	%rax, %rax
    je	.LBB0_1
# %bb.2:                                # %next.7
    movq	%rbx, %rdi
    movq	%rax, %rsi
    movq	%rax, %rbx
    callq	fputs@PLT
    movq	%rbx, %rdi
    popq	%rbx
    jmp	fflush@PLT                      # TAILCALL
.LBB0_1:                                # %bb.done
    popq	%rbx
    retq
.Lfunc_end0:
    .size	driver_diagnostic, .Lfunc_end0-driver_diagnostic
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_host_main,@function
asmx_host_main:                         # @asmx_host_main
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
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rcx, %r8
    movq	%rdx, %r15
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_cli@PLT
    testq	%rax, %rax
    je	.LBB1_39
# %bb.1:                                # %entry
    cmpq	$2, %rax
    je	.LBB1_4
# %bb.2:                                # %entry
    cmpq	$3, %rax
    jne	.LBB1_6
# %bb.3:                                # %bb.print_version
    movq	driver_version@GOTPCREL(%rip), %rdi
    jmp	.LBB1_5
.LBB1_4:                                # %bb.print_help
    movq	driver_usage@GOTPCREL(%rip), %rdi
.LBB1_5:                                # %common.ret
    callq	puts@PLT
    xorl	%eax, %eax
    jmp	.LBB1_43
.LBB1_6:                                # %next.42
    movzbl	72(%r14), %ebp
    movzbl	73(%r14), %r12d
    callq	asmx_native_option_flags@PLT
    movl	%eax, %ecx
    testb	$1, %cl
    jne	.LBB1_10
# %bb.7:                                # %bb.positional_arity
    testb	%bpl, %bpl
    setne	%al
    cmpb	%al, %r12b
    jne	.LBB1_39
# %bb.8:                                # %next.62
    cmpb	$1, %bpl
    jne	.LBB1_23
# %bb.9:                                # %next.66
    movb	$1, %al
    cmpq	$6, 64(%r14)
    jbe	.LBB1_11
    jmp	.LBB1_39
.LBB1_10:                               # %next.51
    testb	%r12b, %r12b
    setne	%al
    testb	%bpl, %bpl
    sete	%dl
    orb	%al, %dl
    movb	$1, %al
    jne	.LBB1_39
.LBB1_11:                               # %next.81
    testb	$2, %cl
    je	.LBB1_14
# %bb.12:                               # %next.85
    cmpb	$16, %bpl
    ja	.LBB1_39
# %bb.13:                               # %next.85
    movzbl	%bpl, %ecx
    movl	$65550, %edx                    # imm = 0x1000E
    btl	%ecx, %edx
    jae	.LBB1_39
.LBB1_14:                               # %bb.source_arch
    movq	32(%r14), %rdi
    testq	%rdi, %rdi
    je	.LBB1_18
# %bb.15:                               # %next.100
    testb	%al, %al
    je	.LBB1_39
# %bb.16:                               # %next.102
    movl	%ebp, %eax
    andb	$-2, %al
    cmpb	$6, %al
    sete	%al
    cmpb	$16, %bpl
    sete	%cl
    orb	%al, %cl
    movzbl	%cl, %esi
    callq	asmx_host_arch_flag@PLT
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
    movq	%xmm0, 96(%r14)
.LBB1_18:                               # %bb.paths
    movq	(%r14), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    testq	%rax, %rax
    je	.LBB1_39
# %bb.19:                               # %next.125
    movq	8(%r14), %r13
    movq	56(%r14), %r12
    movq	driver_ir@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_24
# %bb.20:                               # %bb.target_flags
    movq	24(%r14), %rbp
    testq	%r13, %r13
    jne	.LBB1_28
# %bb.21:                               # %next.159
    testq	%rbp, %rbp
    jne	.LBB1_39
# %bb.22:
    xorl	%r13d, %r13d
    jmp	.LBB1_33
.LBB1_23:                               # %bb.external_signatures
    testb	%bpl, %bpl
    sete	%dl
    movl	%ecx, %esi
    andl	$4, %esi
    shrl	$2, %esi
    testb	%sil, %dl
    je	.LBB1_11
    jmp	.LBB1_39
.LBB1_24:                               # %next.137
    testq	%r13, %r13
    je	.LBB1_39
# %bb.25:                               # %next.139
    movq	driver_obj@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_27
# %bb.26:                               # %next.147
    movq	driver_asm@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_39
.LBB1_27:                               # %bb.target_flags.thread
    movq	24(%r14), %rbp
.LBB1_28:                               # %bb.normalize
    movq	%r13, %rdi
    callq	asmx_target_triple@PLT
    movq	%rax, %r13
    movd	%r13d, %xmm0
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
    movq	%xmm0, 8(%r14)
    cmpb	$0, 74(%r14)
    jne	.LBB1_30
# %bb.29:                               # %next.171
    callq	asmx_set_system_os@PLT
.LBB1_30:                               # %bb.classify
    movq	%r13, %rdi
    callq	asmx_target_class@PLT
    movb	%al, 104(%r14)
    testq	%rbp, %rbp
    je	.LBB1_33
# %bb.31:                               # %next.179
    cmpl	$1, %eax
    sete	%cl
    cmpl	$4, %eax
    sete	%al
    orb	%cl, %al
    movzbl	%al, %esi
    movq	%rbp, %rdi
    callq	asmx_host_arch_flag@PLT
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 88(%r14)
.LBB1_33:                               # %bb.open_input
    movq	48(%r14), %rbp
    testq	%rbp, %rbp
    je	.LBB1_36
# %bb.34:                               # %next.200
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	%rbp, %rsi
    callq	asmx_host_path_status@PLT
    cmpl	$-1, %eax
    je	.LBB1_39
# %bb.35:                               # %next.200
    testl	%eax, %eax
    jne	.LBB1_44
.LBB1_36:                               # %bb.read_source
    movq	driver_read_mode@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	fopen@PLT
    testq	%rax, %rax
    je	.LBB1_39
# %bb.37:                               # %next.219
    movq	%rax, %r12
    movq	%rax, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    testl	%eax, %eax
    je	.LBB1_46
# %bb.38:                               # %bb.close_input
    movq	%r12, %rdi
    callq	fclose@PLT
.LBB1_39:                               # %bb.unsupported
    movq	driver_quiet@GOTPCREL(%rip), %rdi
    callq	getenv@PLT
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	.LBB1_43
# %bb.40:                               # %next.326
    movq	driver_write_mode@GOTPCREL(%rip), %rsi
    movl	$2, %edi
    callq	fdopen@PLT
    testq	%rax, %rax
    je	.LBB1_42
# %bb.41:                               # %next.7.i
    movq	driver_unsupported@GOTPCREL(%rip), %rdi
    movl	$76, %esi
    movl	$1, %edx
    movq	%rax, %rcx
    movq	%rax, %rbx
    callq	fwrite@PLT
    movq	%rbx, %rdi
    callq	fflush@PLT
.LBB1_42:
    movl	$125, %eax
.LBB1_43:                               # %common.ret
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
.LBB1_44:                               # %bb.same_file
    .cfi_def_cfa_offset 80
    movq	driver_same_file@GOTPCREL(%rip), %rdi
.LBB1_45:                               # %common.ret
    callq	driver_diagnostic@PLT
    movl	$1, %eax
    jmp	.LBB1_43
.LBB1_46:                               # %next.226
    movl	$8192, %edx                     # imm = 0x2000
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_host_snapshot@PLT
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	%r12, %rdi
    callq	fclose@PLT
    movq	16(%rsp), %rdi                  # 8-byte Reload
    testq	%rdi, %rdi
    je	.LBB1_39
# %bb.47:                               # %next.237
    callq	asmx_host_compile_source@PLT
    testq	%rax, %rax
    je	.LBB1_52
# %bb.48:                               # %next.242
    movq	%rax, %r12
    movq	%rax, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    testl	%eax, %eax
    jne	.LBB1_60
# %bb.49:                               # %next.249
    testq	%r13, %r13
    jne	.LBB1_59
# %bb.50:                               # %bb.copy_ir
    movq	driver_write_mode@GOTPCREL(%rip), %rsi
    testq	%rbp, %rbp
    je	.LBB1_55
# %bb.51:                               # %next.271
    movq	%rbp, %rdi
    callq	fopen@PLT
    jmp	.LBB1_56
.LBB1_52:                               # %bb.invalid_source
    movq	driver_quiet@GOTPCREL(%rip), %rdi
    callq	getenv@PLT
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	.LBB1_43
# %bb.53:                               # %next.311
    callq	asmx_host_compile_diagnostic@PLT
    testq	%rax, %rax
    je	.LBB1_39
# %bb.54:                               # %next.314
    movq	%rax, %rdi
    jmp	.LBB1_45
.LBB1_55:                               # %bb.stdout
    movl	$1, %edi
    callq	fdopen@PLT
.LBB1_56:                               # %bb.copy
    movq	%rax, %r14
    testq	%rax, %rax
    je	.LBB1_60
# %bb.57:                               # %next.282
    movl	$8192, %ecx                     # imm = 0x2000
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	asmx_host_copy_stream@PLT
    testl	%eax, %eax
    jne	.LBB1_60
# %bb.58:                               # %next.292
    movq	%r14, %rdi
    callq	fflush@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    testl	%ecx, %ecx
    je	.LBB1_43
    jmp	.LBB1_60
.LBB1_59:                               # %next.251
    movq	88(%r14), %rdx
    leaq	112(%r14), %rcx
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r15, %r8
    callq	asmx_host_codegen@PLT
    movq	16(%r14), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
.LBB1_60:                               # %bb.io_error
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	perror@PLT
    movl	$1, %eax
    jmp	.LBB1_43
.Lfunc_end1:
    .size	asmx_host_main, .Lfunc_end1-asmx_host_main
    .cfi_endproc
                                        # -- End function
    .type	driver_usage,@object            # @driver_usage
    .section	.rodata,"a",@progbits
    .globl	driver_usage
driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"
    .size	driver_usage, 1113

    .type	driver_version,@object          # @driver_version
    .globl	driver_version
driver_version:
    .asciz	"asmx 0.1.0"
    .size	driver_version, 11

    .type	driver_quiet,@object            # @driver_quiet
    .globl	driver_quiet
driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	driver_quiet, 24

    .type	driver_unsupported,@object      # @driver_unsupported
    .globl	driver_unsupported
driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"
    .size	driver_unsupported, 77

    .type	driver_same_file,@object        # @driver_same_file
    .globl	driver_same_file
driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"
    .size	driver_same_file, 40

    .type	driver_read_mode,@object        # @driver_read_mode
    .globl	driver_read_mode
driver_read_mode:
    .asciz	"r"
    .size	driver_read_mode, 2

    .type	driver_write_mode,@object       # @driver_write_mode
    .globl	driver_write_mode
driver_write_mode:
    .asciz	"wb"
    .size	driver_write_mode, 3

    .type	driver_ir,@object               # @driver_ir
    .globl	driver_ir
driver_ir:
    .asciz	"ir"
    .size	driver_ir, 3

    .type	driver_asm,@object              # @driver_asm
    .globl	driver_asm
driver_asm:
    .asciz	"asm"
    .size	driver_asm, 4

    .type	driver_obj,@object              # @driver_obj
    .globl	driver_obj
driver_obj:
    .asciz	"obj"
    .size	driver_obj, 4

    .section	".note.GNU-stack","",@progbits
