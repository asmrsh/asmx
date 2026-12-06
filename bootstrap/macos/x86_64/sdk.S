    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_sdk_append_flags               ## -- Begin function sdk_append_flags
    .p2align	4
_sdk_append_flags:                      ## @sdk_append_flags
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
    movq	%rdi, %r15
    cmpb	$0, (%rsi)
    je	LBB0_3
## %bb.1:                               ## %next.7.preheader
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rsi, %r13
    .p2align	4
LBB0_2:                                 ## %next.7
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_append_host_pointer
    movq	%rax, %r15
    movq	%r13, %rdi
    callq	_strlen
    leaq	1(%r12,%rax), %r13
    cmpb	$0, 1(%r12,%rax)
    movq	%r13, %r12
    jne	LBB0_2
LBB0_3:                                 ## %bb.done
    movq	%r15, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_sdk_run                        ## -- Begin function sdk_run
    .p2align	4
_sdk_run:                               ## @sdk_run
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
    movq	%r8, %rbx
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    leaq	_sdk_quiet(%rip), %rdi
    callq	_getenv
    testq	%rax, %rax
    je	LBB1_5
## %bb.1:                               ## %next.37
    leaq	_sdk_null(%rip), %rdi
    leaq	_sdk_write(%rip), %rsi
    callq	_fopen
    testq	%rax, %rax
    je	LBB1_3
## %bb.2:                               ## %bb.run
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rax, %r8
    movq	%rbx, %r9
    movq	%rax, %rbx
    callq	_asmx_host_process
    movq	%rax, %r14
    movq	%rbx, %rdi
    callq	_fclose
    movq	%r14, %rax
    jmp	LBB1_4
LBB1_5:                                 ## %bb.run.thread
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    movq	%rbx, %r9
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_host_process              ## TAILCALL
LBB1_3:                                 ## %common.ret
    movl	$1, %eax
LBB1_4:                                 ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_sdk_emit_files                 ## -- Begin function sdk_emit_files
    .p2align	4
_sdk_emit_files:                        ## @sdk_emit_files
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r13
    movq	%rcx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r12
    movq	%rdi, 8(%rdx)
    leaq	_sdk_path(%rip), %rsi
    leaq	_sdk_names(%rip), %rbp
    movq	%r14, %rdi
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	%rbp, %rcx
    callq	_asmx_render
    leaq	_sdk_write(%rip), %rsi
    movq	%r14, %rdi
    callq	_fopen
    testq	%rax, %rax
    je	LBB2_15
## %bb.1:                               ## %next.103
    movq	%rax, %r15
    movq	%r14, 16(%rsp)                  ## 8-byte Spill
    movl	$8, %edx
    movq	%rbx, %rdi
    xorl	%esi, %esi
    movq	%r13, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r14
    movl	$8, %esi
    movl	$8, %edx
    movq	%rbx, (%rsp)                    ## 8-byte Spill
    movq	%rbx, %rdi
    movq	%r13, 8(%rsp)                   ## 8-byte Spill
    movq	%r13, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r13
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rax, %rdx
    movq	%r15, %rcx
    callq	_fwrite
    movq	%rax, %r14
    movq	%r15, %rdi
    callq	_fclose
    testl	%eax, %eax
    jne	LBB2_15
## %bb.2:                               ## %next.103
    cmpq	%r14, %r13
    jne	LBB2_15
## %bb.3:                               ## %next.140
    movl	%r12d, %eax
    shrl	$8, %eax
    movl	%r12d, %ecx
    shrl	$16, %ecx
    movq	%r12, %rdx
    shrq	$32, %rdx
    movq	%r12, %rsi
    shrq	$40, %rsi
    movq	%r12, %rdi
    shrq	$48, %rdi
    movq	%r12, %r8
    shrq	$56, %r8
    movd	%r12d, %xmm0
    shrl	$24, %r12d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r12d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movdqa	%xmm0, 32(%rsp)                 ## 16-byte Spill
    movq	%rbp, %rdi
    callq	_strlen
    movq	%rax, %r15
    leaq	1(%rax,%rbp), %r13
    movq	16(%rsp), %rax                  ## 8-byte Reload
    leaq	1024(%rax), %r14
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movaps	32(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, 8(%rbx)
    leaq	_sdk_path(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    leaq	_sdk_write(%rip), %rsi
    movq	%r14, %rdi
    callq	_fopen
    movq	%rax, %r12
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB2_16
## %bb.4:                               ## %next.103.1
    movq	%r13, 56(%rsp)                  ## 8-byte Spill
    movq	%r15, 64(%rsp)                  ## 8-byte Spill
    movq	(%rsp), %rax                    ## 8-byte Reload
    leaq	16(%rax), %r14
    movl	$8, %edx
    movq	%r14, %rdi
    xorl	%esi, %esi
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	%r15, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r13
    movl	$8, %esi
    movl	$8, %edx
    movq	%r14, %rdi
    movq	%r15, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r15
    movl	$1, %esi
    movq	%r13, %rdi
    movq	%rax, %rdx
    movq	%r12, %rcx
    callq	_fwrite
    movq	%rax, %r14
    movq	%r12, %rdi
    callq	_fclose
    testl	%eax, %eax
    jne	LBB2_15
## %bb.5:                               ## %next.103.1
    cmpq	%r14, %r15
    jne	LBB2_15
## %bb.6:                               ## %next.140.1
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    callq	_strlen
    addq	64(%rsp), %rbp                  ## 8-byte Folded Reload
    leaq	2(%rax,%rbp), %r12
    movq	16(%rsp), %r13                  ## 8-byte Reload
    leaq	2048(%r13), %r14
    movaps	32(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, 8(%rbx)
    leaq	_sdk_path(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    leaq	_sdk_write(%rip), %rsi
    movq	%r14, %rdi
    callq	_fopen
    movq	%rax, %rbp
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB2_16
## %bb.7:                               ## %next.103.2
    movq	(%rsp), %rbx                    ## 8-byte Reload
    addq	$32, %rbx
    movl	$8, %edx
    movq	%rbx, %rdi
    xorl	%esi, %esi
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	%r15, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r14
    movl	$8, %esi
    movl	$8, %edx
    movq	%rbx, %rdi
    movq	%r15, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r15
    movl	$1, %esi
    movq	%r14, %rdi
    movq	%rax, %rdx
    movq	%rbp, %rcx
    callq	_fwrite
    movq	%rax, %r14
    movq	%rbp, %rdi
    callq	_fclose
    testl	%eax, %eax
    jne	LBB2_15
## %bb.8:                               ## %next.103.2
    cmpq	%r14, %r15
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movl	$1, %eax
    jne	LBB2_16
## %bb.9:                               ## %next.140.2
    movq	%r12, %rdi
    callq	_strlen
    leaq	1(%r12,%rax), %rcx
    addq	$3072, %r13                     ## imm = 0xC00
    movaps	32(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, 8(%rbx)
    leaq	_sdk_path(%rip), %rsi
    movq	%r13, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    xorl	%eax, %eax
    jmp	LBB2_16
LBB2_15:
    movl	$1, %eax
LBB2_16:                                ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_sdk_compile                    ## -- Begin function sdk_compile
    .p2align	4
_sdk_compile:                           ## @sdk_compile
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
    movq	%r9, %r15
    movq	%r8, %r12
    movq	%rdx, %r14
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    movq	8(%rdi), %rbx
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    movq	16(%rdi), %rsi
    movq	%rcx, 8(%rsp)                   ## 8-byte Spill
    movq	%rcx, %rdi
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    movq	%r8, %rdx
    movq	%r9, %rcx
    callq	_append_host_pointer
    leaq	_sdk_no_config(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    leaq	_sdk_target(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %r13
    leaq	_sdk_base_flags(%rip), %rbx
    movq	%rbx, %rbp
    .p2align	4
LBB3_1:                                 ## %next.7.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %r13
    movq	%rbx, %rdi
    callq	_strlen
    leaq	1(%rbp,%rax), %rbx
    cmpb	$0, 1(%rbp,%rax)
    movq	%rbx, %rbp
    jne	LBB3_1
## %bb.2:                               ## %sdk_append_flags.exit
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	40(%rbx), %rdi
    testq	%rdi, %rdi
    je	LBB3_3
## %bb.4:                               ## %next.216
    leaq	_sdk_sysroot(%rip), %rsi
    callq	_asmx_prefix_option
    testq	%rax, %rax
    je	LBB3_5
## %bb.6:                               ## %next.224
    movq	%r13, %rdi
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %r13
    jmp	LBB3_7
LBB3_3:
    movq	$0, 16(%rsp)                    ## 8-byte Folded Spill
LBB3_7:                                 ## %bb.abi
    movzbl	104(%rbx), %eax
    cmpl	$1, %eax
    je	LBB3_8
## %bb.9:                               ## %bb.abi
    cmpl	$3, %eax
    je	LBB3_12
## %bb.10:                              ## %bb.abi
    cmpl	$2, %eax
    jne	LBB3_14
## %bb.11:                              ## %bb.mips
    leaq	_sdk_mips(%rip), %rsi
    jmp	LBB3_13
LBB3_5:
    movl	$1, %ebx
    jmp	LBB3_24
LBB3_12:                                ## %bb.thumb
    leaq	_sdk_thumb(%rip), %rsi
    jmp	LBB3_13
LBB3_8:
    leaq	_sdk_power(%rip), %rsi
LBB3_13:                                ## %bb.append_abi
    movq	%r13, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %r13
LBB3_14:                                ## %bb.defines
    movq	8(%rsp), %rax                   ## 8-byte Reload
    addq	$448, %rax                      ## imm = 0x1C0
    movq	%rax, (%rsp)                    ## 8-byte Spill
    shrq	$13, %r14
    leaq	_sdk_defines(%rip), %rbx
    movl	$13, %ebp
    jmp	LBB3_15
    .p2align	4
LBB3_17:                                ## %bb.advance
                                        ##   in Loop: Header=BB3_15 Depth=1
    movq	%rbx, %rdi
    callq	_strlen
    leaq	1(%rbx,%rax), %rbx
    shrq	%r14
    decq	%rbp
    je	LBB3_18
LBB3_15:                                ## %next.255
                                        ## =>This Inner Loop Header: Depth=1
    testb	$1, %r14b
    je	LBB3_17
## %bb.16:                              ## %next.259
                                        ##   in Loop: Header=BB3_15 Depth=1
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %r13
    jmp	LBB3_17
LBB3_18:                                ## %bb.compile
    leaq	_sdk_output(%rip), %rsi
    movq	%r13, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    leaq	3072(%rbx), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_append_host_pointer
    leaq	_sdk_quiet(%rip), %rdi
    callq	_getenv
    testq	%rax, %rax
    je	LBB3_19
## %bb.20:                              ## %next.37.i
    leaq	_sdk_null(%rip), %rdi
    leaq	_sdk_write(%rip), %rsi
    callq	_fopen
    testq	%rax, %rax
    je	LBB3_21
## %bb.22:                              ## %bb.run.i
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    movq	%rax, %r8
    movq	(%rsp), %r9                     ## 8-byte Reload
    movq	%rax, %r14
    callq	_asmx_host_process
    movq	%rax, %rbx
    movq	%r14, %rdi
    callq	_fclose
    jmp	LBB3_23
LBB3_19:                                ## %bb.run.thread.i
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    movq	(%rsp), %r9                     ## 8-byte Reload
    callq	_asmx_host_process
    movq	%rax, %rbx
    jmp	LBB3_23
LBB3_21:
    movl	$1, %ebx
LBB3_23:                                ## %sdk_run.exit
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    callq	_free
LBB3_24:                                ## %common.ret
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
    .globl	_sdk_validate_imports           ## -- Begin function sdk_validate_imports
    .p2align	4
_sdk_validate_imports:                  ## @sdk_validate_imports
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r14
    movq	%rsi, %r15
    leaq	_sdk_read(%rip), %rsi
    callq	_fopen
    testq	%rax, %rax
    je	LBB4_1
## %bb.2:                               ## %bb.next.preheader
    movq	%rax, %rbx
    movq	%r14, %rdi
    movl	$8192, %esi                     ## imm = 0x2000
    movq	%rax, %rdx
    callq	_fgets
    testq	%rax, %rax
    je	LBB4_11
## %bb.3:                               ## %next.351.preheader
    movq	%rax, %r13
    leaq	_sdk_declare(%rip), %rbp
    jmp	LBB4_4
    .p2align	4
LBB4_9:                                 ## %bb.declaration
                                        ##   in Loop: Header=BB4_4 Depth=1
    movl	$8, %edx
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB4_6
LBB4_10:                                ## %bb.next.backedge
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%r14, %rdi
    movl	$8192, %esi                     ## imm = 0x2000
    movq	%rbx, %rdx
    callq	_fgets
    movq	%rax, %r13
    testq	%rax, %rax
    je	LBB4_11
LBB4_4:                                 ## %next.351
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$64, (%r13)
    jne	LBB4_9
## %bb.5:                               ## %next.357
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rdi
    leaq	_sdk_external(%rip), %rsi
    callq	_strstr
    testq	%rax, %rax
    je	LBB4_10
LBB4_6:                                 ## %bb.name
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%r13, %rdi
    movl	$64, %esi
    callq	_strchr
    testq	%rax, %rax
    je	LBB4_10
## %bb.7:                               ## %next.380
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r13
    movq	%rax, %r12
    incq	%r13
    movq	%r13, %rdi
    leaq	_sdk_symbol_end(%rip), %rsi
    callq	_strcspn
    movb	$0, 1(%r12,%rax)
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB4_10
## %bb.8:
    movl	$1, %r14d
    jmp	LBB4_12
LBB4_11:                                ## %bb.eof
    movq	%rbx, %rdi
    callq	_ferror
    movl	%eax, %r14d
LBB4_12:                                ## %bb.close
    movq	%rbx, %rdi
    callq	_fclose
    movl	%eax, %eax
    orq	%r14, %rax
    jmp	LBB4_13
LBB4_1:
    movl	$1, %eax
LBB4_13:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_link_sdk                  ## -- Begin function asmx_link_sdk
    .p2align	4
_asmx_link_sdk:                         ## @asmx_link_sdk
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
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, 8(%rsp)                   ## 8-byte Spill
    movq	%rsi, %r12
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    leaq	4128(%r9), %r14
    leaq	_sdk_folder_template(%rip), %rsi
    xorl	%r13d, %r13d
    movq	%r9, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    callq	_mkdtemp
    testq	%rax, %rax
    je	LBB5_22
## %bb.1:                               ## %next.440
    movq	88(%rsp), %r8
    leaq	32(%rbx), %r13
    movb	$0, 32(%rbx)
    movb	$0, 1056(%rbx)
    movb	$0, 2080(%rbx)
    movb	$0, 3104(%rbx)
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%r13, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	%r8, %r15
    callq	_sdk_emit_files
    testq	%rax, %rax
    je	LBB5_3
## %bb.2:
    leaq	3104(%rbx), %r15
    xorl	%ebp, %ebp
    movq	%r13, %rdi
    jmp	LBB5_13
LBB5_3:                                 ## %next.461
    movq	80(%rsp), %r8
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    movq	%r15, %r9
    callq	_sdk_compile
    testq	%rax, %rax
    movq	%r13, %rdi
    je	LBB5_5
## %bb.4:
    leaq	3104(%rbx), %r15
    xorl	%ebp, %ebp
    jmp	LBB5_13
LBB5_5:                                 ## %next.476
    movq	%r15, %r13
    movq	%rdi, %r12
    leaq	4584(%rbx), %rdx
    movq	8(%rsp), %rax                   ## 8-byte Reload
    leaq	104(%rax), %rsi
    leaq	3104(%rbx), %rdi
    movq	%rdi, %r15
    callq	_sdk_validate_imports
    testq	%rax, %rax
    je	LBB5_6
LBB5_11:                                ## %bb.cleanup
    xorl	%ebp, %ebp
LBB5_12:                                ## %bb.cleanup
    movq	%r12, %rdi
    jmp	LBB5_13
LBB5_6:                                 ## %next.489
    xorl	%ebp, %ebp
    movq	(%rsp), %rdi                    ## 8-byte Reload
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    movq	%r12, %rdi
    je	LBB5_7
LBB5_13:                                ## %bb.cleanup
    cmpb	$0, (%rdi)
    je	LBB5_15
## %bb.14:                              ## %next.590
    callq	_unlink
LBB5_15:                                ## %bb.next_path
    cmpb	$0, 1056(%rbx)
    movq	%rbp, %r13
    je	LBB5_17
## %bb.16:                              ## %next.590.1
    leaq	1056(%rbx), %rdi
    callq	_unlink
LBB5_17:                                ## %bb.next_path.1
    cmpb	$0, 2080(%rbx)
    je	LBB5_19
## %bb.18:                              ## %next.590.2
    leaq	2080(%rbx), %rdi
    callq	_unlink
LBB5_19:                                ## %bb.next_path.2
    cmpb	$0, 3104(%rbx)
    je	LBB5_21
## %bb.20:                              ## %next.590.3
    movq	%r15, %rdi
    callq	_unlink
LBB5_21:                                ## %bb.next_path.3
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    callq	_rmdir
LBB5_22:                                ## %common.ret
    movq	%r13, %rax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_7:                                 ## %next.496
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB5_11
## %bb.8:                               ## %next.499
    movq	%rax, %r14
    leaq	_sdk_link_command(%rip), %rsi
    leaq	4128(%rbx), %rdi
    movq	80(%rsp), %rbp
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_append_host_pointer
    leaq	_sdk_link_flags(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_sdk_append_flags
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_append_host_pointer
    leaq	_sdk_output(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_append_host_pointer
    leaq	_sdk_stdio(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_append_host_pointer
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    callq	_append_host_pointer
    leaq	_sdk_link_command(%rip), %rdi
    leaq	4128(%rbx), %rsi
    movq	(%rsp), %rbp                    ## 8-byte Reload
    movq	%rbp, %rdx
    movq	%r14, %rcx
    leaq	4576(%rbx), %r8
    callq	_sdk_run
    testq	%rax, %rax
    je	LBB5_9
## %bb.10:                              ## %bb.close_output
    movq	%r14, %rdi
    callq	_fclose
    jmp	LBB5_11
LBB5_9:                                 ## %next.569
    movq	%rbp, %rdi
    callq	_fclose
    movq	%r14, %rbp
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	%r14, (%rax)
    jmp	LBB5_12
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_sdk_folder_template            ## @sdk_folder_template
_sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"

    .globl	_sdk_path                       ## @sdk_path
_sdk_path:
    .asciz	"#b/#s"

    .globl	_sdk_names                      ## @sdk_names
_sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"

    .globl	_sdk_base_flags                 ## @sdk_base_flags
_sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"

    .globl	_sdk_defines                    ## @sdk_defines
_sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"

    .globl	_sdk_no_config                  ## @sdk_no_config
_sdk_no_config:
    .asciz	"--no-default-config"

    .globl	_sdk_target                     ## @sdk_target
_sdk_target:
    .asciz	"-target"

    .globl	_sdk_output                     ## @sdk_output
_sdk_output:
    .asciz	"-o"

    .globl	_sdk_mips                       ## @sdk_mips
_sdk_mips:
    .asciz	"-mabi=64"

    .globl	_sdk_power                      ## @sdk_power
_sdk_power:
    .asciz	"-mabi=elfv2"

    .globl	_sdk_thumb                      ## @sdk_thumb
_sdk_thumb:
    .asciz	"-mthumb"

    .globl	_sdk_sysroot                    ## @sdk_sysroot
_sdk_sysroot:
    .asciz	"--sysroot="

    .globl	_sdk_link_command               ## @sdk_link_command
_sdk_link_command:
    .asciz	"llvm-link"

    .globl	_sdk_link_flags                 ## @sdk_link_flags
_sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"

    .globl	_sdk_stdio                      ## @sdk_stdio
_sdk_stdio:
    .asciz	"-"

    .globl	_sdk_read                       ## @sdk_read
_sdk_read:
    .asciz	"r"

    .globl	_sdk_write                      ## @sdk_write
_sdk_write:
    .asciz	"wb"

    .globl	_sdk_quiet                      ## @sdk_quiet
_sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	_sdk_null                       ## @sdk_null
_sdk_null:
    .asciz	"/dev/null"

    .globl	_sdk_external                   ## @sdk_external
_sdk_external:
    .asciz	" external "

    .globl	_sdk_declare                    ## @sdk_declare
_sdk_declare:
    .asciz	"declare "

    .globl	_sdk_symbol_end                 ## @sdk_symbol_end
_sdk_symbol_end:
    .asciz	" ()=,"

.subsections_via_symbols
