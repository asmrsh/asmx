    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_prefix_option             ## -- Begin function asmx_prefix_option
    .p2align	4
_asmx_prefix_option:                    ## @asmx_prefix_option
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %r14
    movq	%rdi, %rbx
    movq	%rsi, %rdi
    callq	_strlen
    movq	%rax, %r15
    movq	%rbx, %rdi
    callq	_strlen
    movq	%rax, %r12
    incq	%r12
    movq	%r12, %rdi
    addq	%r15, %rdi
    jb	LBB0_2
## %bb.1:                               ## %next.17
    callq	_malloc
    testq	%rax, %rax
    je	LBB0_2
## %bb.4:                               ## %next.22
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%rax, %r14
    callq	_memcpy
    movq	%r14, %rdi
    addq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_memcpy
    movq	%r14, %rax
    jmp	LBB0_3
LBB0_2:
    xorl	%eax, %eax
LBB0_3:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_arch_flag            ## -- Begin function asmx_host_arch_flag
    .p2align	4
_asmx_host_arch_flag:                   ## @asmx_host_arch_flag
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    testl	%esi, %esi
    leaq	_host_march_prefix(%rip), %rax
    leaq	_host_mcpu_prefix(%rip), %r14
    cmoveq	%rax, %r14
    movq	%r14, %rdi
    callq	_strlen
    movq	%rax, %r15
    movq	%rbx, %rdi
    callq	_strlen
    movq	%rax, %r12
    incq	%r12
    movq	%r12, %rdi
    addq	%r15, %rdi
    jb	LBB1_4
## %bb.2:                               ## %next.17.i
    callq	_malloc
    testq	%rax, %rax
    je	LBB1_4
## %bb.3:                               ## %next.22.i
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%rax, %r14
    callq	_memcpy
    movq	%r14, %rdi
    addq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_memcpy
    movq	%r14, %rax
    jmp	LBB1_5
LBB1_4:
    xorl	%eax, %eax
LBB1_5:                                 ## %asmx_prefix_option.exit
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_stat_paths           ## -- Begin function asmx_host_stat_paths
    .p2align	4
_asmx_host_stat_paths:                  ## @asmx_host_stat_paths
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r12
    movq	%rdx, %rbx
    movq	%rsi, %r13
    movq	%rdx, %rsi
    callq	_stat
    movl	$-1, %r15d
    testl	%eax, %eax
    jne	LBB2_4
## %bb.1:                               ## %next.68
    movzbl	(%r12), %esi
    movzbl	1(%r12), %edx
    movzbl	2(%r12), %ebp
    movzbl	3(%r12), %r14d
    movzbl	4(%r12), %r12d
    movq	%rbx, %rdi
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	%r12, %rcx
    callq	_asmx_elf_word
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_elf_word
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	_stat
    xorl	%r15d, %r15d
    testl	%eax, %eax
    jne	LBB2_4
## %bb.2:                               ## %next.103
    movq	8(%rsp), %r13                   ## 8-byte Reload
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r12, %rcx
    callq	_asmx_elf_word
    cmpq	16(%rsp), %rax                  ## 8-byte Folded Reload
    jne	LBB2_4
## %bb.3:                               ## %next.117
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_elf_word
    xorl	%r15d, %r15d
    cmpq	%rax, %r13
    sete	%r15b
LBB2_4:                                 ## %common.ret
    movl	%r15d, %eax
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_copy_stream          ## -- Begin function asmx_host_copy_stream
    .p2align	4
_asmx_host_copy_stream:                 ## @asmx_host_copy_stream
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r15
    .p2align	4
LBB3_1:                                 ## %bb.read
                                        ## =>This Inner Loop Header: Depth=1
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_fread
    testq	%rax, %rax
    je	LBB3_4
## %bb.2:                               ## %next.147
                                        ##   in Loop: Header=BB3_1 Depth=1
    movq	%rax, %r13
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rax, %rdx
    movq	%r12, %rcx
    callq	_fwrite
    cmpq	%r13, %rax
    je	LBB3_1
## %bb.3:                               ## %common.ret
    movl	$1, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB3_4:                                 ## %bb.finished
    movq	%r15, %rdi
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_ferror                         ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_snapshot             ## -- Begin function asmx_host_snapshot
    .p2align	4
_asmx_host_snapshot:                    ## @asmx_host_snapshot
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r14
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB4_7
## %bb.1:                               ## %next.172
    movq	%rax, %rbx
    .p2align	4
LBB4_2:                                 ## %bb.read.i
                                        ## =>This Inner Loop Header: Depth=1
    movl	$1, %esi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	_fread
    testq	%rax, %rax
    je	LBB4_4
## %bb.3:                               ## %next.147.i
                                        ##   in Loop: Header=BB4_2 Depth=1
    movq	%rax, %r13
    movl	$1, %esi
    movq	%r12, %rdi
    movq	%rax, %rdx
    movq	%rbx, %rcx
    callq	_fwrite
    cmpq	%r13, %rax
    je	LBB4_2
    jmp	LBB4_6
LBB4_4:                                 ## %asmx_host_copy_stream.exit
    movq	%r14, %rdi
    callq	_ferror
    testl	%eax, %eax
    jne	LBB4_6
## %bb.5:                               ## %next.183
    movq	%rbx, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    je	LBB4_8
LBB4_6:                                 ## %bb.close_output
    movq	%rbx, %rdi
    callq	_fclose
LBB4_7:                                 ## %common.ret
    xorl	%ebx, %ebx
LBB4_8:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_validate_object      ## -- Begin function asmx_host_validate_object
    .p2align	4
_asmx_host_validate_object:             ## @asmx_host_validate_object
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
    movq	%r8, %rbp
    movq	%rcx, %rbx
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	%rdi, %r14
    xorl	%esi, %esi
    movl	$2, %edx
    callq	_fseek
    movl	$1, %r12d
    testl	%eax, %eax
    jne	LBB5_9
## %bb.1:                               ## %next.208
    movq	%rbp, 16(%rsp)                  ## 8-byte Spill
    movq	%r14, %rdi
    callq	_ftell
    cmpq	$64, %rax
    jl	LBB5_9
## %bb.2:                               ## %next.215
    movq	%rax, %rbp
    movq	%r14, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    jne	LBB5_9
## %bb.3:                               ## %next.222
    movq	%rbp, %rdi
    callq	_malloc
    testq	%rax, %rax
    je	LBB5_9
## %bb.4:                               ## %next.227
    movl	$1, %esi
    movq	%rax, %rdi
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	%rbp, %rdx
    movq	%r14, %rcx
    callq	_fread
    movl	$1, %r12d
    cmpq	%rbp, %rax
    je	LBB5_6
## %bb.5:
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    jmp	LBB5_8
LBB5_6:                                 ## %next.240
    movq	8(%rsp), %r14                   ## 8-byte Reload
    movq	%r14, %rdi
    movq	%rbp, %rsi
    movq	%r13, %rdx
    movq	%r15, %rcx
    movq	%rbx, %r8
    callq	_asmx_validate_native_elf
    testq	%rax, %rax
    movq	%r14, %rdi
    je	LBB5_8
## %bb.7:                               ## %next.253
    movq	%rdi, %r14
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	%rbx, %r8
    callq	_asmx_emit_native_elf_data
    movq	%r14, %rdi
    movq	%rax, %r12
LBB5_8:                                 ## %bb.release
    callq	_free
LBB5_9:                                 ## %common.ret
    movl	%r12d, %eax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_tokenize             ## -- Begin function asmx_host_tokenize
    .p2align	4
_asmx_host_tokenize:                    ## @asmx_host_tokenize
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
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    movq	%rcx, %r13
    movq	%rdx, 8(%rsp)                   ## 8-byte Spill
    movq	%rsi, %rbx
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    leaq	800(%rsi), %r14
    leaq	992(%rsi), %r15
    xorl	%eax, %eax
    cmpq	$4, %rcx
    setne	%al
    negq	%rax
    movl	$4294967295, %ebp               ## imm = 0xFFFFFFFF
    orq	%rax, %rbp
    .p2align	4
LBB6_1:                                 ## %bb.read
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    leaq	8(%rbx), %rsi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    callq	_getline
    cmpq	%rax, %rbp
    je	LBB6_8
## %bb.2:                               ## %next.296
                                        ##   in Loop: Header=BB6_1 Depth=1
    movq	%rax, %r12
    incq	9184(%rbx)
    movq	%rax, 16(%rbx)
    movq	%rbx, %rdi
    xorl	%esi, %esi
    movq	%r13, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_elf_word
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	8(%rsp), %r8                    ## 8-byte Reload
    callq	_asmx_scan_mode
    testq	%rax, %rax
    je	LBB6_1
## %bb.3:                               ## %next.296
    cmpq	$-1, %rax
    je	LBB6_10
## %bb.4:                               ## %next.331
    movq	%rax, 792(%rbx)
    addq	$24, %rbx
    .p2align	4
LBB6_5:                                 ## %bb.resolve
                                        ## =>This Inner Loop Header: Depth=1
    movzwl	(%r14), %ecx
    addq	%r15, %rcx
    movq	%rcx, (%rbx)
    addq	$8, %rbx
    addq	$2, %r14
    decq	%rax
    jne	LBB6_5
## %bb.6:
    movl	$1, %eax
    jmp	LBB6_7
LBB6_8:                                 ## %bb.eof
    movq	(%rsp), %rdi                    ## 8-byte Reload
    callq	_ferror
    testl	%eax, %eax
    je	LBB6_9
LBB6_10:                                ## %bb.error
    movq	$-1, %rax
LBB6_7:                                 ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB6_9:
    xorl	%eax, %eax
    jmp	LBB6_7
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_vector_source        ## -- Begin function asmx_host_vector_source
    .p2align	4
_asmx_host_vector_source:               ## @asmx_host_vector_source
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 16(%rsp)                   ## 8-byte Spill
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, (%rsp)                    ## 8-byte Spill
    movq	%rsi, %rbp
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB7_14
## %bb.1:                               ## %next.374
    movq	%rax, %rbx
    movq	%r14, 24(%rsp)                  ## 8-byte Spill
    leaq	_reserved_vector_name(%rip), %r13
LBB7_2:                                 ## %bb.next_line
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB7_5 Depth 2
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %rsi
    xorl	%edx, %edx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	16(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_host_tokenize
    cmpq	$-1, %rax
    je	LBB7_13
## %bb.3:                               ## %bb.next_line
                                        ##   in Loop: Header=BB7_2 Depth=1
    testq	%rax, %rax
    je	LBB7_12
## %bb.4:                               ## %next.393
                                        ##   in Loop: Header=BB7_2 Depth=1
    movq	792(%rbp), %r14
    cmpq	$1, %r14
    movq	%r14, %r12
    adcq	$0, %r12
    leaq	24(%rbp), %r15
    .p2align	4
LBB7_5:                                 ## %bb.scan_names
                                        ##   Parent Loop BB7_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%r15), %rdi
    movl	$7, %edx
    movq	%r13, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB7_13
## %bb.6:                               ## %next.408
                                        ##   in Loop: Header=BB7_5 Depth=2
    addq	$8, %r15
    decq	%r12
    jne	LBB7_5
## %bb.7:                               ## %next.415
                                        ##   in Loop: Header=BB7_2 Depth=1
    leaq	24(%rbp), %rax
    movq	(%rax), %rax
    cmpb	$118, (%rax)
    jne	LBB7_10
## %bb.8:                               ## %next.423
                                        ##   in Loop: Header=BB7_2 Depth=1
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    leaq	24(%rbp), %rdx
    movq	%r14, %rcx
    callq	_asmx_vector_expand
    testq	%rax, %rax
    je	LBB7_10
## %bb.9:                               ## %next.434
                                        ##   in Loop: Header=BB7_2 Depth=1
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    jne	LBB7_2
    jmp	LBB7_13
    .p2align	4
LBB7_10:                                ## %bb.copy
                                        ##   in Loop: Header=BB7_2 Depth=1
    movq	%rbp, %rdi
    xorl	%esi, %esi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_elf_word
    movq	16(%rbp), %r12
    movl	$1, %esi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	_fwrite
    cmpq	%rax, %r12
    je	LBB7_2
    jmp	LBB7_13
LBB7_12:                                ## %bb.finish
    movq	%rbx, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    je	LBB7_15
LBB7_13:                                ## %bb.close_output
    movq	%rbx, %rdi
    callq	_fclose
LBB7_14:                                ## %common.ret
    xorl	%ebx, %ebx
LBB7_15:                                ## %common.ret
    movq	%rbx, %rax
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_reserved_vector_name           ## @reserved_vector_name
_reserved_vector_name:
    .asciz	"__asmx_"

    .globl	_host_march_prefix              ## @host_march_prefix
_host_march_prefix:
    .asciz	"-march="

    .globl	_host_mcpu_prefix               ## @host_mcpu_prefix
_host_mcpu_prefix:
    .asciz	"-mcpu="

.subsections_via_symbols
