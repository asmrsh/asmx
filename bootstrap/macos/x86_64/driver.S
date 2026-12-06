    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_driver_diagnostic              ## -- Begin function driver_diagnostic
    .p2align	4
_driver_diagnostic:                     ## @driver_diagnostic
## %bb.0:                               ## %entry
    pushq	%rbx
    movq	%rdi, %rbx
    leaq	_driver_write_mode(%rip), %rsi
    movl	$2, %edi
    callq	_fdopen
    testq	%rax, %rax
    je	LBB0_1
## %bb.2:                               ## %next.7
    movq	%rbx, %rdi
    movq	%rax, %rsi
    movq	%rax, %rbx
    callq	_fputs
    movq	%rbx, %rdi
    popq	%rbx
    jmp	_fflush                         ## TAILCALL
LBB0_1:                                 ## %bb.done
    popq	%rbx
    retq
                                        ## -- End function
    .globl	_asmx_host_main                 ## -- Begin function asmx_host_main
    .p2align	4
_asmx_host_main:                        ## @asmx_host_main
    .cfi_startproc
## %bb.0:                               ## %entry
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
    callq	_asmx_cli
    testq	%rax, %rax
    je	LBB1_39
## %bb.1:                               ## %entry
    cmpq	$2, %rax
    je	LBB1_4
## %bb.2:                               ## %entry
    cmpq	$3, %rax
    jne	LBB1_6
## %bb.3:                               ## %bb.print_version
    leaq	_driver_version(%rip), %rdi
    jmp	LBB1_5
LBB1_4:                                 ## %bb.print_help
    leaq	_driver_usage(%rip), %rdi
LBB1_5:                                 ## %common.ret
    callq	_puts
    xorl	%eax, %eax
    jmp	LBB1_43
LBB1_6:                                 ## %next.42
    movzbl	72(%r14), %ebp
    movzbl	73(%r14), %r12d
    callq	_asmx_native_option_flags
    movl	%eax, %ecx
    testb	$1, %cl
    jne	LBB1_10
## %bb.7:                               ## %bb.positional_arity
    testb	%bpl, %bpl
    setne	%al
    cmpb	%al, %r12b
    jne	LBB1_39
## %bb.8:                               ## %next.62
    cmpb	$1, %bpl
    jne	LBB1_23
## %bb.9:                               ## %next.66
    movb	$1, %al
    cmpq	$6, 64(%r14)
    jbe	LBB1_11
    jmp	LBB1_39
LBB1_10:                                ## %next.51
    testb	%r12b, %r12b
    setne	%al
    testb	%bpl, %bpl
    sete	%dl
    orb	%al, %dl
    movb	$1, %al
    jne	LBB1_39
LBB1_11:                                ## %next.81
    testb	$2, %cl
    je	LBB1_14
## %bb.12:                              ## %next.85
    cmpb	$16, %bpl
    ja	LBB1_39
## %bb.13:                              ## %next.85
    movzbl	%bpl, %ecx
    movl	$65550, %edx                    ## imm = 0x1000E
    btl	%ecx, %edx
    jae	LBB1_39
LBB1_14:                                ## %bb.source_arch
    movq	32(%r14), %rdi
    testq	%rdi, %rdi
    je	LBB1_18
## %bb.15:                              ## %next.100
    testb	%al, %al
    je	LBB1_39
## %bb.16:                              ## %next.102
    movl	%ebp, %eax
    andb	$-2, %al
    cmpb	$6, %al
    sete	%al
    cmpb	$16, %bpl
    sete	%cl
    orb	%al, %cl
    movzbl	%cl, %esi
    callq	_asmx_host_arch_flag
    testq	%rax, %rax
    je	LBB1_39
## %bb.17:                              ## %next.118
    movq	%rax, 96(%r14)
LBB1_18:                                ## %bb.paths
    movq	(%r14), %r12
    testq	%r12, %r12
    je	LBB1_39
## %bb.19:                              ## %next.125
    movq	8(%r14), %r13
    movq	56(%r14), %rbp
    leaq	_driver_ir(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_24
## %bb.20:                              ## %bb.target_flags
    movq	24(%r14), %rbp
    testq	%r13, %r13
    jne	LBB1_28
## %bb.21:                              ## %next.159
    testq	%rbp, %rbp
    jne	LBB1_39
## %bb.22:
    movq	$0, 8(%rsp)                     ## 8-byte Folded Spill
    jmp	LBB1_33
LBB1_23:                                ## %bb.external_signatures
    testb	%bpl, %bpl
    sete	%dl
    movl	%ecx, %esi
    andl	$4, %esi
    shrl	$2, %esi
    testb	%sil, %dl
    je	LBB1_11
    jmp	LBB1_39
LBB1_24:                                ## %next.137
    testq	%r13, %r13
    je	LBB1_39
## %bb.25:                              ## %next.139
    leaq	_driver_obj(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_27
## %bb.26:                              ## %next.147
    leaq	_driver_asm(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_39
LBB1_27:                                ## %bb.target_flags.thread
    movq	24(%r14), %rbp
LBB1_28:                                ## %bb.normalize
    movq	%r13, %rdi
    callq	_asmx_target_triple
    movq	%rax, 8(%r14)
    cmpb	$0, 74(%r14)
    jne	LBB1_30
## %bb.29:                              ## %next.171
    movq	%rax, %r13
    callq	_asmx_set_system_os
    movq	%r13, %rax
LBB1_30:                                ## %bb.classify
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	%rax, %rdi
    callq	_asmx_target_class
    movb	%al, 104(%r14)
    testq	%rbp, %rbp
    je	LBB1_33
## %bb.31:                              ## %next.179
    cmpl	$1, %eax
    sete	%cl
    cmpl	$4, %eax
    sete	%al
    orb	%cl, %al
    movzbl	%al, %esi
    movq	%rbp, %rdi
    callq	_asmx_host_arch_flag
    testq	%rax, %rax
    je	LBB1_39
## %bb.32:                              ## %next.193
    movq	%rax, 88(%r14)
LBB1_33:                                ## %bb.open_input
    movq	48(%r14), %rbp
    testq	%rbp, %rbp
    je	LBB1_36
## %bb.34:                              ## %next.200
    movq	%r12, %rdi
    movq	%rbp, %rsi
    callq	_asmx_host_path_status
    cmpl	$-1, %eax
    je	LBB1_39
## %bb.35:                              ## %next.200
    testl	%eax, %eax
    jne	LBB1_44
LBB1_36:                                ## %bb.read_source
    leaq	_driver_read_mode(%rip), %rsi
    movq	%r12, %rdi
    callq	_fopen
    testq	%rax, %rax
    je	LBB1_39
## %bb.37:                              ## %next.219
    movq	%rax, %r13
    movq	%rax, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    je	LBB1_46
## %bb.38:                              ## %bb.close_input
    movq	%r13, %rdi
    callq	_fclose
LBB1_39:                                ## %bb.unsupported
    leaq	_driver_quiet(%rip), %rdi
    callq	_getenv
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	LBB1_43
## %bb.40:                              ## %next.326
    leaq	_driver_write_mode(%rip), %rsi
    movl	$2, %edi
    callq	_fdopen
    testq	%rax, %rax
    je	LBB1_42
## %bb.41:                              ## %next.7.i
    leaq	_driver_unsupported(%rip), %rdi
    movl	$76, %esi
    movl	$1, %edx
    movq	%rax, %rcx
    movq	%rax, %rbx
    callq	_fwrite
    movq	%rbx, %rdi
    callq	_fflush
LBB1_42:
    movl	$125, %eax
LBB1_43:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_44:                                ## %bb.same_file
    leaq	_driver_same_file(%rip), %rdi
LBB1_45:                                ## %common.ret
    callq	_driver_diagnostic
    movl	$1, %eax
    jmp	LBB1_43
LBB1_46:                                ## %next.226
    movl	$8192, %edx                     ## imm = 0x2000
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	_asmx_host_snapshot
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%r13, %rdi
    callq	_fclose
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    testq	%rdi, %rdi
    je	LBB1_39
## %bb.47:                              ## %next.237
    callq	_asmx_host_compile_source
    testq	%rax, %rax
    je	LBB1_52
## %bb.48:                              ## %next.242
    movq	%rax, %r13
    movq	%rax, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    jne	LBB1_60
## %bb.49:                              ## %next.249
    cmpq	$0, 8(%rsp)                     ## 8-byte Folded Reload
    jne	LBB1_59
## %bb.50:                              ## %bb.copy_ir
    leaq	_driver_write_mode(%rip), %rsi
    testq	%rbp, %rbp
    je	LBB1_55
## %bb.51:                              ## %next.271
    movq	%rbp, %rdi
    callq	_fopen
    jmp	LBB1_56
LBB1_52:                                ## %bb.invalid_source
    leaq	_driver_quiet(%rip), %rdi
    callq	_getenv
    movq	%rax, %rcx
    movl	$125, %eax
    testq	%rcx, %rcx
    jne	LBB1_43
## %bb.53:                              ## %next.311
    callq	_asmx_host_compile_diagnostic
    testq	%rax, %rax
    je	LBB1_39
## %bb.54:                              ## %next.314
    movq	%rax, %rdi
    jmp	LBB1_45
LBB1_55:                                ## %bb.stdout
    movl	$1, %edi
    callq	_fdopen
LBB1_56:                                ## %bb.copy
    movq	%rax, %r14
    testq	%rax, %rax
    je	LBB1_60
## %bb.57:                              ## %next.282
    movl	$8192, %ecx                     ## imm = 0x2000
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	_asmx_host_copy_stream
    testl	%eax, %eax
    jne	LBB1_60
## %bb.58:                              ## %next.292
    movq	%r14, %rdi
    callq	_fflush
    movl	%eax, %ecx
    xorl	%eax, %eax
    testl	%ecx, %ecx
    je	LBB1_43
    jmp	LBB1_60
LBB1_59:                                ## %next.251
    movq	88(%r14), %rdx
    leaq	112(%r14), %rcx
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	%r15, %r8
    callq	_asmx_host_codegen
    movq	16(%r14), %r12
LBB1_60:                                ## %bb.io_error
    movq	%r12, %rdi
    callq	_perror
    movl	$1, %eax
    jmp	LBB1_43
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_driver_usage                   ## @driver_usage
_driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"

    .globl	_driver_version                 ## @driver_version
_driver_version:
    .asciz	"asmx 0.1.0"

    .globl	_driver_quiet                   ## @driver_quiet
_driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	_driver_unsupported             ## @driver_unsupported
_driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"

    .globl	_driver_same_file               ## @driver_same_file
_driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"

    .globl	_driver_read_mode               ## @driver_read_mode
_driver_read_mode:
    .asciz	"r"

    .globl	_driver_write_mode              ## @driver_write_mode
_driver_write_mode:
    .asciz	"wb"

    .globl	_driver_ir                      ## @driver_ir
_driver_ir:
    .asciz	"ir"

    .globl	_driver_asm                     ## @driver_asm
_driver_asm:
    .asciz	"asm"

    .globl	_driver_obj                     ## @driver_obj
_driver_obj:
    .asciz	"obj"

.subsections_via_symbols
