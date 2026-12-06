    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_neon_find                      ## -- Begin function neon_find
    .p2align	4
_neon_find:                             ## @neon_find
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
    cmpb	$0, (%rsi)
    je	LBB0_4
## %bb.1:                               ## %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r15
    .p2align	4
LBB0_2:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.13
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r14)
    leaq	(%rbx,%r14), %rbx
    jne	LBB0_2
LBB0_4:
    xorl	%ebx, %ebx
LBB0_5:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_neon_character                 ## -- Begin function neon_character
    .p2align	4
_neon_character:                        ## @neon_character
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %eax
    retq
                                        ## -- End function
    .globl	_neon_arranged_register         ## -- Begin function neon_arranged_register
    .p2align	4
_neon_arranged_register:                ## @neon_arranged_register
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
    cmpb	$118, (%rdi)
    jne	LBB2_10
## %bb.1:                               ## %next.38
    movzbl	1(%rdi), %ecx
    incq	%rdi
    movq	%rdi, %r12
    cmpb	$46, %cl
    je	LBB2_5
## %bb.2:                               ## %next.47.preheader
    xorl	%eax, %eax
    movq	%rdi, %r12
    .p2align	4
LBB2_3:                                 ## %next.47
                                        ## =>This Inner Loop Header: Depth=1
    addb	$-58, %cl
    cmpb	$-10, %cl
    jb	LBB2_11
## %bb.4:                               ## %next.53
                                        ##   in Loop: Header=BB2_3 Depth=1
    movzbl	1(%r12), %ecx
    incq	%r12
    cmpb	$46, %cl
    jne	LBB2_3
LBB2_5:                                 ## %bb.layout
    movq	%rdi, %r13
    movq	%rsi, %rbx
    movq	%r12, %r15
    incq	%r15
    leaq	_neon_layouts(%rip), %r14
    .p2align	4
LBB2_6:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_8
## %bb.7:                               ## %next.13.i
                                        ##   in Loop: Header=BB2_6 Depth=1
    cmpb	$0, 20(%r14)
    leaq	20(%r14), %r14
    jne	LBB2_6
    jmp	LBB2_10
LBB2_8:                                 ## %neon_find.exit
    testq	%r14, %r14
    je	LBB2_10
## %bb.9:                               ## %next.66
    movq	%r13, %rdi
    movb	$0, (%r12)
    movq	%rbx, %rsi
    callq	_asmx_literal
    movb	$46, (%r12)
    testq	%rax, %rax
    je	LBB2_10
## %bb.12:                              ## %next.77
    movq	(%rbx), %rdi
    movq	%r14, 64(%rbx)
    callq	_asmx_arm_fp_name
    jmp	LBB2_11
LBB2_10:
    xorl	%eax, %eax
LBB2_11:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_neon_memory                    ## -- Begin function neon_memory
    .p2align	4
_neon_memory:                           ## @neon_memory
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
    movq	%rdx, %r12
    movq	%rsi, %rbx
    cmpq	$8, %rcx
    je	LBB3_4
## %bb.1:                               ## %entry
    cmpq	$6, %rcx
    jne	LBB3_2
LBB3_4:                                 ## %next.102
    movq	8(%r12), %rdx
    movzbl	(%rdx), %r14d
    xorl	%eax, %eax
    leal	-100(%r14), %esi
    cmpl	$15, %esi
    ja	LBB3_3
## %bb.5:                               ## %next.102
    movl	$40961, %r9d                    ## imm = 0xA001
    btl	%esi, %r9d
    jae	LBB3_3
## %bb.6:                               ## %next.120
    movq	%rcx, %r13
    movq	%r8, %rbp
    movq	%rdi, %r15
    incq	%rdx
    movq	%rdx, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_2
## %bb.7:                               ## %next.129
    movq	(%rbx), %rdi
    callq	_asmx_arm_fp_name
    testq	%rax, %rax
    je	LBB3_2
## %bb.8:                               ## %next.136
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB3_2
## %bb.9:                               ## %next.144
    movq	24(%r12), %rcx
    cmpb	$91, (%rcx)
    jne	LBB3_2
## %bb.10:                              ## %next.152
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	32(%r12), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB3_2
## %bb.11:                              ## %next.162
    cmpq	$6, %r13
    jne	LBB3_18
## %bb.12:
    movq	%r13, %rdx
    leaq	_neon_zero(%rip), %r13
    jmp	LBB3_13
LBB3_18:                                ## %next.165
    movq	40(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB3_2
## %bb.19:                              ## %next.173
    movq	48(%r12), %rcx
    xorl	%edi, %edi
    cmpb	$35, (%rcx)
    sete	%dil
    addq	%rcx, %rdi
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movq	%rbx, %rsi
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    callq	_asmx_literal
    movq	%r13, %rdx
    movq	24(%rsp), %r13                  ## 8-byte Reload
    movq	%rax, %rcx
    movq	32(%rsp), %rax                  ## 8-byte Reload
    testq	%rcx, %rcx
    je	LBB3_2
LBB3_13:                                ## %bb.close
    movq	-8(%r12,%rdx,8), %rcx
    cmpb	$93, (%rcx)
    jne	LBB3_2
## %bb.14:                              ## %next.200
    cmpb	$113, %r14b
    jne	LBB3_15
## %bb.20:                              ## %bb.packed
    testq	%rbp, %rbp
    movq	%r15, %rdi
    movq	16(%rsp), %r8                   ## 8-byte Reload
    je	LBB3_21
## %bb.22:                              ## %next.249
    movq	%rbx, %rsi
    movq	%r8, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %r15
    movq	%rax, %r14
    callq	_asmx_arm_vector_low
    movq	%rax, %rdi
    movq	%r14, %r8
    leaq	_neon_store(%rip), %rdx
    movq	%r15, %rcx
    jmp	LBB3_23
LBB3_2:
    xorl	%eax, %eax
LBB3_3:                                 ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_15:                                ## %next.202
    cmpb	$115, %r14b
    leaq	_neon_scalar_load_word(%rip), %rcx
    leaq	_neon_scalar_load_wide(%rip), %rdx
    cmoveq	%rcx, %rdx
    leaq	_neon_scalar_store_word(%rip), %rcx
    leaq	_neon_scalar_store_wide(%rip), %rsi
    cmoveq	%rcx, %rsi
    testq	%rbp, %rbp
    cmoveq	%rdx, %rsi
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 8(%rbx)
    movq	%rax, 16(%rbx)
    movq	%r13, 24(%rbx)
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%rbp, %rbp
    jne	LBB3_3
## %bb.16:                              ## %next.237
    movl	$2, %ecx
    jmp	LBB3_17
LBB3_21:
    leaq	_neon_load(%rip), %rdx
    movq	%r13, %rcx
    movq	%rax, %r13
LBB3_23:                                ## %bb.exchange
    movq	%rcx, (%rsp)
    movq	$0, 8(%rsp)
    leaq	_neon_qword(%rip), %rcx
    movq	%rdi, %r14
    movq	%rbx, %rsi
    movq	%r13, %r9
    callq	_asmx_expand_native_vector
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    testq	%rbp, %rbp
    jne	LBB3_3
## %bb.24:                              ## %bb.exchange
    testq	%rcx, %rcx
    je	LBB3_3
## %bb.25:                              ## %next.296
    movq	%r14, %r15
    movq	%r14, %rdi
    callq	_strlen
    addq	%rax, %r15
    movl	$1, %ecx
    movq	%r15, %rdi
LBB3_17:                                ## %common.ret
    movq	%rbx, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_vector_low
    movl	$1, %eax
    jmp	LBB3_3
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_arm_packed          ## -- Begin function asmx_lower_arm_packed
    .p2align	4
_asmx_lower_arm_packed:                 ## @asmx_lower_arm_packed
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    cmpq	$4, %rcx
    jae	LBB4_1
LBB4_23:
    xorl	%eax, %eax
LBB4_24:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_1:                                 ## %next.320
    movq	%rcx, %r14
    movq	%rdi, %r15
    movq	%rsi, %rbx
    movq	%rdx, %r12
    movq	(%rdx), %r13
    leaq	_neon_ldr(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_2
## %bb.27:                              ## %bb.load
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    jmp	LBB4_28
LBB4_2:                                 ## %next.330
    leaq	_neon_str(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_3
## %bb.29:                              ## %bb.store
    movl	$1, %r8d
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r14, %rcx
LBB4_28:                                ## %bb.load
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_neon_memory                    ## TAILCALL
LBB4_3:                                 ## %next.6.i.preheader
    leaq	_neon_codes(%rip), %rbp
    .p2align	4
LBB4_4:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_6
## %bb.5:                               ## %next.13.i
                                        ##   in Loop: Header=BB4_4 Depth=1
    cmpb	$0, 10(%rbp)
    leaq	10(%rbp), %rbp
    jne	LBB4_4
    jmp	LBB4_23
LBB4_6:                                 ## %neon_find.exit
    testq	%rbp, %rbp
    je	LBB4_23
## %bb.7:                               ## %next.347
    movzbl	9(%rbp), %r13d
    xorl	%ecx, %ecx
    testb	$6, %r13b
    sete	%cl
    leaq	4(%rcx,%rcx), %rcx
    cmpq	%rcx, %r14
    jne	LBB4_23
## %bb.8:                               ## %next.369
    movq	%r12, %rax
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB4_23
## %bb.9:                               ## %next.377
    movzbl	8(%rbp), %ebp
    movq	8(%rax), %rdi
    movq	%rbx, %rsi
    callq	_neon_arranged_register
    testq	%rax, %rax
    je	LBB4_23
## %bb.10:                              ## %next.386
    movq	%rax, %r14
    movq	%rbp, 24(%rsp)                  ## 8-byte Spill
    movq	%rbx, %rsi
    movq	64(%rbx), %rbp
    movq	24(%r12), %rdi
    callq	_neon_arranged_register
    testq	%rax, %rax
    je	LBB4_23
## %bb.11:                              ## %next.397
    cmpq	%rbp, 64(%rbx)
    jne	LBB4_23
## %bb.12:                              ## %next.404
    movq	%rbx, %r9
    movq	%rbp, %rsi
    testb	$6, %r13b
    je	LBB4_14
## %bb.13:
    movq	%rax, %r12
LBB4_18:                                ## %bb.evaluate
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmpl	$5, %ecx
    movq	%r15, %rdi
    jne	LBB4_20
## %bb.19:                              ## %bb.evaluate
    cmpq	%r12, %rax
    jne	LBB4_20
## %bb.26:                              ## %bb.zero
    leaq	_neon_clear_both(%rip), %rsi
    movq	%r9, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB4_24
LBB4_14:                                ## %next.407
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB4_23
## %bb.15:                              ## %next.415
    movq	%rsi, %rbp
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	40(%r12), %rdi
    movq	%r9, %rsi
    callq	_neon_arranged_register
    testq	%rax, %rax
    je	LBB4_23
## %bb.16:                              ## %next.424
    cmpq	%rbp, 64(%rbx)
    jne	LBB4_23
## %bb.17:
    movq	%rax, %r12
    movq	%rbx, %r9
    movq	%rbp, %rsi
    movq	16(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB4_18
LBB4_20:                                ## %next.441
    movl	%r13d, %r8d
    andl	$2, %r8d
    movq	%r8, 48(%rsp)                   ## 8-byte Spill
    movl	%r13d, %ebp
    andl	$1, %ebp
    testb	$8, %r13b
    movq	%r12, %rdx
    cmoveq	%rax, %rdx
    movq	%rax, %r15
    cmoveq	%r12, %r15
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    movq	%r9, %rsi
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    xorl	%ecx, %ecx
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    callq	_asmx_arm_vector_low
    movq	%rax, %r13
    leaq	_neon_portable(%rip), %rax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    leaq	(%rax,%rcx,8), %rdx
    movq	32(%rsp), %rax                  ## 8-byte Reload
    leaq	4(%rax,%rbp,8), %rbp
    cmpq	%r12, 16(%rsp)                  ## 8-byte Folded Reload
    je	LBB4_22
## %bb.21:                              ## %next.470
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	%rdx, %r12
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_arm_vector_low
    movq	%r12, %rdx
    movq	%rax, %r13
LBB4_22:                                ## %bb.expand
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	%r15, (%rsp)
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rcx
    movq	%r14, %r8
    movq	40(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_expand_native_vector
    testq	%rax, %rax
    je	LBB4_23
## %bb.25:                              ## %next.497
    movq	%r13, %rdi
    callq	_strlen
    addq	%rax, %r13
    movl	$1, %ecx
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    callq	_asmx_arm_vector_low
    movl	$1, %eax
    jmp	LBB4_24
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_neon_codes                     ## @neon_codes
_neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"

    .globl	_neon_portable                  ## @neon_portable
_neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"

    .globl	_neon_layouts                   ## @neon_layouts
_neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"

    .globl	_neon_ldr                       ## @neon_ldr
_neon_ldr:
    .asciz	"ldr"

    .globl	_neon_str                       ## @neon_str
_neon_str:
    .asciz	"str"

    .globl	_neon_load                      ## @neon_load
_neon_load:
    .asciz	"vload"

    .globl	_neon_store                     ## @neon_store
_neon_store:
    .asciz	"vstore"

    .globl	_neon_qword                     ## @neon_qword
_neon_qword:
    .asciz	"i64x2"

    .globl	_neon_zero                      ## @neon_zero
_neon_zero:
    .asciz	"0"

    .globl	_neon_scalar_load_word          ## @neon_scalar_load_word
_neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"

    .globl	_neon_scalar_load_wide          ## @neon_scalar_load_wide
_neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"

    .globl	_neon_scalar_store_word         ## @neon_scalar_store_word
_neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"

    .globl	_neon_scalar_store_wide         ## @neon_scalar_store_wide
_neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"

    .globl	_neon_clear_both                ## @neon_clear_both
_neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"

.subsections_via_symbols
