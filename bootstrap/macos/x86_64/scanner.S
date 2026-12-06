    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_scan_line                 ## -- Begin function asmx_scan_line
    .p2align	4
_asmx_scan_line:                        ## @asmx_scan_line
## %bb.0:                               ## %entry
    xorl	%r8d, %r8d
    jmp	_asmx_scan_mode                 ## TAILCALL
                                        ## -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ## -- Begin function asmx_scan_mode
LCPI1_0:
    .byte	40                              ## 0x28
    .byte	91                              ## 0x5b
    .byte	93                              ## 0x5d
    .byte	41                              ## 0x29
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
    .space	1
LCPI1_1:
    .byte	40                              ## 0x28
    .byte	91                              ## 0x5b
    .byte	93                              ## 0x5d
    .byte	41                              ## 0x29
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .byte	0                               ## 0x0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_scan_mode
    .p2align	4
_asmx_scan_mode:                        ## @asmx_scan_mode
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, -8(%rsp)                  ## 8-byte Spill
    movq	$-1, %rax
    cmpq	$4000, %rsi                     ## imm = 0xFA0
    ja	LBB1_49
## %bb.1:                               ## %bb.scan.preheader
    testq	%rsi, %rsi
    je	LBB1_41
## %bb.2:                               ## %next.29.lr.ph
    movq	%rsi, -16(%rsp)                 ## 8-byte Spill
    movq	%rsi, %r9
    negq	%r9
    movl	$1, %r10d
    xorl	%ebx, %ebx
    movd	LCPI1_1(%rip), %xmm0            ## xmm0 = [40,91,93,41,0,0,0,0,0,0,0,0,0,0,0,0]
    xorl	%esi, %esi
    xorl	%r11d, %r11d
    xorl	%ecx, %ecx
    xorl	%eax, %eax
    movq	$0, -24(%rsp)                   ## 8-byte Folded Spill
    jmp	LBB1_5
LBB1_3:                                 ## %bb.string_open
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	%r15b, (%rbx,%rdx)
    incq	%rbx
    movl	$1, %ecx
    xorl	%r12d, %r12d
    movl	$1, %r11d
    .p2align	4
LBB1_4:                                 ## %bb.advance
                                        ##   in Loop: Header=BB1_5 Depth=1
    incq	%rdi
    leaq	1(%r9,%r10), %r14
    incq	%r10
    cmpq	$1, %r14
    je	LBB1_43
LBB1_5:                                 ## %next.29
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %r15d
    testb	%r15b, %r15b
    je	LBB1_48
## %bb.6:                               ## %next.34
                                        ##   in Loop: Header=BB1_5 Depth=1
    testq	%rcx, %rcx
    je	LBB1_10
## %bb.7:                               ## %bb.string_byte
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	%r15b, (%rbx,%rdx)
    leaq	1(%rbx), %r13
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB1_19
LBB1_8:                                 ##   in Loop: Header=BB1_5 Depth=1
    xorl	%eax, %eax
LBB1_9:                                 ## %bb.advance
                                        ##   in Loop: Header=BB1_5 Depth=1
    xorl	%r12d, %r12d
    movq	%r13, %rbx
    jmp	LBB1_4
    .p2align	4
LBB1_10:                                ## %next.36
                                        ##   in Loop: Header=BB1_5 Depth=1
    testq	%r8, %r8
    je	LBB1_22
## %bb.11:                              ## %bb.slash_comment
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpq	$2, %r8
    sete	%cl
    cmpq	$3, %r8
    sete	%r13b
    cmpb	$33, %r15b
    sete	%r14b
    cmpb	$64, %r15b
    sete	%r12b
    testb	%r14b, %r13b
    jne	LBB1_44
## %bb.12:                              ## %bb.slash_comment
                                        ##   in Loop: Header=BB1_5 Depth=1
    andb	%r12b, %cl
    jne	LBB1_44
## %bb.13:                              ## %next.60
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpb	$34, %r15b
    je	LBB1_32
## %bb.14:                              ## %next.60
                                        ##   in Loop: Header=BB1_5 Depth=1
    movzbl	%r15b, %ecx
    cmpl	$47, %ecx
    jne	LBB1_24
## %bb.15:                              ## %next.64
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpq	-16(%rsp), %r10                 ## 8-byte Folded Reload
    jae	LBB1_17
## %bb.16:                              ## %next.71
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpb	$47, 1(%rdi)
    je	LBB1_44
LBB1_17:                                ##   in Loop: Header=BB1_5 Depth=1
    xorl	%r12d, %r12d
LBB1_18:                                ## %next.125
                                        ##   in Loop: Header=BB1_5 Depth=1
    movzbl	%r12b, %ecx
    testq	%r11, %r11
    jne	LBB1_36
    jmp	LBB1_31
    .p2align	4
LBB1_19:                                ## %next.178
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpb	$92, %r15b
    je	LBB1_39
## %bb.20:                              ## %next.178
                                        ##   in Loop: Header=BB1_5 Depth=1
    movzbl	%r15b, %eax
    cmpl	$34, %eax
    jne	LBB1_8
## %bb.21:                              ## %next.186
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	$0, 1(%rbx,%rdx)
    addq	$2, %rbx
    movb	$1, %r12b
    xorl	%eax, %eax
    jmp	LBB1_38
LBB1_22:                                ## %next.38
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpb	$34, %r15b
    je	LBB1_32
## %bb.23:                              ## %next.38
                                        ##   in Loop: Header=BB1_5 Depth=1
    movzbl	%r15b, %ecx
    cmpl	$35, %ecx
    je	LBB1_44
LBB1_24:                                ## %next.84
                                        ##   in Loop: Header=BB1_5 Depth=1
    movzbl	%r15b, %ecx
    movd	%ecx, %xmm1
    punpcklbw	%xmm1, %xmm1            ## xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$0, %xmm1, %xmm1                ## xmm1 = xmm1[0,0,0,0,4,5,6,7]
    pcmpeqb	%xmm0, %xmm1
    cmpb	$44, %r15b
    sete	%r14b
    cmpb	$58, %r15b
    sete	%r12b
    pmovsxbd	%xmm1, %xmm1
    movmskps	%xmm1, %r13d
    testl	%r13d, %r13d
    setne	%r13b
    orb	%r14b, %r12b
    orb	%r13b, %r12b
    leal	-9(%rcx), %r13d
    cmpl	$84, %r13d
    ja	LBB1_18
## %bb.25:                              ## %next.84
                                        ##   in Loop: Header=BB1_5 Depth=1
    leaq	LJTI1_0(%rip), %rbp
    movslq	(%rbp,%r13,4), %r14
    addq	%rbp, %r14
    jmpq	*%r14
LBB1_26:                                ## %bb.delimiter
                                        ##   in Loop: Header=BB1_5 Depth=1
    testq	%r11, %r11
    je	LBB1_28
## %bb.27:                              ## %next.193
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	$0, (%rbx,%rdx)
    incq	%rbx
LBB1_28:                                ## %bb.delimiter_ready
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	$1, %r12b
    movq	$0, -24(%rsp)                   ## 8-byte Folded Spill
    addl	$-40, %ecx
    cmpl	$53, %ecx
    ja	LBB1_38
## %bb.29:                              ## %bb.delimiter_ready
                                        ##   in Loop: Header=BB1_5 Depth=1
    movabsq	$11258999068688403, %r14        ## imm = 0x28000000040013
    btq	%rcx, %r14
    jae	LBB1_38
## %bb.30:                              ##   in Loop: Header=BB1_5 Depth=1
    movl	$1, %ecx
LBB1_31:                                ##   in Loop: Header=BB1_5 Depth=1
    movq	%rcx, -24(%rsp)                 ## 8-byte Spill
    xorl	%ecx, %ecx
    jmp	LBB1_33
LBB1_32:                                ## %bb.string_start
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	$1, %cl
    testq	%r11, %r11
    jne	LBB1_48
LBB1_33:                                ## %bb.start_token
                                        ##   in Loop: Header=BB1_5 Depth=1
    cmpq	$95, %rsi
    ja	LBB1_48
## %bb.34:                              ## %next.131
                                        ##   in Loop: Header=BB1_5 Depth=1
    movq	-8(%rsp), %rbp                  ## 8-byte Reload
    movb	%bl, (%rbp,%rsi,2)
    movb	%bh, 1(%rbp,%rsi,2)
    incq	%rsi
    testb	%cl, %cl
    jne	LBB1_3
## %bb.35:                              ##   in Loop: Header=BB1_5 Depth=1
    movq	-24(%rsp), %rcx                 ## 8-byte Reload
LBB1_36:                                ## %bb.word_byte
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	%r15b, (%rbx,%rdx)
    movb	$1, %r12b
    testq	%rcx, %rcx
    je	LBB1_40
## %bb.37:                              ## %next.157
                                        ##   in Loop: Header=BB1_5 Depth=1
    movb	$0, 1(%rbx,%rdx)
    addq	$2, %rbx
    movl	$1, %ecx
    movq	%rcx, -24(%rsp)                 ## 8-byte Spill
LBB1_38:                                ##   in Loop: Header=BB1_5 Depth=1
    xorl	%ecx, %ecx
    xorl	%r11d, %r11d
    jmp	LBB1_4
LBB1_39:                                ## %bb.string_escape
                                        ##   in Loop: Header=BB1_5 Depth=1
    movl	$1, %eax
    jmp	LBB1_9
LBB1_40:                                ##   in Loop: Header=BB1_5 Depth=1
    incq	%rbx
    movl	$1, %r11d
    movq	$0, -24(%rsp)                   ## 8-byte Folded Spill
    xorl	%ecx, %ecx
    jmp	LBB1_4
LBB1_41:
    xorl	%eax, %eax
    jmp	LBB1_49
LBB1_48:
    movq	$-1, %rax
    jmp	LBB1_49
LBB1_43:                                ## %bb.finish
    testb	%r12b, %r12b
    movq	$-1, %rax
    je	LBB1_49
LBB1_44:                                ## %next.204
    testq	%r11, %r11
    je	LBB1_46
## %bb.45:                              ## %next.206
    movb	$0, (%rbx,%rdx)
LBB1_46:                                ## %common.ret
    movq	%rsi, %rax
LBB1_49:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .p2align	2
    .data_region jt32
L1_0_set_26 = LBB1_26-LJTI1_0
L1_0_set_18 = LBB1_18-LJTI1_0
LJTI1_0:
    .long	L1_0_set_26
    .long	L1_0_set_26
    .long	L1_0_set_26
    .long	L1_0_set_26
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_26
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_26
    .long	L1_0_set_18
    .long	L1_0_set_26
    .end_data_region
                                        ## -- End function
.subsections_via_symbols
