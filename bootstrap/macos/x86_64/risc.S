    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_arm_register              ## -- Begin function asmx_arm_register
    .p2align	4
_asmx_arm_register:                     ## @asmx_arm_register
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
    movzbl	(%rdi), %eax
    cmpq	%rax, %rsi
    jne	LBB0_5
## %bb.1:                               ## %next.9
    movq	%rdx, %rbx
    incq	%rdi
    leaq	_risc_zr(%rip), %rsi
    movq	%rdi, %r14
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_3
## %bb.2:
    leaq	_risc_zero(%rip), %rax
    jmp	LBB0_6
LBB0_3:                                 ## %next.19
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_5
## %bb.4:                               ## %next.26
    movq	(%rbx), %rax
    cmpq	$30, %rax
    setb	%cl
    cmpq	$18, %rax
    setne	%dl
    testb	%dl, %cl
    jne	LBB0_7
LBB0_5:
    xorl	%eax, %eax
LBB0_6:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
LBB0_7:                                 ## %next.37
    leaq	_risc_register_names(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    jmp	LBB0_6
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_arm_preserved_index       ## -- Begin function asmx_arm_preserved_index
    .p2align	4
_asmx_arm_preserved_index:              ## @asmx_arm_preserved_index
## %bb.0:                               ## %entry
    leaq	_risc_register_names(%rip), %rax
    subq	%rax, %rdi
    addq	$-76, %rdi
    movq	%rdi, %rcx
    shrq	$2, %rcx
    cmpq	$41, %rdi
    movq	$-1, %rax
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_rv_register               ## -- Begin function asmx_rv_register
    .p2align	4
_asmx_rv_register:                      ## @asmx_rv_register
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
    movq	%rdi, %rbx
    leaq	_rv_register_aliases(%rip), %r14
    xorl	%r12d, %r12d
    leaq	_risc_register_names(%rip), %r13
    jmp	LBB2_1
    .p2align	4
LBB2_4:                                 ## %bb.advance
                                        ##   in Loop: Header=BB2_1 Depth=1
    addq	$5, %r14
    addq	$4, %r12
    cmpq	$128, %r12
    je	LBB2_5
LBB2_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r14)
    je	LBB2_4
## %bb.2:                               ## %next.72
                                        ##   in Loop: Header=BB2_1 Depth=1
    leaq	(%r12,%r13), %r15
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_7
## %bb.3:                               ## %next.79
                                        ##   in Loop: Header=BB2_1 Depth=1
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_4
LBB2_7:                                 ## %bb.known
    testq	%r12, %r12
    leaq	_risc_zero(%rip), %rax
    cmoveq	%rax, %r15
    jmp	LBB2_6
LBB2_5:
    xorl	%r15d, %r15d
LBB2_6:                                 ## %common.ret
    movq	%r15, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_rv_preserved_index        ## -- Begin function asmx_rv_preserved_index
    .p2align	4
_asmx_rv_preserved_index:               ## @asmx_rv_preserved_index
## %bb.0:                               ## %entry
    leaq	_risc_register_names(%rip), %rax
    subq	%rax, %rdi
    shrq	$2, %rdi
    leaq	-8(%rdi), %rcx
    leaq	-28(%rdi), %rax
    leaq	-16(%rdi), %rdx
    cmpq	$-10, %rax
    movq	$-1, %rax
    cmovaeq	%rdx, %rax
    cmpq	$2, %rcx
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_risc_operand              ## -- Begin function asmx_risc_operand
    .p2align	4
_asmx_risc_operand:                     ## @asmx_risc_operand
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
    movq	%rdi, %rbx
    cmpq	$2, %rcx
    jne	LBB4_1
## %bb.6:                               ## %next.138
    movzbl	(%rbx), %eax
    cmpb	$35, %al
    jne	LBB4_8
## %bb.7:                               ## %next.144
    incq	%rbx
    jmp	LBB4_14
LBB4_1:                                 ## %bb.next.i.preheader
    leaq	_rv_register_aliases(%rip), %r15
    xorl	%r13d, %r13d
    leaq	_risc_register_names(%rip), %rbp
    jmp	LBB4_2
    .p2align	4
LBB4_5:                                 ## %bb.advance.i
                                        ##   in Loop: Header=BB4_2 Depth=1
    addq	$5, %r15
    addq	$4, %r13
    cmpq	$128, %r13
    je	LBB4_14
LBB4_2:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%r15)
    je	LBB4_5
## %bb.3:                               ## %next.72.i
                                        ##   in Loop: Header=BB4_2 Depth=1
    leaq	(%r13,%rbp), %r12
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_16
## %bb.4:                               ## %next.79.i
                                        ##   in Loop: Header=BB4_2 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_5
LBB4_16:                                ## %bb.known.i
    testq	%r13, %r13
    leaq	_risc_zero(%rip), %rax
    cmoveq	%rax, %r12
    jmp	LBB4_15
LBB4_8:                                 ## %bb.arm_register
    movzbl	%al, %eax
    cmpq	%rax, %rsi
    jne	LBB4_14
## %bb.9:                               ## %next.9.i
    leaq	1(%rbx), %r15
    leaq	_risc_zr(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_11
## %bb.10:
    leaq	_risc_zero(%rip), %r12
    jmp	LBB4_15
LBB4_11:                                ## %next.19.i
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB4_14
## %bb.12:                              ## %next.26.i
    movq	(%r14), %rax
    cmpq	$30, %rax
    setae	%cl
    cmpq	$18, %rax
    sete	%dl
    orb	%cl, %dl
    jne	LBB4_14
## %bb.13:                              ## %asmx_arm_register.exit
    shlq	$2, %rax
    leaq	_risc_register_names(%rip), %r12
    addq	%rax, %r12
    jne	LBB4_15
LBB4_14:                                ## %bb.number
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %r12
LBB4_15:                                ## %common.ret
    movq	%r12, %rax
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
    .globl	_asmx_lower_risc                ## -- Begin function asmx_lower_risc
    .p2align	4
_asmx_lower_risc:                       ## @asmx_lower_risc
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
    movq	%r8, %r14
    movq	%rsi, %rbp
    movq	(%rdx), %r13
    cmpq	$1, %rcx
    jne	LBB5_4
## %bb.1:                               ## %bb.possible_return
    movq	%rdi, %rbx
    leaq	_risc_ret(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_13
## %bb.2:                               ## %next.346
    cmpq	$2, %r14
    leaq	_arm_return_text(%rip), %rax
    leaq	_rv_return_text(%rip), %rsi
    cmoveq	%rax, %rsi
    movl	$2, %r12d
    movq	%rbx, %rdi
LBB5_3:                                 ## %common.ret.sink.split
    movq	%rbp, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB5_14
LBB5_4:                                 ## %next.185
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB5_13
## %bb.5:                               ## %next.194
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB5_13
## %bb.6:                               ## %next.202
    cmpq	$11, %r14
    leaq	_rv32_opcodes(%rip), %rax
    leaq	_rv_opcodes(%rip), %rsi
    cmoveq	%rax, %rsi
    xorl	%r8d, %r8d
    cmpq	$2, %r14
    sete	%al
    leaq	_arm_opcodes(%rip), %r15
    cmovneq	%rsi, %r15
    cmpb	$0, (%r15)
    je	LBB5_13
## %bb.7:                               ## %next.215.preheader
    movq	%rcx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movb	%al, %r8b
    shll	$3, %r8d
    leaq	24(%r8), %rbx
    orq	$16, %r8
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    xorl	%r12d, %r12d
    .p2align	4
LBB5_8:                                 ## %next.215
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_15
## %bb.9:                               ## %next.222
                                        ##   in Loop: Header=BB5_8 Depth=1
    cmpb	$0, (%r15,%rbx)
    leaq	(%r15,%rbx), %r15
    jne	LBB5_8
    jmp	LBB5_14
LBB5_15:                                ## %bb.destination
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %rcx
    cmpq	$2, %r14
    jne	LBB5_18
## %bb.16:                              ## %next.229
    movzbl	(%rcx), %ebx
    leal	-121(%rbx), %eax
    cmpb	$-2, %al
    jb	LBB5_13
## %bb.24:                              ## %next.9.i
    incq	%rcx
    leaq	_risc_zr(%rip), %rsi
    movq	%rcx, %rdi
    movq	%rcx, %r12
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_32
## %bb.25:
    leaq	_risc_zero(%rip), %r13
    jmp	LBB5_26
LBB5_18:                                ## %bb.next.i.preheader
    movq	%r14, 40(%rsp)                  ## 8-byte Spill
    movq	%rbp, 48(%rsp)                  ## 8-byte Spill
    leaq	_rv_register_aliases(%rip), %rbx
    xorl	%r12d, %r12d
    xorl	%ebp, %ebp
    jmp	LBB5_20
    .p2align	4
LBB5_19:                                ## %bb.advance.i
                                        ##   in Loop: Header=BB5_20 Depth=1
    addq	$5, %rbx
    addq	$4, %rbp
    cmpq	$128, %rbp
    je	LBB5_14
LBB5_20:                                ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rbx)
    je	LBB5_19
## %bb.21:                              ## %next.72.i
                                        ##   in Loop: Header=BB5_20 Depth=1
    leaq	_risc_register_names(%rip), %rax
    leaq	(%rbp,%rax), %r13
    movq	%rbx, %rdi
    movq	%rcx, %rsi
    movq	%rcx, %r14
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_23
## %bb.22:                              ## %next.79.i
                                        ##   in Loop: Header=BB5_20 Depth=1
    movq	%r14, %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%r14, %rcx
    testq	%rax, %rax
    je	LBB5_19
LBB5_23:                                ## %bb.known.i
    testq	%rbp, %rbp
    leaq	_risc_zero(%rip), %rax
    cmoveq	%rax, %r13
    xorl	%ebx, %ebx
    movq	48(%rsp), %rbp                  ## 8-byte Reload
    movq	40(%rsp), %r14                  ## 8-byte Reload
LBB5_26:                                ## %next.252
    cmpb	$48, (%r13)
    je	LBB5_13
## %bb.28:                              ## %next.258
    movq	%rbp, %rdx
    movzbl	%bl, %ebp
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rax), %rdi
    movq	%rbp, %rsi
    movq	%rdx, %rbx
    movq	%r14, %rcx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB5_13
## %bb.29:                              ## %next.271
    movq	%rax, %rdx
    movq	8(%rsp), %rax                   ## 8-byte Reload
    cmpb	$109, (%rax,%r15)
    jne	LBB5_36
## %bb.30:                              ## %bb.move_shape
    xorl	%r12d, %r12d
    cmpq	$4, 32(%rsp)                    ## 8-byte Folded Reload
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    jne	LBB5_14
## %bb.31:
    leaq	_risc_move_text(%rip), %rsi
    jmp	LBB5_40
LBB5_32:                                ## %next.19.i
    movq	%r12, %rdi
    movq	%rbp, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_13
## %bb.33:                              ## %next.26.i
    movq	(%rbp), %rax
    cmpq	$30, %rax
    setae	%cl
    cmpq	$18, %rax
    sete	%dl
    orb	%cl, %dl
    jne	LBB5_13
## %bb.43:                              ## %bb.check_destination
    shlq	$2, %rax
    leaq	_risc_register_names(%rip), %r13
    addq	%rax, %r13
    jne	LBB5_26
    jmp	LBB5_13
LBB5_36:                                ## %next.278
    cmpq	$6, 32(%rsp)                    ## 8-byte Folded Reload
    jne	LBB5_13
## %bb.37:                              ## %next.282
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_13
## %bb.38:                              ## %next.290
    movq	%rdx, 8(%rsp)                   ## 8-byte Spill
    movq	40(%rax), %rdi
    movq	%rbp, %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB5_13
## %bb.39:
    movq	%rax, %r12
    leaq	_risc_binary_text(%rip), %rsi
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
LBB5_40:                                ## %bb.render
    xorl	%eax, %eax
    cmpl	$119, %ebp
    sete	%al
    leaq	8(%r15,%rax,8), %rax
    movq	%rbx, %rbp
    movq	%rax, (%rbx)
    movq	%r13, 8(%rbx)
    movq	%rdx, 16(%rbx)
    movq	%r12, 24(%rbx)
    movl	$1, %r12d
    jmp	LBB5_3
LBB5_13:
    xorl	%r12d, %r12d
LBB5_14:                                ## %common.ret
    movq	%r12, %rax
    addq	$56, %rsp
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
    .globl	_arm_opcodes                    ## @arm_opcodes
_arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_opcodes                     ## @rv_opcodes
_rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv32_opcodes                   ## @rv32_opcodes
_rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_risc_register_names            ## @risc_register_names
_risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"

    .globl	_rv_register_aliases            ## @rv_register_aliases
_rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"

    .globl	_risc_zero                      ## @risc_zero
_risc_zero:
    .asciz	"0"

    .globl	_risc_zr                        ## @risc_zr
_risc_zr:
    .asciz	"zr"

    .globl	_risc_ret                       ## @risc_ret
_risc_ret:
    .asciz	"ret"

    .globl	_arm_return_text                ## @arm_return_text
_arm_return_text:
    .asciz	"    ret x0\n"

    .globl	_rv_return_text                 ## @rv_return_text
_rv_return_text:
    .asciz	"    ret x10\n"

    .globl	_risc_move_text                 ## @risc_move_text
_risc_move_text:
    .asciz	"    #a #b, #c\n"

    .globl	_risc_binary_text               ## @risc_binary_text
_risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"

.subsections_via_symbols
