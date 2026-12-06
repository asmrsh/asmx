    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_host_align                     ## -- Begin function host_align
    .p2align	4
_host_align:                            ## @host_align
## %bb.0:                               ## %entry
    leaq	15(%rdi), %rax
    andq	$-16, %rax
    retq
                                        ## -- End function
    .globl	_main                           ## -- Begin function main
    .p2align	4
_main:                                  ## @main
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
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movl	%edi, 12(%rsp)                  ## 4-byte Spill
    callq	_asmx_host_assets
    movq	%rax, %r15
    movl	$1, %edi
    callq	_htonl
    movl	%eax, %r12d
    xorl	%r14d, %r14d
    cmpl	$1, %eax
    sete	%r14b
    movl	$8, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r13
    movl	$8, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbx
    movl	$16, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbp
    movl	$24, %esi
    movl	$8, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    cmpl	$1, %r12d
    movq	%r13, _host_os_state+24(%rip)
    movq	%rbx, _host_os_state+32(%rip)
    sete	_host_os_state+40(%rip)
    movq	%rbp, _host_abi_config(%rip)
    movq	%rax, _host_abi_config+8(%rip)
    movb	$8, _host_abi_config+16(%rip)
    sete	_host_abi_config+17(%rip)
    leaq	_host_os_state(%rip), %rax
    movl	32(%r15), %ecx
    movl	%ecx, _host_stat_layout(%rip)
    sete	_host_stat_layout+4(%rip)
    leaq	_host_register_state(%rip), %rcx
    movq	%rcx, _host_compiler_context(%rip)
    leaq	_host_scanner_state+15(%rip), %rcx
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %esi
    shrl	$16, %esi
    movl	%ecx, %edi
    shrl	$24, %edi
    movq	%rcx, %r8
    shrq	$32, %r8
    movq	%rcx, %r9
    shrq	$40, %r9
    movq	%rcx, %r10
    shrq	$48, %r10
    movq	%rcx, %r11
    shrq	$56, %r11
    andl	$240, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    pinsrb	$7, %r11d, %xmm0
    movq	%xmm0, _host_compiler_context+8(%rip)
    leaq	_host_signature_header(%rip), %rcx
    movq	%rcx, _host_compiler_context+16(%rip)
    leaq	_host_vector_config(%rip), %rcx
    movq	%rcx, _host_compiler_context+24(%rip)
    leaq	_host_copy_buffer(%rip), %r9
    movq	%r9, _host_compiler_context+32(%rip)
    leaq	_host_compiler_buffer+15(%rip), %rcx
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %esi
    shrl	$16, %esi
    movl	%ecx, %edi
    shrl	$24, %edi
    movq	%rcx, %r8
    shrq	$32, %r8
    movq	%rcx, %r10
    shrq	$40, %r10
    movq	%rcx, %r11
    shrq	$48, %r11
    movq	%rcx, %rbx
    shrq	$56, %rbx
    andl	$240, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r10d, %xmm0
    pinsrb	$6, %r11d, %xmm0
    pinsrb	$7, %ebx, %xmm0
    movq	%xmm0, _host_compiler_context+40(%rip)
    leaq	_host_vector_buffer(%rip), %rcx
    movq	%rcx, _host_compiler_context+48(%rip)
    leaq	_host_register_buffer(%rip), %rcx
    movq	%rcx, _host_compiler_context+56(%rip)
    movq	%rax, _host_compiler_context+64(%rip)
    leaq	_host_float_features(%rip), %rax
    movq	%rax, _host_compiler_context+72(%rip)
    leaq	_host_vector_features(%rip), %rax
    movq	%rax, _host_compiler_context+88(%rip)
    leaq	_host_cli_state+15(%rip), %r8
    andq	$-16, %r8
    movl	$8, %edx
    movl	12(%rsp), %edi                  ## 4-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r14, %rcx
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_host_main                 ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_signature_cli      ## -- Begin function asmx_native_signature_cli
    .p2align	4
_asmx_native_signature_cli:             ## @asmx_native_signature_cli
    .cfi_startproc
## %bb.0:                               ## %entry
    leaq	_host_native_state(%rip), %rdx
    leaq	_host_native_word(%rip), %rcx
    jmp	_asmx_register_native_signature ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_external_data_cli  ## -- Begin function asmx_native_external_data_cli
    .p2align	4
_asmx_native_external_data_cli:         ## @asmx_native_external_data_cli
    .cfi_startproc
## %bb.0:                               ## %entry
    leaq	_host_native_state(%rip), %rsi
    jmp	_asmx_register_native_external_data ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_indirect_cli       ## -- Begin function asmx_native_indirect_cli
    .p2align	4
_asmx_native_indirect_cli:              ## @asmx_native_indirect_cli
    .cfi_startproc
## %bb.0:                               ## %entry
    leaq	_host_native_state(%rip), %rsi
    leaq	_host_copy_buffer(%rip), %rdx
    jmp	_asmx_register_native_indirect  ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_option_flags       ## -- Begin function asmx_native_option_flags
    .p2align	4
_asmx_native_option_flags:              ## @asmx_native_option_flags
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpq	$0, _host_native_state+16(%rip)
    setne	%al
    xorl	%ecx, %ecx
    cmpq	$0, _host_native_state+8(%rip)
    setne	%cl
    xorl	%edx, %edx
    cmpq	$0, _host_native_state+56(%rip)
    leal	(%rcx,%rax,2), %eax
    setne	%dl
    leal	(%rax,%rdx,4), %eax
    retq
                                        ## -- End function
    .globl	_asmx_set_system_os             ## -- Begin function asmx_set_system_os
    .p2align	4
_asmx_set_system_os:                    ## @asmx_set_system_os
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    leaq	_host_cli_state+15(%rip), %rax
    andq	$-16, %rax
    movq	8(%rax), %rdi
    movq	_host_abi_config(%rip), %rsi
    movq	_host_os_state+32(%rip), %rdx
    movzbl	_host_abi_config+17(%rip), %ecx
    callq	_asmx_choose_os_pack
    movq	%rax, _host_os_state+8(%rip)
    popq	%rax
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_path_status          ## -- Begin function asmx_host_path_status
    .p2align	4
_asmx_host_path_status:                 ## @asmx_host_path_status
    .cfi_startproc
## %bb.0:                               ## %entry
    leaq	_host_stat_buffer+15(%rip), %rdx
    andq	$-16, %rdx
    leaq	_host_stat_layout(%rip), %rcx
    jmp	_asmx_host_stat_paths           ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_compile_diagnostic   ## -- Begin function asmx_host_compile_diagnostic
    .p2align	4
_asmx_host_compile_diagnostic:          ## @asmx_host_compile_diagnostic
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	_host_os_state+112(%rip), %rsi
    testq	%rsi, %rsi
    je	LBB8_3
## %bb.1:                               ## %next.256
    movq	_host_os_state+120(%rip), %rax
    movq	_host_os_state+104(%rip), %rcx
    leaq	_host_compiler_buffer+15(%rip), %rbx
    andq	$-16, %rbx
    leaq	8192(%rbx), %rdx
    movq	%rax, 8200(%rbx)
    movq	%rbx, %rdi
    callq	_asmx_render
    jmp	LBB8_2
LBB8_3:                                 ## %bb.absent
    movq	_host_register_state+152(%rip), %rbx
LBB8_2:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_compile_source       ## -- Begin function asmx_host_compile_source
    .p2align	4
_asmx_host_compile_source:              ## @asmx_host_compile_source
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$16, %rsp
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    leaq	_host_cli_state+15(%rip), %rbx
    andq	$-16, %rbx
    movzbl	_host_abi_config+16(%rip), %r14d
    movzbl	_host_abi_config+17(%rip), %r15d
    leaq	_host_compiler_context(%rip), %rdx
    leaq	_host_native_state(%rip), %rcx
    movq	%rbx, %rsi
    movq	%r14, %r8
    movq	%r15, %r9
    callq	_asmx_compile_source
    testq	%rax, %rax
    je	LBB9_1
## %bb.2:                               ## %next.312
    movzbl	_host_register_state+160(%rip), %ecx
    movb	%cl, 105(%rbx)
    cmpq	$0, _host_os_state+8(%rip)
    je	LBB9_5
## %bb.3:                               ## %next.323
    movl	$67100672, %ecx                 ## imm = 0x3FFE000
    andq	_host_os_state(%rip), %rcx
    je	LBB9_5
## %bb.4:                               ## %next.329
    leaq	_host_compiler_buffer+15(%rip), %r9
    andq	$-16, %r9
    movq	_host_abi_config+8(%rip), %r8
    movq	%r15, 8(%rsp)
    movq	%r14, (%rsp)
    leaq	_host_register_state(%rip), %rdx
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	_asmx_link_sdk
    jmp	LBB9_5
LBB9_1:
    xorl	%eax, %eax
LBB9_5:                                 ## %bb.done
    addq	$16, %rsp
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_host_cli_state                 ## @host_cli_state
.zerofill __DATA,__common,_host_cli_state,575,0
    .globl	_host_native_state              ## @host_native_state
.zerofill __DATA,__common,_host_native_state,312,0
    .globl	_host_native_word               ## @host_native_word
.zerofill __DATA,__common,_host_native_word,8,0
    .globl	_host_compiler_context          ## @host_compiler_context
.zerofill __DATA,__common,_host_compiler_context,96,3
    .globl	_host_os_state                  ## @host_os_state
.zerofill __DATA,__common,_host_os_state,128,3
    .globl	_host_register_state            ## @host_register_state
.zerofill __DATA,__common,_host_register_state,176,0
    .globl	_host_scanner_state             ## @host_scanner_state
.zerofill __DATA,__common,_host_scanner_state,9207,0
    .globl	_host_signature_header          ## @host_signature_header
.zerofill __DATA,__common,_host_signature_header,800,0
    .globl	_host_vector_config             ## @host_vector_config
.zerofill __DATA,__common,_host_vector_config,4,0
    .globl	_host_vector_features           ## @host_vector_features
.zerofill __DATA,__common,_host_vector_features,2,0
    .globl	_host_float_features            ## @host_float_features
.zerofill __DATA,__common,_host_float_features,8,0
    .globl	_host_copy_buffer               ## @host_copy_buffer
.zerofill __DATA,__common,_host_copy_buffer,8192,0
    .globl	_host_compiler_buffer           ## @host_compiler_buffer
.zerofill __DATA,__common,_host_compiler_buffer,20527,0
    .globl	_host_vector_buffer             ## @host_vector_buffer
.zerofill __DATA,__common,_host_vector_buffer,65536,0
    .globl	_host_register_buffer           ## @host_register_buffer
.zerofill __DATA,__common,_host_register_buffer,8224,0
    .globl	_host_stat_buffer               ## @host_stat_buffer
.zerofill __DATA,__common,_host_stat_buffer,271,0
    .globl	_host_stat_layout               ## @host_stat_layout
.zerofill __DATA,__common,_host_stat_layout,5,2
    .globl	_host_abi_config                ## @host_abi_config
.zerofill __DATA,__common,_host_abi_config,24,3
.subsections_via_symbols
