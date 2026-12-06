    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_lower_x86_division        ## -- Begin function asmx_lower_x86_division
    .p2align	4
_asmx_lower_x86_division:               ## @asmx_lower_x86_division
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
    movq	%rsi, %rbx
    movq	%rdi, %r15
    movq	(%rdx), %rdi
    cmpq	$1, %rcx
    jne	LBB0_1
## %bb.13:                              ## %bb.extend
    leaq	_x86_division_extend(%rip), %rsi
    movl	$9, %edx
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB0_18
## %bb.14:                              ## %next.164
    movzbl	8(%rax), %eax
    testl	%eax, %eax
    je	LBB0_15
## %bb.16:                              ## %next.164
    cmpl	$2, %eax
    je	LBB0_22
## %bb.17:                              ## %next.164
    cmpl	$1, %eax
    jne	LBB0_18
## %bb.20:                              ## %bb.extend_wide
    leaq	_x86_division_sign_wide(%rip), %rsi
    jmp	LBB0_21
LBB0_1:                                 ## %next.10
    movq	%r8, %r14
    movq	%rcx, %r12
    movq	%rdx, %r13
    leaq	_x86_division_ops(%rip), %rsi
    movl	$9, %edx
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB0_18
## %bb.2:                               ## %next.19
    movzbl	8(%rax), %ebp
    addq	$8, %r13
    cmpq	$2, %r12
    jne	LBB0_5
## %bb.3:                               ## %next.29
    movq	(%r13), %rdi
    movl	%ebp, %eax
    andl	$2, %eax
    leaq	52(%rax,%rax), %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB0_18
## %bb.4:                               ## %next.40
    leaq	_x86_division_operand(%rip), %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    jmp	LBB0_7
LBB0_5:                                 ## %bb.memory
    decq	%r12
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB0_18
## %bb.6:                               ## %next.65
    testb	$2, %bpl
    leaq	_x86_division_width_word(%rip), %rdx
    leaq	_x86_division_width_wide(%rip), %rcx
    cmoveq	%rdx, %rcx
    leaq	_x86_division_memory(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
LBB0_7:                                 ## %bb.divide
    callq	_asmx_render
    movb	$0, 40(%r14)
    testb	$2, %bpl
    jne	LBB0_9
## %bb.8:                               ## %next.85
    leaq	_x86_division_word_input(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    testb	$1, %bpl
    leaq	_x86_division_word_unsigned(%rip), %rcx
    leaq	_x86_division_word_signed(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    leaq	_x86_division_word_write(%rip), %rsi
    jmp	LBB0_21
LBB0_18:
    xorl	%eax, %eax
    jmp	LBB0_19
LBB0_9:                                 ## %bb.wide_input
    leaq	_x86_division_wide_input(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    testb	$1, %bpl
    je	LBB0_11
## %bb.10:                              ## %next.120
    leaq	_x86_division_wide_absolute(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB0_11:                                ## %bb.wide_loop
    movq	144(%r14), %rcx
    movq	%rcx, (%rbx)
    leaq	_x86_division_wide_loop(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    leaq	_x86_division_wide_write(%rip), %rsi
    testb	$1, %bpl
    je	LBB0_21
## %bb.12:                              ## %next.145
    leaq	_x86_division_wide_signed(%rip), %rax
    movq	%r15, %rdi
    movq	%rsi, %r14
    movq	%rax, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %rsi
    movq	%rax, %r15
    jmp	LBB0_21
LBB0_22:                                ## %bb.extend_accumulator
    leaq	_x86_division_sign_accumulator(%rip), %rsi
    jmp	LBB0_21
LBB0_15:
    leaq	_x86_division_sign_word(%rip), %rsi
LBB0_21:                                ## %bb.result
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
LBB0_19:                                ## %common.ret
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
    .section	__TEXT,__const
    .globl	_x86_division_ops               ## @x86_division_ops
_x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"

    .globl	_x86_division_extend            ## @x86_division_extend
_x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"

    .globl	_x86_division_sign_word         ## @x86_division_sign_word
_x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"

    .globl	_x86_division_sign_wide         ## @x86_division_sign_wide
_x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"

    .globl	_x86_division_sign_accumulator  ## @x86_division_sign_accumulator
_x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"

    .globl	_x86_division_operand           ## @x86_division_operand
_x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"

    .globl	_x86_division_memory            ## @x86_division_memory
_x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"

    .globl	_x86_division_width_word        ## @x86_division_width_word
_x86_division_width_word:
    .asciz	"32"

    .globl	_x86_division_width_wide        ## @x86_division_width_wide
_x86_division_width_wide:
    .asciz	"64"

    .globl	_x86_division_word_input        ## @x86_division_word_input
_x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"

    .globl	_x86_division_word_unsigned     ## @x86_division_word_unsigned
_x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	_x86_division_word_signed       ## @x86_division_word_signed
_x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	_x86_division_word_write        ## @x86_division_word_write
_x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"

    .globl	_x86_division_wide_input        ## @x86_division_wide_input
_x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"

    .globl	_x86_division_wide_absolute     ## @x86_division_wide_absolute
_x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"

    .globl	_x86_division_wide_loop         ## @x86_division_wide_loop
_x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"

    .globl	_x86_division_wide_signed       ## @x86_division_wide_signed
_x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"

    .globl	_x86_division_wide_write        ## @x86_division_wide_write
_x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"

.subsections_via_symbols
