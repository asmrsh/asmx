    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_division
.LCPI0_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
.LCPI0_1:
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI0_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI0_3:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	asmx_lower_x86_division
    .type	asmx_lower_x86_division,@function
asmx_lower_x86_division:                # @asmx_lower_x86_division
    .cfi_startproc
# %bb.0:                                # %entry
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
    jne	.LBB0_1
# %bb.19:                               # %bb.extend
    movq	x86_division_extend@GOTPCREL(%rip), %rsi
    movl	$9, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.20:                               # %next.164
    movzbl	8(%rax), %eax
    testl	%eax, %eax
    je	.LBB0_21
# %bb.22:                               # %next.164
    cmpl	$2, %eax
    je	.LBB0_28
# %bb.23:                               # %next.164
    cmpl	$1, %eax
    jne	.LBB0_24
# %bb.26:                               # %bb.extend_wide
    movq	x86_division_sign_wide@GOTPCREL(%rip), %rsi
    jmp	.LBB0_27
.LBB0_1:                                # %next.10
    movq	%r8, %r14
    movq	%rcx, %r12
    movq	%rdx, %r13
    movq	x86_division_ops@GOTPCREL(%rip), %rsi
    movl	$9, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.2:                                # %next.19
    movzbl	8(%rax), %ebp
    addq	$8, %r13
    cmpq	$2, %r12
    jne	.LBB0_5
# %bb.3:                                # %next.29
    movq	(%r13), %rdi
    movl	%ebp, %eax
    andl	$2, %eax
    leaq	52(,%rax,2), %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.4:                                # %next.40
    movq	x86_division_operand@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    jmp	.LBB0_10
.LBB0_5:                                # %bb.memory
    decq	%r12
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.6:                                # %next.65
    testb	$2, %bpl
    jne	.LBB0_7
# %bb.8:                                # %next.65
    movq	x86_division_width_word@GOTPCREL(%rip), %rcx
    jmp	.LBB0_9
.LBB0_24:
    xorl	%eax, %eax
    jmp	.LBB0_25
.LBB0_28:                               # %bb.extend_accumulator
    movq	x86_division_sign_accumulator@GOTPCREL(%rip), %rsi
    jmp	.LBB0_27
.LBB0_21:
    movq	x86_division_sign_word@GOTPCREL(%rip), %rsi
    jmp	.LBB0_27
.LBB0_7:
    movq	x86_division_width_wide@GOTPCREL(%rip), %rcx
.LBB0_9:                                # %next.65
    movq	x86_division_memory@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
.LBB0_10:                               # %bb.divide
    callq	asmx_render@PLT
    movb	$0, 40(%r14)
    testb	$2, %bpl
    jne	.LBB0_15
# %bb.11:                               # %next.85
    movq	x86_division_word_input@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testb	$1, %bpl
    jne	.LBB0_12
# %bb.13:                               # %next.85
    movq	x86_division_word_unsigned@GOTPCREL(%rip), %rsi
    jmp	.LBB0_14
.LBB0_15:                               # %bb.wide_input
    movq	x86_division_wide_input@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testb	$1, %bpl
    je	.LBB0_17
# %bb.16:                               # %next.120
    movq	x86_division_wide_absolute@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB0_17:                               # %bb.wide_loop
    movq	144(%r14), %rcx
    movq	%rcx, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	.LCPI0_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm4
    andpd	%xmm2, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movdqa	.LCPI0_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	.LCPI0_3(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rbx)
    movq	x86_division_wide_loop@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r15
    movq	x86_division_wide_write@GOTPCREL(%rip), %rsi
    testb	$1, %bpl
    je	.LBB0_27
# %bb.18:                               # %next.145
    movq	x86_division_wide_signed@GOTPCREL(%rip), %rax
    movq	%r15, %rdi
    movq	%rsi, %r14
    movq	%rax, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rsi
    movq	%rax, %r15
    jmp	.LBB0_27
.LBB0_12:
    movq	x86_division_word_signed@GOTPCREL(%rip), %rsi
.LBB0_14:                               # %next.85
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r15
    movq	x86_division_word_write@GOTPCREL(%rip), %rsi
.LBB0_27:                               # %bb.result
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
.LBB0_25:                               # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_lower_x86_division, .Lfunc_end0-asmx_lower_x86_division
    .cfi_endproc
                                        # -- End function
    .type	x86_division_ops,@object        # @x86_division_ops
    .section	.rodata,"a",@progbits
    .globl	x86_division_ops
x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"
    .size	x86_division_ops, 37

    .type	x86_division_extend,@object     # @x86_division_extend
    .globl	x86_division_extend
x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"
    .size	x86_division_extend, 55

    .type	x86_division_sign_word,@object  # @x86_division_sign_word
    .globl	x86_division_sign_word
x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"
    .size	x86_division_sign_word, 25

    .type	x86_division_sign_wide,@object  # @x86_division_sign_wide
    .globl	x86_division_sign_wide
x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"
    .size	x86_division_sign_wide, 23

    .type	x86_division_sign_accumulator,@object # @x86_division_sign_accumulator
    .globl	x86_division_sign_accumulator
x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"
    .size	x86_division_sign_accumulator, 21

    .type	x86_division_operand,@object    # @x86_division_operand
    .globl	x86_division_operand
x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"
    .size	x86_division_operand, 26

    .type	x86_division_memory,@object     # @x86_division_memory
    .globl	x86_division_memory
x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"
    .size	x86_division_memory, 33

    .type	x86_division_width_word,@object # @x86_division_width_word
    .globl	x86_division_width_word
x86_division_width_word:
    .asciz	"32"
    .size	x86_division_width_word, 3

    .type	x86_division_width_wide,@object # @x86_division_width_wide
    .globl	x86_division_width_wide
x86_division_width_wide:
    .asciz	"64"
    .size	x86_division_width_wide, 3

    .type	x86_division_word_input,@object # @x86_division_word_input
    .globl	x86_division_word_input
x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"
    .size	x86_division_word_input, 111

    .type	x86_division_word_unsigned,@object # @x86_division_word_unsigned
    .globl	x86_division_word_unsigned
x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_unsigned, 300

    .type	x86_division_word_signed,@object # @x86_division_word_signed
    .globl	x86_division_word_signed
x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_signed, 413

    .type	x86_division_word_write,@object # @x86_division_word_write
    .globl	x86_division_word_write
x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"
    .size	x86_division_word_write, 57

    .type	x86_division_wide_input,@object # @x86_division_wide_input
    .globl	x86_division_wide_input
x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"
    .size	x86_division_wide_input, 54

    .type	x86_division_wide_absolute,@object # @x86_division_wide_absolute
    .globl	x86_division_wide_absolute
x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"
    .size	x86_division_wide_absolute, 689

    .type	x86_division_wide_loop,@object  # @x86_division_wide_loop
    .globl	x86_division_wide_loop
x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"
    .size	x86_division_wide_loop, 794

    .type	x86_division_wide_signed,@object # @x86_division_wide_signed
    .globl	x86_division_wide_signed
x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"
    .size	x86_division_wide_signed, 466

    .type	x86_division_wide_write,@object # @x86_division_wide_write
    .globl	x86_division_wide_write
x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"
    .size	x86_division_wide_write, 53

    .section	".note.GNU-stack","",@progbits
