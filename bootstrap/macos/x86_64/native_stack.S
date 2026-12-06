    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_reset_native_stack        ## -- Begin function asmx_reset_native_stack
    .p2align	4
_asmx_reset_native_stack:               ## @asmx_reset_native_stack
## %bb.0:                               ## %entry
    movq	$0, 24(%rdi)
    movq	$0, 32(%rdi)
    movq	$0, 40(%rdi)
    movb	$0, 48(%rdi)
    movb	$0, 49(%rdi)
    movb	$1, 50(%rdi)
    movq	$0, 216(%rdi)
    movq	$0, 224(%rdi)
    movq	$0, 232(%rdi)
    movq	$0, 240(%rdi)
    movq	$0, 248(%rdi)
    movq	$0, 256(%rdi)
    movq	$0, 264(%rdi)
    movq	$0, 272(%rdi)
    movq	$0, 280(%rdi)
    movq	$0, 288(%rdi)
    movq	$0, 296(%rdi)
    movq	$0, 304(%rdi)
    retq
                                        ## -- End function
    .globl	_frame_preserved_slot           ## -- Begin function frame_preserved_slot
    .p2align	4
_frame_preserved_slot:                  ## @frame_preserved_slot
## %bb.0:                               ## %entry
    testq	%rsi, %rsi
    je	LBB1_1
## %bb.3:                               ## %bb.next.preheader
    movq	%rdi, %rax
    cmpq	%rsi, 216(%rdi)
    jne	LBB1_5
## %bb.4:
    addq	$216, %rax
    retq
LBB1_1:
    xorl	%eax, %eax
    retq
LBB1_5:                                 ## %next.33
    cmpq	%rsi, 224(%rax)
    jne	LBB1_7
## %bb.6:
    addq	$224, %rax
    retq
LBB1_7:                                 ## %next.33.1
    cmpq	%rsi, 232(%rax)
    jne	LBB1_9
## %bb.8:
    addq	$232, %rax
    retq
LBB1_9:                                 ## %next.33.2
    cmpq	%rsi, 240(%rax)
    jne	LBB1_11
## %bb.10:
    addq	$240, %rax
    retq
LBB1_11:                                ## %next.33.3
    cmpq	%rsi, 248(%rax)
    jne	LBB1_13
## %bb.12:
    addq	$248, %rax
    retq
LBB1_13:                                ## %next.33.4
    cmpq	%rsi, 256(%rax)
    jne	LBB1_15
## %bb.14:
    addq	$256, %rax                      ## imm = 0x100
    retq
LBB1_15:                                ## %next.33.5
    cmpq	%rsi, 264(%rax)
    jne	LBB1_17
## %bb.16:
    addq	$264, %rax                      ## imm = 0x108
    retq
LBB1_17:                                ## %next.33.6
    cmpq	%rsi, 272(%rax)
    jne	LBB1_19
## %bb.18:
    addq	$272, %rax                      ## imm = 0x110
    retq
LBB1_19:                                ## %next.33.7
    cmpq	%rsi, 280(%rax)
    jne	LBB1_21
## %bb.20:
    addq	$280, %rax                      ## imm = 0x118
    retq
LBB1_21:                                ## %next.33.8
    cmpq	%rsi, 288(%rax)
    jne	LBB1_23
## %bb.22:
    addq	$288, %rax                      ## imm = 0x120
    retq
LBB1_23:                                ## %next.33.9
    cmpq	%rsi, 296(%rax)
    jne	LBB1_25
## %bb.24:
    addq	$296, %rax                      ## imm = 0x128
    retq
LBB1_25:                                ## %next.33.10
    xorl	%ecx, %ecx
    cmpq	%rsi, 304(%rax)
    leaq	304(%rax), %rax
    cmoveq	%rax, %rcx
    movq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_x86_frame_registers       ## -- Begin function asmx_x86_frame_registers
    .p2align	4
_asmx_x86_frame_registers:              ## @asmx_x86_frame_registers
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
    movq	(%rdi), %r13
    movl	$1, %ebx
    cmpb	$46, (%r13)
    je	LBB2_13
## %bb.1:                               ## %next.56
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %r12
    leaq	_frame_push(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_13
## %bb.2:                               ## %next.64
    leaq	_frame_pop(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    sete	%al
    cmpq	$2, %r15
    setae	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	LBB2_13
## %bb.3:                               ## %next.77.lr.ph
    addq	$8, %r12
    decq	%r15
    jmp	LBB2_4
    .p2align	4
LBB2_12:                                ## %bb.advance
                                        ##   in Loop: Header=BB2_4 Depth=1
    addq	$8, %r12
    decq	%r15
    je	LBB2_13
LBB2_4:                                 ## %next.77
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r12), %r13
    cmpb	$37, (%r13)
    jne	LBB2_12
## %bb.5:                               ## %next.88
                                        ##   in Loop: Header=BB2_4 Depth=1
    movl	$56, %esi
    movq	%r13, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB2_9
## %bb.6:                               ## %next.94
                                        ##   in Loop: Header=BB2_4 Depth=1
    movl	$52, %esi
    movq	%r13, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB2_9
## %bb.7:                               ## %next.100
                                        ##   in Loop: Header=BB2_4 Depth=1
    movl	$50, %esi
    movq	%r13, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB2_9
## %bb.8:                               ## %next.106
                                        ##   in Loop: Header=BB2_4 Depth=1
    movl	$49, %esi
    movq	%r13, %rdi
    callq	_asmx_x86_register
    .p2align	4
LBB2_9:                                 ## %bb.selected
                                        ##   in Loop: Header=BB2_4 Depth=1
    movq	%rax, %rdi
    callq	_asmx_x86_preserved_index
    cmpq	$-1, %rax
    je	LBB2_12
## %bb.10:                              ## %next.117
                                        ##   in Loop: Header=BB2_4 Depth=1
    cmpq	$0, 216(%r14,%rax,8)
    jne	LBB2_12
## %bb.11:
    xorl	%ebx, %ebx
LBB2_13:                                ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_frame_character                ## -- Begin function frame_character
    .p2align	4
_frame_character:                       ## @frame_character
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %eax
    retq
                                        ## -- End function
    .globl	_frame_write                    ## -- Begin function frame_write
    .p2align	4
_frame_write:                           ## @frame_write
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
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	8192(%rsi), %rax
    movq	%rcx, 8192(%rsi)
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    movq	%rax, %rdx
    movq	%r8, %rcx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    setne	%cl
    leaq	-1(%rcx,%rcx), %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_arm_frame_registers       ## -- Begin function asmx_arm_frame_registers
    .p2align	4
_asmx_arm_frame_registers:              ## @asmx_arm_frame_registers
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
    movq	(%rdi), %rbp
    movl	$1, %eax
    cmpb	$46, (%rbp)
    je	LBB5_16
## %bb.1:                               ## %next.183
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    leaq	_frame_stp(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$48, %ecx
    movl	$8, %ebx
    testq	%rax, %rax
    jne	LBB5_5
## %bb.2:                               ## %next.191
    leaq	_frame_ldp(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$48, %ecx
    testq	%rax, %rax
    jne	LBB5_5
## %bb.3:                               ## %next.199
    leaq	_frame_str(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$32, %ecx
    movl	$6, %ebx
    testq	%rax, %rax
    jne	LBB5_5
## %bb.4:                               ## %next.207
    leaq	_frame_ldr(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$32, %ecx
    testq	%rax, %rax
    je	LBB5_7
LBB5_5:                                 ## %bb.stack_base
    cmpq	%rbx, %r12
    jae	LBB5_6
LBB5_7:                                 ## %bb.ordinary
    cmpq	$2, %r12
    jb	LBB5_15
    jmp	LBB5_8
LBB5_6:                                 ## %next.220
    movq	(%rcx,%r13), %rdi
    leaq	_frame_sp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_8
LBB5_15:
    movl	$1, %eax
LBB5_16:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_8:                                 ## %next.236.lr.ph
    addq	$8, %r13
    decq	%r12
    jmp	LBB5_9
    .p2align	4
LBB5_14:                                ## %bb.advance
                                        ##   in Loop: Header=BB5_9 Depth=1
    addq	$8, %r13
    decq	%r12
    je	LBB5_15
LBB5_9:                                 ## %next.236
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r13), %rdi
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	LBB5_14
## %bb.10:                              ## %next.252
                                        ##   in Loop: Header=BB5_9 Depth=1
    movzbl	%al, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_14
## %bb.11:                              ## %next.261
                                        ##   in Loop: Header=BB5_9 Depth=1
    movq	%rax, %rdi
    callq	_asmx_arm_preserved_index
    cmpq	$-1, %rax
    je	LBB5_14
## %bb.12:                              ## %next.268
                                        ##   in Loop: Header=BB5_9 Depth=1
    cmpq	$0, 216(%r15,%rax,8)
    jne	LBB5_14
## %bb.13:
    xorl	%eax, %eax
    jmp	LBB5_16
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_rv_frame_registers        ## -- Begin function asmx_rv_frame_registers
    .p2align	4
_asmx_rv_frame_registers:               ## @asmx_rv_frame_registers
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
    movq	(%rdi), %r13
    movl	$1, %ebx
    cmpb	$46, (%r13)
    je	LBB6_15
## %bb.1:                               ## %next.293
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %r12
    cmpq	$7, %rsi
    setne	%al
    testb	$1, %cl
    sete	%cl
    orb	%al, %cl
    je	LBB6_2
## %bb.6:                               ## %bb.ordinary
    cmpq	$2, %r15
    jae	LBB6_7
    jmp	LBB6_15
LBB6_2:                                 ## %next.300
    leaq	_frame_sd(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_4
## %bb.3:                               ## %next.308
    leaq	_frame_ld(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_7
LBB6_4:                                 ## %bb.stack_base
    movq	40(%r12), %r13
    leaq	_frame_sp(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_15
## %bb.5:                               ## %risc_frame_register.exit
    leaq	_frame_x2(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_15
LBB6_7:                                 ## %next.330.lr.ph
    addq	$8, %r12
    decq	%r15
    jmp	LBB6_8
    .p2align	4
LBB6_14:                                ## %bb.advance
                                        ##   in Loop: Header=BB6_8 Depth=1
    addq	$8, %r12
    decq	%r15
    je	LBB6_15
LBB6_8:                                 ## %next.330
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r12), %rdi
    movzbl	(%rdi), %eax
    cmpl	$120, %eax
    je	LBB6_10
## %bb.9:                               ## %next.330
                                        ##   in Loop: Header=BB6_8 Depth=1
    cmpl	$115, %eax
    jne	LBB6_14
LBB6_10:                                ## %next.346
                                        ##   in Loop: Header=BB6_8 Depth=1
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_14
## %bb.11:                              ## %next.351
                                        ##   in Loop: Header=BB6_8 Depth=1
    movq	%rax, %rdi
    callq	_asmx_rv_preserved_index
    cmpq	$-1, %rax
    je	LBB6_14
## %bb.12:                              ## %next.358
                                        ##   in Loop: Header=BB6_8 Depth=1
    cmpq	$0, 216(%r14,%rax,8)
    jne	LBB6_14
## %bb.13:
    xorl	%ebx, %ebx
LBB6_15:                                ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_frame_release                  ## -- Begin function frame_release
    .p2align	4
_frame_release:                         ## @frame_release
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
    movq	$-1, %rax
    cmpq	%r8, 216(%rsi)
    ja	LBB7_21
## %bb.1:                               ## %next.384
    cmpq	%r8, 224(%rsi)
    ja	LBB7_21
## %bb.2:                               ## %next.384.1
    cmpq	%r8, 232(%rsi)
    ja	LBB7_21
## %bb.3:                               ## %next.384.2
    cmpq	%r8, 240(%rsi)
    ja	LBB7_21
## %bb.4:                               ## %next.384.3
    cmpq	%r8, 248(%rsi)
    ja	LBB7_21
## %bb.5:                               ## %next.384.4
    cmpq	%r8, 256(%rsi)
    ja	LBB7_21
## %bb.6:                               ## %next.384.5
    cmpq	%r8, 264(%rsi)
    ja	LBB7_21
## %bb.7:                               ## %next.384.6
    cmpq	%r8, 272(%rsi)
    ja	LBB7_21
## %bb.8:                               ## %next.384.7
    cmpq	%r8, 280(%rsi)
    ja	LBB7_21
## %bb.9:                               ## %next.384.8
    cmpq	%r8, 288(%rsi)
    ja	LBB7_21
## %bb.10:                              ## %next.384.9
    cmpq	%r8, 296(%rsi)
    ja	LBB7_21
## %bb.11:                              ## %next.384.10
    cmpq	%r8, 304(%rsi)
    ja	LBB7_21
## %bb.12:                              ## %next.384.11
    movq	%r8, 24(%rsi)
    cmpq	32(%rsi), %r8
    jae	LBB7_14
## %bb.13:                              ## %next.400
    movq	$0, 32(%rsi)
LBB7_14:                                ## %bb.word.preheader
    cmpq	%r8, %rcx
    jbe	LBB7_19
## %bb.15:
    movq	%rdi, %rbx
    movq	%r8, %r13
    leaq	8192(%rdx), %rax
    movq	%rax, (%rsp)                    ## 8-byte Spill
    leaq	_frame_ir_kill(%rip), %r15
LBB7_16:                                ## %next.407
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rcx, %rbp
    movq	%rcx, 8192(%rdx)
    movq	%rdx, %rdi
    movq	%r15, %rsi
    movq	%rdx, %r14
    movq	(%rsp), %rdx                    ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %r12
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB7_20
## %bb.17:                              ## %bb.word
                                        ##   in Loop: Header=BB7_16 Depth=1
    movq	%rbp, %rcx
    addq	$-8, %rcx
    cmpq	%r13, %rcx
    movq	%r12, %rdx
    ja	LBB7_16
LBB7_19:
    movl	$1, %eax
    jmp	LBB7_21
LBB7_20:
    movq	$-1, %rax
LBB7_21:                                ## %common.ret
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
    .globl	_asmx_emit_x86_call_clobbers    ## -- Begin function asmx_emit_x86_call_clobbers
    .p2align	4
_asmx_emit_x86_call_clobbers:           ## @asmx_emit_x86_call_clobbers
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %rbx
    leaq	_frame_x86_clobbers(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    xorl	%edi, %edi
    callq	_asmx_x86_packed_name
    leaq	_frame_x86_fp_clobbers(%rip), %r14
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$1, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$2, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$3, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$4, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$5, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$6, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$7, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$8, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$9, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$10, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$11, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$12, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$13, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$14, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    movl	$15, %edi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    popq	%rbx
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_frame_direct_call              ## -- Begin function frame_direct_call
    .p2align	4
_frame_direct_call:                     ## @frame_direct_call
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
    movq	%r8, %r12
    movq	%rcx, %r13
    movq	160(%rsp), %r15
    cmpq	$2, %rdx
    je	LBB9_2
## %bb.1:                               ## %next.470
    cmpq	$3, %r13
    setne	%al
    testb	$1, %r15b
    sete	%cl
    orb	%al, %cl
    movq	$-1, %r14
    jne	LBB9_64
LBB9_2:                                 ## %bb.alignment
    movq	24(%r12), %rax
    movq	$-1, %r14
    cmpq	$0, 168(%rsp)
    je	LBB9_3
## %bb.7:                               ## %bb.tail_alignment
    testq	%rax, %rax
    jne	LBB9_64
## %bb.8:                               ## %next.508
    cmpb	$0, 50(%r12)
    je	LBB9_64
## %bb.9:                               ## %next.512
    cmpq	$1, %r13
    je	LBB9_33
LBB9_10:                                ## %next.523
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, %rbx
    movq	%r9, %rbp
    movq	%r13, %rdi
    movq	%r13, %r14
    movq	%rsi, %r13
    xorl	%esi, %esi
    callq	_asmx_native_parameter
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	8(%r13), %rcx
    testq	%r15, %r15
    je	LBB9_11
## %bb.15:                              ## %next.525
    movq	%r13, %rdi
    cmpq	$2, %r14
    movq	%r14, %r13
    jne	LBB9_16
## %bb.17:                              ## %bb.arm_pointer
    movl	$120, %esi
    movq	%rcx, %rdi
    movq	%rbp, %rdx
    callq	_asmx_arm_register
    movq	$-1, %r14
    testq	%rax, %rax
    je	LBB9_64
## %bb.18:                              ## %next.546
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    cmpb	$48, (%rax)
    movq	%rbp, %rsi
    je	LBB9_64
    jmp	LBB9_19
LBB9_3:                                 ## %next.483
    cmpb	$0, 49(%r12)
    je	LBB9_4
LBB9_64:                                ## %common.ret
    movq	%r14, %rax
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB9_4:                                 ## %next.487
    andl	$15, %eax
    cmpq	$1, %r13
    jne	LBB9_5
## %bb.32:                              ## %bb.x86_alignment
    cmpl	$8, %eax
    jne	LBB9_64
LBB9_33:                                ## %bb.x86_pointer
    movq	%r9, %rbp
    movq	8(%rsi), %rcx
    cmpb	$42, (%rcx)
    jne	LBB9_34
## %bb.35:                              ## %next.558
    movq	%rdi, %rbx
    incq	%rcx
    movl	$56, %esi
    movq	%rcx, %rdi
    callq	_asmx_x86_register
    movq	%rax, %rcx
    leaq	_frame_rax(%rip), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    jmp	LBB9_36
LBB9_5:                                 ## %next.491
    testq	%rax, %rax
    jne	LBB9_64
## %bb.6:                               ## %next.493
    cmpq	$0, 32(%r12)
    jne	LBB9_10
    jmp	LBB9_64
LBB9_34:
    movq	%rdi, %rbx
    leaq	_frame_rax(%rip), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    jmp	LBB9_12
LBB9_11:                                ## %next.523.bb.direct_contract_crit_edge
    movq	%r14, %r13
LBB9_12:                                ## %bb.direct_contract
    movq	%rcx, 96(%rsp)                  ## 8-byte Spill
    movq	%rcx, %rdi
    movq	%r12, %rsi
    callq	_asmx_get_native_call_signature
    movq	$-1, %r14
    testq	%rax, %rax
    je	LBB9_64
## %bb.13:                              ## %next.599
    movq	%rax, %r15
    cmpq	$2, 8(%rax)
    ja	LBB9_64
## %bb.14:
    movq	%rbx, 88(%rsp)                  ## 8-byte Spill
    movq	$0, 64(%rsp)                    ## 8-byte Folded Spill
    jmp	LBB9_22
LBB9_16:                                ## %next.529
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%rbp, %rdx
    movq	168(%rsp), %rcx
    callq	_frame_rv_indirect_pointer
    movq	%rax, %rcx
LBB9_36:                                ## %bb.pointer_contract
    movq	%rcx, 64(%rsp)                  ## 8-byte Spill
    testq	%rcx, %rcx
    movq	%rbp, %rsi
    je	LBB9_37
LBB9_19:                                ## %next.566
    movq	%rbx, 88(%rsp)                  ## 8-byte Spill
    leaq	8000(%rsi), %r14
    movq	144(%r12), %rdx
    movq	%r14, %rdi
    movq	%rsi, %rbp
    callq	_asmx_native_indirect_name
    movq	%r14, 96(%rsp)                  ## 8-byte Spill
    movq	%r14, %rdi
    movq	%r12, %rsi
    callq	_asmx_get_native_signature
    movq	$-1, %r14
    testq	%rax, %rax
    je	LBB9_64
## %bb.20:                              ## %next.584
    movq	%rax, %r15
    cmpq	$3, 8(%rax)
    jne	LBB9_64
## %bb.21:                              ## %next.590
    movq	$4, 8(%r15)
LBB9_22:                                ## %bb.register_contract
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	_asmx_native_word_contract
    movq	$-1, %r14
    testq	%rax, %rax
    je	LBB9_64
## %bb.23:                              ## %next.612
    movq	(%r15), %rax
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    movq	16(%r15), %rdx
    cmpq	$0, 168(%rsp)
    je	LBB9_25
## %bb.24:                              ## %next.618
    movq	152(%r12), %rax
    cmpq	$1, %rdx
    movq	%rdx, %rcx
    adcq	$0, %rcx
    cmpq	$1, %rax
    adcq	$0, %rax
    cmpq	%rcx, %rax
    jne	LBB9_64
LBB9_25:                                ## %bb.register_result
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    andq	$-2, %rdx
    movq	%rdx, 80(%rsp)                  ## 8-byte Spill
    movq	%rbp, %rcx
    leaq	8192(%rbp), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	%rbp, %rdi
    cmpq	$0, 56(%rsp)                    ## 8-byte Folded Reload
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    movq	%rbp, 16(%rsp)                  ## 8-byte Spill
    je	LBB9_46
## %bb.26:                              ## %next.651.lr.ph
    leaq	24(%r15), %rbx
    xorl	%esi, %esi
    movq	56(%rsp), %rbp                  ## 8-byte Reload
    movq	%rcx, %rdi
    jmp	LBB9_27
LBB9_42:                                ## %bb.next_float
                                        ##   in Loop: Header=BB9_27 Depth=1
    movq	32(%rsp), %r13                  ## 8-byte Reload
LBB9_43:                                ## %bb.next_float
                                        ##   in Loop: Header=BB9_27 Depth=1
    movq	%rax, %rdi
LBB9_44:                                ## %bb.next_float
                                        ##   in Loop: Header=BB9_27 Depth=1
    incq	%rsi
LBB9_45:                                ## %bb.next_prepared
                                        ##   in Loop: Header=BB9_27 Depth=1
    incq	%rbx
    decq	%rbp
    je	LBB9_46
LBB9_27:                                ## %next.651
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    cmpb	$4, %al
    jb	LBB9_45
## %bb.28:                              ## %next.660
                                        ##   in Loop: Header=BB9_27 Depth=1
    cmpq	$1, %r13
    jne	LBB9_29
## %bb.38:                              ## %bb.prepare_sse
                                        ##   in Loop: Header=BB9_27 Depth=1
    cmpb	$4, %al
    je	LBB9_44
## %bb.39:                              ## %next.694
                                        ##   in Loop: Header=BB9_27 Depth=1
    xorl	%r13d, %r13d
    cmpb	$7, %al
    setae	%r13b
    addl	%r13d, %r13d
    movq	%rdi, 72(%rsp)                  ## 8-byte Spill
    movq	%rsi, %rdi
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    callq	_asmx_x86_packed_name
    movq	72(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    movq	%r13, %rcx
    movq	32(%rsp), %r13                  ## 8-byte Reload
    callq	_asmx_x86_sync_low
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB9_43
LBB9_29:                                ## %next.662
                                        ##   in Loop: Header=BB9_27 Depth=1
    cmpq	$2, %r13
    jne	LBB9_30
## %bb.40:                              ## %bb.prepare_neon
                                        ##   in Loop: Header=BB9_27 Depth=1
    cmpb	$7, %al
    jb	LBB9_44
## %bb.41:                              ## %next.714
                                        ##   in Loop: Header=BB9_27 Depth=1
    movq	%rdi, %r13
    movq	%rsi, %rdi
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    callq	_asmx_arm_fp_name
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_arm_vector_low
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB9_42
LBB9_30:                                ## %next.664
                                        ##   in Loop: Header=BB9_27 Depth=1
    cmpb	$4, %al
    jne	LBB9_44
## %bb.31:                              ## %next.668
                                        ##   in Loop: Header=BB9_27 Depth=1
    movl	$4, %edx
    movq	%rdi, 72(%rsp)                  ## 8-byte Spill
    movq	%r13, %rdi
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	%rcx, %r13
    callq	_asmx_native_fp_register
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 8192(%r13)
    movq	%rax, 8200(%r13)
    movq	72(%rsp), %rdi                  ## 8-byte Reload
    leaq	_frame_ir_rv_unbox(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rcx
    jmp	LBB9_42
LBB9_37:
    movq	$-1, %r14
    jmp	LBB9_64
LBB9_46:                                ## %bb.write_call
    cmpq	$4, 80(%rsp)                    ## 8-byte Folded Reload
    leaq	_frame_ir_fp_temp(%rip), %rax
    cmovneq	48(%rsp), %rax                  ## 8-byte Folded Reload
    cmpq	$7, 40(%rsp)                    ## 8-byte Folded Reload
    leaq	_frame_ir_vector_temp(%rip), %rdx
    cmovbq	%rax, %rdx
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	%rdx, 8200(%rcx)
    movq	64(%rsp), %rax                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB9_47
## %bb.48:                              ## %next.746
    movq	%rax, 8208(%rcx)
    leaq	_frame_ir_icall_void(%rip), %rax
    leaq	_frame_ir_icall(%rip), %rsi
    jmp	LBB9_49
LBB9_47:
    leaq	_frame_ir_call_void(%rip), %rax
    leaq	_frame_ir_call(%rip), %rsi
LBB9_49:                                ## %bb.call_format
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    cmpq	$6, 40(%rsp)                    ## 8-byte Folded Reload
    cmoveq	%rax, %rsi
    movq	96(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %r13
    cmpq	$0, 56(%rsp)                    ## 8-byte Folded Reload
    je	LBB9_60
## %bb.50:                              ## %next.769.lr.ph
    addq	$24, %r15
    xorl	%ebp, %ebp
    xorl	%ebx, %ebx
    jmp	LBB9_51
LBB9_56:                                ## %next.794
                                        ##   in Loop: Header=BB9_51 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_native_fp_register
    testq	%rax, %rax
    je	LBB9_64
## %bb.57:                              ## %next.803
                                        ##   in Loop: Header=BB9_51 Depth=1
    incq	%rbx
LBB9_58:                                ## %bb.regular_argument
                                        ##   in Loop: Header=BB9_51 Depth=1
    movq	%r13, %rdi
    leaq	_frame_ir_parameter(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rax, %rcx
LBB9_59:                                ## %bb.next_argument
                                        ##   in Loop: Header=BB9_51 Depth=1
    callq	_asmx_render
    movq	%rax, %r13
    incq	%r15
    decq	56(%rsp)                        ## 8-byte Folded Spill
    je	LBB9_60
LBB9_51:                                ## %next.769
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r15), %edx
    cmpq	$3, %rdx
    jbe	LBB9_52
## %bb.54:                              ## %bb.floating_argument
                                        ##   in Loop: Header=BB9_51 Depth=1
    cmpq	$3, 32(%rsp)                    ## 8-byte Folded Reload
    jne	LBB9_56
## %bb.55:                              ## %bb.floating_argument
                                        ##   in Loop: Header=BB9_51 Depth=1
    cmpb	$4, %dl
    jne	LBB9_56
## %bb.88:                              ## %bb.unboxed_argument
                                        ##   in Loop: Header=BB9_51 Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbx, (%rdx)
    incq	%rbx
    movq	%r13, %rdi
    leaq	_frame_ir_rv_argument(%rip), %rsi
    xorl	%ecx, %ecx
    jmp	LBB9_59
LBB9_52:                                ## %next.778
                                        ##   in Loop: Header=BB9_51 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %rsi
    callq	_asmx_native_parameter
    testq	%rax, %rax
    je	LBB9_64
## %bb.53:                              ## %next.785
                                        ##   in Loop: Header=BB9_51 Depth=1
    incq	%rbp
    jmp	LBB9_58
LBB9_60:                                ## %bb.call_end
    cmpq	$0, 168(%rsp)
    je	LBB9_65
## %bb.61:                              ## %next.833
    cmpq	$6, 40(%rsp)                    ## 8-byte Folded Reload
    leaq	_frame_ir_tail_void(%rip), %rax
    leaq	_frame_ir_tail_return(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r13, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movl	$2, %r12d
LBB9_62:                                ## %common.ret.sink.split
    movq	16(%rsp), %rdi                  ## 8-byte Reload
LBB9_63:                                ## %common.ret.sink.split
    movq	88(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    movq	$-1, %r14
    cmovneq	%r12, %r14
    jmp	LBB9_64
LBB9_65:                                ## %bb.clobbers
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    cmpq	$1, %rbx
    jne	LBB9_66
## %bb.68:                              ## %bb.x86_clobbers
    movb	$0, 40(%r12)
    movq	%r13, %rdi
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	%r15, %rsi
    callq	_asmx_emit_x86_call_clobbers
    movq	%rax, %r14
    movq	%rbx, %r13
    movq	%r15, %rbx
    jmp	LBB9_71
LBB9_66:                                ## %next.872
    cmpq	$2, %rbx
    movb	$0, 50(%r12)
    leaq	_frame_arm_clobbers(%rip), %rax
    leaq	_frame_rv_clobbers(%rip), %rsi
    cmoveq	%rax, %rsi
    leaq	_frame_arm_fp_clobbers(%rip), %rax
    leaq	_frame_rv_fp_clobbers(%rip), %r14
    cmoveq	%rax, %r14
    movq	%r13, %rdi
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r14
    cmpq	$2, %rbx
    movq	%rbx, %r13
    jne	LBB9_67
## %bb.69:                              ## %next.917.preheader
    xorl	%r15d, %r15d
    leaq	_frame_arm_fp_upper(%rip), %r12
    movq	8(%rsp), %rbx                   ## 8-byte Reload
LBB9_70:                                ## %next.917
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	_asmx_arm_fp_name
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r14
    incq	%r15
    cmpq	$32, %r15
    jne	LBB9_70
    jmp	LBB9_71
LBB9_67:
    movq	8(%rsp), %rbx                   ## 8-byte Reload
LBB9_71:                                ## %bb.assign_result
    movq	40(%rsp), %rbp                  ## 8-byte Reload
    cmpq	$3, %rbp
    jbe	LBB9_72
## %bb.75:                              ## %bb.result_code
    leaq	_frame_ir_kill_result(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    cmpq	$6, %rbp
    jbe	LBB9_76
## %bb.82:                              ## %bb.vector_copy
    xorl	%ecx, %ecx
    cmpq	$13, %rbp
    setae	%cl
    movq	%rbp, %rdx
    movq	%rbx, %rbp
    leaq	2(%rcx,%rcx), %rbx
    xorl	%r12d, %r12d
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%rax, %r15
    callq	_asmx_native_fp_register
    movq	%rax, %r14
    movq	%r15, %rax
    leaq	_frame_ir_vector_copy(%rip), %r15
LBB9_83:                                ## %next.1017
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%r12b, %ecx
    movq	%rcx, (%rbp)
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    incq	%r12
    cmpq	%r12, %rbx
    jne	LBB9_83
## %bb.84:                              ## %bb.finish_vector
    cmpq	$1, %r13
    jne	LBB9_86
## %bb.85:                              ## %next.1034
    movl	$3, %ecx
    movq	%rax, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%r14, %rdx
    callq	_asmx_x86_sync_low
    movl	$1, %r12d
    jmp	LBB9_62
LBB9_72:                                ## %next.940
    movl	$1, %r12d
    cmpq	$3, %r13
    jne	LBB9_62
## %bb.73:                              ## %next.940
    cmpq	$2, 40(%rsp)                    ## 8-byte Folded Reload
    jne	LBB9_62
## %bb.74:                              ## %next.960.thread
    leaq	_frame_ir_signed(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    jmp	LBB9_62
LBB9_76:                                ## %next.960
    movl	$1, %r12d
    cmpq	$4, 80(%rsp)                    ## 8-byte Folded Reload
    jne	LBB9_62
## %bb.77:                              ## %next.962
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%rbp, %rdx
    movq	%rax, %r15
    callq	_asmx_native_fp_register
    movq	%rax, %r14
    leaq	_frame_ir_fp_copy(%rip), %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    cmpq	$3, %r13
    jne	LBB9_79
## %bb.78:                              ## %next.962
    cmpq	$4, %rbp
    jne	LBB9_79
## %bb.87:                              ## %bb.box_result
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    callq	_asmx_rv_box_float
    jmp	LBB9_62
LBB9_86:                                ## %bb.unpack_neon
    movl	$1, %r12d
    movl	$1, %ecx
    movq	%rax, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%r14, %rdx
    callq	_asmx_arm_vector_low
    jmp	LBB9_62
LBB9_79:                                ## %next.985
    cmpq	$1, %r13
    jne	LBB9_62
## %bb.80:                              ## %next.985
    cmpq	$5, %rbp
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    jne	LBB9_63
## %bb.81:                              ## %next.992
    movq	%rax, %rbx
    movq	%rdi, %r14
    xorl	%edi, %edi
    callq	_asmx_x86_packed_name
    movl	$1, %r12d
    movl	$1, %ecx
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    callq	_asmx_x86_sync_low
    movq	%r14, %rdi
    jmp	LBB9_63
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_frame_instruction          ## -- Begin function x86_frame_instruction
    .p2align	4
_x86_frame_instruction:                 ## @x86_frame_instruction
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rdi, %r14
    movq	(%rsi), %rbp
    leaq	_frame_call(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB10_2
## %bb.1:                               ## %next.1084
    leaq	_frame_callq(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_4
LBB10_2:                                ## %bb.call_form
    movq	$0, 8(%rsp)
    movq	$0, (%rsp)
    movl	$1, %ecx
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	_frame_direct_call
LBB10_3:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB10_4:                                ## %next.1092
    leaq	_frame_push(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    testq	%rax, %rax
    jne	LBB10_6
## %bb.5:                               ## %next.1100
    leaq	_frame_pop(%rip), %rsi
    movq	%rbp, %rdi
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    callq	_asmx_streq
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB10_14
LBB10_6:                                ## %bb.push_pop
    movq	$-1, %rax
    cmpq	$2, %r13
    jne	LBB10_3
## %bb.7:                               ## %next.1152
    cmpb	$0, 49(%r15)
    jne	LBB10_3
## %bb.8:                               ## %next.1156
    movq	%rcx, %r13
    movq	8(%r12), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB10_26
## %bb.9:                               ## %next.1164
    movq	%rax, %r12
    movq	%rax, %rdi
    callq	_asmx_x86_preserved_index
    movq	%rax, %rbp
    leaq	216(,%rax,8), %rdx
    movq	24(%r15), %rcx
    testq	%r13, %r13
    je	LBB10_27
## %bb.10:                              ## %next.1177
    addq	$8, %rcx
    cmpq	$4096, %rcx                     ## imm = 0x1000
    movq	$-1, %rax
    ja	LBB10_3
## %bb.11:                              ## %next.1183
    cmpq	$-1, %rbp
    je	LBB10_40
## %bb.12:                              ## %next.1185
    cmpq	$0, (%rdx,%r15)
    jne	LBB10_3
## %bb.13:                              ## %next.1190
    movl	%ecx, %eax
    shrl	$8, %eax
    movzbl	%cl, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %eax, %xmm0
    movq	%xmm0, (%rdx,%r15)
    jmp	LBB10_41
LBB10_14:                               ## %next.1108
    leaq	_frame_subq(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    testq	%rax, %rax
    jne	LBB10_16
## %bb.15:                              ## %next.1116
    leaq	_frame_addq(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_29
LBB10_16:                               ## %bb.adjust
    cmpq	$4, %r13
    jne	LBB10_36
## %bb.17:                              ## %next.1269
    movq	24(%r12), %rdi
    leaq	_frame_rsp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_36
## %bb.18:                              ## %next.1279
    movq	$-1, %rax
    cmpb	$0, 49(%r15)
    jne	LBB10_3
## %bb.19:                              ## %next.1283
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB10_3
## %bb.20:                              ## %next.1291
    movq	8(%r12), %rdi
    cmpb	$36, (%rdi)
    jne	LBB10_3
## %bb.21:                              ## %next.1299
    incq	%rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB10_26
## %bb.22:                              ## %next.1308
    movq	(%rbx), %rdx
    cmpq	$4097, %rdx                     ## imm = 0x1001
    setae	%al
    testb	$7, %dl
    setne	%cl
    orb	%al, %cl
    movq	$-1, %rax
    jne	LBB10_3
## %bb.23:                              ## %next.1318
    movq	24(%r15), %rcx
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    je	LBB10_55
## %bb.24:                              ## %bb.expand
    addq	%rdx, %rcx
    cmpq	$4096, %rcx                     ## imm = 0x1000
    ja	LBB10_3
## %bb.25:                              ## %next.1350
    movl	%ecx, %eax
    shrl	$8, %eax
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %eax, %xmm0
    movq	%xmm0, 24(%r15)
    movl	$1, %eax
    jmp	LBB10_3
LBB10_27:                               ## %bb.pop_word
    cmpq	$8, %rcx
    jb	LBB10_26
## %bb.37:                              ## %next.1215
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	%r15, %rdi
    movq	%rcx, %r13
    movq	%rcx, %rsi
    callq	_frame_preserved_slot
    cmpq	$-1, %rbp
    je	LBB10_43
## %bb.38:                              ## %next.1222
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    addq	%r15, %rcx
    cmpq	%rcx, %rax
    jne	LBB10_26
## %bb.39:                              ## %next.1230
    movq	$0, (%rcx)
    jmp	LBB10_45
LBB10_29:                               ## %next.1124
    leaq	_frame_movq(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_36
## %bb.30:                              ## %bb.move
    addq	$-6, %r13
    cmpq	$1, %r13
    ja	LBB10_36
## %bb.31:                              ## %next.1360
    movq	8(%r12), %rax
    movzbl	(%rax), %eax
    xorl	%ebp, %ebp
    movb	%al, 24(%rsp)                   ## 1-byte Spill
    cmpb	$37, %al
    sete	%bpl
    leaq	1(%r13,%rbp,2), %rax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movq	8(%r12,%rax,8), %rdi
    leaq	_frame_rsp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_36
## %bb.32:                              ## %next.1386
    movq	$-1, %rax
    cmpb	$0, 49(%r15)
    jne	LBB10_3
## %bb.33:                              ## %next.1390
    testq	%r13, %r13
    je	LBB10_50
## %bb.34:                              ## %next.1392
    leaq	1(%rbp,%rbp), %rax
    movq	(%r12,%rax,8), %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB10_26
## %bb.35:                              ## %bb.address
    movq	(%rbx), %rcx
    testb	$7, %cl
    movq	$-1, %rax
    jne	LBB10_3
    jmp	LBB10_51
LBB10_36:
    xorl	%eax, %eax
    jmp	LBB10_3
LBB10_40:                               ## %next.1183.bb.push_value_crit_edge
    movl	%ecx, %eax
    shrl	$8, %eax
    movzbl	%cl, %edx
    movd	%edx, %xmm0
    pinsrb	$1, %eax, %xmm0
LBB10_41:                               ## %bb.push_value
    movq	%xmm0, 24(%r15)
    leaq	_frame_ir_push(%rip), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r12, %r8
LBB10_42:                               ## %bb.push_value
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_frame_write                    ## TAILCALL
LBB10_43:                               ## %bb.pop_ordinary
    testq	%rax, %rax
    je	LBB10_45
LBB10_26:
    movq	$-1, %rax
    jmp	LBB10_3
LBB10_45:                               ## %bb.pop_value
    leaq	_frame_ir_pop(%rip), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rcx
    movq	%r12, %r8
    callq	_frame_write
    cmpq	$-1, %rax
    movq	$-1, %rax
    je	LBB10_3
## %bb.46:                              ## %next.1250
    leaq	-8(%r13), %r8
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%r13, %rcx
LBB10_47:                               ## %next.1327
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_frame_release                  ## TAILCALL
LBB10_50:
    xorl	%ecx, %ecx
LBB10_51:                               ## %next.1410
    movq	24(%r15), %r13
    subq	%rcx, %r13
    jbe	LBB10_3
## %bb.52:                              ## %next.1417
    cmpb	$37, 24(%rsp)                   ## 1-byte Folded Reload
    jne	LBB10_58
## %bb.53:                              ## %next.1422
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	_frame_preserved_slot
    testq	%rax, %rax
    jne	LBB10_26
LBB10_58:                               ## %bb.brackets
    movq	32(%rsp), %rax                  ## 8-byte Reload
    shlq	$3, %rax
    movq	%rax, %rdx
    movq	(%rax,%r12), %rax
    cmpb	$40, (%rax)
    jne	LBB10_26
## %bb.59:                              ## %next.1438
    movq	16(%r12,%rdx), %rax
    cmpb	$41, (%rax)
    jne	LBB10_26
## %bb.60:                              ## %next.1449
    leaq	24(%rdx), %rax
    cmpb	$37, 24(%rsp)                   ## 1-byte Folded Reload
    movl	$16, %ecx
    cmovneq	%rax, %rcx
    movq	(%rcx,%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB10_26
## %bb.61:                              ## %next.1463
    addq	$32, %rdx
    cmpb	$37, 24(%rsp)                   ## 1-byte Folded Reload
    movl	$8, %eax
    cmovneq	%rdx, %rax
    movq	(%rax,%r12), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    movq	%rax, %r8
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB10_3
## %bb.62:                              ## %next.1479
    cmpb	$37, 24(%rsp)                   ## 1-byte Folded Reload
    leaq	_frame_ir_store(%rip), %rax
    leaq	_frame_ir_load(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rcx
    jmp	LBB10_42
LBB10_55:                               ## %next.1322
    movq	%rcx, %r8
    subq	%rdx, %r8
    jb	LBB10_3
## %bb.56:                              ## %next.1327
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    jmp	LBB10_47
    .cfi_endproc
                                        ## -- End function
    .globl	_risc_frame_register            ## -- Begin function risc_frame_register
    .p2align	4
_risc_frame_register:                   ## @risc_frame_register
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r14
    movq	%rdi, %rbx
    cmpq	$2, %rsi
    sete	%bpl
    leaq	_frame_x30(%rip), %rax
    leaq	_frame_ra(%rip), %rcx
    cmoveq	%rax, %rcx
    testq	%rdx, %rdx
    leaq	_frame_sp(%rip), %rsi
    cmoveq	%rcx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%bpl, %cl
    je	LBB11_2
## %bb.1:                               ## %bb.done
    popq	%rbx
    popq	%r14
    popq	%rbp
    retq
LBB11_2:                                ## %next.1525
    testq	%r14, %r14
    leaq	_frame_x1(%rip), %rax
    leaq	_frame_x2(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    popq	%rbx
    popq	%r14
    popq	%rbp
    jmp	_asmx_streq                     ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_frame_rv_indirect_pointer      ## -- Begin function frame_rv_indirect_pointer
    .p2align	4
_frame_rv_indirect_pointer:             ## @frame_rv_indirect_pointer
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
    movq	%rdi, %r14
    movq	8(%rdi), %rdi
    cmpq	$2, %rsi
    jne	LBB12_1
LBB12_18:                               ## %bb.register
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB12_20
## %bb.19:                              ## %next.1634
    cmpb	$48, (%rax)
    je	LBB12_20
    jmp	LBB12_21
LBB12_1:                                ## %next.1540
    movq	%rsi, %r12
    movq	%rdx, %rbx
    testq	%rcx, %rcx
    je	LBB12_2
## %bb.4:                               ## %bb.verifies_tail
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB12_20
## %bb.5:                               ## %next.1556
    cmpb	$48, (%rax)
    je	LBB12_6
    jmp	LBB12_20
LBB12_2:                                ## %next.1544
    leaq	_frame_ra(%rip), %rsi
    movq	%rdi, %r15
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB12_6
## %bb.3:                               ## %risc_frame_register.exit
    leaq	_frame_x1(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB12_20
LBB12_6:                                ## %bb.link_verified
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB12_20
## %bb.7:                               ## %next.1570
    cmpq	$4, %r12
    je	LBB12_17
## %bb.8:                               ## %next.1570
    cmpq	$6, %r12
    je	LBB12_13
## %bb.9:                               ## %next.1570
    cmpq	$7, %r12
    jne	LBB12_20
## %bb.10:                              ## %next.1582
    movq	32(%r14), %rax
    cmpb	$40, (%rax)
    jne	LBB12_20
## %bb.11:                              ## %next.1590
    movq	48(%r14), %rax
    cmpb	$41, (%rax)
    jne	LBB12_20
## %bb.12:
    movl	$40, %eax
    movl	$24, %ecx
    jmp	LBB12_15
LBB12_13:                               ## %bb.displacement
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB12_20
## %bb.14:
    movl	$24, %eax
    movl	$40, %ecx
LBB12_15:                               ## %bb.zero
    movq	(%r14,%rax), %r15
    movq	(%r14,%rcx), %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB12_20
## %bb.16:                              ## %next.1621
    movq	%r15, %rdi
    cmpq	$0, (%rbx)
    je	LBB12_18
LBB12_20:                               ## %bb.invalid
    xorl	%eax, %eax
LBB12_21:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
LBB12_17:                               ## %bb.register_form
    movq	24(%r14), %rdi
    jmp	LBB12_18
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lift_tail                 ## -- Begin function asmx_lift_tail
    .p2align	4
_asmx_lift_tail:                        ## @asmx_lift_tail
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
    cmpq	$2, %rdx
    jae	LBB13_1
LBB13_21:                               ## %common.ret
    xorl	%eax, %eax
    jmp	LBB13_22
LBB13_1:                                ## %next.1653
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %r13
    movq	(%rsi), %rbx
    movq	8(%rsi), %rax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    cmpq	$3, %rcx
    je	LBB13_11
## %bb.2:                               ## %next.1653
    cmpq	$2, %r15
    je	LBB13_7
## %bb.3:                               ## %next.1653
    cmpq	$1, %r15
    jne	LBB13_21
## %bb.4:                               ## %bb.x86
    leaq	_frame_jmp(%rip), %rsi
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%rbx, %rdi
    movq	%r9, %r14
    movq	%r8, %rbp
    callq	_asmx_streq
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %r8
    movq	%r14, %r9
    testq	%rax, %rax
    jne	LBB13_6
## %bb.5:                               ## %next.1666
    leaq	_frame_jmpq(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %r8
    movq	%r14, %r9
    testq	%rax, %rax
    je	LBB13_21
LBB13_6:                                ## %bb.x86_operand
    movl	$1, %ebp
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpb	$42, (%rax)
    jne	LBB13_9
    jmp	LBB13_20
LBB13_7:                                ## %bb.arm
    leaq	_frame_br(%rip), %rsi
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%rbx, %rdi
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    movq	%r8, %r14
    callq	_asmx_streq
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %r8
    movq	24(%rsp), %r9                   ## 8-byte Reload
    movl	$1, %ebp
    testq	%rax, %rax
    jne	LBB13_20
## %bb.8:                               ## %next.1688
    leaq	_frame_b(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %r8
    movq	24(%rsp), %r9                   ## 8-byte Reload
    testq	%rax, %rax
    jne	LBB13_9
    jmp	LBB13_21
LBB13_11:                               ## %bb.rv
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%r8, %r14
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    leaq	_frame_tail(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB13_13
## %bb.12:
    xorl	%ebp, %ebp
LBB13_15:
    movq	24(%rsp), %r9                   ## 8-byte Reload
    movq	%r14, %r8
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    jmp	LBB13_20
LBB13_13:                               ## %next.1704
    leaq	_frame_j(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	24(%rsp), %r9                   ## 8-byte Reload
    movq	%r14, %r8
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    je	LBB13_14
LBB13_9:                                ## %bb.named_branch
    movq	%rdi, %rbp
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r8, %rsi
    movq	%r9, %rbx
    movq	%r8, %r14
    callq	_asmx_get_native_call_signature
    testq	%rax, %rax
    je	LBB13_21
## %bb.10:
    movq	%rbp, %rdi
    movq	%r14, %r8
    movq	%rbx, %r9
    xorl	%ebp, %ebp
LBB13_20:                               ## %common.ret.sink.split
    movq	%rbp, (%rsp)
    movq	$1, 8(%rsp)
    movq	%r13, %rsi
    movq	%r12, %rdx
    movq	%r15, %rcx
    callq	_frame_direct_call
LBB13_22:                               ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB13_14:                               ## %next.1712
    leaq	_frame_jr(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$1, %ebp
    testq	%rax, %rax
    jne	LBB13_15
## %bb.16:                              ## %next.1720
    leaq	_frame_jalr(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    cmpq	$2, %r12
    je	LBB13_21
## %bb.17:                              ## %next.1720
    testq	%rax, %rax
    je	LBB13_21
## %bb.18:                              ## %next.1732
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_rv_register
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %r9                   ## 8-byte Reload
    testq	%rax, %rax
    je	LBB13_21
## %bb.19:                              ## %next.1737
    movq	%r14, %r8
    cmpb	$48, (%rax)
    jne	LBB13_21
    jmp	LBB13_20
    .cfi_endproc
                                        ## -- End function
    .globl	_risc_frame_instruction         ## -- Begin function risc_frame_instruction
    .p2align	4
_risc_frame_instruction:                ## @risc_frame_instruction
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
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r13
    movq	(%rsi), %rbx
    cmpq	$2, %rcx
    leaq	_frame_bl(%rip), %rax
    leaq	_frame_call(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB14_2
## %bb.1:                               ## %bb.call_form
    movq	$0, 8(%rsp)
    movq	$0, (%rsp)
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%rbp, %rcx
    movq	%r15, %r8
    jmp	LBB14_4
LBB14_2:                                ## %next.1808
    movq	%r14, 32(%rsp)                  ## 8-byte Spill
    movq	%r15, 16(%rsp)                  ## 8-byte Spill
    cmpq	$2, %rbp
    leaq	_frame_blr(%rip), %rax
    leaq	_frame_jalr(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB14_6
## %bb.3:                               ## %bb.indirect_call
    movq	$0, 8(%rsp)
    movq	$1, (%rsp)
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbp, %rcx
    movq	16(%rsp), %r8                   ## 8-byte Reload
LBB14_4:                                ## %bb.call_form
    movq	24(%rsp), %r9                   ## 8-byte Reload
    callq	_frame_direct_call
LBB14_5:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB14_6:                                ## %next.1821
    movq	%rbp, %r14
    cmpq	$2, %rbp
    leaq	_frame_add(%rip), %rax
    leaq	_frame_addi(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	%r12, %r15
    movq	32(%rsp), %r12                  ## 8-byte Reload
    je	LBB14_19
LBB14_7:                                ## %bb.adjust
    cmpq	$6, %r12
    jne	LBB14_46
## %bb.8:                               ## %next.1897
    movq	%rax, %r12
    cmpq	$2, %r14
    sete	%bpl
    movq	8(%r15), %rbx
    leaq	_frame_sp(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%bpl, %cl
    jne	LBB14_10
## %bb.9:                               ## %next.1525.i
    leaq	_frame_x2(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
LBB14_10:                               ## %risc_frame_register.exit
    testq	%rax, %rax
    je	LBB14_46
## %bb.11:                              ## %next.1907
    movq	$-1, %rax
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    cmpb	$0, 49(%rcx)
    jne	LBB14_5
## %bb.12:                              ## %next.1911
    movq	24(%r15), %rdi
    movl	$1, %edx
    movq	%r14, %rsi
    callq	_risc_frame_register
    testq	%rax, %rax
    je	LBB14_47
## %bb.13:                              ## %next.1921
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    movq	$-1, %rax
    jne	LBB14_5
## %bb.14:                              ## %next.1929
    movq	32(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB14_5
## %bb.15:                              ## %next.1937
    movq	40(%r15), %rax
    xorl	%edi, %edi
    cmpb	$35, (%rax)
    sete	%dil
    addq	%rax, %rdi
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_47
## %bb.16:                              ## %next.1953
    movq	(%rbx), %rdx
    cmpq	$2, %r14
    jne	LBB14_49
## %bb.17:                              ## %next.1957
    testq	%rdx, %rdx
    movq	$-1, %rax
    js	LBB14_5
## %bb.18:                              ## %next.1961
    movq	%rdx, %rcx
    negq	%rcx
    testq	%r12, %r12
    cmoveq	%rcx, %rdx
    jmp	LBB14_50
LBB14_19:                               ## %next.1834
    cmpq	$2, %r14
    jne	LBB14_23
## %bb.20:                              ## %next.1836
    leaq	_frame_sub(%rip), %rsi
    movq	%rbx, %rdi
    movq	%rbx, %rbp
    movq	%rax, %rbx
    callq	_asmx_streq
    testq	%rax, %rax
    movq	%rbx, %rax
    jne	LBB14_7
## %bb.21:                              ## %next.1844
    movq	%rbp, %rbx
    movq	%r13, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rsp), %r8                   ## 8-byte Reload
    callq	_arm_frame_special
    testq	%rax, %rax
    jne	LBB14_5
## %bb.22:
    leaq	_frame_str(%rip), %rsi
    jmp	LBB14_24
LBB14_23:
    leaq	_frame_sd(%rip), %rsi
LBB14_24:                               ## %bb.memory
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rbp
    testq	%rax, %rax
    jne	LBB14_26
## %bb.25:                              ## %next.2006
    cmpq	$2, %r14
    leaq	_frame_ldr(%rip), %rax
    leaq	_frame_ld(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB14_46
LBB14_26:                               ## %bb.memory_form
    cmpq	$2, %r14
    jne	LBB14_35
## %bb.27:                              ## %next.2021
    cmpq	$8, %r12
    je	LBB14_29
## %bb.28:                              ## %next.2021
    cmpq	$6, %r12
    jne	LBB14_46
LBB14_29:                               ## %next.2030
    movq	32(%r15), %rdi
    movl	$2, %esi
    movl	$1, %edx
    callq	_risc_frame_register
    testq	%rax, %rax
    je	LBB14_46
## %bb.30:                              ## %next.2040
    movq	$-1, %rax
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    testb	$15, 24(%rdx)
    jne	LBB14_5
## %bb.31:                              ## %next.2046
    movq	24(%r15), %rcx
    cmpb	$91, (%rcx)
    jne	LBB14_5
## %bb.32:                              ## %next.2054
    xorl	%ecx, %ecx
    cmpq	$8, %r12
    sete	%cl
    shll	$4, %ecx
    movq	40(%r15,%rcx), %rcx
    cmpb	$93, (%rcx)
    jne	LBB14_5
## %bb.33:                              ## %next.2065
    cmpq	$6, %r12
    jne	LBB14_54
## %bb.34:
    xorl	%ecx, %ecx
    jmp	LBB14_42
LBB14_35:                               ## %bb.rv_memory
    cmpq	$7, %r12
    jne	LBB14_46
## %bb.36:                              ## %next.2088
    movq	40(%r15), %rdi
    movl	$1, %edx
    movq	%r14, %rsi
    callq	_risc_frame_register
    testq	%rax, %rax
    je	LBB14_46
## %bb.37:                              ## %next.2098
    movq	32(%r15), %rcx
    movq	$-1, %rax
    cmpb	$40, (%rcx)
    jne	LBB14_5
## %bb.38:                              ## %next.2106
    movq	48(%r15), %rcx
    cmpb	$41, (%rcx)
    jne	LBB14_5
## %bb.39:                              ## %next.2114
    movq	24(%r15), %rdi
LBB14_40:                               ## %bb.displacement_value
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_47
## %bb.41:                              ## %next.2123
    movq	(%rbx), %rcx
    movq	16(%rsp), %rdx                  ## 8-byte Reload
LBB14_42:                               ## %bb.memory_address
    movq	$-1, %rax
    cmpb	$0, 49(%rdx)
    jne	LBB14_5
## %bb.43:                              ## %next.2129
    movq	16(%r15), %rdx
    cmpb	$44, (%rdx)
    sete	%dl
    testb	$7, %cl
    sete	%sil
    andb	%dl, %sil
    cmpb	$1, %sil
    jne	LBB14_5
## %bb.44:                              ## %next.2141
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	24(%rdx), %rdx
    subq	%rcx, %rdx
    jbe	LBB14_5
## %bb.45:                              ## %next.2148
    movq	8(%r15), %rsi
    movq	%rbp, (%rsp)
    movq	%r13, %rdi
    movq	%r14, %rcx
    movq	16(%rsp), %r8                   ## 8-byte Reload
    movq	24(%rsp), %r9                   ## 8-byte Reload
    callq	_risc_frame_slot
    jmp	LBB14_5
LBB14_46:
    xorl	%eax, %eax
    jmp	LBB14_5
LBB14_47:
    movq	$-1, %rax
    jmp	LBB14_5
LBB14_49:
    movq	$-1, %rax
LBB14_50:                               ## %bb.width
    testb	$7, %dl
    jne	LBB14_5
## %bb.51:                              ## %next.1971
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rcx), %rcx
    movq	%rcx, %r8
    subq	%rdx, %r8
    cmpq	$4096, %r8                      ## imm = 0x1000
    ja	LBB14_5
## %bb.52:                              ## %next.1980
    movq	%r13, %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_frame_release                  ## TAILCALL
LBB14_54:                               ## %next.2067
    movq	40(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB14_5
## %bb.55:                              ## %next.2075
    movq	48(%r15), %rax
    xorl	%edi, %edi
    cmpb	$35, (%rax)
    sete	%dil
    addq	%rax, %rdi
    jmp	LBB14_40
    .cfi_endproc
                                        ## -- End function
    .globl	_risc_frame_slot                ## -- Begin function risc_frame_slot
    .p2align	4
_risc_frame_slot:                       ## @risc_frame_slot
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
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	80(%rsp), %rbx
    testq	%rdx, %rdx
    je	LBB15_26
## %bb.1:                               ## %bb.next.preheader.i
    cmpq	%r15, 216(%r12)
    jne	LBB15_3
## %bb.2:
    leaq	216(%r12), %rax
    jmp	LBB15_24
LBB15_3:                                ## %next.33.i
    cmpq	%r15, 224(%r12)
    jne	LBB15_5
## %bb.4:
    leaq	224(%r12), %rax
    jmp	LBB15_24
LBB15_5:                                ## %next.33.1.i
    cmpq	%r15, 232(%r12)
    jne	LBB15_7
## %bb.6:
    leaq	232(%r12), %rax
    jmp	LBB15_24
LBB15_7:                                ## %next.33.2.i
    cmpq	%r15, 240(%r12)
    jne	LBB15_9
## %bb.8:
    leaq	240(%r12), %rax
    jmp	LBB15_24
LBB15_9:                                ## %next.33.3.i
    cmpq	%r15, 248(%r12)
    jne	LBB15_11
## %bb.10:
    leaq	248(%r12), %rax
    jmp	LBB15_24
LBB15_11:                               ## %next.33.4.i
    cmpq	%r15, 256(%r12)
    jne	LBB15_13
## %bb.12:
    leaq	256(%r12), %rax
    jmp	LBB15_24
LBB15_13:                               ## %next.33.5.i
    cmpq	%r15, 264(%r12)
    jne	LBB15_15
## %bb.14:
    leaq	264(%r12), %rax
    jmp	LBB15_24
LBB15_15:                               ## %next.33.6.i
    cmpq	%r15, 272(%r12)
    jne	LBB15_17
## %bb.16:
    leaq	272(%r12), %rax
    jmp	LBB15_24
LBB15_17:                               ## %next.33.7.i
    cmpq	%r15, 280(%r12)
    jne	LBB15_19
## %bb.18:
    leaq	280(%r12), %rax
    jmp	LBB15_24
LBB15_19:                               ## %next.33.8.i
    cmpq	%r15, 288(%r12)
    jne	LBB15_21
## %bb.20:
    leaq	288(%r12), %rax
    jmp	LBB15_24
LBB15_21:                               ## %next.33.9.i
    cmpq	%r15, 296(%r12)
    jne	LBB15_23
## %bb.22:
    leaq	296(%r12), %rax
    jmp	LBB15_24
LBB15_23:                               ## %next.33.10.i
    leaq	304(%r12), %rcx
    xorl	%eax, %eax
    cmpq	%r15, 304(%r12)
    cmoveq	%rcx, %rax
LBB15_24:                               ## %frame_preserved_slot.exit
    testq	%rax, %rax
    je	LBB15_26
## %bb.25:                              ## %frame_preserved_slot.exit
    movl	%ebx, %ecx
    movq	$-1, %rax
    andl	$1, %ecx
    jne	LBB15_59
LBB15_26:                               ## %next.2191
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    cmpq	$2, %rbp
    sete	%r14b
    leaq	_frame_x30(%rip), %rax
    leaq	_frame_ra(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%r14b, %cl
    jne	LBB15_28
## %bb.27:                              ## %next.1525.i
    leaq	_frame_x1(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
LBB15_28:                               ## %risc_frame_register.exit
    testq	%rax, %rax
    je	LBB15_32
## %bb.29:                              ## %next.2201
    testq	%rbx, %rbx
    je	LBB15_40
## %bb.30:                              ## %bb.save_link
    cmpb	$0, 50(%r12)
    je	LBB15_46
## %bb.31:                              ## %next.2217
    movq	%r15, 32(%r12)
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    leaq	8192(%rbx), %rdx
    movq	%r15, 8192(%rbx)
    leaq	_frame_ir_kill(%rip), %rsi
    movq	%rbx, %rdi
    xorl	%ecx, %ecx
    jmp	LBB15_58
LBB15_32:                               ## %bb.value_register
    cmpq	$2, %rbp
    jne	LBB15_42
## %bb.33:                              ## %bb.arm_name
    movl	$120, %esi
    movq	%r13, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB15_46
## %bb.34:                              ## %next.2251
    movq	%rax, %r13
    movq	%rax, %rdi
    callq	_asmx_arm_preserved_index
    cmpq	$-1, %rax
    je	LBB15_44
LBB15_35:                               ## %next.2258
    movq	216(%r12,%rax,8), %rcx
    testq	%rbx, %rbx
    je	LBB15_49
## %bb.36:                              ## %bb.save_preserved
    testq	%rcx, %rcx
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    je	LBB15_51
## %bb.37:                              ## %next.2287.thread92
    cmpq	%r15, 32(%r12)
    jne	LBB15_39
LBB15_38:
    addq	$32, %r12
    movq	$0, (%r12)
LBB15_39:                               ## %bb.output
    leaq	_frame_ir_store(%rip), %rsi
    jmp	LBB15_57
LBB15_40:                               ## %next.2203
    movq	$-1, %rax
    cmpq	%r15, 32(%r12)
    jne	LBB15_59
## %bb.41:                              ## %next.2210
    movb	$1, 50(%r12)
    movl	$1, %eax
    jmp	LBB15_59
LBB15_42:                               ## %next.2235
    movq	%r13, %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB15_46
## %bb.43:                              ## %next.2240
    movq	%rax, %r13
    movq	%rax, %rdi
    callq	_asmx_rv_preserved_index
    cmpq	$-1, %rax
    jne	LBB15_35
LBB15_44:                               ## %next.2287
    movq	32(%r12), %rcx
    testq	%rbx, %rbx
    je	LBB15_52
## %bb.45:                              ## %bb.store
    cmpq	%r15, %rcx
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    je	LBB15_38
    jmp	LBB15_39
LBB15_46:
    movq	$-1, %rax
    jmp	LBB15_59
LBB15_49:                               ## %next.2267
    cmpq	%rcx, %r15
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    jne	LBB15_53
## %bb.50:                              ## %bb.restore_preserved
    movq	$0, 216(%r12,%rax,8)
    leaq	_frame_ir_pop(%rip), %rsi
    jmp	LBB15_57
LBB15_51:                               ## %next.2276
    movq	%r15, 216(%r12,%rax,8)
    leaq	_frame_ir_push(%rip), %rsi
    jmp	LBB15_57
LBB15_52:                               ## %next.2294
    movq	$-1, %rax
    cmpq	%r15, %rcx
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    jne	LBB15_55
    jmp	LBB15_59
LBB15_53:                               ## %next.2272
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB15_59
## %bb.54:                              ## %next.2287.thread
    cmpq	%r15, 32(%r12)
    je	LBB15_59
LBB15_55:                               ## %next.2296
    cmpb	$48, (%r13)
    je	LBB15_59
## %bb.56:
    leaq	_frame_ir_load(%rip), %rsi
LBB15_57:                               ## %bb.output
    leaq	8192(%rbx), %rdx
    movq	%r15, 8192(%rbx)
    movq	%rbx, %rdi
    movq	%r13, %rcx
LBB15_58:                               ## %common.ret
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    setne	%cl
    leaq	-1(%rcx,%rcx), %rax
LBB15_59:                               ## %common.ret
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
    .globl	_arm_frame_special              ## -- Begin function arm_frame_special
    .p2align	4
_arm_frame_special:                     ## @arm_frame_special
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
    movq	%r8, 24(%rsp)                   ## 8-byte Spill
    movq	%rcx, %r15
    movq	%rdx, %rbp
    movq	%rsi, %r12
    movq	%rdi, %r14
    movq	(%rsi), %rbx
    leaq	_frame_stp(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	LBB16_2
## %bb.1:                               ## %next.2337
    leaq	_frame_ldp(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB16_19
LBB16_2:                                ## %bb.pair
    cmpq	$8, %rbp
    jb	LBB16_27
## %bb.4:                               ## %next.2407
    movq	48(%r12), %rdi
    leaq	_frame_sp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB16_27
## %bb.5:                               ## %next.2417
    movq	$-1, %rax
    cmpb	$0, 49(%r15)
    jne	LBB16_28
## %bb.6:                               ## %next.2421
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB16_28
## %bb.7:                               ## %next.2429
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB16_28
## %bb.8:                               ## %next.2437
    movq	40(%r12), %rcx
    cmpb	$91, (%rcx)
    jne	LBB16_28
## %bb.9:                               ## %next.2445
    movq	24(%r15), %rsi
    movq	56(%r12), %rcx
    movzbl	(%rcx), %ecx
    cmpl	$93, %ecx
    je	LBB16_29
## %bb.10:                              ## %next.2445
    cmpl	$44, %ecx
    jne	LBB16_28
## %bb.11:                              ## %next.2460
    movq	%rbp, %rcx
    andq	$-2, %rcx
    cmpq	$10, %rcx
    jne	LBB16_28
## %bb.12:                              ## %next.2469
    movq	72(%r12), %rcx
    cmpb	$93, (%rcx)
    jne	LBB16_28
## %bb.13:                              ## %next.2477
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	64(%r12), %rax
    xorl	%edi, %edi
    cmpb	$35, (%rax)
    sete	%dil
    addq	%rax, %rdi
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB16_44
## %bb.14:                              ## %next.2486
    movq	(%rbx), %rcx
    cmpq	$11, %rbp
    jne	LBB16_45
## %bb.15:                              ## %next.2490
    movq	80(%r12), %rax
    cmpb	$33, (%rax)
    setne	%al
    testq	%rcx, %rcx
    setns	%dl
    orb	%al, %dl
    movq	$-1, %rax
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    jne	LBB16_28
## %bb.16:                              ## %next.2502
    subq	%rcx, %rsi
    cmpq	$4096, %rsi                     ## imm = 0x1000
    ja	LBB16_28
## %bb.17:                              ## %next.2509
    movl	%esi, %ecx
    shrl	$8, %ecx
    movzbl	%sil, %edx
    movd	%edx, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 24(%r15)
    jmp	LBB16_35
LBB16_19:                               ## %next.2345
    leaq	_frame_mov(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$4, %rbp
    sete	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	LBB16_27
## %bb.20:                              ## %next.2357
    movq	8(%r12), %rdi
    leaq	_frame_x29(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB16_27
## %bb.21:                              ## %next.2367
    movq	24(%r12), %rdi
    leaq	_frame_sp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB16_27
## %bb.22:                              ## %next.2377
    movq	16(%r12), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	LBB16_28
## %bb.23:                              ## %next.2385
    cmpq	$0, 296(%r15)
    je	LBB16_28
## %bb.24:                              ## %next.2389
    leaq	_frame_ir_kill_result(%rip), %rdx
    leaq	_frame_x29(%rip), %r8
    movq	%r14, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    xorl	%ecx, %ecx
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_frame_write                    ## TAILCALL
LBB16_27:
    xorl	%eax, %eax
LBB16_28:                               ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB16_29:                               ## %bb.after_bracket
    cmpq	$8, %rbp
    je	LBB16_35
## %bb.30:                              ## %bb.after_bracket
    cmpq	$10, %rbp
    jne	LBB16_28
## %bb.31:                              ## %next.2521
    movq	64(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB16_28
## %bb.32:                              ## %next.2529
    movq	%rsi, %rbp
    movq	72(%r12), %rax
    xorl	%edi, %edi
    cmpb	$35, (%rax)
    sete	%dil
    addq	%rax, %rdi
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB16_44
## %bb.33:                              ## %next.2538
    movq	%rbp, %rdi
    subq	(%rbx), %rdi
    movq	$-1, %rax
    jb	LBB16_28
## %bb.34:                              ## %next.2545
    movq	%rbp, %rsi
    xorl	%ecx, %ecx
    jmp	LBB16_36
LBB16_35:
    xorl	%ecx, %ecx
    movq	%rsi, %rdi
LBB16_36:                               ## %bb.access
    movl	%esi, %edx
    orl	%edi, %edx
    testb	$15, %dl
    jne	LBB16_28
## %bb.37:                              ## %bb.access
    movl	%ecx, %edx
    andl	$7, %edx
    jne	LBB16_28
## %bb.38:                              ## %bb.access
    movq	%rsi, %rbp
    subq	%rcx, %rbp
    jbe	LBB16_28
## %bb.39:                              ## %next.2566
    cmpq	$16, %rbp
    jb	LBB16_28
## %bb.40:                              ## %next.2573
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	8(%r12), %rsi
    movq	%r13, (%rsp)
    movl	$2, %ecx
    movq	%r14, %rdi
    movq	%rbp, %rdx
    movq	%r15, %r8
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %r9
    callq	_risc_frame_slot
    cmpq	$1, %rax
    jne	LBB16_44
## %bb.41:                              ## %next.2593
    addq	$-8, %rbp
    movq	24(%r12), %rsi
    movq	%r13, (%rsp)
    movl	$2, %ecx
    movq	%r14, %rdi
    movq	%rbp, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	_risc_frame_slot
    cmpq	$1, %rax
    movq	$-1, %rax
    jne	LBB16_28
## %bb.42:                              ## %next.2615
    movl	$1, %eax
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    cmpq	%rcx, 16(%rsp)                  ## 8-byte Folded Reload
    je	LBB16_28
## %bb.43:                              ## %next.2620
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	32(%rsp), %r8                   ## 8-byte Reload
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_frame_release                  ## TAILCALL
LBB16_44:
    movq	$-1, %rax
    jmp	LBB16_28
LBB16_45:
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%rsi, %rdi
    movq	$-1, %rax
    jmp	LBB16_36
    .cfi_endproc
                                        ## -- End function
    .globl	_arm_stack_offset               ## -- Begin function arm_stack_offset
    .p2align	4
_arm_stack_offset:                      ## @arm_stack_offset
    .cfi_startproc
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpb	$35, (%rdi)
    sete	%al
    addq	%rax, %rdi
    jmp	_asmx_literal                   ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lift_stack                ## -- Begin function asmx_lift_stack
    .p2align	4
_asmx_lift_stack:                       ## @asmx_lift_stack
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%r8, %rbx
    cmpq	$1, %rcx
    jne	LBB18_3
## %bb.1:                               ## %next.2661
    movq	%rbx, %rcx
    movq	%r9, %r8
    callq	_x86_frame_instruction
    cmpq	$1, %rax
    jne	LBB18_5
## %bb.2:                               ## %next.2676
    movq	$0, 40(%rbx)
    jmp	LBB18_4
LBB18_3:                                ## %bb.risc
    movq	%rbx, %r8
    callq	_risc_frame_instruction
    cmpq	$1, %rax
    jne	LBB18_5
LBB18_4:                                ## %bb.used
    movb	$1, 48(%rbx)
    movl	$1, %eax
LBB18_5:                                ## %bb.done
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_frame_call                     ## @frame_call
_frame_call:
    .asciz	"call"

    .globl	_frame_callq                    ## @frame_callq
_frame_callq:
    .asciz	"callq"

    .globl	_frame_bl                       ## @frame_bl
_frame_bl:
    .asciz	"bl"

    .globl	_frame_blr                      ## @frame_blr
_frame_blr:
    .asciz	"blr"

    .globl	_frame_jalr                     ## @frame_jalr
_frame_jalr:
    .asciz	"jalr"

    .globl	_frame_jmp                      ## @frame_jmp
_frame_jmp:
    .asciz	"jmp"

    .globl	_frame_jmpq                     ## @frame_jmpq
_frame_jmpq:
    .asciz	"jmpq"

    .globl	_frame_b                        ## @frame_b
_frame_b:
    .asciz	"b"

    .globl	_frame_br                       ## @frame_br
_frame_br:
    .asciz	"br"

    .globl	_frame_j                        ## @frame_j
_frame_j:
    .asciz	"j"

    .globl	_frame_jr                       ## @frame_jr
_frame_jr:
    .asciz	"jr"

    .globl	_frame_tail                     ## @frame_tail
_frame_tail:
    .asciz	"tail"

    .globl	_frame_push                     ## @frame_push
_frame_push:
    .asciz	"pushq"

    .globl	_frame_pop                      ## @frame_pop
_frame_pop:
    .asciz	"popq"

    .globl	_frame_subq                     ## @frame_subq
_frame_subq:
    .asciz	"subq"

    .globl	_frame_addq                     ## @frame_addq
_frame_addq:
    .asciz	"addq"

    .globl	_frame_movq                     ## @frame_movq
_frame_movq:
    .asciz	"movq"

    .globl	_frame_sub                      ## @frame_sub
_frame_sub:
    .asciz	"sub"

    .globl	_frame_add                      ## @frame_add
_frame_add:
    .asciz	"add"

    .globl	_frame_addi                     ## @frame_addi
_frame_addi:
    .asciz	"addi"

    .globl	_frame_str                      ## @frame_str
_frame_str:
    .asciz	"str"

    .globl	_frame_ldr                      ## @frame_ldr
_frame_ldr:
    .asciz	"ldr"

    .globl	_frame_stp                      ## @frame_stp
_frame_stp:
    .asciz	"stp"

    .globl	_frame_ldp                      ## @frame_ldp
_frame_ldp:
    .asciz	"ldp"

    .globl	_frame_mov                      ## @frame_mov
_frame_mov:
    .asciz	"mov"

    .globl	_frame_x29                      ## @frame_x29
_frame_x29:
    .asciz	"x29"

    .globl	_frame_sd                       ## @frame_sd
_frame_sd:
    .asciz	"sd"

    .globl	_frame_ld                       ## @frame_ld
_frame_ld:
    .asciz	"ld"

    .globl	_frame_rsp                      ## @frame_rsp
_frame_rsp:
    .asciz	"%rsp"

    .globl	_frame_sp                       ## @frame_sp
_frame_sp:
    .asciz	"sp"

    .globl	_frame_x2                       ## @frame_x2
_frame_x2:
    .asciz	"x2"

    .globl	_frame_ra                       ## @frame_ra
_frame_ra:
    .asciz	"ra"

    .globl	_frame_x1                       ## @frame_x1
_frame_x1:
    .asciz	"x1"

    .globl	_frame_x30                      ## @frame_x30
_frame_x30:
    .asciz	"x30"

    .globl	_frame_rax                      ## @frame_rax
_frame_rax:
    .asciz	"rax"

    .globl	_frame_ir_call                  ## @frame_ir_call
_frame_ir_call:
    .asciz	"    call #b, #s"

    .globl	_frame_ir_call_void             ## @frame_ir_call_void
_frame_ir_call_void:
    .asciz	"    call_void #s"

    .globl	_frame_ir_icall                 ## @frame_ir_icall
_frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"

    .globl	_frame_ir_icall_void            ## @frame_ir_icall_void
_frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"

    .globl	_frame_ir_tail_return           ## @frame_ir_tail_return
_frame_ir_tail_return:
    .asciz	"\n    ret #s\n"

    .globl	_frame_ir_tail_void             ## @frame_ir_tail_void
_frame_ir_tail_void:
    .asciz	"\n    ret\n"

    .globl	_frame_ir_parameter             ## @frame_ir_parameter
_frame_ir_parameter:
    .asciz	", #s"

    .globl	_frame_ir_store                 ## @frame_ir_store
_frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"

    .globl	_frame_ir_load                  ## @frame_ir_load
_frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"

    .globl	_frame_ir_push                  ## @frame_ir_push
_frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"

    .globl	_frame_ir_pop                   ## @frame_ir_pop
_frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"

    .globl	_frame_ir_kill                  ## @frame_ir_kill
_frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"

    .globl	_frame_ir_kill_result           ## @frame_ir_kill_result
_frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"

    .globl	_frame_ir_signed                ## @frame_ir_signed
_frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"

    .globl	_frame_ir_fp_copy               ## @frame_ir_fp_copy
_frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"

    .globl	_frame_ir_fp_temp               ## @frame_ir_fp_temp
_frame_ir_fp_temp:
    .asciz	"__asmx_call_result"

    .globl	_frame_ir_vector_temp           ## @frame_ir_vector_temp
_frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"

    .globl	_frame_ir_vector_copy           ## @frame_ir_vector_copy
_frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"

    .globl	_frame_arm_fp_upper             ## @frame_arm_fp_upper
_frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"

    .globl	_frame_ir_rv_unbox              ## @frame_ir_rv_unbox
_frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"

    .globl	_frame_ir_rv_argument           ## @frame_ir_rv_argument
_frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"

    .globl	_frame_x86_fp_clobbers          ## @frame_x86_fp_clobbers
_frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"

    .globl	_frame_arm_fp_clobbers          ## @frame_arm_fp_clobbers
_frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"

    .globl	_frame_rv_fp_clobbers           ## @frame_rv_fp_clobbers
_frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"

    .globl	_frame_x86_clobbers             ## @frame_x86_clobbers
_frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"

    .globl	_frame_arm_clobbers             ## @frame_arm_clobbers
_frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"

    .globl	_frame_rv_clobbers              ## @frame_rv_clobbers
_frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"

.subsections_via_symbols
