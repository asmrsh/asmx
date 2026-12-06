    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_native_reloc_target            ## -- Begin function native_reloc_target
    .p2align	4
_native_reloc_target:                   ## @native_reloc_target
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
    movq	136(%rdi), %rax
    movq	8(%rax), %r12
    movl	$1, %eax
    testq	%r12, %r12
    je	LBB0_13
## %bb.1:                               ## %next.8
    movq	%rdx, %r15
    movq	%rdi, %rbx
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    leaq	_reloc_x32(%rip), %rsi
    movq	%r12, %rdi
    callq	_strstr
    testq	%rax, %rax
    jne	LBB0_14
## %bb.2:                               ## %next.18
    leaq	_reloc_ilp32(%rip), %rsi
    movq	%r12, %rdi
    callq	_strstr
    testq	%rax, %rax
    je	LBB0_3
LBB0_14:                                ## %bb.incompatible
    testq	%r15, %r15
    leaq	_reloc_wrong_target32_le(%rip), %rax
    leaq	_reloc_wrong_target32_be(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_reloc_wrong_target(%rip), %rax
    leaq	_reloc_wrong_target_be(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpq	$8, (%rsp)                      ## 8-byte Folded Reload
    cmovneq	%rcx, %rdx
    movq	%rdx, 152(%rbx)
LBB0_12:
    xorl	%eax, %eax
LBB0_13:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB0_3:                                 ## %next.26
    testq	%r15, %r15
    leaq	_reloc_targets32_le(%rip), %rax
    leaq	_reloc_targets32_be(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_reloc_targets64_le(%rip), %rax
    leaq	_reloc_targets64_be(%rip), %r14
    cmoveq	%rax, %r14
    cmpq	$8, (%rsp)                      ## 8-byte Folded Reload
    cmovneq	%rcx, %r14
    cmpb	$0, (%r14)
    je	LBB0_9
## %bb.4:                               ## %next.46.preheader
    movq	%r14, %r13
    jmp	LBB0_5
    .p2align	4
LBB0_8:                                 ## %bb.advance
                                        ##   in Loop: Header=BB0_5 Depth=1
    leaq	1(%r14,%rbp), %r13
    cmpb	$0, 1(%r14,%rbp)
    movq	%r13, %r14
    je	LBB0_9
LBB0_5:                                 ## %next.46
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	_strlen
    movq	%rax, %rbp
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB0_8
## %bb.6:                               ## %next.58
                                        ##   in Loop: Header=BB0_5 Depth=1
    cmpb	$45, (%r12,%rbp)
    jne	LBB0_8
## %bb.7:
    movl	$1, %eax
    jmp	LBB0_13
LBB0_9:                                 ## %next.75.preheader
    leaq	_reloc_other_targets(%rip), %r13
    movq	%r13, %r14
    .p2align	4
LBB0_10:                                ## %next.75
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	_strlen
    movq	%rax, %rbp
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB0_14
## %bb.11:                              ## %next.87
                                        ##   in Loop: Header=BB0_10 Depth=1
    leaq	1(%r14,%rbp), %r13
    cmpb	$0, 1(%r14,%rbp)
    movq	%r13, %r14
    jne	LBB0_10
    jmp	LBB0_12
    .cfi_endproc
                                        ## -- End function
    .globl	_native_reloc_write             ## -- Begin function native_reloc_write
    .p2align	4
_native_reloc_write:                    ## @native_reloc_write
## %bb.0:                               ## %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rcx
    retq
                                        ## -- End function
    .globl	_native_reloc_symbol            ## -- Begin function native_reloc_symbol
    .p2align	4
_native_reloc_symbol:                   ## @native_reloc_symbol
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
    movq	104(%rsp), %r14
    xorl	%eax, %eax
    cmpq	$8, %r14
    setne	%al
    movzbl	4(%rdi,%rax,8), %r12d
    andb	$15, %r12b
    movl	$1, %ebx
    cmpb	$6, %r12b
    je	LBB2_15
## %bb.1:                               ## %next.146
    movq	%r8, %rbp
    movq	%rsi, %r13
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	112(%rsp), %rcx
    xorl	%eax, %eax
    cmpq	$8, %r14
    setne	%al
    leaq	6(,%rax,8), %rsi
    movl	$2, %edx
    movq	%rdi, %r15
    callq	_asmx_elf_word
    cmpq	%rbp, %rax
    jae	LBB2_15
## %bb.2:                               ## %next.161
    movq	96(%rsp), %rbp
    cmpb	$3, %r12b
    jne	LBB2_3
## %bb.18:                              ## %bb.anonymous
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    testl	%ecx, %ecx
    je	LBB2_15
## %bb.19:                              ## %bb.anonymous
    cmpl	$3, %ecx
    je	LBB2_15
## %bb.20:                              ## %next.249
    movq	%r15, %rdi
    leaq	24(%rbp), %rbx
    movq	24(%rbp), %r15
    movq	%r14, %rsi
    movq	%r14, %rdx
    movq	112(%rsp), %rcx
    movq	%rax, %r12
    callq	_asmx_elf_word
    movq	%rax, %r14
    addq	%r15, %r14
    movq	%r12, 16(%rbp)
    movq	%rbx, %rbp
    jmp	LBB2_14
LBB2_3:                                 ## %next.165
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	112(%rsp), %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB2_15
## %bb.4:                               ## %next.174
    movq	%r13, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%rax, %rdx
    callq	_asmx_elf_string
    testq	%rax, %rax
    je	LBB2_15
## %bb.5:                               ## %next.183
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB2_15
## %bb.6:                               ## %next.188
    movq	24(%rsp), %rax                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB2_12
## %bb.7:                               ## %next.190
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    cmpl	$3, %ecx
    movq	8(%rsp), %rax                   ## 8-byte Reload
    je	LBB2_15
## %bb.8:                               ## %next.190
    testl	%ecx, %ecx
    jne	LBB2_16
## %bb.9:                               ## %next.195
    movq	144(%rax), %rsi
    movq	%r14, %rdi
    jmp	LBB2_10
LBB2_12:                                ## %bb.external
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	144(%rax), %r15
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_find_native_external_data
    testq	%rax, %rax
    jne	LBB2_17
## %bb.13:                              ## %next.217
    movq	%r14, %rdi
    movq	%r15, %rsi
LBB2_10:                                ## %next.195
    callq	_asmx_get_native_signature
    testq	%rax, %rax
    je	LBB2_15
## %bb.11:                              ## %next.204
    cmpq	$0, 24(%rbp)
    jne	LBB2_15
    jmp	LBB2_17
LBB2_16:                                ## %next.232
    cmpb	$1, %r12b
    ja	LBB2_15
LBB2_17:                                ## %bb.named
    addq	$8, %rbp
LBB2_14:                                ## %common.ret.sink.split
    movq	%r14, (%rbp)
    xorl	%ebx, %ebx
LBB2_15:                                ## %common.ret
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
    .globl	_native_reloc_unpack            ## -- Begin function native_reloc_unpack
    .p2align	4
_native_reloc_unpack:                   ## @native_reloc_unpack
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
    subq	$152, %rsp
    .cfi_def_cfa_offset 208
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, 128(%rsp)                  ## 8-byte Spill
    movq	%rcx, 120(%rsp)                 ## 8-byte Spill
    movq	%rdx, 112(%rsp)                 ## 8-byte Spill
    movq	216(%rsp), %rbp
    movq	120(%rsi), %r8
    xorl	%eax, %eax
    cmpq	$8, %rbp
    sete	%cl
    movl	$4294967295, %edx               ## imm = 0xFFFFFFFF
    movl	$255, %r9d
    cmoveq	%rdx, %r9
    movq	%r9, 32(%rsp)                   ## 8-byte Spill
    movl	$32, %edx
    movl	$8, %r9d
    cmoveq	%rdx, %r9
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    movq	%r8, 104(%rsp)                  ## 8-byte Spill
    testq	%r8, %r8
    je	LBB3_13
## %bb.1:                               ## %next.339.lr.ph
    movq	200(%rsi), %rdx
    movq	%rdx, 88(%rsp)                  ## 8-byte Spill
    movq	192(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 72(%rsp)                  ## 8-byte Spill
    movq	280(%rsi), %rdx
    movq	%rdx, 64(%rsp)                  ## 8-byte Spill
    movq	272(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 56(%rsp)                  ## 8-byte Spill
    movq	152(%rsi), %rdx
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    movq	40(%rsi), %rdx
    movq	%rdx, 144(%rsp)                 ## 8-byte Spill
    movq	88(%rsi), %rdx
    movq	%rdx, 48(%rsp)                  ## 8-byte Spill
    movq	112(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 136(%rsp)                 ## 8-byte Spill
    addq	32(%rsi), %rdi
    movq	%rdi, 80(%rsp)                  ## 8-byte Spill
    movb	%cl, %al
    leaq	16(,%rax,8), %rax
    movq	%rax, 96(%rsp)                  ## 8-byte Spill
    xorl	%r13d, %r13d
    xorl	%r14d, %r14d
    .p2align	4
LBB3_2:                                 ## %next.339
                                        ## =>This Inner Loop Header: Depth=1
    movq	136(%rsp), %rax                 ## 8-byte Reload
    leaq	(%rax,%r13), %r12
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%rbp, %rdx
    movq	224(%rsp), %rcx
    callq	_asmx_elf_word
    movq	%rax, %r15
    movq	144(%rsp), %rax                 ## 8-byte Reload
    subq	%r15, %rax
    setb	%cl
    cmpq	%r14, %r15
    jb	LBB3_20
## %bb.3:                               ## %next.339
                                        ##   in Loop: Header=BB3_2 Depth=1
    testb	%cl, %cl
    jne	LBB3_20
## %bb.4:                               ## %next.339
                                        ##   in Loop: Header=BB3_2 Depth=1
    cmpq	%rbp, %rax
    jb	LBB3_20
## %bb.5:                               ## %next.365
                                        ##   in Loop: Header=BB3_2 Depth=1
    cmpq	$0, 232(%rsp)
    je	LBB3_7
## %bb.6:                               ## %bb.reversed_info
                                        ##   in Loop: Header=BB3_2 Depth=1
    movl	$8, %esi
    movl	$4, %edx
    movq	%r12, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_elf_word
    movq	%rax, %r14
    movl	$12, %esi
    movl	$4, %edx
    movl	$1, %ecx
    movq	%r12, %rdi
    callq	_asmx_elf_word
    jmp	LBB3_8
    .p2align	4
LBB3_7:                                 ## %next.367
                                        ##   in Loop: Header=BB3_2 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	%rbp, %rdx
    movq	224(%rsp), %rcx
    callq	_asmx_elf_word
    movq	%rax, %r14
    andl	32(%rsp), %eax                  ## 4-byte Folded Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
                                        ## kill: def $cl killed $cl killed $rcx
    shrq	%cl, %r14
LBB3_8:                                 ## %bb.validate
                                        ##   in Loop: Header=BB3_2 Depth=1
    cmpq	208(%rsp), %rax
    movq	96(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB3_20
## %bb.9:                               ## %next.399
                                        ##   in Loop: Header=BB3_2 Depth=1
    imulq	%rcx, %r14
    movq	88(%rsp), %rax                  ## 8-byte Reload
    subq	%r14, %rax
    jbe	LBB3_20
## %bb.10:                              ## %next.399
                                        ##   in Loop: Header=BB3_2 Depth=1
    cmpq	%rcx, %rax
    jb	LBB3_20
## %bb.11:                              ## %next.415
                                        ##   in Loop: Header=BB3_2 Depth=1
    addq	72(%rsp), %r14                  ## 8-byte Folded Reload
    cmpq	$9, 48(%rsp)                    ## 8-byte Folded Reload
    cmoveq	80(%rsp), %r12                  ## 8-byte Folded Reload
    leaq	(%rbp,%rbp), %rsi
    cmoveq	%r15, %rsi
    movq	%r12, %rdi
    movq	%rbp, %rdx
    movq	224(%rsp), %r12
    movq	%r12, %rcx
    callq	_asmx_elf_word
    cmpq	$8, %rbp
    movslq	%eax, %rcx
    cmoveq	%rax, %rcx
    movq	%r15, (%rbx)
    movq	%rcx, 24(%rbx)
    movq	%r12, 16(%rsp)
    movq	%rbp, 8(%rsp)
    movq	%rbx, (%rsp)
    movq	%r14, %rdi
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	64(%rsp), %rdx                  ## 8-byte Reload
    movq	120(%rsp), %rcx                 ## 8-byte Reload
    movq	112(%rsp), %r8                  ## 8-byte Reload
    movq	128(%rsp), %r9                  ## 8-byte Reload
    callq	_native_reloc_symbol
    testq	%rax, %rax
    jne	LBB3_20
## %bb.12:                              ## %next.468
                                        ##   in Loop: Header=BB3_2 Depth=1
    addq	%rbp, %r15
    addq	$32, %rbx
    addq	40(%rsp), %r13                  ## 8-byte Folded Reload
    movq	%r15, %r14
    cmpq	%r13, 104(%rsp)                 ## 8-byte Folded Reload
    jne	LBB3_2
LBB3_13:
    xorl	%eax, %eax
    jmp	LBB3_21
LBB3_20:
    movl	$1, %eax
LBB3_21:                                ## %common.ret
    addq	$152, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_reloc_list              ## -- Begin function native_reloc_list
    .p2align	4
_native_reloc_list:                     ## @native_reloc_list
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
    movq	%r9, %rbx
    movq	%r8, %r13
    movq	%rcx, %r14
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    cmpq	$0, 96(%rsp)
    leaq	_reloc_bytes_type(%rip), %rax
    leaq	_reloc_bytes_value(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    xorl	%r15d, %r15d
    movq	%r8, %rbp
    .p2align	4
LBB4_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    movq	32(%rsp), %r12                  ## 8-byte Reload
    subq	$1, %rbp
    jb	LBB4_3
## %bb.2:                               ## %next.493
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	(%r14), %r12
LBB4_3:                                 ## %bb.chunk
                                        ##   in Loop: Header=BB4_1 Depth=1
    subq	%r15, %r12
    movq	%r12, 8192(%rbx)
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	LBB4_12
## %bb.4:                               ## %next.525
                                        ##   in Loop: Header=BB4_1 Depth=1
    cmpq	$0, 96(%rsp)
    je	LBB4_10
## %bb.5:                               ## %next.527
                                        ##   in Loop: Header=BB4_1 Depth=1
    addq	16(%rsp), %r15                  ## 8-byte Folded Reload
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	_asmx_emit_native_hex
    testq	%r13, %r13
    je	LBB4_12
## %bb.6:                               ## %next.527
                                        ##   in Loop: Header=BB4_1 Depth=1
    testq	%rax, %rax
    jne	LBB4_12
## %bb.7:                               ## %bb.pointer_value
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	24(%r14), %rax
    movq	%rax, 8192(%rbx)
    movq	16(%r14), %rax
    movq	%rax, 8200(%rbx)
    movq	8(%r14), %rcx
    testq	%rcx, %rcx
    leaq	_reloc_pointer_named(%rip), %rsi
    leaq	_reloc_pointer_section(%rip), %rax
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    callq	_asmx_render
    movq	%rbx, %rdi
    jmp	LBB4_8
    .p2align	4
LBB4_10:                                ## %bb.pointer
                                        ##   in Loop: Header=BB4_1 Depth=1
    leaq	_reloc_pointer_type(%rip), %rdi
    testq	%r13, %r13
    je	LBB4_11
LBB4_8:                                 ## %bb.advance
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	LBB4_12
## %bb.9:                               ## %next.585
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	(%r14), %r15
    addq	104(%rsp), %r15
    addq	$32, %r14
    movq	%rbp, %r13
    jmp	LBB4_1
LBB4_11:
    xorl	%eax, %eax
LBB4_12:                                ## %bb.done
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
    .globl	_asmx_emit_native_relocated     ## -- Begin function asmx_emit_native_relocated
    .p2align	4
_asmx_emit_native_relocated:            ## @asmx_emit_native_relocated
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
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, 80(%rsp)                   ## 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, 56(%rsp)                  ## 8-byte Spill
    movq	%rdi, %r12
    movq	(%rdx), %r15
    movq	8(%rdx), %rdi
    xorl	%ebp, %ebp
    cmpq	$2, %rdi
    sete	%r9b
    xorl	%eax, %eax
    movq	24(%rdx), %rsi
    cmpq	$2, %r15
    sete	%dl
    movl	$1, %r14d
    jne	LBB5_5
## %bb.1:                               ## %bb.wide_machine
    cmpq	$61, %rsi
    jg	LBB5_8
## %bb.2:                               ## %bb.wide_machine
    addq	$-8, %rsi
    cmpq	$35, %rsi
    ja	LBB5_28
## %bb.3:                               ## %bb.wide_machine
    leaq	LJTI5_0(%rip), %r8
    movslq	(%r8,%rsi,4), %rsi
    addq	%r8, %rsi
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%r12, 32(%rsp)                  ## 8-byte Spill
    jmpq	*%rsi
LBB5_4:                                 ## %bb.mips64
    xorl	%ecx, %ecx
    cmpq	$2, %rdi
    setne	%cl
    movq	%rcx, 40(%rsp)                  ## 8-byte Spill
    movl	$18, %r12d
    jmp	LBB5_19
LBB5_5:                                 ## %next.619
    cmpq	$39, %rsi
    jg	LBB5_12
## %bb.6:                               ## %next.619
    cmpq	$3, %rsi
    je	LBB5_14
## %bb.7:                               ## %next.619
    cmpq	$8, %rsi
    je	LBB5_17
    jmp	LBB5_28
LBB5_8:                                 ## %bb.wide_machine
    cmpq	$242, %rsi
    jg	LBB5_15
## %bb.9:                               ## %bb.wide_machine
    cmpq	$62, %rsi
    je	LBB5_32
## %bb.10:                              ## %bb.wide_machine
    cmpq	$183, %rsi
    jne	LBB5_28
## %bb.11:                              ## %bb.arm64
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%r12, 32(%rsp)                  ## 8-byte Spill
    movl	$257, %r12d                     ## imm = 0x101
    jmp	LBB5_18
LBB5_12:                                ## %next.619
    cmpq	$243, %rsi
    je	LBB5_14
## %bb.13:                              ## %next.619
    cmpq	$40, %rsi
    je	LBB5_17
    jmp	LBB5_28
LBB5_14:
    movq	$0, 40(%rsp)                    ## 8-byte Folded Spill
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%r12, 32(%rsp)                  ## 8-byte Spill
    movl	$1, %r12d
    jmp	LBB5_19
LBB5_15:                                ## %bb.wide_machine
    cmpq	$243, %rsi
    je	LBB5_17
## %bb.16:                              ## %bb.wide_machine
    cmpq	$258, %rsi                      ## imm = 0x102
    jne	LBB5_28
LBB5_17:                                ## %bb.arm_or_mips
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%r12, 32(%rsp)                  ## 8-byte Spill
    movl	$2, %r12d
LBB5_18:                                ## %bb.check_target
    movq	$0, 40(%rsp)                    ## 8-byte Folded Spill
LBB5_19:                                ## %bb.check_target
    movq	160(%rsp), %rdi
    movb	%r9b, %bpl
    movb	%dl, %al
    leaq	4(,%rax,4), %rsi
    movq	%rsi, 72(%rsp)                  ## 8-byte Spill
    movq	%rbp, %rdx
    callq	_native_reloc_target
    movl	$1, %r14d
    testq	%rax, %rax
    je	LBB5_28
## %bb.20:                              ## %next.632
    movq	%r12, 96(%rsp)                  ## 8-byte Spill
    movq	168(%rsp), %r12
    leaq	8408(%r12), %r8
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	%r8, 88(%rsp)                   ## 8-byte Spill
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB5_28
## %bb.21:                              ## %next.653
    cmpq	$1, 8416(%r12)
    jne	LBB5_28
## %bb.22:                              ## %next.659
    leaq	8488(%r12), %r8
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB5_28
## %bb.23:                              ## %next.672
    movq	8496(%r12), %rax
    cmpq	$9, %rax
    je	LBB5_25
## %bb.24:                              ## %next.672
    cmpq	$4, %rax
    jne	LBB5_28
LBB5_25:                                ## %next.683
    movq	%r15, %rcx
    xorq	$2, %rcx
    movq	%rax, %rdx
    xorq	$9, %rdx
    orq	%rcx, %rdx
    je	LBB5_28
## %bb.26:                              ## %next.688
    xorl	%ecx, %ecx
    cmpq	$4, %rax
    movq	72(%rsp), %rbx                  ## 8-byte Reload
    cmoveq	%rbx, %rcx
    leaq	(%rcx,%rbx,2), %rcx
    cmpq	%rcx, 8560(%r12)
    jne	LBB5_28
## %bb.27:                              ## %next.703
    movq	8528(%r12), %rax
    xorl	%edx, %edx
    divq	%rcx
    testq	%rdx, %rdx
    je	LBB5_33
LBB5_28:                                ## %common.ret
    movq	%r14, %rax
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_29:                                ## %bb.sparc
    movl	$32, %r12d
    jmp	LBB5_18
LBB5_30:                                ## %bb.powerpc
    movl	$38, %r12d
    jmp	LBB5_18
LBB5_31:                                ## %bb.s390x
    movl	$22, %r12d
    jmp	LBB5_18
LBB5_32:
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%r12, 32(%rsp)                  ## 8-byte Spill
    movq	$0, 40(%rsp)                    ## 8-byte Folded Spill
    movl	$1, %r12d
    jmp	LBB5_19
LBB5_33:                                ## %next.710
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    leaq	8568(%r12), %r8
    movq	8536(%r12), %rcx
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB5_28
## %bb.34:                              ## %next.728
    cmpq	$2, 8576(%r12)
    jne	LBB5_28
## %bb.35:                              ## %next.734
    xorl	%eax, %eax
    cmpq	$2, %r15
    sete	%al
    leaq	16(,%rax,8), %rax
    cmpq	%rax, 8640(%r12)
    jne	LBB5_28
## %bb.36:                              ## %next.743
    leaq	8648(%r12), %r8
    movq	8616(%r12), %rcx
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB5_28
## %bb.37:                              ## %next.758
    cmpq	$3, 8656(%r12)
    jne	LBB5_28
## %bb.38:                              ## %next.764
    movl	$32, %esi
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    callq	_calloc
    testq	%rax, %rax
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    je	LBB5_28
## %bb.39:                              ## %next.770
    movq	%rax, %r15
    movq	56(%r13), %rdx
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 24(%rsp)
    movq	%rbp, 16(%rsp)
    movq	%rbx, 8(%rsp)
    movq	96(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	88(%rsp), %rsi                  ## 8-byte Reload
    movq	160(%rsp), %rbx
    movq	%rbx, %r8
    movq	%r15, %r9
    callq	_native_reloc_unpack
    movl	$1, %r14d
    testq	%rax, %rax
    jne	LBB5_40
## %bb.41:                              ## %next.795
    movq	168(%rsp), %rbp
    leaq	8192(%rbp), %rdx
    movq	(%rbx), %r13
    addq	8440(%rbp), %r12
    movq	8448(%rbp), %rbx
    cmpq	$0, 176(%rsp)
    leaq	_reloc_constant(%rip), %rax
    leaq	_reloc_global(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	80(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8192(%rbp)
    leaq	_reloc_section_header(%rip), %rsi
    movq	%rbp, %rdi
    movq	%rdx, 56(%rsp)                  ## 8-byte Spill
    callq	_asmx_render
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_40
## %bb.42:                              ## %next.832
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	$0, (%rsp)
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    movq	64(%rsp), %r8                   ## 8-byte Reload
    movq	168(%rsp), %r9
    callq	_native_reloc_list
    testq	%rax, %rax
    je	LBB5_44
LBB5_43:
    movq	%rax, %r14
LBB5_40:                                ## %bb.release
    movq	%r15, %rdi
    callq	_free
    jmp	LBB5_28
LBB5_44:                                ## %next.850
    leaq	_reloc_list_bridge(%rip), %rdi
    movq	%r13, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_40
## %bb.45:                              ## %next.858
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	$1, (%rsp)
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    movq	64(%rsp), %r8                   ## 8-byte Reload
    movq	168(%rsp), %r9
    callq	_native_reloc_list
    testq	%rax, %rax
    jne	LBB5_43
## %bb.47:                              ## %next.876
    movq	168(%rsp), %rax
    movq	8472(%rax), %rax
    cmpq	$1, %rax
    adcq	$0, %rax
    leaq	-1(%rax), %rcx
    testq	%rcx, %rax
    jne	LBB5_40
## %bb.48:                              ## %next.888
    movq	168(%rsp), %rbx
    movq	%rax, 8192(%rbx)
    leaq	_reloc_list_finish(%rip), %rsi
    movq	%rbx, %rdi
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	_fputs
    xorl	%r14d, %r14d
    cmpl	$-1, %eax
    sete	%r14b
    jmp	LBB5_40
    .cfi_endproc
    .p2align	2
    .data_region jt32
L5_0_set_4 = LBB5_4-LJTI5_0
L5_0_set_28 = LBB5_28-LJTI5_0
L5_0_set_30 = LBB5_30-LJTI5_0
L5_0_set_31 = LBB5_31-LJTI5_0
L5_0_set_29 = LBB5_29-LJTI5_0
LJTI5_0:
    .long	L5_0_set_4
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_30
    .long	L5_0_set_31
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_28
    .long	L5_0_set_29
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_reloc_targets64_le             ## @reloc_targets64_le
_reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"

    .globl	_reloc_targets64_be             ## @reloc_targets64_be
_reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"

    .globl	_reloc_targets32_le             ## @reloc_targets32_le
_reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"

    .globl	_reloc_targets32_be             ## @reloc_targets32_be
_reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"

    .globl	_reloc_other_targets            ## @reloc_other_targets
_reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"

    .globl	_reloc_wrong_target             ## @reloc_wrong_target
_reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"

    .globl	_reloc_wrong_target_be          ## @reloc_wrong_target_be
_reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"

    .globl	_reloc_wrong_target32_le        ## @reloc_wrong_target32_le
_reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"

    .globl	_reloc_wrong_target32_be        ## @reloc_wrong_target32_be
_reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"

    .globl	_reloc_x32                      ## @reloc_x32
_reloc_x32:
    .asciz	"x32"

    .globl	_reloc_ilp32                    ## @reloc_ilp32
_reloc_ilp32:
    .asciz	"ilp32"

    .globl	_reloc_section_header           ## @reloc_section_header
_reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "

    .globl	_reloc_global                   ## @reloc_global
_reloc_global:
    .asciz	"global"

    .globl	_reloc_constant                 ## @reloc_constant
_reloc_constant:
    .asciz	"constant"

    .globl	_reloc_bytes_type               ## @reloc_bytes_type
_reloc_bytes_type:
    .asciz	"[#0 x i8]"

    .globl	_reloc_bytes_value              ## @reloc_bytes_value
_reloc_bytes_value:
    .asciz	"[#0 x i8] "

    .globl	_reloc_pointer_type             ## @reloc_pointer_type
_reloc_pointer_type:
    .asciz	", ptr, "

    .globl	_reloc_pointer_named            ## @reloc_pointer_named
_reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "

    .globl	_reloc_pointer_section          ## @reloc_pointer_section
_reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "

    .globl	_reloc_list_bridge              ## @reloc_list_bridge
_reloc_list_bridge:
    .asciz	" }> <{ "

    .globl	_reloc_list_finish              ## @reloc_list_finish
_reloc_list_finish:
    .asciz	" }>, align #0\n"

.subsections_via_symbols
