    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_arm32_register            ## -- Begin function asmx_arm32_register
    .p2align	4
_asmx_arm32_register:                   ## @asmx_arm32_register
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
    movq	%rdi, %r14
    leaq	_arm32_names(%rip), %rbx
    .p2align	4
LBB0_1:                                 ## %next.5
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_4
## %bb.2:                               ## %next.12
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 4(%rbx)
    leaq	4(%rbx), %rbx
    jne	LBB0_1
## %bb.3:                               ## %bb.alias
    leaq	_arm32_ip(%rip), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    leaq	_arm32_r12(%rip), %rbx
    cmoveq	%rax, %rbx
LBB0_4:                                 ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_arm32_operand             ## -- Begin function asmx_arm32_operand
    .p2align	4
_asmx_arm32_operand:                    ## @asmx_arm32_operand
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
    movq	%rdi, %rbx
    cmpb	$35, (%rdi)
    jne	LBB1_1
## %bb.6:                               ## %bb.number
    incq	%rbx
    movq	%rbx, %rdi
    callq	_asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %r14
    jmp	LBB1_5
LBB1_1:                                 ## %next.5.i.preheader
    leaq	_arm32_names(%rip), %r14
    .p2align	4
LBB1_2:                                 ## %next.5.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_5
## %bb.3:                               ## %next.12.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 4(%r14)
    leaq	4(%r14), %r14
    jne	LBB1_2
## %bb.4:                               ## %bb.alias.i
    leaq	_arm32_ip(%rip), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    leaq	_arm32_r12(%rip), %r14
    cmoveq	%rax, %r14
LBB1_5:                                 ## %common.ret
    movq	%r14, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_arm32               ## -- Begin function asmx_lower_arm32
    .p2align	4
_asmx_lower_arm32:                      ## @asmx_lower_arm32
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
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rsi
    cmpq	$2, %rcx
    jne	LBB2_1
## %bb.30:                              ## %bb.return_instruction
    leaq	_arm32_bx(%rip), %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_23
## %bb.31:                              ## %next.168
    movq	8(%r15), %r12
    leaq	_arm32_lr(%rip), %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    movl	$2, %r13d
    leaq	_arm32_return(%rip), %r15
    testq	%rax, %rax
    jne	LBB2_20
## %bb.32:                              ## %next.178
    leaq	_arm32_r14(%rip), %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_20
    jmp	LBB2_23
LBB2_1:                                 ## %next.61
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB2_23
## %bb.2:                               ## %next.70
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    leaq	_arm32_codes(%rip), %rdi
    callq	_asmx_risc_table
    testq	%rax, %rax
    je	LBB2_23
## %bb.3:                               ## %next.78
    movq	%rax, %rcx
    addq	$8, %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movzbl	16(%rcx), %ebp
    movq	8(%r15), %r13
    leaq	_arm32_names(%rip), %r12
    .p2align	4
LBB2_4:                                 ## %next.5.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_22
## %bb.5:                               ## %next.12.i
                                        ##   in Loop: Header=BB2_4 Depth=1
    cmpb	$0, 4(%r12)
    leaq	4(%r12), %r12
    jne	LBB2_4
## %bb.6:                               ## %bb.alias.i
    leaq	_arm32_ip(%rip), %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_23
## %bb.7:
    leaq	_arm32_r12(%rip), %r12
    jmp	LBB2_8
LBB2_22:                                ## %asmx_arm32_register.exit
    testq	%r12, %r12
    je	LBB2_23
LBB2_8:                                 ## %next.89
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB2_23
## %bb.9:                               ## %next.97
    movb	%bpl, 7(%rsp)                   ## 1-byte Spill
    movq	24(%r15), %rbp
    cmpb	$35, (%rbp)
    jne	LBB2_10
## %bb.24:                              ## %bb.number.i
    incq	%rbp
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    movq	%rbp, %r13
    testq	%rax, %rax
    je	LBB2_23
LBB2_25:                                ## %asmx_arm32_operand.exit
    testq	%r13, %r13
    je	LBB2_23
## %bb.15:                              ## %next.106
    cmpb	$109, 7(%rsp)                   ## 1-byte Folded Reload
    jne	LBB2_16
LBB2_28:                                ## %bb.one_operand
    cmpq	$4, 16(%rsp)                    ## 8-byte Folded Reload
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    jne	LBB2_23
## %bb.29:
    leaq	_arm32_move(%rip), %r15
    jmp	LBB2_19
LBB2_10:                                ## %next.5.i.i.preheader
    leaq	_arm32_names(%rip), %r13
    .p2align	4
LBB2_11:                                ## %next.5.i.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_25
## %bb.12:                              ## %next.12.i.i
                                        ##   in Loop: Header=BB2_11 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	LBB2_11
## %bb.13:                              ## %bb.alias.i.i
    leaq	_arm32_ip(%rip), %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_23
## %bb.14:
    leaq	_arm32_r12(%rip), %r13
    cmpb	$109, 7(%rsp)                   ## 1-byte Folded Reload
    je	LBB2_28
LBB2_16:                                ## %next.110
    cmpq	$4, 16(%rsp)                    ## 8-byte Folded Reload
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    jne	LBB2_26
## %bb.17:
    movq	%r12, %rdx
    jmp	LBB2_18
LBB2_26:                                ## %next.114
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB2_23
## %bb.27:                              ## %next.122
    movq	40(%r15), %rdi
    movq	%rbx, %rsi
    callq	_asmx_arm32_operand
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	%r13, %rdx
    testq	%rax, %rax
    movq	%rax, %r13
    je	LBB2_23
LBB2_18:                                ## %bb.two_operands
    movq	%r13, 24(%rbx)
    leaq	_arm32_binary(%rip), %r15
    movq	%rdx, %r13
LBB2_19:                                ## %bb.render
    movq	%rcx, (%rbx)
    movq	%r12, 8(%rbx)
    movq	%r13, 16(%rbx)
    movl	$1, %r13d
LBB2_20:                                ## %common.ret.sink.split
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r13, %rax
    jmp	LBB2_21
LBB2_23:
    xorl	%eax, %eax
LBB2_21:                                ## %common.ret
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
    .section	__TEXT,__const
    .globl	_arm32_codes                    ## @arm32_codes
_arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_arm32_names                    ## @arm32_names
_arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"

    .globl	_arm32_ip                       ## @arm32_ip
_arm32_ip:
    .asciz	"ip"

    .globl	_arm32_r12                      ## @arm32_r12
_arm32_r12:
    .asciz	"r12"

    .globl	_arm32_bx                       ## @arm32_bx
_arm32_bx:
    .asciz	"bx"

    .globl	_arm32_lr                       ## @arm32_lr
_arm32_lr:
    .asciz	"lr"

    .globl	_arm32_r14                      ## @arm32_r14
_arm32_r14:
    .asciz	"r14"

    .globl	_arm32_return                   ## @arm32_return
_arm32_return:
    .asciz	"    ret r0\n"

    .globl	_arm32_move                     ## @arm32_move
_arm32_move:
    .asciz	"    #a #b, #c\n"

    .globl	_arm32_binary                   ## @arm32_binary
_arm32_binary:
    .asciz	"    #a #b, #c, #d\n"

.subsections_via_symbols
