    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_hex_word                   # -- Begin function asmx_hex_word
    .type	asmx_hex_word,@function
asmx_hex_word:                          # @asmx_hex_word
# %bb.0:                                # %entry
    movzbl	(%rdi), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$10, %rcx
    jb	.LBB0_3
# %bb.1:                                # %next.9
    orq	$32, %rdx
    leal	-103(%rdx), %ecx
    movl	$65536, %eax                    # imm = 0x10000
    cmpl	$-6, %ecx
    jb	.LBB0_13
# %bb.2:                                # %next.17
    addq	$-87, %rdx
    movq	%rdx, %rcx
.LBB0_3:                                # %bb.combine
    movzbl	1(%rdi), %esi
    leaq	-48(%rsi), %rdx
    cmpq	$10, %rdx
    jb	.LBB0_6
# %bb.4:                                # %next.9.1
    orq	$32, %rsi
    leal	-103(%rsi), %edx
    movl	$65536, %eax                    # imm = 0x10000
    cmpl	$-6, %edx
    jb	.LBB0_13
# %bb.5:                                # %next.17.1
    addq	$-87, %rsi
    movq	%rsi, %rdx
.LBB0_6:                                # %bb.combine.1
    movzbl	2(%rdi), %r8d
    leaq	-48(%r8), %rsi
    cmpq	$10, %rsi
    jb	.LBB0_9
# %bb.7:                                # %next.9.2
    orq	$32, %r8
    leal	-103(%r8), %esi
    movl	$65536, %eax                    # imm = 0x10000
    cmpl	$-6, %esi
    jb	.LBB0_13
# %bb.8:                                # %next.17.2
    addq	$-87, %r8
    movq	%r8, %rsi
.LBB0_9:                                # %bb.combine.2
    movzbl	3(%rdi), %edi
    leaq	-48(%rdi), %rax
    cmpq	$10, %rax
    jb	.LBB0_12
# %bb.10:                               # %next.9.3
    orq	$32, %rdi
    leal	-103(%rdi), %r8d
    movl	$65536, %eax                    # imm = 0x10000
    cmpl	$-6, %r8d
    jb	.LBB0_13
# %bb.11:                               # %next.17.3
    addq	$-87, %rdi
    movq	%rdi, %rax
.LBB0_12:                               # %bb.combine.3
    shlq	$8, %rcx
    shlq	$4, %rdx
    orq	%rcx, %rdx
    orq	%rdx, %rsi
    shlq	$4, %rsi
    orq	%rax, %rsi
    movq	%rsi, %rax
.LBB0_13:                               # %common.ret
    retq
.Lfunc_end0:
    .size	asmx_hex_word, .Lfunc_end0-asmx_hex_word
                                        # -- End function
    .globl	asmx_decode_string              # -- Begin function asmx_decode_string
    .type	asmx_decode_string,@function
asmx_decode_string:                     # @asmx_decode_string
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    cmpb	$34, (%rdi)
    jne	.LBB1_59
# %bb.1:                                # %bb.scan.preheader
    movzbl	1(%rdi), %edx
    cmpb	$32, %dl
    jae	.LBB1_2
.LBB1_59:                               # %bb.invalid
    movq	$-1, %rax
.LBB1_60:                               # %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.LBB1_2:                                # %next.51.lr.ph
    movl	$1, %r9d
    xorl	%ecx, %ecx
    leaq	.LJTI1_0(%rip), %r10
    movl	$2048, %r14d                    # imm = 0x800
    movl	$128, %r15d
    movl	$31, %r12d
    movl	$1, %r13d
    xorl	%eax, %eax
    .p2align	4
.LBB1_3:                                # %next.51
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_49 Depth 2
                                        #     Child Loop BB1_56 Depth 2
    cmpb	$92, %dl
    je	.LBB1_9
# %bb.4:                                # %next.51
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	%dl, %r11d
    cmpl	$34, %r11d
    je	.LBB1_58
# %bb.5:                                # %next.59
                                        #   in Loop: Header=BB1_3 Depth=1
    testb	%dl, %dl
    js	.LBB1_47
# %bb.6:                                #   in Loop: Header=BB1_3 Depth=1
    movq	%r13, %rbx
    jmp	.LBB1_7
    .p2align	4
.LBB1_9:                                # %bb.escaped
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	2(%rcx,%rdi), %edx
    leal	-34(%rdx), %r8d
    cmpl	$83, %r8d
    ja	.LBB1_59
# %bb.10:                               # %bb.escaped
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	2(%rcx), %rbx
    movslq	(%r10,%r8,4), %r8
    addq	%r10, %r8
    jmpq	*%r8
.LBB1_11:                               # %bb.escape_b
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	$8, %dl
    jmp	.LBB1_7
.LBB1_47:                               # %bb.utf8
                                        #   in Loop: Header=BB1_3 Depth=1
    leal	11(%rdx), %ecx
    cmpb	$-51, %cl
    jb	.LBB1_59
# %bb.48:                               # %next.183
                                        #   in Loop: Header=BB1_3 Depth=1
    xorl	%ebp, %ebp
    cmpb	$-16, %dl
    setb	%bpl
    movl	$65536, %ecx                    # imm = 0x10000
    cmovbq	%r14, %rcx
    leal	7(,%rbp,8), %r8d
    xorq	$3, %rbp
    cmpb	$-32, %dl
    cmovbq	%r15, %rcx
    cmovbq	%r9, %rbp
    cmovbl	%r12d, %r8d
    andl	%r8d, %r11d
    movq	%rbp, %rbx
    addq	%r13, %rbx
    leaq	1(%rdi), %rdx
    addq	%rdx, %r13
    .p2align	4
.LBB1_49:                               # %bb.utf8_more
                                        #   Parent Loop BB1_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r11, %rdx
    movzbl	(%r13), %r11d
    addq	$-128, %r11
    cmpq	$63, %r11
    ja	.LBB1_59
# %bb.50:                               # %next.208
                                        #   in Loop: Header=BB1_49 Depth=2
    movq	%rdx, %r8
    shlq	$6, %r8
    orq	%r8, %r11
    incq	%r13
    decq	%rbp
    jne	.LBB1_49
# %bb.51:                               # %next.217
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpq	%rcx, %r11
    jb	.LBB1_59
# %bb.52:                               # %next.217
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpq	$1114111, %r11                  # imm = 0x10FFFF
    ja	.LBB1_59
# %bb.53:                               # %next.217
                                        #   in Loop: Header=BB1_3 Depth=1
    andl	$32736, %edx                    # imm = 0x7FE0
    cmpl	$864, %edx                      # imm = 0x360
    je	.LBB1_59
# %bb.54:                               # %bb.encode
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpq	$128, %r11
    jae	.LBB1_55
.LBB1_57:                               # %bb.encode_one
                                        #   in Loop: Header=BB1_3 Depth=1
    movl	%r11d, %edx
    jmp	.LBB1_7
.LBB1_12:                               # %bb.escape_f
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	$12, %dl
    jmp	.LBB1_7
.LBB1_16:                               # %bb.escape_u
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	1(%rbx,%rdi), %r11d
    leaq	-48(%r11), %rdx
    cmpq	$10, %rdx
    jb	.LBB1_19
# %bb.17:                               # %next.9.i
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %r11
    leal	-103(%r11), %edx
    cmpl	$-6, %edx
    jb	.LBB1_59
# %bb.18:                               # %next.17.i
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %r11
    movq	%r11, %rdx
.LBB1_19:                               # %bb.combine.i
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	2(%rbx,%rdi), %r13d
    leaq	-48(%r13), %r11
    cmpq	$10, %r11
    jb	.LBB1_22
# %bb.20:                               # %next.9.1.i
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %r13
    leal	-103(%r13), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.21:                               # %next.17.1.i
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %r13
    movq	%r13, %r11
.LBB1_22:                               # %bb.combine.1.i
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	3(%rbx,%rdi), %ebp
    leaq	-48(%rbp), %r13
    cmpq	$10, %r13
    jb	.LBB1_25
# %bb.23:                               # %next.9.2.i
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %rbp
    leal	-103(%rbp), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.24:                               # %next.17.2.i
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %rbp
    movq	%rbp, %r13
.LBB1_25:                               # %bb.combine.2.i
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	4(%rbx,%rdi), %ebx
    leaq	-48(%rbx), %rbp
    cmpq	$10, %rbp
    jb	.LBB1_28
# %bb.26:                               # %next.9.3.i
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %rbx
    leal	-103(%rbx), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.27:                               # %next.17.3.i
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %rbx
    movq	%rbx, %rbp
.LBB1_28:                               # %asmx_hex_word.exit
                                        #   in Loop: Header=BB1_3 Depth=1
    shlq	$8, %rdx
    shlq	$4, %r11
    orq	%rdx, %r11
    orq	%r13, %r11
    shlq	$4, %r11
    orq	%rbp, %r11
    leaq	-55296(%r11), %rdx
    cmpq	$2047, %rdx                     # imm = 0x7FF
    jbe	.LBB1_30
# %bb.29:                               #   in Loop: Header=BB1_3 Depth=1
    addq	$6, %rcx
    movq	%rcx, %rbx
    cmpq	$128, %r11
    jb	.LBB1_57
    jmp	.LBB1_55
.LBB1_14:                               # %bb.escape_r
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	$13, %dl
    jmp	.LBB1_7
.LBB1_13:                               # %bb.escape_n
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	$10, %dl
    jmp	.LBB1_7
.LBB1_15:                               # %bb.escape_t
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	$9, %dl
    .p2align	4
.LBB1_7:                                # %bb.emit_byte
                                        #   in Loop: Header=BB1_3 Depth=1
    movb	%dl, (%rax,%rsi)
    incq	%rax
.LBB1_8:                                # %bb.scan.backedge
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	1(%rbx), %r13
    movzbl	1(%rbx,%rdi), %edx
    movq	%rbx, %rcx
    cmpb	$32, %dl
    jae	.LBB1_3
    jmp	.LBB1_59
.LBB1_30:                               # %next.130
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpl	$56319, %r11d                   # imm = 0xDBFF
    ja	.LBB1_59
# %bb.31:                               # %next.134
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpb	$92, 7(%rdi,%rcx)
    jne	.LBB1_59
# %bb.32:                               # %next.143
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpb	$117, 8(%rdi,%rcx)
    jne	.LBB1_59
# %bb.33:                               # %next.152
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	9(%rdi,%rcx), %ebx
    leaq	-48(%rbx), %r11
    cmpq	$10, %r11
    jb	.LBB1_36
# %bb.34:                               # %next.9.i101
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %rbx
    leal	-103(%rbx), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.35:                               # %next.17.i104
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %rbx
    movq	%rbx, %r11
.LBB1_36:                               # %bb.combine.i106
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	10(%rdi,%rcx), %r13d
    leaq	-48(%r13), %rbx
    cmpq	$10, %rbx
    jb	.LBB1_39
# %bb.37:                               # %next.9.1.i115
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %r13
    leal	-103(%r13), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.38:                               # %next.17.1.i118
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %r13
    movq	%r13, %rbx
.LBB1_39:                               # %bb.combine.1.i120
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	11(%rdi,%rcx), %ebp
    leaq	-48(%rbp), %r13
    cmpq	$10, %r13
    jb	.LBB1_42
# %bb.40:                               # %next.9.2.i129
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %rbp
    leal	-103(%rbp), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.41:                               # %next.17.2.i132
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %rbp
    movq	%rbp, %r13
.LBB1_42:                               # %bb.combine.2.i134
                                        #   in Loop: Header=BB1_3 Depth=1
    movzbl	12(%rdi,%rcx), %ebp
    leaq	-48(%rbp), %r8
    cmpq	$10, %r8
    jb	.LBB1_45
# %bb.43:                               # %next.9.3.i145
                                        #   in Loop: Header=BB1_3 Depth=1
    orq	$32, %rbp
    leal	-103(%rbp), %r8d
    cmpl	$-6, %r8d
    jb	.LBB1_59
# %bb.44:                               # %next.17.3.i148
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$-87, %rbp
    movq	%rbp, %r8
.LBB1_45:                               # %asmx_hex_word.exit155
                                        #   in Loop: Header=BB1_3 Depth=1
    shlq	$8, %r11
    shlq	$4, %rbx
    orq	%r11, %rbx
    orq	%r13, %rbx
    shlq	$4, %rbx
    orq	%r8, %rbx
    addq	$-56320, %rbx                   # imm = 0xFFFF2400
    cmpq	$1023, %rbx                     # imm = 0x3FF
    ja	.LBB1_59
# %bb.46:                               # %bb.encode.thread
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$12, %rcx
    shlq	$10, %rdx
    leaq	(%rdx,%rbx), %r11
    addq	$65536, %r11                    # imm = 0x10000
    movq	%rcx, %rbx
.LBB1_55:                               # %next.236
                                        #   in Loop: Header=BB1_3 Depth=1
    xorl	%r8d, %r8d
    cmpq	$65536, %r11                    # imm = 0x10000
    setae	%r8b
    movl	$18, %edx
    movl	$12, %ecx
    cmovbq	%rcx, %rdx
    orl	$14, %r8d
    shll	$4, %r8d
    cmpq	$2048, %r11                     # imm = 0x800
    movl	$6, %ecx
    cmovbq	%rcx, %rdx
    movl	$192, %ecx
    cmovbl	%ecx, %r8d
    movq	%r11, %r13
    movl	%edx, %ecx
    shrq	%cl, %r13
    orl	%r8d, %r13d
    movb	%r13b, (%rax,%rsi)
    incq	%rax
    addq	$-6, %rdx
    .p2align	4
.LBB1_56:                               # %bb.emit_rest
                                        #   Parent Loop BB1_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movl	%edx, %ecx
    andb	$62, %cl
    movq	%r11, %r8
    shrq	%cl, %r8
    andb	$63, %r8b
    orb	$-128, %r8b
    movb	%r8b, (%rsi,%rax)
    incq	%rax
    addq	$-6, %rdx
    cmpq	$-6, %rdx
    jne	.LBB1_56
    jmp	.LBB1_8
.LBB1_58:                               # %bb.finish
    cmpb	$0, 2(%rdi,%rcx)
    jne	.LBB1_59
    jmp	.LBB1_60
.Lfunc_end1:
    .size	asmx_decode_string, .Lfunc_end1-asmx_decode_string
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_7-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_7-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_7-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_12-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_13-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_14-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_15-.LJTI1_0
    .long	.LBB1_16-.LJTI1_0
                                        # -- End function
    .text
    .globl	asmx_is_data_name               # -- Begin function asmx_is_data_name
    .type	asmx_is_data_name,@function
asmx_is_data_name:                      # @asmx_is_data_name
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	%rdi, %rbx
    movzbl	(%rdi), %edi
    xorl	%r14d, %r14d
    cmpq	$46, %rdi
    sete	%r14b
    callq	asmx_character_classes@PLT
    andl	$2, %eax
    orq	%rax, %r14
    je	.LBB2_1
# %bb.2:                                # %bb.scan.preheader
    incq	%rbx
    xorl	%r14d, %r14d
    .p2align	4
.LBB2_3:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %ebp
    testb	%bpl, %bpl
    je	.LBB2_4
# %bb.5:                                # %next.305
                                        #   in Loop: Header=BB2_3 Depth=1
    movzbl	%bpl, %edi
    callq	asmx_character_classes@PLT
    andl	$3, %eax
    xorl	%ecx, %ecx
    cmpb	$46, %bpl
    sete	%cl
    incq	%rbx
    orq	%rax, %rcx
    jne	.LBB2_3
    jmp	.LBB2_6
.LBB2_1:
    xorl	%r14d, %r14d
    jmp	.LBB2_6
.LBB2_4:
    movl	$1, %r14d
.LBB2_6:                                # %common.ret
    movq	%r14, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_is_data_name, .Lfunc_end2-asmx_is_data_name
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
