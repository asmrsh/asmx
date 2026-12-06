    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_o32_register                   ## -- Begin function o32_register
    .p2align	4
_o32_register:                          ## @o32_register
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
    cmpb	$36, (%rdi)
    jne	LBB0_9
## %bb.1:                               ## %next.7
    movq	%rsi, %r15
    movq	%rdi, %r14
    incq	%r14
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %rbx
    testq	%rax, %rax
    jne	LBB0_10
## %bb.2:                               ## %next.17
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_3
## %bb.7:                               ## %next.24
    movq	(%r15), %r12
    testq	%r12, %r12
    je	LBB0_10
## %bb.8:                               ## %next.28
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB0_11
LBB0_9:
    xorl	%ebx, %ebx
LBB0_10:                                ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
LBB0_3:                                 ## %next.47.preheader
    leaq	_o32_aliases+8(%rip), %r15
    movl	$2, %r12d
    xorl	%ebx, %ebx
    jmp	LBB0_4
    .p2align	4
LBB0_6:                                 ## %bb.advance
                                        ##   in Loop: Header=BB0_4 Depth=1
    incq	%r12
    addq	$4, %r15
    cmpq	$26, %r12
    je	LBB0_10
LBB0_4:                                 ## %next.47
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	LBB0_6
## %bb.5:                               ## %next.51
                                        ##   in Loop: Header=BB0_4 Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_6
LBB0_11:                                ## %bb.found
    leaq	_o32_names(%rip), %rax
    leaq	(%rax,%r12,4), %rbx
    jmp	LBB0_10
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_mips_o32_pointer_mask     ## -- Begin function asmx_mips_o32_pointer_mask
    .p2align	4
_asmx_mips_o32_pointer_mask:            ## @asmx_mips_o32_pointer_mask
## %bb.0:                               ## %entry
    testq	%rdi, %rdi
    je	LBB1_1
## %bb.3:                               ## %next.77
    movq	(%rdi), %rsi
    testq	%rsi, %rsi
    je	LBB1_1
## %bb.4:                               ## %next.84.lr.ph
    cmpq	$1, %rsi
    jne	LBB1_6
## %bb.5:
    xorl	%eax, %eax
    xorl	%edx, %edx
    jmp	LBB1_9
LBB1_1:
    xorl	%eax, %eax
LBB1_2:                                 ## %bb.done
    retq
LBB1_6:                                 ## %next.84.lr.ph.new
    movq	%rsi, %r8
    andq	$-2, %r8
    leaq	25(%rdi), %r9
    xorl	%eax, %eax
    xorl	%edx, %edx
    .p2align	4
LBB1_7:                                 ## %next.84
                                        ## =>This Inner Loop Header: Depth=1
    xorl	%r10d, %r10d
    cmpb	$3, -1(%r9)
    sete	%r10b
    movl	%edx, %ecx
    andb	$62, %cl
    shlq	%cl, %r10
    movq	%rax, %r11
    orq	%r10, %r11
    xorl	%eax, %eax
    cmpb	$3, (%r9)
    sete	%al
    leal	1(%rdx), %ecx
                                        ## kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rax
    orq	%r11, %rax
    addq	$2, %rdx
    addq	$2, %r9
    cmpq	%rdx, %r8
    jne	LBB1_7
## %bb.8:                               ## %bb.done.loopexit.unr-lcssa
    testb	$1, %sil
    je	LBB1_2
LBB1_9:                                 ## %next.84.epil.preheader
    movq	%rax, %rsi
    xorl	%eax, %eax
    cmpb	$3, 24(%rdi,%rdx)
    sete	%al
    movl	%edx, %ecx
    shlq	%cl, %rax
    orq	%rsi, %rax
    retq
                                        ## -- End function
    .globl	_o32_scalar_register            ## -- Begin function o32_scalar_register
    .p2align	4
_o32_scalar_register:                   ## @o32_scalar_register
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
    cmpb	$36, (%rdi)
    jne	LBB2_12
## %bb.1:                               ## %next.7.i
    movq	%rdx, %rbx
    movq	%rsi, %r15
    movq	%rdi, %r14
    incq	%r14
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    leaq	_o32_zero_value(%rip), %rax
    testq	%rcx, %rcx
    je	LBB2_2
LBB2_10:                                ## %next.111
    movzbl	1(%rax), %ecx
    addq	$-52, %rcx
    cmpq	$3, %rcx
    ja	LBB2_13
## %bb.11:                              ## %next.119
    btq	%rcx, %rbx
    jb	LBB2_12
    jmp	LBB2_13
LBB2_2:                                 ## %next.17.i
    movq	%rax, %r13
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB2_3
## %bb.7:                               ## %next.24.i
    movq	(%r15), %r12
    testq	%r12, %r12
    movq	%r13, %rax
    je	LBB2_10
## %bb.8:                               ## %next.28.i
    leaq	-2(%r12), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r12, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB2_9
    jmp	LBB2_12
LBB2_3:                                 ## %next.47.i.preheader
    leaq	_o32_aliases+8(%rip), %r15
    movl	$2, %r12d
    jmp	LBB2_4
    .p2align	4
LBB2_6:                                 ## %bb.advance.i
                                        ##   in Loop: Header=BB2_4 Depth=1
    incq	%r12
    addq	$4, %r15
    cmpq	$26, %r12
    je	LBB2_12
LBB2_4:                                 ## %next.47.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	LBB2_6
## %bb.5:                               ## %next.51.i
                                        ##   in Loop: Header=BB2_4 Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_6
LBB2_9:                                 ## %o32_register.exit
    shlq	$2, %r12
    leaq	_o32_names(%rip), %rax
    addq	%r12, %rax
    jne	LBB2_10
LBB2_12:                                ## %bb.invalid
    xorl	%eax, %eax
LBB2_13:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_o32_memory                     ## -- Begin function o32_memory
    .p2align	4
_o32_memory:                            ## @o32_memory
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
    movq	%rcx, %rax
    andq	$-2, %rax
    cmpq	$6, %rax
    jne	LBB3_7
## %bb.1:                               ## %next.144
    movq	%r8, %r13
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	%r9, 16(%rsp)                   ## 8-byte Spill
    movq	(%rdx), %rdi
    leaq	_o32_memory_codes(%rip), %rsi
    movl	$6, %edx
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB3_7
## %bb.2:                               ## %next.155
    movq	8(%r15), %rbp
    cmpb	$36, (%rbp)
    jne	LBB3_7
## %bb.3:                               ## %next.7.i.i
    movzbl	4(%rax), %ecx
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    movzbl	5(%rax), %eax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    incq	%rbp
    leaq	_o32_zero_name(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %r14
    testq	%rax, %rax
    movq	%rbx, (%rsp)                    ## 8-byte Spill
    je	LBB3_13
LBB3_4:                                 ## %next.111.i
    movzbl	1(%r14), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	LBB3_10
## %bb.5:                               ## %next.119.i
    btq	%rax, %r13
    jb	LBB3_7
LBB3_10:                                ## %next.176
    cmpb	$48, (%r14)
    jne	LBB3_17
## %bb.11:                              ## %next.176
    movq	8(%rsp), %rax                   ## 8-byte Reload
                                        ## kill: def $eax killed $eax killed $rax
    andl	$2, %eax
    je	LBB3_7
LBB3_17:                                ## %next.187
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB3_7
## %bb.18:                              ## %next.195
    xorl	%eax, %eax
    cmpq	$6, %r12
    setne	%al
    movq	24(%r15,%rax,8), %rcx
    cmpb	$40, (%rcx)
    jne	LBB3_7
## %bb.19:                              ## %next.206
    leaq	24(,%rax,8), %rax
    movq	16(%r15,%rax), %rcx
    cmpb	$41, (%rcx)
    jne	LBB3_7
## %bb.20:                              ## %next.217
    movq	8(%r15,%rax), %rdi
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_o32_register
    testq	%rax, %rax
    je	LBB3_7
## %bb.21:                              ## %next.229
    movq	%rax, %r13
    cmpq	$6, %r12
    jne	LBB3_33
## %bb.22:
    leaq	_o32_zero_value(%rip), %r15
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    jmp	LBB3_34
LBB3_13:                                ## %next.17.i.i
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_23
## %bb.14:                              ## %next.24.i.i
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	LBB3_4
## %bb.15:                              ## %next.28.i.i
    leaq	-2(%rbx), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbx, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    je	LBB3_7
    jmp	LBB3_27
LBB3_23:                                ## %next.47.i.i.preheader
    leaq	_o32_aliases+8(%rip), %r14
    movl	$2, %ebx
    xorl	%eax, %eax
    jmp	LBB3_25
    .p2align	4
LBB3_24:                                ## %bb.advance.i.i
                                        ##   in Loop: Header=BB3_25 Depth=1
    incq	%rbx
    addq	$4, %r14
    cmpq	$26, %rbx
    je	LBB3_45
LBB3_25:                                ## %next.47.i.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	LBB3_24
## %bb.26:                              ## %next.51.i.i
                                        ##   in Loop: Header=BB3_25 Depth=1
    movq	%rbp, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	LBB3_24
LBB3_27:                                ## %o32_register.exit.i
    shlq	$2, %rbx
    leaq	_o32_names(%rip), %r14
    addq	%rbx, %r14
    jne	LBB3_4
LBB3_7:
    xorl	%eax, %eax
LBB3_45:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_33:                                ## %next.232
    movq	24(%r15), %r15
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    je	LBB3_7
LBB3_34:                                ## %bb.endian
    movq	8(%rsp), %rcx                   ## 8-byte Reload
                                        ## kill: def $ecx killed $ecx killed $rcx def $rcx
    shrl	%ecx
    andl	$1, %eax
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    testq	%rdx, %rdx
    cmoveq	%rdx, %rax
    xorl	%r12d, %r12d
    cmpq	$1, %rdx
    setne	%r12b
    shll	$4, %r12d
    addq	$16, %r12
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    testl	%eax, %ecx
    je	LBB3_36
## %bb.35:                              ## %next.255
    movq	(%rsp), %rbp                    ## 8-byte Reload
    movq	%rbp, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_native_byte_swap
    movq	%rax, %rdi
    leaq	_o32_memory_bytes(%rip), %r14
    jmp	LBB3_37
LBB3_36:
    movq	(%rsp), %rbp                    ## 8-byte Reload
LBB3_37:                                ## %bb.access
    movq	24(%rsp), %rax                  ## 8-byte Reload
    leaq	(%rax,%rax,2), %rax
    leaq	_o32_memory_widths(%rip), %rcx
    addq	%rax, %rcx
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    testb	$2, %bl
    leaq	_o32_memory_load(%rip), %rax
    leaq	_o32_memory_store(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, 8(%rbp)
    movq	%r13, 16(%rbp)
    movq	%r15, 24(%rbp)
    movq	%rbp, %rdx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testb	$2, %bl
    jne	LBB3_45
## %bb.38:                              ## %next.297
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_41
## %bb.39:                              ## %next.299
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_native_byte_swap
    leaq	_o32_swapped_value(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    jmp	LBB3_42
LBB3_41:
    movq	(%rsp), %rbx                    ## 8-byte Reload
LBB3_42:                                ## %bb.signed_load
    testb	$1, 8(%rsp)                     ## 1-byte Folded Reload
    je	LBB3_44
## %bb.43:                              ## %next.320
    cmpb	$1, 24(%rsp)                    ## 1-byte Folded Reload
    setne	%al
    shlb	$3, %al
    orb	$16, %al
    movzbl	%al, %eax
    movq	%rax, (%rbx)
    leaq	_o32_sign_load(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
LBB3_44:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB3_45
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_mips_o32_reorder          ## -- Begin function asmx_mips_o32_reorder
    .p2align	4
_asmx_mips_o32_reorder:                 ## @asmx_mips_o32_reorder
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    cmpq	$2, %rsi
    jne	LBB4_1
## %bb.2:                               ## %next.344
    movq	%rdi, %rbx
    movq	%rdx, %r14
    movq	(%rdi), %rdi
    leaq	_o32_set(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_3
## %bb.4:                               ## %next.354
    movq	8(%rbx), %rbx
    leaq	_o32_noreorder(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB4_9
## %bb.5:                               ## %next.364
    leaq	_o32_reorder(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_8
## %bb.6:                               ## %next.372
    leaq	_o32_push(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_8
## %bb.7:                               ## %next.380
    leaq	_o32_pop(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	%r14, %rax
    testq	%rcx, %rcx
    je	LBB4_9
LBB4_8:                                 ## %bb.unknown_order
    xorl	%eax, %eax
    jmp	LBB4_9
LBB4_1:
    movq	%rdx, %rax
    jmp	LBB4_9
LBB4_3:
    movq	%r14, %rax
LBB4_9:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_o32_trap                       ## -- Begin function o32_trap
    .p2align	4
_o32_trap:                              ## @o32_trap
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
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB5_53
## %bb.1:                               ## %next.406
    movq	%r8, %r15
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %rbp
    movq	(%rdx), %rdi
    leaq	_o32_traps(%rip), %rsi
    movl	$17, %edx
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB5_53
## %bb.2:                               ## %next.417
    movzbl	16(%rax), %edx
    cmpq	$6, %r13
    jne	LBB5_6
## %bb.3:                               ## %next.425
    testb	$2, %dl
    jne	LBB5_53
## %bb.4:                               ## %next.427
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_53
## %bb.5:                               ## %next.435
    movq	40(%r12), %rdi
    movq	%rbx, %rsi
    movq	%rdx, %r13
    movq	%rax, %r14
    callq	_asmx_literal
    movq	%rax, %rcx
    movq	%r14, %rax
    movq	%r13, %rdx
    testq	%rcx, %rcx
    je	LBB5_53
LBB5_6:                                 ## %bb.operands
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_53
## %bb.7:                               ## %next.452
    movq	8(%r12), %r13
    cmpb	$36, (%r13)
    jne	LBB5_53
## %bb.8:                               ## %next.7.i.i
    movq	%rdx, 8(%rsp)                   ## 8-byte Spill
    movq	%rbp, (%rsp)                    ## 8-byte Spill
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    incq	%r13
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %rbp
    testq	%rax, %rax
    je	LBB5_23
LBB5_9:                                 ## %next.111.i
    movzbl	1(%rbp), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	LBB5_18
## %bb.10:                              ## %next.119.i
    btq	%rax, %r15
    jb	LBB5_53
LBB5_18:                                ## %next.463
    movq	24(%r12), %r12
    movq	8(%rsp), %r14                   ## 8-byte Reload
    testb	$2, %r14b
    jne	LBB5_28
## %bb.19:                              ## %next.467
    cmpb	$36, (%r12)
    jne	LBB5_53
## %bb.20:                              ## %next.7.i.i68
    incq	%r12
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %r13
    testq	%rax, %rax
    je	LBB5_44
LBB5_21:                                ## %next.111.i72
    movzbl	1(%r13), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    jbe	LBB5_42
## %bb.22:
    movq	8(%rsp), %r14                   ## 8-byte Reload
    jmp	LBB5_30
LBB5_23:                                ## %next.17.i.i
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_32
## %bb.24:                              ## %next.24.i.i
    movq	(%rbx), %r14
    testq	%r14, %r14
    je	LBB5_9
## %bb.25:                              ## %next.28.i.i
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB5_36
    jmp	LBB5_53
LBB5_28:                                ## %bb.constant
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_53
## %bb.29:                              ## %next.483
    movq	(%rbx), %rcx
    movswq	%cx, %rax
    movl	%eax, %edx
    shrl	$16, %edx
    movl	%eax, %esi
    shrl	$24, %esi
    movq	%rax, %rdi
    shrq	$32, %rdi
    movq	%rax, %r8
    shrq	$40, %r8
    movq	%rax, %r9
    shrq	$48, %r9
    movd	%ecx, %xmm0
    shrl	$8, %ecx
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %esi, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	%xmm0, (%rbx)
    leaq	_o32_narrow_immediate(%rip), %rsi
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, (%rsp)                    ## 8-byte Spill
    leaq	_o32_immediate(%rip), %r13
LBB5_30:                                ## %bb.operands_ready
    movq	%rbp, 16(%rbx)
    movq	%r13, 24(%rbx)
    testb	$1, %r14b
    jne	LBB5_39
## %bb.31:
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	(%rsp), %rdi                    ## 8-byte Reload
    jmp	LBB5_40
LBB5_32:                                ## %next.47.i.i.preheader
    leaq	_o32_aliases+8(%rip), %rbp
    movl	$2, %r14d
    xorl	%eax, %eax
    jmp	LBB5_34
LBB5_33:                                ## %bb.advance.i.i
                                        ##   in Loop: Header=BB5_34 Depth=1
    incq	%r14
    addq	$4, %rbp
    cmpq	$26, %r14
    je	LBB5_54
LBB5_34:                                ## %next.47.i.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbp)
    je	LBB5_33
## %bb.35:                              ## %next.51.i.i
                                        ##   in Loop: Header=BB5_34 Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	LBB5_33
LBB5_36:                                ## %o32_register.exit.i
    shlq	$2, %r14
    leaq	_o32_names(%rip), %rbp
    addq	%r14, %rbp
    jne	LBB5_9
    jmp	LBB5_53
LBB5_39:                                ## %next.510
    leaq	_o32_sign_left(%rip), %rsi
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_o32_sign_right(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_o32_left(%rip), %rax
    movq	%rax, 16(%rbx)
    leaq	_o32_right(%rip), %rax
    movq	%rax, 24(%rbx)
    movq	16(%rsp), %rax                  ## 8-byte Reload
LBB5_40:                                ## %bb.condition
    addq	$8, %rax
    movq	%rax, (%rbx)
    leaq	_o32_conditional_trap(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB5_54
LBB5_42:                                ## %next.119.i81
    btq	%rax, %r15
    movq	8(%rsp), %r14                   ## 8-byte Reload
    jb	LBB5_53
    jmp	LBB5_30
LBB5_44:                                ## %next.17.i.i83
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_48
## %bb.45:                              ## %next.24.i.i86
    movq	(%rbx), %r14
    testq	%r14, %r14
    je	LBB5_21
## %bb.46:                              ## %next.28.i.i90
    leaq	-2(%r14), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r14, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB5_52
    jmp	LBB5_53
LBB5_48:                                ## %next.47.i.i100.preheader
    leaq	_o32_aliases+8(%rip), %r13
    movl	$2, %r14d
    xorl	%eax, %eax
    jmp	LBB5_50
LBB5_49:                                ## %bb.advance.i.i110
                                        ##   in Loop: Header=BB5_50 Depth=1
    incq	%r14
    addq	$4, %r13
    cmpq	$26, %r14
    je	LBB5_54
LBB5_50:                                ## %next.47.i.i100
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r13)
    je	LBB5_49
## %bb.51:                              ## %next.51.i.i107
                                        ##   in Loop: Header=BB5_50 Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	LBB5_49
LBB5_52:                                ## %o32_register.exit.i95
    shlq	$2, %r14
    leaq	_o32_names(%rip), %r13
    addq	%r14, %r13
    jne	LBB5_21
LBB5_53:
    xorl	%eax, %eax
LBB5_54:                                ## %common.ret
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
    .globl	_o32_branches                   ## -- Begin function o32_branches
    .p2align	4
_o32_branches:                          ## @o32_branches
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
    movq	%r8, %r14
    movq	%rdx, %rbp
    movq	%rsi, %r15
    movq	%rdi, %r13
    movq	(%rdx), %r12
    cmpq	$2, %rcx
    jne	LBB6_1
## %bb.38:                              ## %bb.unconditional
    leaq	_o32_jump(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_41
## %bb.39:                              ## %next.676
    movq	8(%rbp), %rdi
    movb	$0, (%r13)
    leaq	_o32_branch_jump(%rip), %rbx
LBB6_40:                                ## %bb.label
    callq	_asmx_native_label
    testq	%rax, %rax
    je	LBB6_41
## %bb.43:                              ## %next.686
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movl	$3, %r12d
    jmp	LBB6_42
LBB6_1:                                 ## %next.564
    movq	%rcx, %rbx
    movq	%r9, 16(%rsp)                   ## 8-byte Spill
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    leaq	_o32_ne(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	LBB6_9
## %bb.2:                               ## %next.572
    leaq	_o32_eq(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_3
LBB6_9:                                 ## %bb.two_registers
    cmpq	$6, %rbx
    jne	LBB6_41
## %bb.10:                              ## %next.607
    movq	32(%rbp), %rax
    cmpb	$44, (%rax)
    jne	LBB6_41
## %bb.11:                              ## %next.615
    movq	24(%rbp), %rbx
    cmpb	$36, (%rbx)
    jne	LBB6_41
## %bb.12:                              ## %next.7.i.i
    movq	%r14, 8(%rsp)                   ## 8-byte Spill
    incq	%rbx
    leaq	_o32_zero_name(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %r14
    testq	%rax, %rax
    movq	%r15, (%rsp)                    ## 8-byte Spill
    je	LBB6_13
LBB6_21:                                ## %next.111.i
    movzbl	1(%r14), %ecx
    addq	$-52, %rcx
    movl	$40, %eax
    cmpq	$3, %rcx
    jbe	LBB6_23
## %bb.22:
    movq	(%rsp), %r15                    ## 8-byte Reload
    jmp	LBB6_24
LBB6_3:                                 ## %next.580
    leaq	_o32_nez(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_4
## %bb.7:                               ## %bb.one_register
    cmpq	$4, %rbx
    jne	LBB6_41
## %bb.8:
    movq	%r14, 8(%rsp)                   ## 8-byte Spill
    movl	$1, %r13d
    jmp	LBB6_6
LBB6_4:                                 ## %next.588
    movq	%rax, %r13
    leaq	_o32_eqz(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    xorl	%r12d, %r12d
    cmpq	$4, %rbx
    jne	LBB6_42
## %bb.5:                               ## %next.588
    movq	%r14, 8(%rsp)                   ## 8-byte Spill
    testq	%rax, %rax
    je	LBB6_42
LBB6_6:
    leaq	_o32_zero_value(%rip), %r14
    movl	$24, %eax
LBB6_24:                                ## %bb.left_operand
    movq	16(%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	LBB6_41
## %bb.25:                              ## %next.636
    movq	8(%rbp), %r12
    cmpb	$36, (%r12)
    jne	LBB6_41
## %bb.26:                              ## %next.7.i.i61
    movq	(%rbp,%rax), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    incq	%r12
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %rbx
    testq	%rax, %rax
    movq	%r15, (%rsp)                    ## 8-byte Spill
    je	LBB6_27
LBB6_35:                                ## %next.111.i65
    movzbl	1(%rbx), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	LBB6_37
## %bb.36:                              ## %next.119.i74
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    btq	%rax, %rcx
    jb	LBB6_41
LBB6_37:                                ## %next.647
    movq	(%rsp), %r15                    ## 8-byte Reload
    movq	%rbx, (%r15)
    movq	%r14, 8(%r15)
    testq	%r13, %r13
    leaq	_o32_branch_eq(%rip), %rax
    leaq	_o32_branch_ne(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_o32_branch_conditional(%rip), %rbx
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %r14                   ## 8-byte Reload
    jmp	LBB6_40
LBB6_23:                                ## %next.119.i
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    btq	%rcx, %rdx
    movq	(%rsp), %r15                    ## 8-byte Reload
    jb	LBB6_41
    jmp	LBB6_24
LBB6_13:                                ## %next.17.i.i
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_14
## %bb.18:                              ## %next.24.i.i
    movq	(%r15), %r15
    testq	%r15, %r15
    je	LBB6_21
## %bb.19:                              ## %next.28.i.i
    leaq	-2(%r15), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r15, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB6_20
    jmp	LBB6_41
LBB6_14:                                ## %next.47.i.i.preheader
    leaq	_o32_aliases+8(%rip), %r14
    movl	$2, %r15d
    xorl	%r12d, %r12d
    jmp	LBB6_15
LBB6_17:                                ## %bb.advance.i.i
                                        ##   in Loop: Header=BB6_15 Depth=1
    incq	%r15
    addq	$4, %r14
    cmpq	$26, %r15
    je	LBB6_42
LBB6_15:                                ## %next.47.i.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	LBB6_17
## %bb.16:                              ## %next.51.i.i
                                        ##   in Loop: Header=BB6_15 Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_17
LBB6_20:                                ## %o32_register.exit.i
    shlq	$2, %r15
    leaq	_o32_names(%rip), %r14
    addq	%r15, %r14
    jne	LBB6_21
    jmp	LBB6_41
LBB6_27:                                ## %next.17.i.i76
    movq	%r12, %rdi
    movq	%r15, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_28
## %bb.32:                              ## %next.24.i.i79
    movq	(%r15), %r15
    testq	%r15, %r15
    je	LBB6_35
## %bb.33:                              ## %next.28.i.i83
    leaq	-2(%r15), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%r15, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB6_34
    jmp	LBB6_41
LBB6_28:                                ## %next.47.i.i93.preheader
    movq	%r12, %rbp
    leaq	_o32_aliases+8(%rip), %rbx
    movl	$2, %r15d
    xorl	%r12d, %r12d
    jmp	LBB6_29
LBB6_31:                                ## %bb.advance.i.i103
                                        ##   in Loop: Header=BB6_29 Depth=1
    incq	%r15
    addq	$4, %rbx
    cmpq	$26, %r15
    je	LBB6_42
LBB6_29:                                ## %next.47.i.i93
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	LBB6_31
## %bb.30:                              ## %next.51.i.i100
                                        ##   in Loop: Header=BB6_29 Depth=1
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_31
LBB6_34:                                ## %o32_register.exit.i88
    shlq	$2, %r15
    leaq	_o32_names(%rip), %rbx
    addq	%r15, %rbx
    jne	LBB6_35
LBB6_41:
    xorl	%r12d, %r12d
LBB6_42:                                ## %common.ret
    movq	%r12, %rax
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
    .globl	_asmx_lower_mips_o32            ## -- Begin function asmx_lower_mips_o32
    .p2align	4
_asmx_lower_mips_o32:                   ## @asmx_lower_mips_o32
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
    movq	%r9, %r13
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	96(%rsp), %r10
    cmpq	$2, %rcx
    je	LBB7_13
## %bb.1:                               ## %next.709
    movq	%rbp, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB7_11
## %bb.2:                               ## %next.718
    movq	(%r12), %rdi
    leaq	_o32_operations(%rip), %rsi
    movl	$17, %edx
    callq	_asmx_x86_find
    movq	96(%rsp), %r10
    testq	%rax, %rax
    je	LBB7_11
## %bb.3:                               ## %next.729
    cmpq	$6, %rbp
    sete	%cl
    movzbl	16(%rax), %edi
    leaq	-4(%rdi), %r8
    leal	-1(%rdi), %edx
    cmpb	$10, %dl
    setb	%dl
    cmpq	$6, %r8
    setae	%sil
    andb	%dl, %sil
    cmpb	%sil, %cl
    je	LBB7_17
## %bb.4:                               ## %next.752
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB7_17
## %bb.5:                               ## %next.760
    movq	8(%r12), %r13
    cmpb	$36, (%r13)
    jne	LBB7_17
## %bb.6:                               ## %next.7.i.i
    movq	%r8, 32(%rsp)                   ## 8-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    incq	%r13
    leaq	_o32_zero_name(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    leaq	_o32_zero_value(%rip), %r15
    testq	%rax, %rax
    je	LBB7_23
## %bb.7:
    movq	96(%rsp), %rdx
LBB7_8:                                 ## %next.111.i
    movzbl	1(%r15), %eax
    addq	$-52, %rax
    cmpq	$3, %rax
    ja	LBB7_20
## %bb.9:                               ## %next.119.i
    btq	%rax, %rdx
    jb	LBB7_17
LBB7_20:                                ## %next.771
    movzbl	(%r15), %eax
    movq	16(%rsp), %rbp                  ## 8-byte Reload
    cmpb	$10, %bpl
    ja	LBB7_27
## %bb.21:                              ## %next.771
    cmpb	$48, %al
    je	LBB7_17
LBB7_27:                                ## %next.782
    movb	%al, 7(%rsp)                    ## 1-byte Spill
    movq	24(%r12), %rdi
    movl	%ebp, %r13d
    andl	$-2, %r13d
    cmpq	$2, %r13
    jne	LBB7_37
## %bb.28:                              ## %bb.move_immediate
    movq	%rdi, %r13
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB7_17
## %bb.29:                              ## %next.918
    cmpl	$3, %ebp
    jne	LBB7_45
## %bb.30:
    leaq	_o32_sixteen(%rip), %r12
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	%r13, %rcx
    jmp	LBB7_41
LBB7_11:                                ## %bb.memory
    movq	104(%rsp), %r9
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%rbp, %rcx
    movq	%r10, %r8
    movq	%r12, 16(%rsp)                  ## 8-byte Spill
    movq	%r14, %r12
    movq	%rbx, %r14
    movq	%r10, %rbx
    callq	_o32_memory
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB7_52
## %bb.12:                              ## %next.1019
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbp, %rcx
    movq	%rbx, %r8
    callq	_o32_trap
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    movq	%rbx, %r10
    movq	%r14, %rbx
    movq	%r12, %r14
    movq	16(%rsp), %r12                  ## 8-byte Reload
    jne	LBB7_52
LBB7_13:                                ## %bb.branch
    testq	%r13, %r13
    je	LBB7_15
LBB7_17:
    xorl	%eax, %eax
LBB7_52:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB7_15:                                ## %next.1034
    movq	%rbp, %r13
    xorq	$2, %r13
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%rbp, %rcx
    movq	%r15, %r8
    movq	%r10, %r9
    callq	_o32_branches
    orq	%rax, %r13
    jne	LBB7_52
## %bb.16:                              ## %next.1053
    movl	$2, %ecx
    movl	$14, %r8d
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_asmx_lower_other
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    shll	$2, %eax
    jmp	LBB7_52
LBB7_23:                                ## %next.17.i.i
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB7_31
## %bb.24:                              ## %next.24.i.i
    movq	(%rbx), %rbp
    testq	%rbp, %rbp
    movq	96(%rsp), %rdx
    je	LBB7_8
## %bb.25:                              ## %next.28.i.i
    leaq	-2(%rbp), %rax
    cmpq	$14, %rax
    setb	%al
    movq	%rbp, %rcx
    andq	$-2, %rcx
    cmpq	$24, %rcx
    sete	%cl
    orb	%al, %cl
    jne	LBB7_35
    jmp	LBB7_17
LBB7_31:                                ## %next.47.i.i.preheader
    leaq	_o32_aliases+8(%rip), %r15
    movl	$2, %ebp
    xorl	%eax, %eax
    jmp	LBB7_33
LBB7_32:                                ## %bb.advance.i.i
                                        ##   in Loop: Header=BB7_33 Depth=1
    incq	%rbp
    addq	$4, %r15
    cmpq	$26, %rbp
    je	LBB7_52
LBB7_33:                                ## %next.47.i.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	LBB7_32
## %bb.34:                              ## %next.51.i.i
                                        ##   in Loop: Header=BB7_33 Depth=1
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    movq	96(%rsp), %rdx
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	LBB7_32
LBB7_35:                                ## %o32_register.exit.i
    shlq	$2, %rbp
    leaq	_o32_names(%rip), %r15
    addq	%rbp, %r15
    jne	LBB7_8
    jmp	LBB7_17
LBB7_37:                                ## %next.791
    movq	%rbx, %rsi
    callq	_o32_scalar_register
    testq	%rax, %rax
    je	LBB7_17
## %bb.38:                              ## %next.800
    movq	%rax, %rcx
    cmpq	$1, %rbp
    je	LBB7_48
## %bb.39:                              ## %next.800
    cmpl	$10, %ebp
    movq	8(%rsp), %rax                   ## 8-byte Reload
    jne	LBB7_53
## %bb.40:
    movq	%rcx, %r12
    leaq	_o32_zero_value(%rip), %rcx
LBB7_41:                                ## %bb.binary_result
    movq	%r12, 24(%rbx)
    cmpb	$10, %bpl
    ja	LBB7_46
## %bb.42:
    leaq	_o32_binary(%rip), %rsi
    jmp	LBB7_49
LBB7_45:
    leaq	_o32_move(%rip), %rsi
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	%r13, %rcx
    jmp	LBB7_49
LBB7_46:                                ## %bb.overflow
    movq	%rcx, 16(%rbx)
    cmpl	$13, %ebp
    leaq	_o32_sub_overflow(%rip), %rax
    leaq	_o32_add_overflow(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_o32_trap_overflow(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$48, 7(%rsp)                    ## 1-byte Folded Reload
    je	LBB7_52
## %bb.47:                              ## %next.993
    leaq	_o32_overflow_result(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    jmp	LBB7_51
LBB7_48:
    leaq	_o32_move(%rip), %rsi
    movq	8(%rsp), %rax                   ## 8-byte Reload
LBB7_49:                                ## %bb.render
    addq	$8, %rax
    movq	%rax, (%rbx)
    movq	%r15, 8(%rbx)
    movq	%rcx, 16(%rbx)
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$9, %ebp
    jne	LBB7_52
## %bb.50:                              ## %next.954
    leaq	_o32_complement(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
LBB7_51:                                ## %common.ret
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB7_52
LBB7_53:                                ## %next.808
    movq	32(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB7_17
## %bb.54:                              ## %next.816
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    movq	40(%r12), %r12
    cmpl	$2, 32(%rsp)                    ## 4-byte Folded Reload
    jb	LBB7_57
## %bb.55:                              ## %switch.early.test
    cmpb	$12, %bpl
    ja	LBB7_63
## %bb.56:                              ## %switch.early.test
    movl	$4480, %eax                     ## imm = 0x1180
    btl	%ebp, %eax
    jae	LBB7_63
LBB7_57:                                ## %bb.immediate_rhs
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB7_17
## %bb.58:                              ## %next.855
    cmpl	$4, %ebp
    jne	LBB7_62
## %bb.59:
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB7_41
LBB7_62:                                ## %next.861
    movq	(%rbx), %rcx
    movswq	%cx, %rax
    movl	%eax, %edx
    shrl	$16, %edx
    movl	%eax, %esi
    shrl	$24, %esi
    movq	%rax, %rdi
    shrq	$32, %rdi
    movq	%rax, %r8
    shrq	$40, %r8
    movq	%rax, %r9
    shrq	$48, %r9
    movd	%ecx, %xmm0
    shrl	$8, %ecx
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %esi, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	%xmm0, (%rbx)
    leaq	_o32_narrow_immediate(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r14
    leaq	_o32_immediate(%rip), %r12
    jmp	LBB7_64
LBB7_63:                                ## %next.839
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	96(%rsp), %rdx
    callq	_o32_scalar_register
    movq	%rax, %r12
    testq	%rax, %rax
    je	LBB7_17
LBB7_64:                                ## %bb.signed_inputs
    cmpl	$6, %r13d
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB7_66
## %bb.65:                              ## %next.885
    movq	%rcx, 16(%rbx)
    movq	%r12, 24(%rbx)
    leaq	_o32_sign_left(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_o32_sign_right(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r14
    leaq	_o32_left(%rip), %rcx
    leaq	_o32_right(%rip), %r12
LBB7_66:
    movq	8(%rsp), %rax                   ## 8-byte Reload
    jmp	LBB7_41
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_o32_operations                 ## @o32_operations
_o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"

    .globl	_o32_traps                      ## @o32_traps
_o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"

    .globl	_o32_aliases                    ## @o32_aliases
_o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"

    .globl	_o32_names                      ## @o32_names
_o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"

    .globl	_o32_zero_name                  ## @o32_zero_name
_o32_zero_name:
    .asciz	"zero"

    .globl	_o32_zero_value                 ## @o32_zero_value
_o32_zero_value:
    .asciz	"0"

    .globl	_o32_sixteen                    ## @o32_sixteen
_o32_sixteen:
    .asciz	"16"

    .globl	_o32_immediate                  ## @o32_immediate
_o32_immediate:
    .asciz	"__asmx_o32_imm"

    .globl	_o32_left                       ## @o32_left
_o32_left:
    .asciz	"__asmx_o32_left"

    .globl	_o32_right                      ## @o32_right
_o32_right:
    .asciz	"__asmx_o32_right"

    .globl	_o32_complement                 ## @o32_complement
_o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"

    .globl	_o32_narrow_immediate           ## @o32_narrow_immediate
_o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"

    .globl	_o32_move                       ## @o32_move
_o32_move:
    .asciz	"    #a #b, #c\n"

    .globl	_o32_binary                     ## @o32_binary
_o32_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_o32_sign_left                  ## @o32_sign_left
_o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"

    .globl	_o32_sign_right                 ## @o32_sign_right
_o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"

    .globl	_o32_jump                       ## @o32_jump
_o32_jump:
    .asciz	"b"

    .globl	_o32_eq                         ## @o32_eq
_o32_eq:
    .asciz	"beq"

    .globl	_o32_ne                         ## @o32_ne
_o32_ne:
    .asciz	"bne"

    .globl	_o32_eqz                        ## @o32_eqz
_o32_eqz:
    .asciz	"beqz"

    .globl	_o32_nez                        ## @o32_nez
_o32_nez:
    .asciz	"bnez"

    .globl	_o32_branch_jump                ## @o32_branch_jump
_o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_o32_branch_eq                  ## @o32_branch_eq
_o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"

    .globl	_o32_branch_ne                  ## @o32_branch_ne
_o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"

    .globl	_o32_branch_conditional         ## @o32_branch_conditional
_o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"

    .globl	_o32_set                        ## @o32_set
_o32_set:
    .asciz	".set"

    .globl	_o32_noreorder                  ## @o32_noreorder
_o32_noreorder:
    .asciz	"noreorder"

    .globl	_o32_reorder                    ## @o32_reorder
_o32_reorder:
    .asciz	"reorder"

    .globl	_o32_push                       ## @o32_push
_o32_push:
    .asciz	"push"

    .globl	_o32_pop                        ## @o32_pop
_o32_pop:
    .asciz	"pop"

    .globl	_o32_memory_codes               ## @o32_memory_codes
_o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"

    .globl	_o32_memory_widths              ## @o32_memory_widths
_o32_memory_widths:
    .asciz	"8\000\00016\00032"

    .globl	_o32_memory_load                ## @o32_memory_load
_o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"

    .globl	_o32_memory_store               ## @o32_memory_store
_o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	_o32_memory_bytes               ## @o32_memory_bytes
_o32_memory_bytes:
    .asciz	"__asmx_endian_value"

    .globl	_o32_swapped_value              ## @o32_swapped_value
_o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"

    .globl	_o32_sign_load                  ## @o32_sign_load
_o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"

    .globl	_o32_conditional_trap           ## @o32_conditional_trap
_o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	_o32_add_overflow               ## @o32_add_overflow
_o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"

    .globl	_o32_sub_overflow               ## @o32_sub_overflow
_o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"

    .globl	_o32_trap_overflow              ## @o32_trap_overflow
_o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	_o32_overflow_result            ## @o32_overflow_result
_o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"

.subsections_via_symbols
