    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_type;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_type                       # -- Begin function asmx_type
    .p2align	4
asmx_type:                              # @asmx_type
.seh_proc asmx_type
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rdi
    movl	$1, %esi
    leaq	signature_types(%rip), %rbx
    .p2align	4
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_4
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    incq	%rsi
    cmpb	$0, 8(%rbx)
    leaq	8(%rbx), %rbx
    jne	.LBB0_1
# %bb.3:
    xorl	%esi, %esi
.LBB0_4:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_type_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_type_name                  # -- Begin function asmx_type_name
    .p2align	4
asmx_type_name:                         # @asmx_type_name
# %bb.0:                                # %entry
    leaq	-1(%rcx), %rdx
    xorl	%eax, %eax
    cmpq	$18, %rdx
    leaq	signature_types(%rip), %rdx
    leaq	-8(%rdx,%rcx,8), %rcx
    cmovbq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_is_identifier;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_is_identifier              # -- Begin function asmx_is_identifier
    .p2align	4
asmx_is_identifier:                     # @asmx_is_identifier
.seh_proc asmx_is_identifier
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rsi
    movzbl	(%rcx), %ecx
    callq	asmx_character_classes
    testb	$2, %al
    jne	.LBB2_2
# %bb.1:
    xorl	%edi, %edi
    jmp	.LBB2_6
.LBB2_2:                                # %bb.scan.preheader
    incq	%rsi
    xorl	%edi, %edi
    .p2align	4
.LBB2_3:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rsi), %eax
    testb	%al, %al
    je	.LBB2_4
# %bb.5:                                # %next.51
                                        #   in Loop: Header=BB2_3 Depth=1
    movzbl	%al, %ecx
    callq	asmx_character_classes
    incq	%rsi
    testb	$3, %al
    jne	.LBB2_3
    jmp	.LBB2_6
.LBB2_4:
    movl	$1, %edi
.LBB2_6:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	native_signature_skip;
    .scl	2;
    .type	32;
    .endef
    .globl	native_signature_skip           # -- Begin function native_signature_skip
    .p2align	4
native_signature_skip:                  # @native_signature_skip
# %bb.0:                                # %entry
    movq	%rcx, %rax
    jmp	.LBB3_1
    .p2align	4
.LBB3_3:                                # %next.74
                                        #   in Loop: Header=BB3_1 Depth=1
    incq	%rax
.LBB3_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    leal	-9(%rcx), %edx
    cmpl	$5, %edx
    jb	.LBB3_3
# %bb.2:                                # %bb.next
                                        #   in Loop: Header=BB3_1 Depth=1
    cmpl	$32, %ecx
    je	.LBB3_3
# %bb.4:                                # %bb.done
    retq
                                        # -- End function
    .def	native_signature_word;
    .scl	2;
    .type	32;
    .endef
    .globl	native_signature_word           # -- Begin function native_signature_word
    .p2align	4
native_signature_word:                  # @native_signature_word
.seh_proc native_signature_word
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movzbl	(%rcx), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_9
# %bb.1:                                # %next.90.preheader
    movb	%bl, (%rdi)
    movzbl	1(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_10
# %bb.2:                                # %next.90.1
    movb	%bl, 1(%rdi)
    movzbl	2(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_11
# %bb.3:                                # %next.90.2
    movb	%bl, 2(%rdi)
    movzbl	3(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_12
# %bb.4:                                # %next.90.3
    movb	%bl, 3(%rdi)
    movzbl	4(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_13
# %bb.5:                                # %next.90.4
    movb	%bl, 4(%rdi)
    movzbl	5(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_14
# %bb.6:                                # %next.90.5
    movb	%bl, 5(%rdi)
    movzbl	6(%rsi), %ebx
    movzbl	%bl, %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_15
# %bb.7:                                # %next.90.6
    movb	%bl, 6(%rdi)
    movzbl	7(%rsi), %ecx
    callq	asmx_character_classes
    testb	$3, %al
    je	.LBB4_16
# %bb.8:
    xorl	%esi, %esi
    jmp	.LBB4_18
.LBB4_9:
    xorl	%eax, %eax
    jmp	.LBB4_17
.LBB4_10:
    incq	%rsi
    movl	$1, %eax
    jmp	.LBB4_17
.LBB4_11:
    addq	$2, %rsi
    movl	$2, %eax
    jmp	.LBB4_17
.LBB4_12:
    addq	$3, %rsi
    movl	$3, %eax
    jmp	.LBB4_17
.LBB4_13:
    addq	$4, %rsi
    movl	$4, %eax
    jmp	.LBB4_17
.LBB4_14:
    addq	$5, %rsi
    movl	$5, %eax
    jmp	.LBB4_17
.LBB4_15:
    addq	$6, %rsi
    movl	$6, %eax
    jmp	.LBB4_17
.LBB4_16:
    addq	$7, %rsi
    movl	$7, %eax
.LBB4_17:                               # %common.ret
    movb	$0, (%rax,%rdi)
.LBB4_18:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_parse_native_contract;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_parse_native_contract
.LCPI5_0:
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
    .text
    .globl	asmx_parse_native_contract
    .p2align	4
asmx_parse_native_contract:             # @asmx_parse_native_contract
.seh_proc asmx_parse_native_contract
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rsi
    jmp	.LBB5_1
    .p2align	4
.LBB5_3:                                # %next.74.i
                                        #   in Loop: Header=BB5_1 Depth=1
    incq	%rcx
.LBB5_1:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %eax
    leal	-9(%rax), %edx
    cmpl	$5, %edx
    jb	.LBB5_3
# %bb.2:                                # %bb.next.i
                                        #   in Loop: Header=BB5_1 Depth=1
    cmpl	$32, %eax
    je	.LBB5_3
# %bb.4:                                # %native_signature_skip.exit
    movq	%rdi, %rdx
    callq	native_signature_word
    testq	%rax, %rax
    je	.LBB5_38
# %bb.5:                                # %next.5.i.preheader
    movq	%rax, %rbx
    movl	$1, %r12d
    leaq	signature_types(%rip), %r14
    xorl	%r15d, %r15d
    .p2align	4
.LBB5_6:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_8
# %bb.7:                                # %next.12.i
                                        #   in Loop: Header=BB5_6 Depth=1
    incq	%r12
    cmpb	$0, 8(%r14)
    leaq	8(%r14), %r14
    jne	.LBB5_6
    jmp	.LBB5_39
.LBB5_8:                                # %asmx_type.exit
    testq	%r12, %r12
    je	.LBB5_38
# %bb.9:                                # %next.127
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 16(%rsi)
    jmp	.LBB5_10
    .p2align	4
.LBB5_41:                               # %next.74.i37
                                        #   in Loop: Header=BB5_10 Depth=1
    incq	%rbx
.LBB5_10:                               # %bb.next.i32
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	.LBB5_41
# %bb.11:                               # %bb.next.i32
                                        #   in Loop: Header=BB5_10 Depth=1
    cmpl	$32, %eax
    je	.LBB5_41
# %bb.12:                               # %bb.next.i32
    cmpl	$40, %eax
    jne	.LBB5_38
    .p2align	4
.LBB5_13:                               # %bb.next.i40.preheader
                                        # =>This Inner Loop Header: Depth=1
    incq	%rbx
    movzbl	(%rbx), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	.LBB5_13
# %bb.14:                               # %bb.next.i40
                                        #   in Loop: Header=BB5_13 Depth=1
    cmpl	$32, %eax
    je	.LBB5_13
# %bb.15:                               # %bb.next.i40
    cmpl	$41, %eax
    jne	.LBB5_16
# %bb.34:                               # %bb.close.loopexit168
    xorl	%r12d, %r12d
    .p2align	4
.LBB5_35:                               # %bb.close
                                        # =>This Inner Loop Header: Depth=1
    incq	%rbx
    movzbl	(%rbx), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	.LBB5_35
# %bb.36:                               # %bb.next.i78
                                        #   in Loop: Header=BB5_35 Depth=1
    cmpl	$32, %eax
    je	.LBB5_35
# %bb.37:                               # %bb.next.i78
    testl	%eax, %eax
    jne	.LBB5_38
# %bb.40:                               # %next.205
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rsi)
    movl	$1, %r15d
    jmp	.LBB5_39
.LBB5_16:                               # %bb.parameter.preheader
    leaq	signature_types(%rip), %r13
    xorl	%r12d, %r12d
.LBB5_18:                               # %next.154
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_20 Depth 2
                                        #     Child Loop BB5_25 Depth 2
                                        #     Child Loop BB5_31 Depth 2
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	native_signature_word
    testq	%rax, %rax
    je	.LBB5_38
# %bb.19:                               # %next.5.i48.preheader
                                        #   in Loop: Header=BB5_18 Depth=1
    movq	%rax, %r14
    movl	$1, %ebp
    movq	%r13, %rbx
    .p2align	4
.LBB5_20:                               # %next.5.i48
                                        #   Parent Loop BB5_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_22
# %bb.21:                               # %next.12.i54
                                        #   in Loop: Header=BB5_20 Depth=2
    incq	%rbp
    cmpb	$0, 8(%rbx)
    leaq	8(%rbx), %rbx
    movl	$0, %r15d
    jne	.LBB5_20
    jmp	.LBB5_39
.LBB5_22:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_18 Depth=1
    testq	%rbp, %rbp
    je	.LBB5_38
# %bb.23:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_18 Depth=1
    movl	$0, %r15d
    cmpq	$6, %rbp
    je	.LBB5_39
# %bb.24:                               # %next.170
                                        #   in Loop: Header=BB5_18 Depth=1
    movb	%bpl, 24(%rsi,%r12)
    incq	%r12
    movq	%r14, %rbx
    jmp	.LBB5_25
    .p2align	4
.LBB5_29:                               # %next.74.i67
                                        #   in Loop: Header=BB5_25 Depth=2
    incq	%r14
.LBB5_25:                               # %bb.next.i62
                                        #   Parent Loop BB5_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    incq	%rbx
    movzbl	(%r14), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	.LBB5_29
# %bb.26:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_25 Depth=2
    cmpl	$32, %eax
    je	.LBB5_29
# %bb.27:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_18 Depth=1
    cmpl	$41, %eax
    je	.LBB5_28
# %bb.30:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_18 Depth=1
    cmpl	$44, %eax
    je	.LBB5_31
    jmp	.LBB5_38
    .p2align	4
.LBB5_33:                               # %bb.next.i70.backedge
                                        #   in Loop: Header=BB5_31 Depth=2
    incq	%rbx
.LBB5_31:                               # %bb.next.i70
                                        #   Parent Loop BB5_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%rbx), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	.LBB5_33
# %bb.32:                               # %bb.next.i70
                                        #   in Loop: Header=BB5_31 Depth=2
    cmpl	$32, %eax
    je	.LBB5_33
# %bb.17:                               # %bb.parameter.loopexit
                                        #   in Loop: Header=BB5_18 Depth=1
    movl	$0, %r15d
    cmpq	$8, %r12
    jne	.LBB5_18
    jmp	.LBB5_39
.LBB5_38:                               # %common.ret.loopexit169
    xorl	%r15d, %r15d
.LBB5_39:                               # %common.ret
    movq	%r15, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB5_28:
    movq	%r14, %rbx
    jmp	.LBB5_35
    .seh_endproc
                                        # -- End function
    .def	asmx_native_word_contract;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_word_contract       # -- Begin function asmx_native_word_contract
    .p2align	4
asmx_native_word_contract:              # @asmx_native_word_contract
# %bb.0:                                # %entry
    movq	16(%rcx), %r8
    movl	$1, %eax
    testq	%r8, %r8
    je	.LBB6_44
# %bb.1:                                # %next.216
    cmpq	$11, %rdx
    je	.LBB6_17
# %bb.2:                                # %next.216
    cmpq	$16, %rdx
    jne	.LBB6_25
# %bb.3:                                # %bb.sparc_result
    cmpq	$6, %r8
    ja	.LBB6_38
# %bb.4:                                # %next.347
    movq	(%rcx), %rdx
    cmpq	$6, %rdx
    ja	.LBB6_38
# %bb.5:                                # %bb.sparc_parameter.preheader
    testq	%rdx, %rdx
    je	.LBB6_44
# %bb.6:                                # %next.358
    cmpb	$6, 24(%rcx)
    jae	.LBB6_38
# %bb.7:                                # %bb.sparc_parameter
    cmpq	$1, %rdx
    je	.LBB6_44
# %bb.8:                                # %next.358.1
    cmpb	$5, 25(%rcx)
    ja	.LBB6_38
# %bb.9:                                # %bb.sparc_parameter.1
    cmpq	$2, %rdx
    je	.LBB6_44
# %bb.10:                               # %next.358.2
    cmpb	$5, 26(%rcx)
    ja	.LBB6_38
# %bb.11:                               # %bb.sparc_parameter.2
    cmpq	$3, %rdx
    je	.LBB6_44
# %bb.12:                               # %next.358.3
    cmpb	$5, 27(%rcx)
    ja	.LBB6_38
# %bb.13:                               # %bb.sparc_parameter.3
    cmpq	$4, %rdx
    je	.LBB6_44
# %bb.14:                               # %next.358.4
    cmpb	$5, 28(%rcx)
    ja	.LBB6_38
# %bb.15:                               # %bb.sparc_parameter.4
    cmpq	$5, %rdx
    je	.LBB6_44
# %bb.16:                               # %next.358.5
    xorl	%eax, %eax
    cmpb	$6, 29(%rcx)
    setb	%al
    retq
.LBB6_17:                               # %bb.rv32_result
    xorl	%eax, %eax
    cmpq	$6, %r8
    ja	.LBB6_44
# %bb.18:                               # %bb.rv32_result
    movl	$70, %edx
    btq	%r8, %rdx
    jae	.LBB6_44
# %bb.19:                               # %next.276
    movq	(%rcx), %rdx
    testq	%rdx, %rdx
    je	.LBB6_39
# %bb.20:                               # %next.283.preheader
    addq	$24, %rcx
    xorl	%eax, %eax
    xorl	%r8d, %r8d
    .p2align	4
.LBB6_21:                               # %next.283
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %r9d
    cmpb	$3, %r9b
    ja	.LBB6_44
# %bb.22:                               # %next.292
                                        #   in Loop: Header=BB6_21 Depth=1
    xorl	%r10d, %r10d
    cmpb	$1, %r9b
    sete	%r10b
    addq	%r10, %r8
    incq	%r8
    cmpq	$8, %r8
    ja	.LBB6_44
# %bb.23:                               # %bb.rv32_parameter
                                        #   in Loop: Header=BB6_21 Depth=1
    incq	%rcx
    decq	%rdx
    jne	.LBB6_21
.LBB6_39:
    movl	$1, %eax
    retq
.LBB6_25:                               # %next.224
    movq	%rdx, %r9
    andq	$-2, %r9
    cmpq	$14, %r9
    jne	.LBB6_36
# %bb.26:                               # %bb.o32_result
    andq	$-5, %r8
    cmpq	$2, %r8
    jne	.LBB6_38
# %bb.27:                               # %next.314
    movq	(%rcx), %rdx
    cmpq	$4, %rdx
    ja	.LBB6_38
# %bb.28:                               # %bb.o32_parameter.preheader
    testq	%rdx, %rdx
    je	.LBB6_44
# %bb.29:                               # %next.325
    movzbl	24(%rcx), %r8d
    andb	$-2, %r8b
    cmpb	$2, %r8b
    jne	.LBB6_38
# %bb.30:                               # %bb.o32_parameter
    cmpq	$1, %rdx
    je	.LBB6_44
# %bb.31:                               # %next.325.1
    movzbl	25(%rcx), %r8d
    andb	$-2, %r8b
    cmpb	$2, %r8b
    jne	.LBB6_38
# %bb.32:                               # %bb.o32_parameter.1
    cmpq	$2, %rdx
    je	.LBB6_44
# %bb.33:                               # %next.325.2
    movzbl	26(%rcx), %eax
    andb	$-2, %al
    cmpb	$2, %al
    jne	.LBB6_38
# %bb.34:                               # %bb.o32_parameter.2
    movl	$1, %eax
    cmpq	$3, %rdx
    je	.LBB6_44
# %bb.35:                               # %next.325.3
    movzbl	27(%rcx), %ecx
    andb	$-2, %cl
    xorl	%eax, %eax
    cmpb	$2, %cl
    sete	%al
    retq
.LBB6_36:                               # %next.230
    cmpq	$3, %rdx
    ja	.LBB6_38
# %bb.37:                               # %next.234
    cmpq	$2, %rdx
    movl	$12, %r9d
    movl	$6, %r10d
    cmoveq	%r9, %r10
    cmpq	$1, %rdx
    movl	$18, %edx
    cmovneq	%r10, %rdx
    cmpq	%rdx, %r8
    jbe	.LBB6_40
.LBB6_38:
    xorl	%eax, %eax
    retq
.LBB6_40:                               # %next.248
    movq	(%rcx), %r8
    testq	%r8, %r8
    je	.LBB6_44
# %bb.41:                               # %next.255.preheader
    addq	$24, %rcx
    .p2align	4
.LBB6_42:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    ja	.LBB6_38
# %bb.43:                               # %bb.parameter
                                        #   in Loop: Header=BB6_42 Depth=1
    incq	%rcx
    decq	%r8
    jne	.LBB6_42
.LBB6_44:                               # %common.ret
    retq
                                        # -- End function
    .def	asmx_native_extern_line;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_native_extern_line
.LCPI7_0:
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
    .text
    .globl	asmx_native_extern_line
    .p2align	4
asmx_native_extern_line:                # @asmx_native_extern_line
.seh_proc asmx_native_extern_line
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rsi
    leaq	40(%r8), %r9
    leaq	native_extern_open(%rip), %rdx
    movq	%rsi, %r8
    callq	asmx_render
    movq	(%rdi), %r12
    movq	16(%rdi), %r15
    testq	%r12, %r12
    je	.LBB7_9
# %bb.1:                                # %next.396.lr.ph
    testq	%r15, %r15
    je	.LBB7_2
# %bb.3:                                # %next.409.peel
    movzbl	24(%rdi), %ecx
    leaq	-8(,%rcx,8), %r9
    jmp	.LBB7_4
.LBB7_2:
    xorl	%r9d, %r9d
.LBB7_4:                                # %bb.render.peel
    leaq	signature_types(%rip), %r13
    addq	%r13, %r9
    movq	$0, (%rsi)
    leaq	native_extern_parameter(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    cmpq	$1, %r12
    jne	.LBB7_5
.LBB7_9:                                # %bb.finish
    xorl	%ecx, %ecx
    subq	$1, %r15
    cmovaeq	%r15, %rcx
    leaq	signature_types(%rip), %rdx
    leaq	(%rdx,%rcx,8), %r9
    leaq	native_extern_end(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
.LBB7_5:                                # %next.396.preheader
    addq	$25, %rdi
    movl	$1, %ebp
    leaq	native_extern_comma(%rip), %rbx
    movapd	.LCPI7_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    leaq	native_extern_parameter(%rip), %r14
    jmp	.LBB7_6
    .p2align	4
.LBB7_8:                                # %bb.render
                                        #   in Loop: Header=BB7_6 Depth=1
    addq	%r13, %r9
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rsi)
    movq	%rax, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_render
    incq	%rbp
    incq	%rdi
    cmpq	%rbp, %r12
    je	.LBB7_9
.LBB7_6:                                # %next.396
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$0, %r9d
    testq	%r15, %r15
    je	.LBB7_8
# %bb.7:                                # %next.409
                                        #   in Loop: Header=BB7_6 Depth=1
    movzbl	(%rdi), %ecx
    leaq	-8(,%rcx,8), %r9
    jmp	.LBB7_8
    .seh_endproc
                                        # -- End function
    .def	asmx_signature;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_signature
.LCPI8_0:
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
    .text
    .globl	asmx_signature
    .p2align	4
asmx_signature:                         # @asmx_signature
.seh_proc asmx_signature
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$120, %rsp
    .seh_stackalloc 120
    movapd	%xmm6, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 96
    .seh_endprologue
    cmpq	$4, %rdx
    jb	.LBB8_36
# %bb.1:                                # %next.467
    movq	%rdx, %rsi
    movq	%r8, %r12
    movq	%rcx, %r13
    movq	8(%rcx), %rdi
    movzbl	(%rdi), %ecx
    callq	asmx_character_classes
    testb	$2, %al
    je	.LBB8_36
# %bb.2:                                # %bb.scan.i.preheader
    shlq	$3, %rsi
    leaq	1(%rdi), %r14
    xorl	%ebx, %ebx
    .p2align	4
.LBB8_3:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testb	%al, %al
    je	.LBB8_5
# %bb.4:                                # %next.51.i
                                        #   in Loop: Header=BB8_3 Depth=1
    movzbl	%al, %ecx
    callq	asmx_character_classes
    incq	%r14
    testb	$3, %al
    jne	.LBB8_3
    jmp	.LBB8_37
.LBB8_5:                                # %next.476
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%di, %eax
    movzbl	80(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	88(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI8_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 16(%r12)
    movq	16(%r13), %rdx
    cmpb	$40, (%rdx)
    jne	.LBB8_36
# %bb.6:                                # %next.487
    movq	%r12, %rax
    movq	%r13, %rcx
    movq	24(%r13), %rdx
    cmpb	$41, (%rdx)
    jne	.LBB8_8
# %bb.7:
    movl	$24, %r14d
    xorl	%edi, %edi
.LBB8_29:                               # %bb.result_type
    leaq	8(%r14), %rdx
    movl	$1, %r15d
    cmpq	%rsi, %rdx
    jne	.LBB8_30
.LBB8_38:                               # %bb.valid
    movd	%edi, %xmm0
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r15d, %xmm1
    movq	%r15, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rax)
    movl	$1, %ebx
    jmp	.LBB8_37
.LBB8_8:                                # %bb.parameter.preheader
    cmpq	$25, %rsi
    jb	.LBB8_36
# %bb.9:                                # %next.501.lr.ph
    addq	$24, %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movl	$24, %eax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	$0, 48(%rsp)                    # 8-byte Folded Spill
.LBB8_10:                               # %next.501
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_12 Depth 2
                                        #     Child Loop BB8_22 Depth 2
                                        #     Child Loop BB8_18 Depth 2
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	(%rax,%r13), %rdi
    movzbl	(%rdi), %ecx
    callq	asmx_character_classes
    testb	$2, %al
    je	.LBB8_36
# %bb.11:                               # %bb.scan.i98.preheader
                                        #   in Loop: Header=BB8_10 Depth=1
    leaq	1(%rdi), %r14
    .p2align	4
.LBB8_12:                               # %bb.scan.i98
                                        #   Parent Loop BB8_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%r14), %eax
    testb	%al, %al
    je	.LBB8_13
# %bb.20:                               # %next.51.i105
                                        #   in Loop: Header=BB8_12 Depth=2
    movzbl	%al, %ecx
    callq	asmx_character_classes
    incq	%r14
    movl	$0, %ebx
    testb	$3, %al
    jne	.LBB8_12
    jmp	.LBB8_37
.LBB8_13:                               # %bb.duplicate.preheader
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	48(%rsp), %rax                  # 8-byte Reload
    movq	%rax, %rbx
    movq	56(%rsp), %r14                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB8_14
.LBB8_22:                               # %next.514
                                        #   Parent Loop BB8_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%r14), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_36
# %bb.21:                               # %bb.duplicate
                                        #   in Loop: Header=BB8_22 Depth=2
    addq	$16, %r14
    decq	%rbx
    jne	.LBB8_22
.LBB8_14:                               # %bb.parameter_type
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	40(%rsp), %r8                   # 8-byte Reload
    leaq	8(%r8), %r14
    cmpq	%rsi, %r14
    jae	.LBB8_36
# %bb.15:                               # %next.537
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	%r12, %rax
    movq	%r13, %rcx
    movq	(%r14,%r13), %rdx
    movzbl	(%rdx), %edx
    movl	$1, %ebp
    cmpb	$58, %dl
    jne	.LBB8_27
# %bb.16:                               # %next.546
                                        #   in Loop: Header=BB8_10 Depth=1
    leaq	16(%r8), %rax
    cmpq	%rsi, %rax
    jae	.LBB8_36
# %bb.17:                               # %next.553
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	(%rax,%rcx), %r14
    leaq	signature_types(%rip), %r15
.LBB8_18:                               # %next.5.i
                                        #   Parent Loop BB8_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_23
# %bb.19:                               # %next.12.i
                                        #   in Loop: Header=BB8_18 Depth=2
    incq	%rbp
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    movl	$0, %ebx
    jne	.LBB8_18
    jmp	.LBB8_37
.LBB8_23:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_10 Depth=1
    testq	%rbp, %rbp
    je	.LBB8_36
# %bb.24:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_10 Depth=1
    movl	$0, %ebx
    cmpq	$6, %rbp
    je	.LBB8_37
# %bb.25:                               # %next.565
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	40(%rsp), %r14                  # 8-byte Reload
    addq	$24, %r14
    cmpq	%rsi, %r14
    jae	.LBB8_36
# %bb.26:                               # %next.572
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	%r13, %rcx
    movq	(%r14,%r13), %rax
    movzbl	(%rax), %edx
    movq	%r12, %rax
.LBB8_27:                               # %bb.append
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	48(%rsp), %r11                  # 8-byte Reload
    movq	%r11, %r8
    shlq	$4, %r8
    movq	%rdi, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 64(%rsp)
    movzwl	%di, %r9d
    movzbl	64(%rsp), %r10d
    shll	$16, %r10d
    orl	%r9d, %r10d
    movl	72(%rsp), %r9d
    shll	$24, %r9d
    orl	%r10d, %r9d
    movd	%r9d, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ebp, %xmm1
    movq	%rbp, %xmm2
    movq	%r11, %rdi
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 24(%rax,%r8)
    incq	%rdi
    cmpb	$44, %dl
    jne	.LBB8_28
# %bb.39:                               # %next.601
                                        #   in Loop: Header=BB8_10 Depth=1
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    addq	$8, %r14
    movq	%r14, 40(%rsp)                  # 8-byte Spill
    movl	$0, %ebx
    cmpq	%rsi, %r14
    jb	.LBB8_10
    jmp	.LBB8_37
.LBB8_30:                               # %next.610
    leaq	24(%r14), %rax
    cmpq	%rsi, %rax
    jne	.LBB8_36
# %bb.31:                               # %next.617
    movq	(%rdx,%rcx), %rcx
    leaq	signature_arrow(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_36
# %bb.32:                               # %next.628
    movq	%rdi, %rbp
    movq	16(%r13,%r14), %rsi
    movl	$1, %r15d
    leaq	signature_types(%rip), %rdi
    xorl	%ebx, %ebx
.LBB8_33:                               # %next.5.i113
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_35
# %bb.34:                               # %next.12.i119
                                        #   in Loop: Header=BB8_33 Depth=1
    incq	%r15
    cmpb	$0, 8(%rdi)
    leaq	8(%rdi), %rdi
    jne	.LBB8_33
    jmp	.LBB8_37
.LBB8_35:                               # %asmx_type.exit126
    testq	%r15, %r15
    movq	%r12, %rax
    movq	%rbp, %rdi
    jne	.LBB8_38
.LBB8_36:
    xorl	%ebx, %ebx
.LBB8_37:                               # %common.ret
    movq	%rbx, %rax
    movaps	96(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$120, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB8_28:                               # %bb.append
    movzbl	%dl, %edx
    cmpl	$41, %edx
    je	.LBB8_29
    jmp	.LBB8_36
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	signature_types                 # @signature_types
signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"

    .globl	signature_arrow                 # @signature_arrow
signature_arrow:
    .asciz	"->"

    .globl	native_extern_open              # @native_extern_open
native_extern_open:
    .asciz	".extern #s("

    .globl	native_extern_comma             # @native_extern_comma
native_extern_comma:
    .asciz	", "

    .globl	native_extern_parameter         # @native_extern_parameter
native_extern_parameter:
    .asciz	"arg#0:#s"

    .globl	native_extern_end               # @native_extern_end
native_extern_end:
    .asciz	") -> #s\n"

