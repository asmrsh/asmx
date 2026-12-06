    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_i386_argument             ## -- Begin function asmx_i386_argument
    .p2align	4
_asmx_i386_argument:                    ## @asmx_i386_argument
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
    cmpq	$7, %rcx
    jne	LBB0_24
## %bb.1:                               ## %next.8
    movq	%rdx, %r14
    movq	%r8, %r12
    movq	%rdi, %r15
    movq	%rsi, %rbx
    movq	(%rdx), %rdi
    leaq	_i386_move_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_24
## %bb.2:                               ## %next.18
    movq	24(%r14), %rdi
    leaq	_i386_stack_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_24
## %bb.3:                               ## %next.28
    movq	16(%r14), %rax
    cmpb	$40, (%rax)
    jne	LBB0_24
## %bb.4:                               ## %next.36
    movq	32(%r14), %rax
    cmpb	$41, (%rax)
    jne	LBB0_24
## %bb.5:                               ## %next.44
    movq	40(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB0_24
## %bb.6:                               ## %next.52
    movq	8(%r14), %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_24
## %bb.7:                               ## %next.61
    movq	(%rbx), %r13
    testb	$3, %r13b
    jne	LBB0_24
## %bb.16:                              ## %next.67
    shrq	$2, %r13
    decq	%r13
    cmpq	%r12, %r13
    jae	LBB0_24
## %bb.17:                              ## %next.76
    movq	48(%r14), %rdi
    movl	$52, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB0_24
## %bb.18:                              ## %next.84
    cmpb	$120, 2(%rax)
    jne	LBB0_24
## %bb.19:                              ## %next.90
    movq	%rax, %rcx
    movzbl	1(%rax), %edx
    xorl	%eax, %eax
    addl	$-97, %edx
    cmpl	$3, %edx
    ja	LBB0_25
## %bb.20:                              ## %next.90
    cmpl	$1, %edx
    je	LBB0_25
## %bb.21:                              ## %next.106
    movq	%r15, %rdi
    movq	%rcx, (%rbx)
    movq	%r13, 8(%rbx)
    leaq	_i386_stack_load(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB0_25
LBB0_24:
    xorl	%eax, %eax
LBB0_25:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_i386                ## -- Begin function asmx_lower_i386
    .p2align	4
_asmx_lower_i386:                       ## @asmx_lower_i386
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
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	_asmx_i386_argument
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB1_1
LBB1_9:                                 ## %common.ret
    movq	%rcx, %rax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_1:                                 ## %bb.check.preheader
    movq	%r12, 8(%rsp)                   ## 8-byte Spill
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    cmpq	$2, %r14
    jb	LBB1_11
## %bb.2:                               ## %next.147.preheader
    leaq	8(%r15), %rbp
    leaq	-1(%r14), %r12
    jmp	LBB1_3
    .p2align	4
LBB1_10:                                ## %bb.next
                                        ##   in Loop: Header=BB1_3 Depth=1
    addq	$8, %rbp
    decq	%r12
    je	LBB1_11
LBB1_3:                                 ## %next.147
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rbx
    cmpb	$37, (%rbx)
    jne	LBB1_10
## %bb.4:                               ## %next.158
                                        ##   in Loop: Header=BB1_3 Depth=1
    leaq	_i386_eax(%rip), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_10
## %bb.5:                               ## %next.166
                                        ##   in Loop: Header=BB1_3 Depth=1
    leaq	_i386_ecx(%rip), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_10
## %bb.6:                               ## %next.174
                                        ##   in Loop: Header=BB1_3 Depth=1
    leaq	_i386_edx(%rip), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_10
## %bb.7:                               ## %next.182
                                        ##   in Loop: Header=BB1_3 Depth=1
    leaq	_i386_cl(%rip), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_10
## %bb.8:
    xorl	%ecx, %ecx
    jmp	LBB1_9
LBB1_11:                                ## %bb.lower
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	16(%rsp), %r8                   ## 8-byte Reload
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_lower_x86_full            ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_i386_move_name                 ## @i386_move_name
_i386_move_name:
    .asciz	"movl"

    .globl	_i386_stack_name                ## @i386_stack_name
_i386_stack_name:
    .asciz	"%esp"

    .globl	_i386_stack_load                ## @i386_stack_load
_i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"

    .globl	_i386_eax                       ## @i386_eax
_i386_eax:
    .asciz	"%eax"

    .globl	_i386_ecx                       ## @i386_ecx
_i386_ecx:
    .asciz	"%ecx"

    .globl	_i386_edx                       ## @i386_edx
_i386_edx:
    .asciz	"%edx"

    .globl	_i386_cl                        ## @i386_cl
_i386_cl:
    .asciz	"%cl"

.subsections_via_symbols
