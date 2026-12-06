    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_compiler_register              ## -- Begin function compiler_register
    .p2align	4
_compiler_register:                     ## @compiler_register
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
    movq	%rdx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r15
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB0_8
## %bb.1:                               ## %next.7
    leaq	24(%r14), %rsi
    movq	%r15, %rdi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB0_2
## %bb.6:                               ## %bb.found
    movq	(%rax), %rax
    jmp	LBB0_5
LBB0_2:                                 ## %next.16
    movq	%r15, %rdi
    callq	_strlen
    movq	%rax, %rbp
    leaq	9(%rax), %rdi
    callq	_malloc
    testq	%rax, %rax
    je	LBB0_8
## %bb.3:                               ## %next.28
    movq	%rax, %r12
    incq	%rbp
    movq	%rax, %r13
    addq	$8, %r13
    movq	%r13, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    callq	_memcpy
    movq	%r13, %r15
    movq	%r13, %rdi
    leaq	24(%r14), %rsi
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB0_7
## %bb.4:                               ## %next.44
    movq	48(%r14), %rax
    movq	%rax, (%r12)
    incq	%rax
    movq	%rax, 48(%r14)
    leaq	8192(%rbx), %rdx
    leaq	_new_register_ir(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rcx
    callq	_asmx_render
    movq	(%r14), %rsi
    movq	%rbx, %rdi
    callq	_fputs
    movl	%eax, %ecx
    movq	%r15, %rax
    cmpl	$-1, %ecx
    jne	LBB0_5
    jmp	LBB0_8
LBB0_7:                                 ## %bb.free_key
    movq	%r12, %rdi
    callq	_free
LBB0_8:                                 ## %bb.invalid
    xorl	%eax, %eax
LBB0_5:                                 ## %common.ret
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
    .globl	_asmx_write_register            ## -- Begin function asmx_write_register
    .p2align	4
_asmx_write_register:                   ## @asmx_write_register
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
    callq	_compiler_register
    testq	%rax, %rax
    je	LBB1_3
## %bb.1:                               ## %next.98
    movq	%rax, %r14
    leaq	32(%rbx), %r15
    movq	%rax, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    jne	LBB1_4
## %bb.2:                               ## %next.107
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB1_3
## %bb.5:                               ## %next.114
    leaq	40(%rbx), %rsi
    movq	%r14, %rdi
    callq	_asmx_symbols_remove
    movq	-8(%r14), %rdi
    addq	$48, %rbx
    xorl	%esi, %esi
    movq	%rbx, %rdx
    popq	%rbx
    popq	%r14
    popq	%r15
    jmp	_asmx_host_graph_effect         ## TAILCALL
LBB1_3:
    xorl	%eax, %eax
LBB1_4:                                 ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_kill_register             ## -- Begin function asmx_kill_register
    .p2align	4
_asmx_kill_register:                    ## @asmx_kill_register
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
    callq	_compiler_register
    testq	%rax, %rax
    je	LBB2_2
## %bb.1:                               ## %next.149
    movq	%rax, %r14
    leaq	32(%rbx), %rsi
    leaq	40(%rbx), %r15
    movq	%rax, %rdi
    callq	_asmx_symbols_remove
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB2_2
## %bb.3:                               ## %next.164
    movq	-8(%r14), %rdi
    addq	$48, %rbx
    movl	$1, %esi
    movq	%rbx, %rdx
    popq	%rbx
    popq	%r14
    popq	%r15
    jmp	_asmx_host_graph_effect         ## TAILCALL
LBB2_2:                                 ## %common.ret
    xorl	%eax, %eax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_read_operand              ## -- Begin function asmx_read_operand
    .p2align	4
_asmx_read_operand:                     ## @asmx_read_operand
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
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r13
    leaq	8192(%rcx), %r14
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_4
## %bb.1:                               ## %bb.literal_value
    movq	(%r14), %rsi
    movq	%rbx, %rdi
    callq	_asmx_append_integer
    movb	$0, (%rax)
LBB3_2:                                 ## %common.ret
    xorl	%eax, %eax
LBB3_3:                                 ## %common.ret
                                        ## kill: def $eax killed $eax killed $rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_4:                                 ## %next.192
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    callq	_compiler_register
    movq	%rax, %rbp
    movl	$1, %eax
    testq	%rbp, %rbp
    je	LBB3_3
## %bb.5:                               ## %next.201
    leaq	32(%r12), %rsi
    movq	%r13, %rdi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    jne	LBB3_9
## %bb.6:                               ## %next.210
    leaq	40(%r12), %rsi
    movq	%r13, %rdi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB3_8
## %bb.7:                               ## %next.219
    movq	80(%r12), %rax
    movq	%rbp, 48(%rax)
    jmp	LBB3_9
LBB3_8:                                 ## %bb.require_register
    movq	-8(%rbp), %rdi
    leaq	48(%r12), %rdx
    movq	%rbp, %rsi
    callq	_asmx_host_graph_read
    testq	%rax, %rax
    je	LBB3_11
LBB3_9:                                 ## %bb.emit_read
    movq	16(%r12), %rax
    leaq	1(%rax), %rcx
    movq	%rcx, 16(%r12)
    movq	%rax, 8192(%r15)
    leaq	_read_register_ir(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movq	8(%r12), %rsi
    movq	%r15, %rdi
    callq	_fputs
    cmpl	$-1, %eax
    movl	$1, %eax
    je	LBB3_3
## %bb.10:                              ## %next.270
    leaq	_temporary_ir(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB3_2
LBB3_11:
    movl	$1, %eax
    jmp	LBB3_3
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_clear_defined             ## -- Begin function asmx_clear_defined
    .p2align	4
_asmx_clear_defined:                    ## @asmx_clear_defined
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    addq	$32, %rdi
    addq	$40, %rbx
    movq	$-1, %rsi
    callq	_asmx_symbols_discard
    movq	%rbx, %rdi
    movq	$-1, %rsi
    popq	%rbx
    jmp	_asmx_symbols_discard           ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_new_register_ir                ## @new_register_ir
_new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"

    .globl	_read_register_ir               ## @read_register_ir
_read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"

    .globl	_temporary_ir                   ## @temporary_ir
_temporary_ir:
    .asciz	"%t.#0"

.subsections_via_symbols
