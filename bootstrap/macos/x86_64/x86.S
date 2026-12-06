    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_streq                     ## -- Begin function asmx_streq
    .p2align	4
_asmx_streq:                            ## @asmx_streq
## %bb.0:                               ## %entry
    movzbl	(%rdi), %ecx
    cmpb	(%rsi), %cl
    jne	LBB0_1
## %bb.2:                               ## %next.10.preheader
    incq	%rdi
    incq	%rsi
    xorl	%eax, %eax
    .p2align	4
LBB0_3:                                 ## %next.10
                                        ## =>This Inner Loop Header: Depth=1
    testb	%cl, %cl
    je	LBB0_4
## %bb.5:                               ## %next.12
                                        ##   in Loop: Header=BB0_3 Depth=1
    movzbl	(%rdi), %ecx
    incq	%rdi
    cmpb	(%rsi), %cl
    leaq	1(%rsi), %rsi
    je	LBB0_3
## %bb.6:                               ## %common.ret
    retq
LBB0_1:
    xorl	%eax, %eax
    retq
LBB0_4:
    movl	$1, %eax
    retq
                                        ## -- End function
    .globl	_asmx_x86_register              ## -- Begin function asmx_x86_register
    .p2align	4
_asmx_x86_register:                     ## @asmx_x86_register
## %bb.0:                               ## %entry
    cmpb	$37, (%rdi)
    jne	LBB1_7
## %bb.1:                               ## %next.26
    xorl	%eax, %eax
    cmpq	$50, %rsi
    setne	%al
    cmpq	$52, %rsi
    leaq	10(%rax,%rax,4), %rax
    movl	$5, %edx
    cmovneq	%rax, %rdx
    cmpq	$56, %rsi
    movl	$0, %ecx
    cmovneq	%rdx, %rcx
    movzbl	1(%rdi), %edx
    addq	$2, %rdi
    leaq	_x86_registers(%rip), %rax
    leaq	1(%rcx,%rax), %rsi
    jmp	LBB1_2
    .p2align	4
LBB1_6:                                 ## %next.59
                                        ##   in Loop: Header=BB1_2 Depth=1
    addq	$20, %rsi
    cmpb	$0, 20(%rax)
    leaq	20(%rax), %rax
    je	LBB1_7
LBB1_2:                                 ## %next.33
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB1_4 Depth 2
    cmpb	(%rax,%rcx), %dl
    jne	LBB1_6
## %bb.3:                               ## %next.10.i.preheader
                                        ##   in Loop: Header=BB1_2 Depth=1
    movq	%rsi, %r8
    movq	%rdi, %r9
    movl	%edx, %r10d
    .p2align	4
LBB1_4:                                 ## %next.10.i
                                        ##   Parent Loop BB1_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    testb	%r10b, %r10b
    je	LBB1_8
## %bb.5:                               ## %next.12.i
                                        ##   in Loop: Header=BB1_4 Depth=2
    movzbl	(%r9), %r10d
    incq	%r9
    cmpb	(%r8), %r10b
    leaq	1(%r8), %r8
    je	LBB1_4
    jmp	LBB1_6
LBB1_7:
    xorl	%eax, %eax
LBB1_8:                                 ## %common.ret
    retq
                                        ## -- End function
    .globl	_asmx_x86_preserved_index       ## -- Begin function asmx_x86_preserved_index
    .p2align	4
_asmx_x86_preserved_index:              ## @asmx_x86_preserved_index
## %bb.0:                               ## %entry
    leaq	_x86_registers(%rip), %rax
    subq	%rax, %rdi
    addq	$-180, %rdi
    movq	$-1, %rax
    cmpq	$100, %rdi
    ja	LBB2_2
## %bb.1:                               ## %select.false.sink
    movabsq	$-3689348814741910323, %rcx     ## imm = 0xCCCCCCCCCCCCCCCD
    movq	%rdi, %rax
    mulq	%rcx
    movq	%rdx, %rax
    shrq	$4, %rax
LBB2_2:                                 ## %select.end
    retq
                                        ## -- End function
    .globl	_asmx_lower_x86                 ## -- Begin function asmx_lower_x86
    .p2align	4
_asmx_lower_x86:                        ## @asmx_lower_x86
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
    movq	(%rdx), %r8
    cmpq	$1, %rcx
    je	LBB3_9
## %bb.1:                               ## %entry
    cmpq	$4, %rcx
    jne	LBB3_48
## %bb.2:                               ## %next.94
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_48
## %bb.3:                               ## %bb.opcode.preheader
    movzbl	(%r8), %ecx
    incq	%r8
    leaq	_x86_opcodes(%rip), %r15
    movb	$109, %r10b
    leaq	_x86_opcodes+1(%rip), %r9
    xorl	%eax, %eax
    jmp	LBB3_5
    .p2align	4
LBB3_4:                                 ## %next.114
                                        ##   in Loop: Header=BB3_5 Depth=1
    movzbl	20(%r15), %r10d
    addq	$20, %r15
    addq	$20, %r9
    testb	%r10b, %r10b
    je	LBB3_49
LBB3_5:                                 ## %next.107
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_7 Depth 2
    cmpb	%r10b, %cl
    jne	LBB3_4
## %bb.6:                               ## %next.10.i.preheader
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	%r9, %r10
    movq	%r8, %r11
    movl	%ecx, %ebx
    .p2align	4
LBB3_7:                                 ## %next.10.i
                                        ##   Parent Loop BB3_5 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    testb	%bl, %bl
    je	LBB3_20
## %bb.8:                               ## %next.12.i
                                        ##   in Loop: Header=BB3_7 Depth=2
    movzbl	(%r11), %ebx
    incq	%r11
    cmpb	(%r10), %bl
    leaq	1(%r10), %r10
    je	LBB3_7
    jmp	LBB3_4
LBB3_9:                                 ## %bb.single_instruction
    cmpb	$114, (%r8)
    jne	LBB3_48
## %bb.10:                              ## %next.10.i77.preheader
    leaq	1(%r8), %rcx
    movb	$114, %r9b
    leaq	_x86_ret+1(%rip), %rdx
    leaq	_return_text(%rip), %rax
    .p2align	4
LBB3_11:                                ## %next.10.i77
                                        ## =>This Inner Loop Header: Depth=1
    testb	%r9b, %r9b
    je	LBB3_27
## %bb.12:                              ## %next.12.i82
                                        ##   in Loop: Header=BB3_11 Depth=1
    movzbl	(%rcx), %r9d
    incq	%rcx
    cmpb	(%rdx), %r9b
    leaq	1(%rdx), %rdx
    je	LBB3_11
## %bb.13:                              ## %next.10.i98.preheader
    incq	%r8
    movb	$114, %dl
    leaq	_x86_retq+1(%rip), %rcx
    .p2align	4
LBB3_14:                                ## %next.10.i98
                                        ## =>This Inner Loop Header: Depth=1
    testb	%dl, %dl
    je	LBB3_27
## %bb.15:                              ## %next.12.i103
                                        ##   in Loop: Header=BB3_14 Depth=1
    movzbl	(%r8), %edx
    incq	%r8
    cmpb	(%rcx), %dl
    leaq	1(%rcx), %rcx
    je	LBB3_14
    jmp	LBB3_48
LBB3_20:                                ## %bb.operands
    movq	24(%rdx), %rcx
    cmpb	$37, (%rcx)
    jne	LBB3_48
## %bb.21:                              ## %next.26.i
    movzbl	16(%r15), %ebx
    movzbl	17(%r15), %ebp
    xorl	%eax, %eax
    cmpq	$50, %rbx
    setne	%al
    cmpq	$52, %rbx
    leaq	10(%rax,%rax,4), %rax
    movl	$5, %r9d
    cmovneq	%rax, %r9
    xorl	%eax, %eax
    cmpq	$56, %rbx
    movl	$0, %r8d
    cmovneq	%r9, %r8
    movzbl	1(%rcx), %r9d
    addq	$2, %rcx
    leaq	_x86_registers(%rip), %r12
    leaq	1(%r8,%r12), %r10
    jmp	LBB3_23
    .p2align	4
LBB3_22:                                ## %next.59.i
                                        ##   in Loop: Header=BB3_23 Depth=1
    addq	$20, %r10
    cmpb	$0, 20(%r12)
    leaq	20(%r12), %r12
    je	LBB3_49
LBB3_23:                                ## %next.33.i
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_25 Depth 2
    cmpb	(%r12,%r8), %r9b
    jne	LBB3_22
## %bb.24:                              ## %next.10.i.i.preheader
                                        ##   in Loop: Header=BB3_23 Depth=1
    movq	%r10, %r11
    movq	%rcx, %r14
    movl	%r9d, %r13d
    .p2align	4
LBB3_25:                                ## %next.10.i.i
                                        ##   Parent Loop BB3_23 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    testb	%r13b, %r13b
    je	LBB3_30
## %bb.26:                              ## %next.12.i.i
                                        ##   in Loop: Header=BB3_25 Depth=2
    movzbl	(%r14), %r13d
    incq	%r14
    cmpb	(%r11), %r13b
    leaq	1(%r11), %r11
    je	LBB3_25
    jmp	LBB3_22
LBB3_27:
    movl	$2, %ebx
    movq	%rsi, %rdx
LBB3_28:                                ## %common.ret.sink.split
    movq	%rax, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rax
    jmp	LBB3_49
LBB3_30:                                ## %asmx_x86_register.exit
    testq	%r12, %r12
    je	LBB3_48
## %bb.31:                              ## %next.129
    movq	8(%rdx), %r14
    movzbl	(%r14), %eax
    cmpb	$36, %al
    jne	LBB3_35
## %bb.32:                              ## %bb.immediate_source
    incq	%r14
    movq	%rdi, %r13
    movq	%r14, %rdi
    movq	%rsi, %rbx
    callq	_asmx_literal
    movq	%r13, %rdi
    movq	%rbx, %rsi
    testq	%rax, %rax
    je	LBB3_48
LBB3_33:                                ## %bb.render
    addq	$8, %r15
    movq	%r15, (%rsi)
    movq	%r12, 8(%rsi)
    movq	%rsi, %rdx
    movq	%r14, 16(%rsi)
    cmpb	$109, %bpl
    leaq	_move_text(%rip), %rcx
    leaq	_binary_text(%rip), %rax
    cmoveq	%rcx, %rax
    movl	$1, %ebx
    jmp	LBB3_28
LBB3_35:                                ## %next.137
    movq	%rdi, %r13
    cmpb	$115, %bpl
    jne	LBB3_41
## %bb.36:                              ## %bb.shift_source
    cmpb	$37, %al
    jne	LBB3_48
## %bb.37:                              ## %next.171
    cmpb	$99, 1(%r14)
    jne	LBB3_48
## %bb.38:                              ## %next.10.i56.preheader
    movq	%r14, %rcx
    addq	$2, %rcx
    movb	$99, %r8b
    leaq	_x86_cl+1(%rip), %rdx
    leaq	_x86_rcx(%rip), %r14
    xorl	%eax, %eax
    movq	%r13, %rdi
LBB3_39:                                ## %next.10.i56
                                        ## =>This Inner Loop Header: Depth=1
    testb	%r8b, %r8b
    je	LBB3_51
## %bb.40:                              ## %next.12.i61
                                        ##   in Loop: Header=BB3_39 Depth=1
    movzbl	(%rcx), %r8d
    incq	%rcx
    cmpb	(%rdx), %r8b
    leaq	1(%rdx), %rdx
    je	LBB3_39
    jmp	LBB3_49
LBB3_41:                                ## %next.141
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB3_48
## %bb.42:                              ## %next.148
    movq	%rax, %r14
    cmpb	$122, %bpl
    jne	LBB3_50
## %bb.43:                              ## %next.148
    cmpq	%r12, %r14
    movq	(%rsp), %rsi                    ## 8-byte Reload
    movq	%r13, %rdi
    jne	LBB3_33
## %bb.44:                              ## %bb.zero_source
    cmpl	$52, %ebx
    leaq	_x86_opcodes+20(%rip), %rax
    leaq	_x86_opcodes(%rip), %r15
    cmoveq	%rax, %r15
    leaq	_x86_zero(%rip), %r14
    movb	$109, %bpl
    jmp	LBB3_33
LBB3_48:
    xorl	%eax, %eax
LBB3_49:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_50:
    movq	(%rsp), %rsi                    ## 8-byte Reload
    movq	%r13, %rdi
    jmp	LBB3_33
LBB3_51:
    movb	$115, %bpl
    jmp	LBB3_33
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_x86_registers                  ## @x86_registers
_x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"

    .globl	_x86_opcodes                    ## @x86_opcodes
_x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_cl                         ## @x86_cl
_x86_cl:
    .asciz	"cl"

    .globl	_x86_rcx                        ## @x86_rcx
_x86_rcx:
    .asciz	"rcx"

    .globl	_x86_zero                       ## @x86_zero
_x86_zero:
    .asciz	"0"

    .globl	_x86_ret                        ## @x86_ret
_x86_ret:
    .asciz	"ret"

    .globl	_x86_retq                       ## @x86_retq
_x86_retq:
    .asciz	"retq"

    .globl	_return_text                    ## @return_text
_return_text:
    .asciz	"    ret rax\n"

    .globl	_move_text                      ## @move_text
_move_text:
    .asciz	"    #a #b, #c\n"

    .globl	_binary_text                    ## @binary_text
_binary_text:
    .asciz	"    #a #b, #b, #c\n"

.subsections_via_symbols
