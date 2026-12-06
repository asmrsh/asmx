    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_lower_x86_division;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_x86_division:                # @asmx_lower_x86_division
.seh_proc asmx_lower_x86_division
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rcx
    cmpq	$1, %r9
    jne	.LBB0_1
# %bb.13:                               # %bb.extend
    leaq	x86_division_extend(%rip), %rdx
    movl	$9, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB0_18
# %bb.14:                               # %next.164
    movzbl	8(%rax), %eax
    testl	%eax, %eax
    je	.LBB0_15
# %bb.16:                               # %next.164
    cmpl	$2, %eax
    je	.LBB0_22
# %bb.17:                               # %next.164
    cmpl	$1, %eax
    jne	.LBB0_18
# %bb.20:                               # %bb.extend_wide
    leaq	x86_division_sign_wide(%rip), %rdx
    jmp	.LBB0_21
.LBB0_1:                                # %next.10
    movq	%r9, %rbx
    movq	%r8, %r14
    leaq	x86_division_ops(%rip), %rdx
    movl	$9, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB0_18
# %bb.2:                                # %next.19
    movzbl	8(%rax), %r15d
    addq	$8, %r14
    cmpq	$2, %rbx
    jne	.LBB0_5
# %bb.3:                                # %next.29
    movq	(%r14), %rcx
    movl	%r15d, %eax
    andl	$2, %eax
    leaq	52(,%rax,2), %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB0_18
# %bb.4:                                # %next.40
    leaq	x86_division_operand(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%rax, %r9
    jmp	.LBB0_7
.LBB0_5:                                # %bb.memory
    decq	%rbx
    movq	%rdi, %rcx
    movq	%r14, %rdx
    movq	%rbx, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB0_18
# %bb.6:                                # %next.65
    testb	$2, %r15b
    leaq	x86_division_width_word(%rip), %rcx
    leaq	x86_division_width_wide(%rip), %r9
    cmoveq	%rcx, %r9
    leaq	x86_division_memory(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
.LBB0_7:                                # %bb.divide
    callq	asmx_render
    movq	112(%rsp), %rdi
    movb	$0, 40(%rdi)
    testb	$2, %r15b
    jne	.LBB0_9
# %bb.8:                                # %next.85
    leaq	x86_division_word_input(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testb	$1, %r15b
    leaq	x86_division_word_unsigned(%rip), %rcx
    leaq	x86_division_word_signed(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	x86_division_word_write(%rip), %rdx
    jmp	.LBB0_21
.LBB0_18:
    xorl	%eax, %eax
    jmp	.LBB0_19
.LBB0_9:                                # %bb.wide_input
    leaq	x86_division_wide_input(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testb	$1, %r15b
    je	.LBB0_11
# %bb.10:                               # %next.120
    leaq	x86_division_wide_absolute(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB0_11:                               # %bb.wide_loop
    movq	144(%rdi), %rcx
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
    movq	%xmm0, (%rsi)
    leaq	x86_division_wide_loop(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	x86_division_wide_write(%rip), %rdx
    testb	$1, %r15b
    je	.LBB0_21
# %bb.12:                               # %next.145
    leaq	x86_division_wide_signed(%rip), %rax
    movq	%rdi, %rcx
    movq	%rdx, %rdi
    movq	%rax, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %rdx
    movq	%rax, %rdi
    jmp	.LBB0_21
.LBB0_22:                               # %bb.extend_accumulator
    leaq	x86_division_sign_accumulator(%rip), %rdx
    jmp	.LBB0_21
.LBB0_15:
    leaq	x86_division_sign_word(%rip), %rdx
.LBB0_21:                               # %bb.result
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
.LBB0_19:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	x86_division_ops                # @x86_division_ops
x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"

    .globl	x86_division_extend             # @x86_division_extend
x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"

    .globl	x86_division_sign_word          # @x86_division_sign_word
x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"

    .globl	x86_division_sign_wide          # @x86_division_sign_wide
x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"

    .globl	x86_division_sign_accumulator   # @x86_division_sign_accumulator
x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"

    .globl	x86_division_operand            # @x86_division_operand
x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"

    .globl	x86_division_memory             # @x86_division_memory
x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"

    .globl	x86_division_width_word         # @x86_division_width_word
x86_division_width_word:
    .asciz	"32"

    .globl	x86_division_width_wide         # @x86_division_width_wide
x86_division_width_wide:
    .asciz	"64"

    .globl	x86_division_word_input         # @x86_division_word_input
x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"

    .globl	x86_division_word_unsigned      # @x86_division_word_unsigned
x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	x86_division_word_signed        # @x86_division_word_signed
x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	x86_division_word_write         # @x86_division_word_write
x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"

    .globl	x86_division_wide_input         # @x86_division_wide_input
x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"

    .globl	x86_division_wide_absolute      # @x86_division_wide_absolute
x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"

    .globl	x86_division_wide_loop          # @x86_division_wide_loop
x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"

    .globl	x86_division_wide_signed        # @x86_division_wide_signed
x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"

    .globl	x86_division_wide_write         # @x86_division_wide_write
x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"

