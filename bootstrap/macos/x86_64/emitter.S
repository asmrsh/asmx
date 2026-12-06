    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_append_integer            ## -- Begin function asmx_append_integer
    .p2align	4
_asmx_append_integer:                   ## @asmx_append_integer
## %bb.0:                               ## %entry
    movq	%rdi, %rax
    .p2align	4
LBB0_1:                                 ## %bb.digit
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    shrq	%rcx
    movq	%rsi, %rdx
    shrq	$2, %rdx
    addq	%rcx, %rdx
    movq	%rdx, %rcx
    shrq	$4, %rcx
    addq	%rdx, %rcx
    movq	%rcx, %rdx
    shrq	$8, %rdx
    addq	%rcx, %rdx
    movq	%rdx, %rcx
    shrq	$16, %rcx
    addq	%rdx, %rcx
    movq	%rcx, %rdx
    shrq	$32, %rdx
    addq	%rcx, %rdx
    shrq	$3, %rdx
    leaq	(%rdx,%rdx), %rcx
    leaq	(%rcx,%rcx,4), %rcx
    subq	%rcx, %rsi
    leal	246(%rsi), %ecx
    xorl	%r8d, %r8d
    cmpq	$10, %rsi
    setae	%r8b
    cmovbl	%esi, %ecx
    addb	$48, %cl
    movb	%cl, (%rax)
    incq	%rax
    addq	%rdx, %r8
    movq	%r8, %rsi
    jne	LBB0_1
## %bb.2:                               ## %bb.reverse.preheader
    leaq	-1(%rax), %rcx
    cmpq	%rcx, %rdi
    jae	LBB0_5
    .p2align	4
LBB0_3:                                 ## %next.63
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %edx
    movzbl	(%rcx), %esi
    movb	%sil, (%rdi)
    movb	%dl, (%rcx)
    incq	%rdi
    decq	%rcx
    cmpq	%rcx, %rdi
    jb	LBB0_3
LBB0_5:                                 ## %bb.done
    retq
                                        ## -- End function
    .globl	_asmx_render                    ## -- Begin function asmx_render
    .p2align	4
_asmx_render:                           ## @asmx_render
## %bb.0:                               ## %entry
    pushq	%rbx
    movzbl	(%rsi), %r8d
    testb	%r8b, %r8b
    je	LBB1_1
    .p2align	4
LBB1_6:                                 ## %next.88
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB1_16 Depth 2
                                        ##     Child Loop BB1_18 Depth 2
                                        ##     Child Loop BB1_12 Depth 2
    leaq	1(%rsi), %r9
    cmpb	$35, %r8b
    jne	LBB1_3
## %bb.7:                               ## %next.94
                                        ##   in Loop: Header=BB1_6 Depth=1
    movzbl	(%r9), %r10d
    movq	%rcx, %rax
    cmpq	$115, %r10
    je	LBB1_10
## %bb.8:                               ## %next.100
                                        ##   in Loop: Header=BB1_6 Depth=1
    leal	-97(%r10), %eax
    cmpl	$4, %eax
    jae	LBB1_14
## %bb.9:                               ## %bb.text_argument
                                        ##   in Loop: Header=BB1_6 Depth=1
    movq	-776(%rdx,%r10,8), %rax
LBB1_10:                                ## %bb.text_consumed
                                        ##   in Loop: Header=BB1_6 Depth=1
    addq	$2, %rsi
    movzbl	(%rax), %r8d
    testb	%r8b, %r8b
    je	LBB1_13
## %bb.11:                              ## %next.136.preheader
                                        ##   in Loop: Header=BB1_6 Depth=1
    incq	%rax
    .p2align	4
LBB1_12:                                ## %next.136
                                        ##   Parent Loop BB1_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%r8b, (%rdi)
    incq	%rdi
    movzbl	(%rax), %r8d
    incq	%rax
    testb	%r8b, %r8b
    jne	LBB1_12
LBB1_13:                                ##   in Loop: Header=BB1_6 Depth=1
    movq	%rsi, %r9
    jmp	LBB1_4
LBB1_14:                                ## %next.106
                                        ##   in Loop: Header=BB1_6 Depth=1
    leal	-48(%r10), %eax
    cmpl	$3, %eax
    jbe	LBB1_15
    .p2align	4
LBB1_3:                                 ## %bb.emit_byte
                                        ##   in Loop: Header=BB1_6 Depth=1
    movb	%r8b, (%rdi)
    incq	%rdi
LBB1_4:                                 ## %bb.next.backedge
                                        ##   in Loop: Header=BB1_6 Depth=1
    movq	%rdi, %rax
LBB1_5:                                 ## %bb.next.backedge
                                        ##   in Loop: Header=BB1_6 Depth=1
    movzbl	(%r9), %r8d
    movq	%rax, %rdi
    movq	%r9, %rsi
    testb	%r8b, %r8b
    jne	LBB1_6
    jmp	LBB1_2
LBB1_15:                                ## %next.112
                                        ##   in Loop: Header=BB1_6 Depth=1
    movq	-384(%rdx,%r10,8), %r9
    leaq	-1(%rdi), %r11
    movq	%rdi, %rax
    .p2align	4
LBB1_16:                                ## %bb.digit.i
                                        ##   Parent Loop BB1_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r11, %r8
    movq	%r9, %r10
    shrq	%r10
    movq	%r9, %r11
    shrq	$2, %r11
    addq	%r10, %r11
    movq	%r11, %r10
    shrq	$4, %r10
    addq	%r11, %r10
    movq	%r10, %r11
    shrq	$8, %r11
    addq	%r10, %r11
    movq	%r11, %rbx
    shrq	$16, %rbx
    addq	%r11, %rbx
    movq	%rbx, %r10
    shrq	$32, %r10
    addq	%rbx, %r10
    shrq	$3, %r10
    leaq	(%r10,%r10), %r11
    leaq	(%r11,%r11,4), %r11
    subq	%r11, %r9
    leal	246(%r9), %r11d
    xorl	%ebx, %ebx
    cmpq	$10, %r9
    setae	%bl
    cmovbl	%r9d, %r11d
    addb	$48, %r11b
    movb	%r11b, (%rax)
    incq	%rax
    leaq	1(%r8), %r11
    addq	%r10, %rbx
    movq	%rbx, %r9
    jne	LBB1_16
## %bb.17:                              ## %bb.reverse.preheader.i
                                        ##   in Loop: Header=BB1_6 Depth=1
    leaq	-1(%rax), %r9
    cmpq	%r9, %rdi
    jae	LBB1_19
    .p2align	4
LBB1_18:                                ## %next.63.i
                                        ##   Parent Loop BB1_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rdi), %r9d
    movzbl	1(%r8), %r10d
    movb	%r10b, (%rdi)
    movb	%r9b, 1(%r8)
    incq	%rdi
    cmpq	%r8, %rdi
    leaq	-1(%r8), %r8
    jb	LBB1_18
LBB1_19:                                ## %asmx_append_integer.exit
                                        ##   in Loop: Header=BB1_6 Depth=1
    addq	$2, %rsi
    movq	%rsi, %r9
    jmp	LBB1_5
LBB1_1:
    movq	%rdi, %rax
LBB1_2:                                 ## %bb.finish
    movb	$0, (%rax)
    popq	%rbx
    retq
                                        ## -- End function
    .globl	_asmx_render_cast               ## -- Begin function asmx_render_cast
    .p2align	4
_asmx_render_cast:                      ## @asmx_render_cast
## %bb.0:                               ## %entry
    decq	%rdx
    testq	%r9, %r9
    je	LBB2_4
## %bb.1:                               ## %bb.from_word
    cmpq	$4, %rdx
    ja	LBB2_36
## %bb.2:                               ## %bb.from_word
    leaq	LJTI2_0(%rip), %rax
    movslq	(%rax,%rdx,4), %rdx
    addq	%rax, %rdx
    jmpq	*%rdx
LBB2_3:
    leaq	_cast_out_u64(%rip), %rdx
    jmp	LBB2_16
LBB2_4:                                 ## %next.160
    cmpq	$4, %rdx
    ja	LBB2_36
## %bb.5:                               ## %next.160
    leaq	LJTI2_1(%rip), %rax
    movslq	(%rax,%rdx,4), %rdx
    addq	%rax, %rdx
    jmpq	*%rdx
LBB2_6:
    leaq	_cast_in_u64(%rip), %rdx
    jmp	LBB2_16
LBB2_36:
    xorl	%eax, %eax
    retq
LBB2_7:                                 ## %bb.out_f64
    leaq	_cast_out_f64(%rip), %rdx
    jmp	LBB2_16
LBB2_8:                                 ## %bb.out_ptr
    leaq	_cast_out_ptr(%rip), %rdx
    jmp	LBB2_16
LBB2_9:                                 ## %bb.out_f32
    leaq	_cast_out_f32(%rip), %rdx
    jmp	LBB2_16
LBB2_10:                                ## %bb.out_u32
    leaq	_cast_out_u32(%rip), %rdx
    jmp	LBB2_16
LBB2_12:                                ## %bb.in_f64
    leaq	_cast_in_f64(%rip), %rdx
    jmp	LBB2_16
LBB2_13:                                ## %bb.in_ptr
    leaq	_cast_in_ptr(%rip), %rdx
    jmp	LBB2_16
LBB2_14:                                ## %bb.in_f32
    leaq	_cast_in_f32(%rip), %rdx
    jmp	LBB2_16
LBB2_15:                                ## %bb.in_u32
    leaq	_cast_in_u32(%rip), %rdx
LBB2_16:                                ## %bb.emit
    pushq	%rbx
    movq	%r8, (%rsi)
    movzbl	(%rdx), %r8d
    testb	%r8b, %r8b
    je	LBB2_17
    .p2align	4
LBB2_22:                                ## %next.88.i
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_32 Depth 2
                                        ##     Child Loop BB2_34 Depth 2
                                        ##     Child Loop BB2_28 Depth 2
    leaq	1(%rdx), %r9
    cmpb	$35, %r8b
    jne	LBB2_19
## %bb.23:                              ## %next.94.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movzbl	(%r9), %r10d
    movq	%rcx, %rax
    cmpq	$115, %r10
    je	LBB2_26
## %bb.24:                              ## %next.100.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    leal	-97(%r10), %eax
    cmpl	$4, %eax
    jae	LBB2_30
## %bb.25:                              ## %bb.text_argument.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movq	-776(%rsi,%r10,8), %rax
LBB2_26:                                ## %bb.text_consumed.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    addq	$2, %rdx
    movzbl	(%rax), %r8d
    testb	%r8b, %r8b
    je	LBB2_29
## %bb.27:                              ## %next.136.i.preheader
                                        ##   in Loop: Header=BB2_22 Depth=1
    incq	%rax
    .p2align	4
LBB2_28:                                ## %next.136.i
                                        ##   Parent Loop BB2_22 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%r8b, (%rdi)
    incq	%rdi
    movzbl	(%rax), %r8d
    incq	%rax
    testb	%r8b, %r8b
    jne	LBB2_28
LBB2_29:                                ##   in Loop: Header=BB2_22 Depth=1
    movq	%rdx, %r9
    jmp	LBB2_20
LBB2_30:                                ## %next.106.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    leal	-48(%r10), %eax
    cmpl	$3, %eax
    jbe	LBB2_31
    .p2align	4
LBB2_19:                                ## %bb.emit_byte.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movb	%r8b, (%rdi)
    incq	%rdi
LBB2_20:                                ## %bb.next.backedge.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movq	%rdi, %rax
LBB2_21:                                ## %bb.next.backedge.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movzbl	(%r9), %r8d
    movq	%rax, %rdi
    movq	%r9, %rdx
    testb	%r8b, %r8b
    jne	LBB2_22
    jmp	LBB2_18
LBB2_31:                                ## %next.112.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    movq	-384(%rsi,%r10,8), %r9
    leaq	-1(%rdi), %r11
    movq	%rdi, %rax
    .p2align	4
LBB2_32:                                ## %bb.digit.i.i
                                        ##   Parent Loop BB2_22 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r11, %r8
    movq	%r9, %r10
    shrq	%r10
    movq	%r9, %r11
    shrq	$2, %r11
    addq	%r10, %r11
    movq	%r11, %r10
    shrq	$4, %r10
    addq	%r11, %r10
    movq	%r10, %r11
    shrq	$8, %r11
    addq	%r10, %r11
    movq	%r11, %rbx
    shrq	$16, %rbx
    addq	%r11, %rbx
    movq	%rbx, %r10
    shrq	$32, %r10
    addq	%rbx, %r10
    shrq	$3, %r10
    leaq	(%r10,%r10), %r11
    leaq	(%r11,%r11,4), %r11
    subq	%r11, %r9
    leal	246(%r9), %r11d
    xorl	%ebx, %ebx
    cmpq	$10, %r9
    setae	%bl
    cmovbl	%r9d, %r11d
    addb	$48, %r11b
    movb	%r11b, (%rax)
    incq	%rax
    leaq	1(%r8), %r11
    addq	%r10, %rbx
    movq	%rbx, %r9
    jne	LBB2_32
## %bb.33:                              ## %bb.reverse.preheader.i.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    leaq	-1(%rax), %r9
    cmpq	%r9, %rdi
    jae	LBB2_35
    .p2align	4
LBB2_34:                                ## %next.63.i.i
                                        ##   Parent Loop BB2_22 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rdi), %r9d
    movzbl	1(%r8), %r10d
    movb	%r10b, (%rdi)
    movb	%r9b, 1(%r8)
    incq	%rdi
    cmpq	%r8, %rdi
    leaq	-1(%r8), %r8
    jb	LBB2_34
LBB2_35:                                ## %asmx_append_integer.exit.i
                                        ##   in Loop: Header=BB2_22 Depth=1
    addq	$2, %rdx
    movq	%rdx, %r9
    jmp	LBB2_21
LBB2_17:
    movq	%rdi, %rax
LBB2_18:                                ## %asmx_render.exit
    movb	$0, (%rax)
    popq	%rbx
    retq
    .p2align	2
    .data_region jt32
L2_0_set_3 = LBB2_3-LJTI2_0
L2_0_set_10 = LBB2_10-LJTI2_0
L2_0_set_8 = LBB2_8-LJTI2_0
L2_0_set_9 = LBB2_9-LJTI2_0
L2_0_set_7 = LBB2_7-LJTI2_0
LJTI2_0:
    .long	L2_0_set_3
    .long	L2_0_set_10
    .long	L2_0_set_8
    .long	L2_0_set_9
    .long	L2_0_set_7
L2_1_set_6 = LBB2_6-LJTI2_1
L2_1_set_15 = LBB2_15-LJTI2_1
L2_1_set_13 = LBB2_13-LJTI2_1
L2_1_set_14 = LBB2_14-LJTI2_1
L2_1_set_12 = LBB2_12-LJTI2_1
LJTI2_1:
    .long	L2_1_set_6
    .long	L2_1_set_15
    .long	L2_1_set_13
    .long	L2_1_set_14
    .long	L2_1_set_12
    .end_data_region
                                        ## -- End function
    .globl	_asmx_render_load               ## -- Begin function asmx_render_load
    .p2align	4
_asmx_render_load:                      ## @asmx_render_load
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, -8(%rsp)                  ## 8-byte Spill
    movl	%edx, %eax
    shrl	$8, %eax
    movl	%edx, %r9d
    shrl	$16, %r9d
    movq	%rdx, %r10
    shrq	$32, %r10
    movq	%rdx, %r11
    shrq	$40, %r11
    movq	%rdx, %rbx
    shrq	$48, %rbx
    movq	%rdx, %r14
    shrq	$56, %r14
    movd	%edx, %xmm0
    pinsrb	$1, %eax, %xmm0
    movl	%edx, %eax
    shrl	$24, %eax
    pinsrb	$2, %r9d, %xmm0
    pinsrb	$3, %eax, %xmm0
    pinsrb	$4, %r10d, %xmm0
    pinsrb	$5, %r11d, %xmm0
    pinsrb	$6, %ebx, %xmm0
    pinsrb	$7, %r14d, %xmm0
    movq	%r8, (%rsi)
    movq	%rdx, 16(%rsi)
    leaq	_load_vector(%rip), %rax
    movb	$32, %r9b
    jmp	LBB3_3
    .p2align	4
LBB3_1:                                 ## %bb.emit_byte.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    movb	%r9b, (%rdi)
    incq	%rdi
LBB3_2:                                 ## %bb.next.backedge.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    movzbl	(%r8), %r9d
    movq	%r8, %rax
    testb	%r9b, %r9b
    je	LBB3_19
LBB3_3:                                 ## %next.88.i
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_15 Depth 2
                                        ##     Child Loop BB3_17 Depth 2
                                        ##     Child Loop BB3_10 Depth 2
    leaq	1(%rax), %r8
    cmpb	$35, %r9b
    jne	LBB3_1
## %bb.4:                               ## %next.94.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    movzbl	(%r8), %r10d
    cmpq	$115, %r10
    jne	LBB3_6
## %bb.5:                               ##   in Loop: Header=BB3_3 Depth=1
    xorl	%r8d, %r8d
    jmp	LBB3_8
    .p2align	4
LBB3_6:                                 ## %next.100.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    leal	-97(%r10), %r11d
    cmpl	$4, %r11d
    jae	LBB3_13
## %bb.7:                               ## %bb.text_argument.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    movq	-776(%rsi,%r10,8), %r8
LBB3_8:                                 ## %bb.text_consumed.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    addq	$2, %rax
    movzbl	(%r8), %r9d
    testb	%r9b, %r9b
    je	LBB3_12
## %bb.9:                               ## %next.136.i.preheader
                                        ##   in Loop: Header=BB3_3 Depth=1
    incq	%r8
    .p2align	4
LBB3_10:                                ## %next.136.i
                                        ##   Parent Loop BB3_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%r9b, (%rdi)
    incq	%rdi
    movzbl	(%r8), %r9d
    incq	%r8
    testb	%r9b, %r9b
    jne	LBB3_10
LBB3_12:                                ##   in Loop: Header=BB3_3 Depth=1
    movq	%rax, %r8
    jmp	LBB3_2
LBB3_13:                                ## %next.106.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    leal	-48(%r10), %r11d
    cmpl	$3, %r11d
    ja	LBB3_1
## %bb.14:                              ## %next.112.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    movq	-384(%rsi,%r10,8), %r9
    leaq	-1(%rdi), %rbx
    movq	%rdi, %r10
    .p2align	4
LBB3_15:                                ## %bb.digit.i.i
                                        ##   Parent Loop BB3_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%rbx, %r8
    movq	%r9, %r11
    shrq	%r11
    movq	%r9, %rbx
    shrq	$2, %rbx
    addq	%r11, %rbx
    movq	%rbx, %r11
    shrq	$4, %r11
    addq	%rbx, %r11
    movq	%r11, %rbx
    shrq	$8, %rbx
    addq	%r11, %rbx
    movq	%rbx, %r14
    shrq	$16, %r14
    addq	%rbx, %r14
    movq	%r14, %r11
    shrq	$32, %r11
    addq	%r14, %r11
    shrq	$3, %r11
    leaq	(%r11,%r11), %rbx
    leaq	(%rbx,%rbx,4), %rbx
    subq	%rbx, %r9
    leal	246(%r9), %ebx
    xorl	%r14d, %r14d
    cmpq	$10, %r9
    setae	%r14b
    cmovbl	%r9d, %ebx
    addb	$48, %bl
    movb	%bl, (%r10)
    incq	%r10
    leaq	1(%r8), %rbx
    addq	%r11, %r14
    movq	%r14, %r9
    jne	LBB3_15
## %bb.16:                              ## %bb.reverse.preheader.i.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    leaq	-1(%r10), %r9
    cmpq	%r9, %rdi
    jae	LBB3_18
    .p2align	4
LBB3_17:                                ## %next.63.i.i
                                        ##   Parent Loop BB3_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rdi), %r9d
    movzbl	1(%r8), %r11d
    movb	%r11b, (%rdi)
    movb	%r9b, 1(%r8)
    incq	%rdi
    cmpq	%r8, %rdi
    leaq	-1(%r8), %r8
    jb	LBB3_17
LBB3_18:                                ## %asmx_append_integer.exit.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    addq	$2, %rax
    movq	%rax, %r8
    movq	%r10, %rdi
    jmp	LBB3_2
LBB3_19:                                ## %asmx_render.exit
    movb	$0, (%rdi)
    cmpq	$1, %rdx
    movq	%rdx, %rax
    adcq	$0, %rax
    xorl	%r8d, %r8d
    leaq	_load_piece(%rip), %r9
    leaq	_load_combine(%rip), %r11
    jmp	LBB3_21
    .p2align	4
LBB3_20:                                ## %bb.advance
                                        ##   in Loop: Header=BB3_21 Depth=1
    movb	$0, (%rdi)
    incq	%r8
    cmpq	%rax, %r8
    je	LBB3_79
LBB3_21:                                ## %bb.lanes
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_24 Depth 2
                                        ##       Child Loop BB3_36 Depth 3
                                        ##       Child Loop BB3_38 Depth 3
                                        ##       Child Loop BB3_31 Depth 3
                                        ##     Child Loop BB3_45 Depth 2
                                        ##       Child Loop BB3_56 Depth 3
                                        ##       Child Loop BB3_58 Depth 3
                                        ##       Child Loop BB3_52 Depth 3
                                        ##     Child Loop BB3_64 Depth 2
                                        ##       Child Loop BB3_75 Depth 3
                                        ##       Child Loop BB3_77 Depth 3
                                        ##       Child Loop BB3_71 Depth 3
    movq	%r8, 8(%rsi)
    movq	%xmm0, 16(%rsi)
    movb	$32, %bpl
    movq	%rdi, %rbx
    movq	%r9, %rdi
    jmp	LBB3_24
    .p2align	4
LBB3_22:                                ## %bb.emit_byte.i42
                                        ##   in Loop: Header=BB3_24 Depth=2
    movb	%bpl, (%rbx)
    incq	%rbx
LBB3_23:                                ## %bb.next.backedge.i45
                                        ##   in Loop: Header=BB3_24 Depth=2
    movzbl	(%r14), %ebp
    movq	%r14, %rdi
    testb	%bpl, %bpl
    je	LBB3_40
LBB3_24:                                ## %next.88.i35
                                        ##   Parent Loop BB3_21 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB3_36 Depth 3
                                        ##       Child Loop BB3_38 Depth 3
                                        ##       Child Loop BB3_31 Depth 3
    leaq	1(%rdi), %r14
    cmpb	$35, %bpl
    jne	LBB3_22
## %bb.25:                              ## %next.94.i53
                                        ##   in Loop: Header=BB3_24 Depth=2
    movzbl	(%r14), %r15d
    cmpq	$115, %r15
    jne	LBB3_27
## %bb.26:                              ##   in Loop: Header=BB3_24 Depth=2
    xorl	%r14d, %r14d
    jmp	LBB3_29
    .p2align	4
LBB3_27:                                ## %next.100.i59
                                        ##   in Loop: Header=BB3_24 Depth=2
    leal	-97(%r15), %r12d
    cmpl	$4, %r12d
    jae	LBB3_34
## %bb.28:                              ## %bb.text_argument.i111
                                        ##   in Loop: Header=BB3_24 Depth=2
    movq	-776(%rsi,%r15,8), %r14
LBB3_29:                                ## %bb.text_consumed.i116
                                        ##   in Loop: Header=BB3_24 Depth=2
    addq	$2, %rdi
    movzbl	(%r14), %ebp
    testb	%bpl, %bpl
    je	LBB3_33
## %bb.30:                              ## %next.136.i123.preheader
                                        ##   in Loop: Header=BB3_24 Depth=2
    incq	%r14
    .p2align	4
LBB3_31:                                ## %next.136.i123
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_24 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bpl, (%rbx)
    incq	%rbx
    movzbl	(%r14), %ebp
    incq	%r14
    testb	%bpl, %bpl
    jne	LBB3_31
LBB3_33:                                ##   in Loop: Header=BB3_24 Depth=2
    movq	%rdi, %r14
    jmp	LBB3_23
LBB3_34:                                ## %next.106.i62
                                        ##   in Loop: Header=BB3_24 Depth=2
    leal	-48(%r15), %r12d
    cmpl	$3, %r12d
    ja	LBB3_22
## %bb.35:                              ## %next.112.i65
                                        ##   in Loop: Header=BB3_24 Depth=2
    movq	-384(%rsi,%r15,8), %r15
    leaq	-1(%rbx), %rbp
    movq	%rbx, %r12
    .p2align	4
LBB3_36:                                ## %bb.digit.i.i70
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_24 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%rbp, %r14
    movq	%r15, %r13
    shrq	%r13
    movq	%r15, %rbp
    shrq	$2, %rbp
    addq	%r13, %rbp
    movq	%rbp, %r13
    shrq	$4, %r13
    addq	%rbp, %r13
    movq	%r13, %rbp
    shrq	$8, %rbp
    addq	%r13, %rbp
    movq	%rbp, %r13
    shrq	$16, %r13
    addq	%rbp, %r13
    movq	%r13, %r10
    shrq	$32, %r10
    addq	%r13, %r10
    shrq	$3, %r10
    leaq	(%r10,%r10), %r13
    leaq	(%r13,%r13,4), %r13
    subq	%r13, %r15
    leal	246(%r15), %ebp
    xorl	%r13d, %r13d
    cmpq	$10, %r15
    setae	%r13b
    cmovbl	%r15d, %ebp
    addb	$48, %bpl
    movb	%bpl, (%r12)
    incq	%r12
    leaq	1(%r14), %rbp
    addq	%r10, %r13
    movq	%r13, %r15
    jne	LBB3_36
## %bb.37:                              ## %bb.reverse.preheader.i.i97
                                        ##   in Loop: Header=BB3_24 Depth=2
    leaq	-1(%r12), %r10
    cmpq	%r10, %rbx
    jae	LBB3_39
    .p2align	4
LBB3_38:                                ## %next.63.i.i101
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_24 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%rbx), %r10d
    movzbl	1(%r14), %ebp
    movb	%bpl, (%rbx)
    movb	%r10b, 1(%r14)
    incq	%rbx
    cmpq	%r14, %rbx
    leaq	-1(%r14), %r14
    jb	LBB3_38
LBB3_39:                                ## %asmx_append_integer.exit.i99
                                        ##   in Loop: Header=BB3_24 Depth=2
    addq	$2, %rdi
    movq	%rdi, %r14
    movq	%r12, %rbx
    jmp	LBB3_23
    .p2align	4
LBB3_40:                                ## %asmx_render.exit134
                                        ##   in Loop: Header=BB3_21 Depth=1
    movb	$0, (%rbx)
    testq	%r8, %r8
    je	LBB3_60
## %bb.41:                              ## %bb.merge
                                        ##   in Loop: Header=BB3_21 Depth=1
    leaq	(,%r8,8), %rcx
    leaq	-1(%r8), %rdi
    movq	%rcx, 16(%rsi)
    movq	%rdi, 24(%rsi)
    movb	$32, %bpl
    movq	%r11, %r14
    .p2align	4
LBB3_45:                                ## %next.88.i235
                                        ##   Parent Loop BB3_21 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB3_56 Depth 3
                                        ##       Child Loop BB3_58 Depth 3
                                        ##       Child Loop BB3_52 Depth 3
    leaq	1(%r14), %r15
    cmpb	$35, %bpl
    jne	LBB3_42
## %bb.46:                              ## %next.94.i253
                                        ##   in Loop: Header=BB3_45 Depth=2
    movzbl	(%r15), %edi
    cmpq	$115, %rdi
    jne	LBB3_48
## %bb.47:                              ##   in Loop: Header=BB3_45 Depth=2
    xorl	%edi, %edi
    jmp	LBB3_50
    .p2align	4
LBB3_48:                                ## %next.100.i259
                                        ##   in Loop: Header=BB3_45 Depth=2
    leal	-97(%rdi), %ecx
    cmpl	$4, %ecx
    jae	LBB3_54
## %bb.49:                              ## %bb.text_argument.i311
                                        ##   in Loop: Header=BB3_45 Depth=2
    movq	-776(%rsi,%rdi,8), %rdi
LBB3_50:                                ## %bb.text_consumed.i316
                                        ##   in Loop: Header=BB3_45 Depth=2
    addq	$2, %r14
    movzbl	(%rdi), %ebp
    testb	%bpl, %bpl
    je	LBB3_53
## %bb.51:                              ## %next.136.i323.preheader
                                        ##   in Loop: Header=BB3_45 Depth=2
    incq	%rdi
    .p2align	4
LBB3_52:                                ## %next.136.i323
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_45 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bpl, (%rbx)
    incq	%rbx
    movzbl	(%rdi), %ebp
    incq	%rdi
    testb	%bpl, %bpl
    jne	LBB3_52
LBB3_53:                                ##   in Loop: Header=BB3_45 Depth=2
    movq	%r14, %r15
    jmp	LBB3_43
LBB3_54:                                ## %next.106.i262
                                        ##   in Loop: Header=BB3_45 Depth=2
    leal	-48(%rdi), %ecx
    cmpl	$3, %ecx
    jbe	LBB3_55
    .p2align	4
LBB3_42:                                ## %bb.emit_byte.i242
                                        ##   in Loop: Header=BB3_45 Depth=2
    movb	%bpl, (%rbx)
    incq	%rbx
LBB3_43:                                ## %bb.next.backedge.i245
                                        ##   in Loop: Header=BB3_45 Depth=2
    movq	%rbx, %rdi
LBB3_44:                                ## %bb.next.backedge.i245
                                        ##   in Loop: Header=BB3_45 Depth=2
    movzbl	(%r15), %ebp
    movq	%rdi, %rbx
    movq	%r15, %r14
    testb	%bpl, %bpl
    jne	LBB3_45
    jmp	LBB3_20
LBB3_55:                                ## %next.112.i265
                                        ##   in Loop: Header=BB3_45 Depth=2
    movq	-384(%rsi,%rdi,8), %r12
    leaq	-1(%rbx), %rbp
    movq	%rbx, %rdi
    .p2align	4
LBB3_56:                                ## %bb.digit.i.i270
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_45 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%rbp, %r15
    movq	%r12, %rcx
    shrq	%rcx
    movq	%r12, %r10
    shrq	$2, %r10
    addq	%rcx, %r10
    movq	%r10, %rcx
    shrq	$4, %rcx
    addq	%r10, %rcx
    movq	%rcx, %r10
    shrq	$8, %r10
    addq	%rcx, %r10
    movq	%r10, %rcx
    shrq	$16, %rcx
    addq	%r10, %rcx
    movq	%rcx, %r13
    shrq	$32, %r13
    addq	%rcx, %r13
    shrq	$3, %r13
    leaq	(%r13,%r13), %rcx
    leaq	(%rcx,%rcx,4), %rcx
    subq	%rcx, %r12
    leal	246(%r12), %ecx
    xorl	%r10d, %r10d
    cmpq	$10, %r12
    setae	%r10b
    cmovbl	%r12d, %ecx
    addb	$48, %cl
    movb	%cl, (%rdi)
    incq	%rdi
    incq	%rbp
    addq	%r13, %r10
    movq	%r10, %r12
    jne	LBB3_56
## %bb.57:                              ## %bb.reverse.preheader.i.i297
                                        ##   in Loop: Header=BB3_45 Depth=2
    leaq	-1(%rdi), %rcx
    cmpq	%rcx, %rbx
    jae	LBB3_59
    .p2align	4
LBB3_58:                                ## %next.63.i.i301
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_45 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%rbx), %ecx
    movzbl	1(%r15), %r10d
    movb	%r10b, (%rbx)
    movb	%cl, 1(%r15)
    incq	%rbx
    cmpq	%r15, %rbx
    leaq	-1(%r15), %r15
    jb	LBB3_58
LBB3_59:                                ## %asmx_append_integer.exit.i299
                                        ##   in Loop: Header=BB3_45 Depth=2
    addq	$2, %r14
    movq	%r14, %r15
    jmp	LBB3_44
    .p2align	4
LBB3_60:                                ## %next.88.i135.preheader
                                        ##   in Loop: Header=BB3_21 Depth=1
    movb	$32, %bpl
    leaq	_load_low(%rip), %r14
    .p2align	4
LBB3_64:                                ## %next.88.i135
                                        ##   Parent Loop BB3_21 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB3_75 Depth 3
                                        ##       Child Loop BB3_77 Depth 3
                                        ##       Child Loop BB3_71 Depth 3
    leaq	1(%r14), %r15
    cmpb	$35, %bpl
    jne	LBB3_61
## %bb.65:                              ## %next.94.i153
                                        ##   in Loop: Header=BB3_64 Depth=2
    movzbl	(%r15), %edi
    cmpq	$115, %rdi
    jne	LBB3_67
## %bb.66:                              ##   in Loop: Header=BB3_64 Depth=2
    xorl	%edi, %edi
    jmp	LBB3_69
    .p2align	4
LBB3_67:                                ## %next.100.i159
                                        ##   in Loop: Header=BB3_64 Depth=2
    leal	-97(%rdi), %r10d
    cmpl	$4, %r10d
    jae	LBB3_73
## %bb.68:                              ## %bb.text_argument.i211
                                        ##   in Loop: Header=BB3_64 Depth=2
    movq	-776(%rsi,%rdi,8), %rdi
LBB3_69:                                ## %bb.text_consumed.i216
                                        ##   in Loop: Header=BB3_64 Depth=2
    addq	$2, %r14
    movzbl	(%rdi), %ebp
    testb	%bpl, %bpl
    je	LBB3_72
## %bb.70:                              ## %next.136.i223.preheader
                                        ##   in Loop: Header=BB3_64 Depth=2
    incq	%rdi
    .p2align	4
LBB3_71:                                ## %next.136.i223
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_64 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bpl, (%rbx)
    incq	%rbx
    movzbl	(%rdi), %ebp
    incq	%rdi
    testb	%bpl, %bpl
    jne	LBB3_71
LBB3_72:                                ##   in Loop: Header=BB3_64 Depth=2
    movq	%r14, %r15
    jmp	LBB3_62
LBB3_73:                                ## %next.106.i162
                                        ##   in Loop: Header=BB3_64 Depth=2
    leal	-48(%rdi), %r10d
    cmpl	$3, %r10d
    jbe	LBB3_74
    .p2align	4
LBB3_61:                                ## %bb.emit_byte.i142
                                        ##   in Loop: Header=BB3_64 Depth=2
    movb	%bpl, (%rbx)
    incq	%rbx
LBB3_62:                                ## %bb.next.backedge.i145
                                        ##   in Loop: Header=BB3_64 Depth=2
    movq	%rbx, %rdi
LBB3_63:                                ## %bb.next.backedge.i145
                                        ##   in Loop: Header=BB3_64 Depth=2
    movzbl	(%r15), %ebp
    movq	%rdi, %rbx
    movq	%r15, %r14
    testb	%bpl, %bpl
    jne	LBB3_64
    jmp	LBB3_20
LBB3_74:                                ## %next.112.i165
                                        ##   in Loop: Header=BB3_64 Depth=2
    movq	-384(%rsi,%rdi,8), %r12
    leaq	-1(%rbx), %rbp
    movq	%rbx, %rdi
    .p2align	4
LBB3_75:                                ## %bb.digit.i.i170
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_64 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%rbp, %r15
    movq	%r12, %r10
    shrq	%r10
    movq	%r12, %r13
    shrq	$2, %r13
    addq	%r10, %r13
    movq	%r13, %r10
    shrq	$4, %r10
    addq	%r13, %r10
    movq	%r10, %r13
    shrq	$8, %r13
    addq	%r10, %r13
    movq	%r13, %r10
    shrq	$16, %r10
    addq	%r13, %r10
    movq	%r10, %r13
    shrq	$32, %r13
    addq	%r10, %r13
    shrq	$3, %r13
    leaq	(%r13,%r13), %r10
    leaq	(%r10,%r10,4), %r10
    subq	%r10, %r12
    leal	246(%r12), %r10d
    xorl	%ecx, %ecx
    cmpq	$10, %r12
    setae	%cl
    cmovbl	%r12d, %r10d
    addb	$48, %r10b
    movb	%r10b, (%rdi)
    incq	%rdi
    incq	%rbp
    addq	%r13, %rcx
    movq	%rcx, %r12
    jne	LBB3_75
## %bb.76:                              ## %bb.reverse.preheader.i.i197
                                        ##   in Loop: Header=BB3_64 Depth=2
    leaq	-1(%rdi), %rcx
    cmpq	%rcx, %rbx
    jae	LBB3_78
    .p2align	4
LBB3_77:                                ## %next.63.i.i201
                                        ##   Parent Loop BB3_21 Depth=1
                                        ##     Parent Loop BB3_64 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%rbx), %ecx
    movzbl	1(%r15), %r10d
    movb	%r10b, (%rbx)
    movb	%cl, 1(%r15)
    incq	%rbx
    cmpq	%r15, %rbx
    leaq	-1(%r15), %r15
    jb	LBB3_77
LBB3_78:                                ## %asmx_append_integer.exit.i199
                                        ##   in Loop: Header=BB3_64 Depth=2
    addq	$2, %r14
    movq	%r14, %r15
    jmp	LBB3_63
LBB3_79:                                ## %next.259
    cmpq	$0, -8(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_99
## %bb.80:                              ## %bb.sign_extend
    shlq	$3, %rdx
    movl	$64, %eax
    subq	%rdx, %rax
    movq	%rax, 16(%rsi)
    leaq	_load_signed(%rip), %rcx
    movb	$32, %r8b
    .p2align	4
LBB3_84:                                ## %next.88.i435
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_95 Depth 2
                                        ##     Child Loop BB3_97 Depth 2
                                        ##     Child Loop BB3_91 Depth 2
    leaq	1(%rcx), %rdx
    cmpb	$35, %r8b
    jne	LBB3_81
## %bb.85:                              ## %next.94.i453
                                        ##   in Loop: Header=BB3_84 Depth=1
    movzbl	(%rdx), %eax
    cmpq	$115, %rax
    jne	LBB3_87
## %bb.86:                              ##   in Loop: Header=BB3_84 Depth=1
    xorl	%eax, %eax
    jmp	LBB3_89
    .p2align	4
LBB3_87:                                ## %next.100.i459
                                        ##   in Loop: Header=BB3_84 Depth=1
    leal	-97(%rax), %r9d
    cmpl	$4, %r9d
    jae	LBB3_93
## %bb.88:                              ## %bb.text_argument.i511
                                        ##   in Loop: Header=BB3_84 Depth=1
    movq	-776(%rsi,%rax,8), %rax
LBB3_89:                                ## %bb.text_consumed.i516
                                        ##   in Loop: Header=BB3_84 Depth=1
    addq	$2, %rcx
    movzbl	(%rax), %edx
    testb	%dl, %dl
    je	LBB3_92
## %bb.90:                              ## %next.136.i523.preheader
                                        ##   in Loop: Header=BB3_84 Depth=1
    incq	%rax
    .p2align	4
LBB3_91:                                ## %next.136.i523
                                        ##   Parent Loop BB3_84 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%dl, (%rdi)
    incq	%rdi
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB3_91
LBB3_92:                                ##   in Loop: Header=BB3_84 Depth=1
    movq	%rcx, %rdx
    jmp	LBB3_82
LBB3_93:                                ## %next.106.i462
                                        ##   in Loop: Header=BB3_84 Depth=1
    leal	-48(%rax), %r9d
    cmpl	$3, %r9d
    jbe	LBB3_94
    .p2align	4
LBB3_81:                                ## %bb.emit_byte.i442
                                        ##   in Loop: Header=BB3_84 Depth=1
    movb	%r8b, (%rdi)
    incq	%rdi
LBB3_82:                                ## %bb.next.backedge.i445
                                        ##   in Loop: Header=BB3_84 Depth=1
    movq	%rdi, %rax
LBB3_83:                                ## %bb.next.backedge.i445
                                        ##   in Loop: Header=BB3_84 Depth=1
    movzbl	(%rdx), %r8d
    movq	%rax, %rdi
    movq	%rdx, %rcx
    testb	%r8b, %r8b
    jne	LBB3_84
    jmp	LBB3_118
LBB3_94:                                ## %next.112.i465
                                        ##   in Loop: Header=BB3_84 Depth=1
    movq	-384(%rsi,%rax,8), %r8
    leaq	-1(%rdi), %r10
    movq	%rdi, %rax
    .p2align	4
LBB3_95:                                ## %bb.digit.i.i470
                                        ##   Parent Loop BB3_84 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r10, %rdx
    movq	%r8, %r9
    shrq	%r9
    movq	%r8, %r10
    shrq	$2, %r10
    addq	%r9, %r10
    movq	%r10, %r9
    shrq	$4, %r9
    addq	%r10, %r9
    movq	%r9, %r10
    shrq	$8, %r10
    addq	%r9, %r10
    movq	%r10, %r11
    shrq	$16, %r11
    addq	%r10, %r11
    movq	%r11, %r9
    shrq	$32, %r9
    addq	%r11, %r9
    shrq	$3, %r9
    leaq	(%r9,%r9), %r10
    leaq	(%r10,%r10,4), %r10
    subq	%r10, %r8
    leal	246(%r8), %r10d
    xorl	%r11d, %r11d
    cmpq	$10, %r8
    setae	%r11b
    cmovbl	%r8d, %r10d
    addb	$48, %r10b
    movb	%r10b, (%rax)
    incq	%rax
    leaq	1(%rdx), %r10
    addq	%r9, %r11
    movq	%r11, %r8
    jne	LBB3_95
## %bb.96:                              ## %bb.reverse.preheader.i.i497
                                        ##   in Loop: Header=BB3_84 Depth=1
    leaq	-1(%rax), %r8
    cmpq	%r8, %rdi
    jae	LBB3_98
    .p2align	4
LBB3_97:                                ## %next.63.i.i501
                                        ##   Parent Loop BB3_84 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rdi), %r8d
    movzbl	1(%rdx), %r9d
    movb	%r9b, (%rdi)
    movb	%r8b, 1(%rdx)
    incq	%rdi
    cmpq	%rdx, %rdi
    leaq	-1(%rdx), %rdx
    jb	LBB3_97
LBB3_98:                                ## %asmx_append_integer.exit.i499
                                        ##   in Loop: Header=BB3_84 Depth=1
    addq	$2, %rcx
    movq	%rcx, %rdx
    jmp	LBB3_83
LBB3_99:                                ## %next.88.i335.preheader
    leaq	_load_result(%rip), %rcx
    movb	$32, %r8b
    .p2align	4
LBB3_103:                               ## %next.88.i335
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB3_114 Depth 2
                                        ##     Child Loop BB3_116 Depth 2
                                        ##     Child Loop BB3_110 Depth 2
    leaq	1(%rcx), %rdx
    cmpb	$35, %r8b
    jne	LBB3_100
## %bb.104:                             ## %next.94.i353
                                        ##   in Loop: Header=BB3_103 Depth=1
    movzbl	(%rdx), %eax
    cmpq	$115, %rax
    jne	LBB3_106
## %bb.105:                             ##   in Loop: Header=BB3_103 Depth=1
    xorl	%eax, %eax
    jmp	LBB3_108
    .p2align	4
LBB3_106:                               ## %next.100.i359
                                        ##   in Loop: Header=BB3_103 Depth=1
    leal	-97(%rax), %r9d
    cmpl	$4, %r9d
    jae	LBB3_112
## %bb.107:                             ## %bb.text_argument.i411
                                        ##   in Loop: Header=BB3_103 Depth=1
    movq	-776(%rsi,%rax,8), %rax
LBB3_108:                               ## %bb.text_consumed.i416
                                        ##   in Loop: Header=BB3_103 Depth=1
    addq	$2, %rcx
    movzbl	(%rax), %edx
    testb	%dl, %dl
    je	LBB3_111
## %bb.109:                             ## %next.136.i423.preheader
                                        ##   in Loop: Header=BB3_103 Depth=1
    incq	%rax
    .p2align	4
LBB3_110:                               ## %next.136.i423
                                        ##   Parent Loop BB3_103 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%dl, (%rdi)
    incq	%rdi
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB3_110
LBB3_111:                               ##   in Loop: Header=BB3_103 Depth=1
    movq	%rcx, %rdx
    jmp	LBB3_101
LBB3_112:                               ## %next.106.i362
                                        ##   in Loop: Header=BB3_103 Depth=1
    leal	-48(%rax), %r9d
    cmpl	$3, %r9d
    jbe	LBB3_113
    .p2align	4
LBB3_100:                               ## %bb.emit_byte.i342
                                        ##   in Loop: Header=BB3_103 Depth=1
    movb	%r8b, (%rdi)
    incq	%rdi
LBB3_101:                               ## %bb.next.backedge.i345
                                        ##   in Loop: Header=BB3_103 Depth=1
    movq	%rdi, %rax
LBB3_102:                               ## %bb.next.backedge.i345
                                        ##   in Loop: Header=BB3_103 Depth=1
    movzbl	(%rdx), %r8d
    movq	%rax, %rdi
    movq	%rdx, %rcx
    testb	%r8b, %r8b
    jne	LBB3_103
    jmp	LBB3_118
LBB3_113:                               ## %next.112.i365
                                        ##   in Loop: Header=BB3_103 Depth=1
    movq	-384(%rsi,%rax,8), %r8
    leaq	-1(%rdi), %r10
    movq	%rdi, %rax
    .p2align	4
LBB3_114:                               ## %bb.digit.i.i370
                                        ##   Parent Loop BB3_103 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r10, %rdx
    movq	%r8, %r9
    shrq	%r9
    movq	%r8, %r10
    shrq	$2, %r10
    addq	%r9, %r10
    movq	%r10, %r9
    shrq	$4, %r9
    addq	%r10, %r9
    movq	%r9, %r10
    shrq	$8, %r10
    addq	%r9, %r10
    movq	%r10, %r11
    shrq	$16, %r11
    addq	%r10, %r11
    movq	%r11, %r9
    shrq	$32, %r9
    addq	%r11, %r9
    shrq	$3, %r9
    leaq	(%r9,%r9), %r10
    leaq	(%r10,%r10,4), %r10
    subq	%r10, %r8
    leal	246(%r8), %r10d
    xorl	%r11d, %r11d
    cmpq	$10, %r8
    setae	%r11b
    cmovbl	%r8d, %r10d
    addb	$48, %r10b
    movb	%r10b, (%rax)
    incq	%rax
    leaq	1(%rdx), %r10
    addq	%r9, %r11
    movq	%r11, %r8
    jne	LBB3_114
## %bb.115:                             ## %bb.reverse.preheader.i.i397
                                        ##   in Loop: Header=BB3_103 Depth=1
    leaq	-1(%rax), %r8
    cmpq	%r8, %rdi
    jae	LBB3_117
    .p2align	4
LBB3_116:                               ## %next.63.i.i401
                                        ##   Parent Loop BB3_103 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rdi), %r8d
    movzbl	1(%rdx), %r9d
    movb	%r9b, (%rdi)
    movb	%r8b, 1(%rdx)
    incq	%rdi
    cmpq	%rdx, %rdi
    leaq	-1(%rdx), %rdx
    jb	LBB3_116
LBB3_117:                               ## %asmx_append_integer.exit.i399
                                        ##   in Loop: Header=BB3_103 Depth=1
    addq	$2, %rcx
    movq	%rcx, %rdx
    jmp	LBB3_102
LBB3_118:                               ## %common.ret
    movb	$0, (%rax)
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
    .globl	_asmx_render_store              ## -- Begin function asmx_render_store
    .p2align	4
_asmx_render_store:                     ## @asmx_render_store
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rdi, %rax
    movl	%edx, %edi
    shrl	$8, %edi
    movl	%edx, %r9d
    shrl	$16, %r9d
    movq	%rdx, %r10
    shrq	$32, %r10
    movq	%rdx, %r11
    shrq	$40, %r11
    movq	%rdx, %rbx
    shrq	$48, %rbx
    movq	%rdx, %r14
    shrq	$56, %r14
    movd	%edx, %xmm0
    pinsrb	$1, %edi, %xmm0
    movl	%edx, %edi
    shrl	$24, %edi
    pinsrb	$2, %r9d, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r10d, %xmm0
    pinsrb	$5, %r11d, %xmm0
    pinsrb	$6, %ebx, %xmm0
    pinsrb	$7, %r14d, %xmm0
    movq	%rcx, (%rsi)
    cmpq	$1, %rdx
    adcq	$0, %rdx
    xorl	%ecx, %ecx
    leaq	_store_piece(%rip), %rdi
    leaq	_store_insert(%rip), %r10
    jmp	LBB4_2
    .p2align	4
LBB4_1:                                 ## %bb.advance
                                        ##   in Loop: Header=BB4_2 Depth=1
    movb	$0, (%rax)
    incq	%rcx
    cmpq	%rdx, %rcx
    je	LBB4_59
LBB4_2:                                 ## %bb.lanes
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB4_5 Depth 2
                                        ##       Child Loop BB4_16 Depth 3
                                        ##       Child Loop BB4_18 Depth 3
                                        ##       Child Loop BB4_11 Depth 3
                                        ##     Child Loop BB4_25 Depth 2
                                        ##       Child Loop BB4_36 Depth 3
                                        ##       Child Loop BB4_38 Depth 3
                                        ##       Child Loop BB4_32 Depth 3
                                        ##     Child Loop BB4_44 Depth 2
                                        ##       Child Loop BB4_55 Depth 3
                                        ##       Child Loop BB4_57 Depth 3
                                        ##       Child Loop BB4_51 Depth 3
    movq	%rcx, 8(%rsi)
    leaq	(,%rcx,8), %r11
    movq	%r11, 16(%rsi)
    movb	$32, %bpl
    movq	%rax, %r11
    movq	%rdi, %rax
    jmp	LBB4_5
    .p2align	4
LBB4_3:                                 ## %bb.emit_byte.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    movb	%bpl, (%r11)
    incq	%r11
LBB4_4:                                 ## %bb.next.backedge.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    movzbl	(%rbx), %ebp
    movq	%rbx, %rax
    testb	%bpl, %bpl
    je	LBB4_20
LBB4_5:                                 ## %next.88.i
                                        ##   Parent Loop BB4_2 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB4_16 Depth 3
                                        ##       Child Loop BB4_18 Depth 3
                                        ##       Child Loop BB4_11 Depth 3
    leaq	1(%rax), %rbx
    cmpb	$35, %bpl
    jne	LBB4_3
## %bb.6:                               ## %next.94.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    movzbl	(%rbx), %r15d
    movq	%r8, %r14
    cmpq	$115, %r15
    je	LBB4_9
## %bb.7:                               ## %next.100.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    leal	-97(%r15), %r14d
    cmpl	$4, %r14d
    jae	LBB4_14
## %bb.8:                               ## %bb.text_argument.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    movq	-776(%rsi,%r15,8), %r14
LBB4_9:                                 ## %bb.text_consumed.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    addq	$2, %rax
    movzbl	(%r14), %ebx
    testb	%bl, %bl
    je	LBB4_13
## %bb.10:                              ## %next.136.i.preheader
                                        ##   in Loop: Header=BB4_5 Depth=2
    incq	%r14
    .p2align	4
LBB4_11:                                ## %next.136.i
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_5 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bl, (%r11)
    incq	%r11
    movzbl	(%r14), %ebx
    incq	%r14
    testb	%bl, %bl
    jne	LBB4_11
LBB4_13:                                ##   in Loop: Header=BB4_5 Depth=2
    movq	%rax, %rbx
    jmp	LBB4_4
LBB4_14:                                ## %next.106.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    leal	-48(%r15), %r14d
    cmpl	$3, %r14d
    ja	LBB4_3
## %bb.15:                              ## %next.112.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    movq	-384(%rsi,%r15,8), %r14
    leaq	-1(%r11), %r13
    movq	%r11, %r15
    .p2align	4
LBB4_16:                                ## %bb.digit.i.i
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_5 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%r13, %rbx
    movq	%r14, %r12
    shrq	%r12
    movq	%r14, %r13
    shrq	$2, %r13
    addq	%r12, %r13
    movq	%r13, %r12
    shrq	$4, %r12
    addq	%r13, %r12
    movq	%r12, %r13
    shrq	$8, %r13
    addq	%r12, %r13
    movq	%r13, %rbp
    shrq	$16, %rbp
    addq	%r13, %rbp
    movq	%rbp, %r12
    shrq	$32, %r12
    addq	%rbp, %r12
    shrq	$3, %r12
    leaq	(%r12,%r12), %r13
    leaq	(%r13,%r13,4), %r13
    subq	%r13, %r14
    leal	246(%r14), %ebp
    xorl	%r9d, %r9d
    cmpq	$10, %r14
    setae	%r9b
    cmovbl	%r14d, %ebp
    addb	$48, %bpl
    movb	%bpl, (%r15)
    incq	%r15
    leaq	1(%rbx), %r13
    addq	%r12, %r9
    movq	%r9, %r14
    jne	LBB4_16
## %bb.17:                              ## %bb.reverse.preheader.i.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    leaq	-1(%r15), %r9
    cmpq	%r9, %r11
    jae	LBB4_19
    .p2align	4
LBB4_18:                                ## %next.63.i.i
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_5 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%r11), %r9d
    movzbl	1(%rbx), %ebp
    movb	%bpl, (%r11)
    movb	%r9b, 1(%rbx)
    incq	%r11
    cmpq	%rbx, %r11
    leaq	-1(%rbx), %rbx
    jb	LBB4_18
LBB4_19:                                ## %asmx_append_integer.exit.i
                                        ##   in Loop: Header=BB4_5 Depth=2
    addq	$2, %rax
    movq	%rax, %rbx
    movq	%r15, %r11
    jmp	LBB4_4
    .p2align	4
LBB4_20:                                ## %asmx_render.exit
                                        ##   in Loop: Header=BB4_2 Depth=1
    movb	$0, (%r11)
    movq	%xmm0, 16(%rsi)
    testq	%rcx, %rcx
    je	LBB4_40
## %bb.21:                              ## %bb.append
                                        ##   in Loop: Header=BB4_2 Depth=1
    leaq	-1(%rcx), %rax
    movq	%rax, 24(%rsi)
    movb	$32, %bpl
    movq	%r10, %rbx
    .p2align	4
LBB4_25:                                ## %next.88.i122
                                        ##   Parent Loop BB4_2 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB4_36 Depth 3
                                        ##       Child Loop BB4_38 Depth 3
                                        ##       Child Loop BB4_32 Depth 3
    leaq	1(%rbx), %r14
    cmpb	$35, %bpl
    jne	LBB4_22
## %bb.26:                              ## %next.94.i140
                                        ##   in Loop: Header=BB4_25 Depth=2
    movzbl	(%r14), %eax
    cmpq	$115, %rax
    jne	LBB4_28
## %bb.27:                              ##   in Loop: Header=BB4_25 Depth=2
    xorl	%eax, %eax
    jmp	LBB4_30
    .p2align	4
LBB4_28:                                ## %next.100.i146
                                        ##   in Loop: Header=BB4_25 Depth=2
    leal	-97(%rax), %r9d
    cmpl	$4, %r9d
    jae	LBB4_34
## %bb.29:                              ## %bb.text_argument.i198
                                        ##   in Loop: Header=BB4_25 Depth=2
    movq	-776(%rsi,%rax,8), %rax
LBB4_30:                                ## %bb.text_consumed.i203
                                        ##   in Loop: Header=BB4_25 Depth=2
    addq	$2, %rbx
    movzbl	(%rax), %ebp
    testb	%bpl, %bpl
    je	LBB4_33
## %bb.31:                              ## %next.136.i210.preheader
                                        ##   in Loop: Header=BB4_25 Depth=2
    incq	%rax
    .p2align	4
LBB4_32:                                ## %next.136.i210
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_25 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bpl, (%r11)
    incq	%r11
    movzbl	(%rax), %ebp
    incq	%rax
    testb	%bpl, %bpl
    jne	LBB4_32
LBB4_33:                                ##   in Loop: Header=BB4_25 Depth=2
    movq	%rbx, %r14
    jmp	LBB4_23
LBB4_34:                                ## %next.106.i149
                                        ##   in Loop: Header=BB4_25 Depth=2
    leal	-48(%rax), %r9d
    cmpl	$3, %r9d
    jbe	LBB4_35
    .p2align	4
LBB4_22:                                ## %bb.emit_byte.i129
                                        ##   in Loop: Header=BB4_25 Depth=2
    movb	%bpl, (%r11)
    incq	%r11
LBB4_23:                                ## %bb.next.backedge.i132
                                        ##   in Loop: Header=BB4_25 Depth=2
    movq	%r11, %rax
LBB4_24:                                ## %bb.next.backedge.i132
                                        ##   in Loop: Header=BB4_25 Depth=2
    movzbl	(%r14), %ebp
    movq	%rax, %r11
    movq	%r14, %rbx
    testb	%bpl, %bpl
    jne	LBB4_25
    jmp	LBB4_1
LBB4_35:                                ## %next.112.i152
                                        ##   in Loop: Header=BB4_25 Depth=2
    movq	-384(%rsi,%rax,8), %r15
    leaq	-1(%r11), %r13
    movq	%r11, %rax
    .p2align	4
LBB4_36:                                ## %bb.digit.i.i157
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_25 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%r13, %r14
    movq	%r15, %r9
    shrq	%r9
    movq	%r15, %r12
    shrq	$2, %r12
    addq	%r9, %r12
    movq	%r12, %r9
    shrq	$4, %r9
    addq	%r12, %r9
    movq	%r9, %r12
    shrq	$8, %r12
    addq	%r9, %r12
    movq	%r12, %r9
    shrq	$16, %r9
    addq	%r12, %r9
    movq	%r9, %r12
    shrq	$32, %r12
    addq	%r9, %r12
    shrq	$3, %r12
    leaq	(%r12,%r12), %r9
    leaq	(%r9,%r9,4), %r9
    subq	%r9, %r15
    leal	246(%r15), %r9d
    xorl	%ebp, %ebp
    cmpq	$10, %r15
    setae	%bpl
    cmovbl	%r15d, %r9d
    addb	$48, %r9b
    movb	%r9b, (%rax)
    incq	%rax
    incq	%r13
    addq	%r12, %rbp
    movq	%rbp, %r15
    jne	LBB4_36
## %bb.37:                              ## %bb.reverse.preheader.i.i184
                                        ##   in Loop: Header=BB4_25 Depth=2
    leaq	-1(%rax), %r9
    cmpq	%r9, %r11
    jae	LBB4_39
    .p2align	4
LBB4_38:                                ## %next.63.i.i188
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_25 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%r11), %r9d
    movzbl	1(%r14), %ebp
    movb	%bpl, (%r11)
    movb	%r9b, 1(%r14)
    incq	%r11
    cmpq	%r14, %r11
    leaq	-1(%r14), %r14
    jb	LBB4_38
LBB4_39:                                ## %asmx_append_integer.exit.i186
                                        ##   in Loop: Header=BB4_25 Depth=2
    addq	$2, %rbx
    movq	%rbx, %r14
    jmp	LBB4_24
    .p2align	4
LBB4_40:                                ## %next.88.i22.preheader
                                        ##   in Loop: Header=BB4_2 Depth=1
    movb	$32, %bpl
    leaq	_store_low(%rip), %rbx
    .p2align	4
LBB4_44:                                ## %next.88.i22
                                        ##   Parent Loop BB4_2 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB4_55 Depth 3
                                        ##       Child Loop BB4_57 Depth 3
                                        ##       Child Loop BB4_51 Depth 3
    leaq	1(%rbx), %r14
    cmpb	$35, %bpl
    jne	LBB4_41
## %bb.45:                              ## %next.94.i40
                                        ##   in Loop: Header=BB4_44 Depth=2
    movzbl	(%r14), %eax
    cmpq	$115, %rax
    jne	LBB4_47
## %bb.46:                              ##   in Loop: Header=BB4_44 Depth=2
    xorl	%eax, %eax
    jmp	LBB4_49
    .p2align	4
LBB4_47:                                ## %next.100.i46
                                        ##   in Loop: Header=BB4_44 Depth=2
    leal	-97(%rax), %r9d
    cmpl	$4, %r9d
    jae	LBB4_53
## %bb.48:                              ## %bb.text_argument.i98
                                        ##   in Loop: Header=BB4_44 Depth=2
    movq	-776(%rsi,%rax,8), %rax
LBB4_49:                                ## %bb.text_consumed.i103
                                        ##   in Loop: Header=BB4_44 Depth=2
    addq	$2, %rbx
    movzbl	(%rax), %ebp
    testb	%bpl, %bpl
    je	LBB4_52
## %bb.50:                              ## %next.136.i110.preheader
                                        ##   in Loop: Header=BB4_44 Depth=2
    incq	%rax
    .p2align	4
LBB4_51:                                ## %next.136.i110
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_44 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movb	%bpl, (%r11)
    incq	%r11
    movzbl	(%rax), %ebp
    incq	%rax
    testb	%bpl, %bpl
    jne	LBB4_51
LBB4_52:                                ##   in Loop: Header=BB4_44 Depth=2
    movq	%rbx, %r14
    jmp	LBB4_42
LBB4_53:                                ## %next.106.i49
                                        ##   in Loop: Header=BB4_44 Depth=2
    leal	-48(%rax), %r9d
    cmpl	$3, %r9d
    jbe	LBB4_54
    .p2align	4
LBB4_41:                                ## %bb.emit_byte.i29
                                        ##   in Loop: Header=BB4_44 Depth=2
    movb	%bpl, (%r11)
    incq	%r11
LBB4_42:                                ## %bb.next.backedge.i32
                                        ##   in Loop: Header=BB4_44 Depth=2
    movq	%r11, %rax
LBB4_43:                                ## %bb.next.backedge.i32
                                        ##   in Loop: Header=BB4_44 Depth=2
    movzbl	(%r14), %ebp
    movq	%rax, %r11
    movq	%r14, %rbx
    testb	%bpl, %bpl
    jne	LBB4_44
    jmp	LBB4_1
LBB4_54:                                ## %next.112.i52
                                        ##   in Loop: Header=BB4_44 Depth=2
    movq	-384(%rsi,%rax,8), %r15
    leaq	-1(%r11), %r13
    movq	%r11, %rax
    .p2align	4
LBB4_55:                                ## %bb.digit.i.i57
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_44 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%r13, %r14
    movq	%r15, %r9
    shrq	%r9
    movq	%r15, %r12
    shrq	$2, %r12
    addq	%r9, %r12
    movq	%r12, %r9
    shrq	$4, %r9
    addq	%r12, %r9
    movq	%r9, %r12
    shrq	$8, %r12
    addq	%r9, %r12
    movq	%r12, %r9
    shrq	$16, %r9
    addq	%r12, %r9
    movq	%r9, %r12
    shrq	$32, %r12
    addq	%r9, %r12
    shrq	$3, %r12
    leaq	(%r12,%r12), %r9
    leaq	(%r9,%r9,4), %r9
    subq	%r9, %r15
    leal	246(%r15), %r9d
    xorl	%ebp, %ebp
    cmpq	$10, %r15
    setae	%bpl
    cmovbl	%r15d, %r9d
    addb	$48, %r9b
    movb	%r9b, (%rax)
    incq	%rax
    incq	%r13
    addq	%r12, %rbp
    movq	%rbp, %r15
    jne	LBB4_55
## %bb.56:                              ## %bb.reverse.preheader.i.i84
                                        ##   in Loop: Header=BB4_44 Depth=2
    leaq	-1(%rax), %r9
    cmpq	%r9, %r11
    jae	LBB4_58
    .p2align	4
LBB4_57:                                ## %next.63.i.i88
                                        ##   Parent Loop BB4_2 Depth=1
                                        ##     Parent Loop BB4_44 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movzbl	(%r11), %r9d
    movzbl	1(%r14), %ebp
    movb	%bpl, (%r11)
    movb	%r9b, 1(%r14)
    incq	%r11
    cmpq	%r14, %r11
    leaq	-1(%r14), %r14
    jb	LBB4_57
LBB4_58:                                ## %asmx_append_integer.exit.i86
                                        ##   in Loop: Header=BB4_44 Depth=2
    addq	$2, %rbx
    movq	%rbx, %r14
    jmp	LBB4_43
LBB4_59:                                ## %next.88.i222.preheader
    leaq	_store_vector(%rip), %rcx
    movb	$32, %dil
    jmp	LBB4_62
    .p2align	4
LBB4_60:                                ## %bb.emit_byte.i229
                                        ##   in Loop: Header=BB4_62 Depth=1
    movb	%dil, (%rax)
    incq	%rax
LBB4_61:                                ## %bb.next.backedge.i232
                                        ##   in Loop: Header=BB4_62 Depth=1
    movzbl	(%rdx), %edi
    movq	%rdx, %rcx
    testb	%dil, %dil
    je	LBB4_78
LBB4_62:                                ## %next.88.i222
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB4_74 Depth 2
                                        ##     Child Loop BB4_76 Depth 2
                                        ##     Child Loop BB4_69 Depth 2
    leaq	1(%rcx), %rdx
    cmpb	$35, %dil
    jne	LBB4_60
## %bb.63:                              ## %next.94.i240
                                        ##   in Loop: Header=BB4_62 Depth=1
    movzbl	(%rdx), %r8d
    cmpq	$115, %r8
    jne	LBB4_65
## %bb.64:                              ##   in Loop: Header=BB4_62 Depth=1
    xorl	%edx, %edx
    jmp	LBB4_67
    .p2align	4
LBB4_65:                                ## %next.100.i246
                                        ##   in Loop: Header=BB4_62 Depth=1
    leal	-97(%r8), %r9d
    cmpl	$4, %r9d
    jae	LBB4_72
## %bb.66:                              ## %bb.text_argument.i298
                                        ##   in Loop: Header=BB4_62 Depth=1
    movq	-776(%rsi,%r8,8), %rdx
LBB4_67:                                ## %bb.text_consumed.i303
                                        ##   in Loop: Header=BB4_62 Depth=1
    addq	$2, %rcx
    movzbl	(%rdx), %edi
    testb	%dil, %dil
    je	LBB4_71
## %bb.68:                              ## %next.136.i310.preheader
                                        ##   in Loop: Header=BB4_62 Depth=1
    incq	%rdx
    .p2align	4
LBB4_69:                                ## %next.136.i310
                                        ##   Parent Loop BB4_62 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movb	%dil, (%rax)
    incq	%rax
    movzbl	(%rdx), %edi
    incq	%rdx
    testb	%dil, %dil
    jne	LBB4_69
LBB4_71:                                ##   in Loop: Header=BB4_62 Depth=1
    movq	%rcx, %rdx
    jmp	LBB4_61
LBB4_72:                                ## %next.106.i249
                                        ##   in Loop: Header=BB4_62 Depth=1
    leal	-48(%r8), %r9d
    cmpl	$3, %r9d
    ja	LBB4_60
## %bb.73:                              ## %next.112.i252
                                        ##   in Loop: Header=BB4_62 Depth=1
    movq	-384(%rsi,%r8,8), %rdi
    leaq	-1(%rax), %r10
    movq	%rax, %r8
    .p2align	4
LBB4_74:                                ## %bb.digit.i.i257
                                        ##   Parent Loop BB4_62 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r10, %rdx
    movq	%rdi, %r9
    shrq	%r9
    movq	%rdi, %r10
    shrq	$2, %r10
    addq	%r9, %r10
    movq	%r10, %r9
    shrq	$4, %r9
    addq	%r10, %r9
    movq	%r9, %r10
    shrq	$8, %r10
    addq	%r9, %r10
    movq	%r10, %r11
    shrq	$16, %r11
    addq	%r10, %r11
    movq	%r11, %r9
    shrq	$32, %r9
    addq	%r11, %r9
    shrq	$3, %r9
    leaq	(%r9,%r9), %r10
    leaq	(%r10,%r10,4), %r10
    subq	%r10, %rdi
    leal	246(%rdi), %r10d
    xorl	%r11d, %r11d
    cmpq	$10, %rdi
    setae	%r11b
    cmovbl	%edi, %r10d
    addb	$48, %r10b
    movb	%r10b, (%r8)
    incq	%r8
    leaq	1(%rdx), %r10
    addq	%r9, %r11
    movq	%r11, %rdi
    jne	LBB4_74
## %bb.75:                              ## %bb.reverse.preheader.i.i284
                                        ##   in Loop: Header=BB4_62 Depth=1
    leaq	-1(%r8), %rdi
    cmpq	%rdi, %rax
    jae	LBB4_77
    .p2align	4
LBB4_76:                                ## %next.63.i.i288
                                        ##   Parent Loop BB4_62 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%rax), %edi
    movzbl	1(%rdx), %r9d
    movb	%r9b, (%rax)
    movb	%dil, 1(%rdx)
    incq	%rax
    cmpq	%rdx, %rax
    leaq	-1(%rdx), %rdx
    jb	LBB4_76
LBB4_77:                                ## %asmx_append_integer.exit.i286
                                        ##   in Loop: Header=BB4_62 Depth=1
    addq	$2, %rcx
    movq	%rcx, %rdx
    movq	%r8, %rax
    jmp	LBB4_61
LBB4_78:                                ## %asmx_render.exit321
    movb	$0, (%rax)
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_load_vector                    ## @load_vector
_load_vector:
    .asciz	"  %bytes.#0 = load <#2 x i8>, ptr %ptr.#0, align 1\n"

    .globl	_load_piece                     ## @load_piece
_load_piece:
    .asciz	"  %piece.#0.#1 = extractelement <#2 x i8> %bytes.#0, i32 #1\n"

    .globl	_load_low                       ## @load_low
_load_low:
    .asciz	"  %acc.#0.0 = zext i8 %piece.#0.0 to i64\n"

    .globl	_load_combine                   ## @load_combine
_load_combine:
    .asciz	"  %part.#0.#1 = zext i8 %piece.#0.#1 to i64\n  %shift.#0.#1 = shl i64 %part.#0.#1, #2\n  %acc.#0.#1 = or i64 %acc.#0.#3, %shift.#0.#1\n"

    .globl	_load_result                    ## @load_result
_load_result:
    .asciz	"  %r.#0 = add i64 %acc.#0.#1, 0\n"

    .globl	_load_signed                    ## @load_signed
_load_signed:
    .asciz	"  %sign.#0 = shl i64 %acc.#0.#1, #2\n  %r.#0 = ashr i64 %sign.#0, #2\n"

    .globl	_store_piece                    ## @store_piece
_store_piece:
    .asciz	"  %shift.#0.#1 = lshr i64 #s, #2\n  %piece.#0.#1 = trunc i64 %shift.#0.#1 to i8\n"

    .globl	_store_low                      ## @store_low
_store_low:
    .asciz	"  %vec.#0.0 = insertelement <#2 x i8> poison, i8 %piece.#0.0, i32 0\n"

    .globl	_store_insert                   ## @store_insert
_store_insert:
    .asciz	"  %vec.#0.#1 = insertelement <#2 x i8> %vec.#0.#3, i8 %piece.#0.#1, i32 #1\n"

    .globl	_store_vector                   ## @store_vector
_store_vector:
    .asciz	"  store <#2 x i8> %vec.#0.#1, ptr %ptr.#0, align 1\n"

    .globl	_cast_in_u64                    ## @cast_in_u64
_cast_in_u64:
    .asciz	"  %r.#0 = add i64 #s, 0\n"

    .globl	_cast_in_u32                    ## @cast_in_u32
_cast_in_u32:
    .asciz	"  %r.#0 = zext i32 #s to i64\n"

    .globl	_cast_in_ptr                    ## @cast_in_ptr
_cast_in_ptr:
    .asciz	"  %r.#0 = ptrtoint ptr #s to i64\n"

    .globl	_cast_in_f32                    ## @cast_in_f32
_cast_in_f32:
    .asciz	"  %bits.#0 = bitcast float #s to i32\n  %r.#0 = zext i32 %bits.#0 to i64\n"

    .globl	_cast_in_f64                    ## @cast_in_f64
_cast_in_f64:
    .asciz	"  %r.#0 = bitcast double #s to i64\n"

    .globl	_cast_out_u64                   ## @cast_out_u64
_cast_out_u64:
    .asciz	"  %out.#0 = add i64 #s, 0\n"

    .globl	_cast_out_u32                   ## @cast_out_u32
_cast_out_u32:
    .asciz	"  %out.#0 = trunc i64 #s to i32\n"

    .globl	_cast_out_ptr                   ## @cast_out_ptr
_cast_out_ptr:
    .asciz	"  %out.#0 = inttoptr i64 #s to ptr\n"

    .globl	_cast_out_f32                   ## @cast_out_f32
_cast_out_f32:
    .asciz	"  %outbits.#0 = trunc i64 #s to i32\n  %out.#0 = bitcast i32 %outbits.#0 to float\n"

    .globl	_cast_out_f64                   ## @cast_out_f64
_cast_out_f64:
    .asciz	"  %out.#0 = bitcast i64 #s to double\n"

.subsections_via_symbols
