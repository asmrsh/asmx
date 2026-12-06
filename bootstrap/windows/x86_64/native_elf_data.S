    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_native_data_section;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_data_section        # -- Begin function asmx_native_data_section
    .p2align	4
asmx_native_data_section:               # @asmx_native_data_section
.seh_proc asmx_native_data_section
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpb	$46, (%rcx)
    jne	.LBB0_6
# %bb.1:                                # %next.11.preheader
    movq	%rcx, %rsi
    leaq	native_data_sections(%rip), %rdi
    leaq	native_data_sections+9(%rip), %r14
    jmp	.LBB0_2
    .p2align	4
.LBB0_5:                                # %bb.advance
                                        #   in Loop: Header=BB0_2 Depth=1
    movq	%r14, %rdi
    cmpb	$0, (%r14)
    leaq	9(%r14), %r14
    je	.LBB0_6
.LBB0_2:                                # %next.11
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    callq	strlen
    movq	%rax, %rbx
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB0_5
# %bb.3:                                # %next.23
                                        #   in Loop: Header=BB0_2 Depth=1
    movzbl	(%rsi,%rbx), %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    je	.LBB0_7
# %bb.4:                                # %next.23
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpl	$46, %ecx
    jne	.LBB0_5
    jmp	.LBB0_7
.LBB0_6:
    xorl	%eax, %eax
.LBB0_7:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_native_data_line;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_data_line           # -- Begin function asmx_native_data_line
    .p2align	4
asmx_native_data_line:                  # @asmx_native_data_line
.seh_proc asmx_native_data_line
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, %r14
    movq	%rcx, %rbx
    movq	(%rcx), %rdi
    leaq	native_data_section_directive(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.52
    cmpq	$2, %r14
    jae	.LBB1_9
.LBB1_2:                                # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB1_28
.LBB1_3:                                # %bb.direct_section
    cmpb	$46, (%rdi)
    jne	.LBB1_16
# %bb.4:                                # %next.11.i33.preheader
    leaq	native_data_sections(%rip), %r15
    leaq	native_data_sections+9(%rip), %r13
    jmp	.LBB1_6
    .p2align	4
.LBB1_5:                                # %bb.advance.i39
                                        #   in Loop: Header=BB1_6 Depth=1
    movq	%r13, %r15
    cmpb	$0, (%r13)
    leaq	9(%r13), %r13
    je	.LBB1_16
.LBB1_6:                                # %next.11.i33
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    callq	strlen
    movq	%rax, %r12
    movq	%rdi, %rcx
    movq	%r15, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB1_5
# %bb.7:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    movzbl	(%rdi,%r12), %eax
    testl	%eax, %eax
    je	.LBB1_15
# %bb.8:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    cmpl	$46, %eax
    jne	.LBB1_5
    jmp	.LBB1_15
.LBB1_9:                                # %next.56
    movq	8(%rbx), %rdi
    cmpb	$46, (%rdi)
    jne	.LBB1_23
# %bb.10:                               # %next.11.i.preheader
    leaq	native_data_sections(%rip), %rbx
    leaq	native_data_sections+9(%rip), %r15
    jmp	.LBB1_12
    .p2align	4
.LBB1_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB1_12 Depth=1
    movq	%r15, %rbx
    cmpb	$0, (%r15)
    leaq	9(%r15), %r15
    je	.LBB1_23
.LBB1_12:                               # %next.11.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    callq	strlen
    movq	%rax, %r14
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB1_11
# %bb.13:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    movzbl	(%rdi,%r14), %eax
    testl	%eax, %eax
    je	.LBB1_15
# %bb.14:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    cmpl	$46, %eax
    jne	.LBB1_11
.LBB1_15:                               # %common.ret.loopexit69
    movl	$1, %eax
    jmp	.LBB1_28
.LBB1_16:                               # %next.86
    testq	%rsi, %rsi
    je	.LBB1_27
# %bb.17:                               # %next.88
    leaq	native_data_text_section(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
# %bb.18:                               # %next.96
    cmpq	$2, %r14
    jne	.LBB1_20
# %bb.19:                               # %next.100
    movq	8(%rbx), %rcx
    movl	$1, %eax
    cmpb	$58, (%rcx)
    je	.LBB1_28
.LBB1_20:                               # %next.113.preheader
    leaq	native_data_directives(%rip), %rsi
    movq	%rsi, %rbx
    .p2align	4
.LBB1_21:                               # %next.113
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_15
# %bb.22:                               # %next.120
                                        #   in Loop: Header=BB1_21 Depth=1
    movq	%rsi, %rcx
    callq	strlen
    leaq	(%rbx,%rax), %rsi
    incq	%rsi
    cmpb	$0, 1(%rbx,%rax)
    movq	%rsi, %rbx
    jne	.LBB1_21
    jmp	.LBB1_2
.LBB1_23:                               # %next.63
    testq	%rsi, %rsi
    je	.LBB1_27
# %bb.24:                               # %next.65
    leaq	native_data_stack(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
# %bb.25:                               # %next.73
    leaq	native_data_stack_quoted(%rip), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_28
    jmp	.LBB1_2
.LBB1_27:
    xorl	%eax, %eax
.LBB1_28:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_data_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_data_address
.LCPI2_0:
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
    .globl	asmx_lower_data_address
    .p2align	4
asmx_lower_data_address:                # @asmx_lower_data_address
.seh_proc asmx_lower_data_address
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
    cmpq	$4, %r9
    jne	.LBB2_8
# %bb.1:                                # %next.141
    movq	%r8, %rbx
    movq	%rcx, %r14
    movq	%rdx, %rsi
    movq	112(%rsp), %r15
    cmpq	$2, %r15
    leaq	native_data_a64_adr(%rip), %rax
    leaq	native_data_rv_adr(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	(%r8), %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_8
# %bb.2:                                # %next.158
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_8
# %bb.3:                                # %next.166
    movq	24(%rbx), %rdi
    movq	%rdi, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB2_8
# %bb.4:                                # %next.173
    movq	8(%rbx), %rcx
    cmpq	$2, %r15
    jne	.LBB2_5
# %bb.6:                                # %bb.a64
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB2_8
.LBB2_10:                               # %next.188
    movq	%r14, %rcx
    cmpb	$48, (%rax)
    jne	.LBB2_11
# %bb.12:                               # %bb.skip
    movb	$0, (%rcx)
    movl	$1, %eax
    jmp	.LBB2_9
.LBB2_5:                                # %next.177
    callq	asmx_rv_register
    testq	%rax, %rax
    jne	.LBB2_10
.LBB2_8:
    xorl	%eax, %eax
.LBB2_9:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB2_11:                               # %next.194
    movd	%eax, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    leaq	native_data_address(%rip), %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB2_9
    .seh_endproc
                                        # -- End function
    .def	native_data_character;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_character           # -- Begin function native_data_character
    .p2align	4
native_data_character:                  # @native_data_character
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %eax
    retq
                                        # -- End function
    .def	asmx_arm_page_begin;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_page_begin             # -- Begin function asmx_arm_page_begin
    .p2align	4
asmx_arm_page_begin:                    # @asmx_arm_page_begin
.seh_proc asmx_arm_page_begin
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
    movq	%r9, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %r14
    cmpq	$7, %rdx
    je	.LBB4_2
# %bb.1:                                # %entry
    cmpq	$4, %rdi
    jne	.LBB4_13
.LBB4_2:                                # %next.236
    movq	%r8, %rbx
    movq	(%r14), %rcx
    leaq	native_data_adrp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_13
# %bb.3:                                # %next.246
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_13
# %bb.4:                                # %next.254
    movq	8(%r14), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB4_13
# %bb.5:                                # %next.264
    cmpb	$48, (%rax)
    jne	.LBB4_6
.LBB4_13:
    xorl	%eax, %eax
.LBB4_14:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB4_6:                                # %next.270
    leaq	24(%r14), %rcx
    cmpq	$7, %rdi
    jne	.LBB4_7
# %bb.8:                                # %next.272
    movq	(%rcx), %rcx
    cmpb	$58, (%rcx)
    jne	.LBB4_13
# %bb.9:                                # %next.280
    movq	%rax, %r15
    movq	32(%r14), %rcx
    leaq	native_data_got(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_13
# %bb.10:                               # %next.290
    movq	40(%r14), %rax
    cmpb	$58, (%rax)
    jne	.LBB4_13
# %bb.11:                               # %next.298
    addq	$48, %r14
    movq	%r14, %rcx
    jmp	.LBB4_12
.LBB4_7:
    movq	%rax, %r15
.LBB4_12:                               # %bb.save_symbol
    movq	(%rcx), %r14
    movq	%r14, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB4_13
# %bb.15:                               # %next.307
    movq	%r14, %rcx
    callq	strlen
    leaq	1(%rax), %r8
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	memcpy
    cmpq	$7, %rdi
    sete	40(%rsi)
    movq	%r15, %rax
    jmp	.LBB4_14
    .seh_endproc
                                        # -- End function
    .def	native_data_lo_address;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_lo_address          # -- Begin function native_data_lo_address
    .p2align	4
native_data_lo_address:                 # @native_data_lo_address
.seh_proc native_data_lo_address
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
    movq	%r9, %rsi
    movq	%r8, %r15
    movq	%rdx, %rdi
    movq	%rcx, %rbx
    movq	112(%rsp), %r14
    movq	(%rcx,%rdx,8), %rcx
    movl	$120, %edx
    movq	%r14, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_6
# %bb.1:                                # %next.343
    movq	%r15, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_6
# %bb.2:                                # %next.350
    movq	8(%rbx,%rdi,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_6
# %bb.3:                                # %next.361
    movq	16(%rbx,%rdi,8), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_6
# %bb.4:                                # %next.372
    movq	24(%rbx,%rdi,8), %rcx
    cmpb	$0, 40(%r14)
    leaq	native_data_lo12(%rip), %rax
    leaq	native_data_got_lo12(%rip), %rdx
    cmoveq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_6
# %bb.5:                                # %next.392
    movq	32(%rbx,%rdi,8), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_6
# %bb.7:                                # %next.403
    movq	40(%rbx,%rdi,8), %rcx
    movq	%rsi, %rdx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_streq                      # TAILCALL
.LBB5_6:                                # %common.ret
    xorl	%eax, %eax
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
    .def	asmx_arm_page_pair;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_arm_page_pair
.LCPI6_0:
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
    .globl	asmx_arm_page_pair
    .p2align	4
asmx_arm_page_pair:                     # @asmx_arm_page_pair
.seh_proc asmx_arm_page_pair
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	152(%rsp), %rbx
    movq	144(%rsp), %rdi
    movq	(%r8), %r12
    cmpb	$0, 40(%rdx)
    je	.LBB6_16
# %bb.1:                                # %bb.got_load
    cmpq	$11, %r9
    jne	.LBB6_90
# %bb.2:                                # %next.493
    movq	%rcx, %r14
    leaq	native_data_ldr(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.3:                                # %next.501
    movq	32(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB6_90
# %bb.4:                                # %next.343.i117
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.5:                                # %next.350.i120
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.6:                                # %next.361.i130
    movq	48(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.7:                                # %next.372.i139
    movq	56(%r15), %rcx
    cmpb	$0, 40(%rsi)
    leaq	native_data_lo12(%rip), %rax
    leaq	native_data_got_lo12(%rip), %rdx
    cmoveq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.8:                                # %next.392.i151
    movq	64(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.9:                                # %native_data_lo_address.exit165
    movq	72(%r15), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.10:                               # %next.513
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.11:                               # %next.521
    movq	24(%r15), %rax
    cmpb	$91, (%rax)
    jne	.LBB6_90
# %bb.12:                               # %next.529
    movq	80(%r15), %rax
    cmpb	$93, (%rax)
    jne	.LBB6_90
# %bb.13:                               # %next.537
    movq	8(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB6_90
# %bb.14:                               # %next.547
    movq	%rax, %r15
    cmpb	$48, (%rax)
    jne	.LBB6_28
    jmp	.LBB6_90
.LBB6_16:                               # %next.428
    movq	%r9, %r13
    movq	%rcx, %r14
    leaq	native_data_a64_add(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_33
# %bb.17:                               # %next.436
    cmpq	$9, %r13
    jne	.LBB6_90
# %bb.18:                               # %next.440
    movq	24(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB6_90
# %bb.19:                               # %next.343.i
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.20:                               # %next.350.i
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.21:                               # %next.361.i
    movq	40(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.22:                               # %next.372.i
    movq	48(%r15), %rcx
    cmpb	$0, 40(%rsi)
    leaq	native_data_lo12(%rip), %rax
    leaq	native_data_got_lo12(%rip), %rdx
    cmoveq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.23:                               # %next.392.i
    movq	56(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.24:                               # %native_data_lo_address.exit
    movq	64(%r15), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.25:                               # %next.452
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.26:                               # %next.460
    movq	8(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB6_90
# %bb.27:                               # %next.470
    movq	%rax, %r15
    cmpb	$48, (%rax)
    je	.LBB6_31
.LBB6_28:                               # %next.476
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    leaq	native_data_address(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
.LBB6_29:                               # %next.727
    movq	%rax, %r14
.LBB6_30:                               # %next.727
    movq	%rdi, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB6_91
.LBB6_31:                               # %bb.kill_page
    leaq	native_data_page_kill(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB6_91
.LBB6_33:                               # %bb.transfer
    cmpq	$11, %r13
    jne	.LBB6_90
# %bb.34:                               # %next.575.preheader
    leaq	native_data_a64_memory(%rip), %r13
    .p2align	4
.LBB6_35:                               # %next.575
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_45
# %bb.36:                               # %next.582
                                        #   in Loop: Header=BB6_35 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	.LBB6_35
    jmp	.LBB6_90
.LBB6_45:                               # %bb.read_transfer
    movzbl	6(%r13), %r13d
    movq	32(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB6_90
# %bb.46:                               # %next.343.i192
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.47:                               # %next.350.i195
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.48:                               # %next.361.i205
    movq	48(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.49:                               # %next.372.i214
    movq	56(%r15), %rcx
    cmpb	$0, 40(%rsi)
    leaq	native_data_lo12(%rip), %rax
    leaq	native_data_got_lo12(%rip), %rdx
    cmoveq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.50:                               # %next.392.i226
    movq	64(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB6_90
# %bb.51:                               # %native_data_lo_address.exit240
    movq	72(%r15), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_90
# %bb.52:                               # %next.602
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_90
# %bb.53:                               # %next.610
    movq	24(%r15), %rax
    cmpb	$91, (%rax)
    jne	.LBB6_90
# %bb.54:                               # %next.618
    movq	80(%r15), %rax
    cmpb	$93, (%rax)
    jne	.LBB6_90
# %bb.55:                               # %next.626
    movl	%r13d, %ebp
    andl	$7, %ebp
    movq	8(%r15), %rcx
    movzbl	(%rcx), %eax
    leal	-119(%rax), %edx
    cmpb	$2, %dl
    jae	.LBB6_83
# %bb.56:                               # %bb.integer_transfer
    movzbl	%al, %edx
    cmpb	$119, %al
    sete	%r12b
    movq	%rsi, %r8
    callq	asmx_arm_register
    jmp	.LBB6_86
.LBB6_83:                               # %next.639
    testq	%rbp, %rbp
    jne	.LBB6_90
# %bb.85:                               # %next.641
    xorl	%r12d, %r12d
    cmpb	$115, %al
    sete	%r12b
    movq	%r12, %rdx
    xorq	$5, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_float_register
.LBB6_86:                               # %bb.native_width
    movq	%rax, %r15
    testq	%rax, %rax
    je	.LBB6_90
# %bb.87:                               # %next.661
    movzbl	(%r15), %eax
    movb	%al, 39(%rsp)                   # 1-byte Spill
    cmpb	$48, %al
    jne	.LBB6_92
# %bb.88:                               # %next.661
    movl	%r13d, %eax
    andl	$8, %eax
    jne	.LBB6_92
.LBB6_90:
    xorl	%eax, %eax
.LBB6_91:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB6_92:                               # %next.672
    leaq	native_data_width32(%rip), %rax
    leaq	native_data_width64(%rip), %rcx
    testb	%r12b, %r12b
    cmovneq	%rax, %rcx
    cmpq	$3, %rbp
    ja	.LBB6_90
# %bb.93:                               # %next.672
    movq	%rcx, %r12
    leaq	.LJTI6_0(%rip), %rax
    movslq	(%rax,%rbp,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB6_94:                               # %bb.byte
    leaq	native_data_width8(%rip), %r12
    jmp	.LBB6_97
.LBB6_95:                               # %bb.half
    leaq	native_data_width16(%rip), %r12
    jmp	.LBB6_97
.LBB6_96:                               # %bb.signed
    leaq	native_data_signed32(%rip), %r12
.LBB6_97:                               # %bb.emit
    leaq	native_data_address_temp(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    movq	%r13, %rbx
    andq	$8, %rbx
    leaq	native_data_page_load(%rip), %rcx
    leaq	native_data_page_store(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%r12, %r9
    callq	asmx_render
    movq	%rax, %r14
    cmpb	$118, 39(%rsp)                  # 1-byte Folded Reload
    jne	.LBB6_100
# %bb.98:                               # %bb.emit
    testq	%rbx, %rbx
    jne	.LBB6_100
# %bb.99:                               # %next.717
    movl	$2, %r9d
    movq	%r14, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    callq	asmx_arm_vector_low
    jmp	.LBB6_29
.LBB6_100:                              # %bb.join
    testb	$8, %r13b
    je	.LBB6_30
    jmp	.LBB6_31
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_97-.LJTI6_0
    .long	.LBB6_94-.LJTI6_0
    .long	.LBB6_95-.LJTI6_0
    .long	.LBB6_96-.LJTI6_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm_address;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_address          # -- Begin function asmx_lower_arm_address
    .p2align	4
asmx_lower_arm_address:                 # @asmx_lower_arm_address
.seh_proc asmx_lower_arm_address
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
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %r14
    movq	160(%rsp), %rdi
    leaq	256(%rdx), %r13
    movq	%r8, %rcx
    movq	%r9, %rdx
    movq	%r13, %r8
    movq	%rsi, %r9
    callq	asmx_arm_page_begin
    testq	%rax, %rax
    je	.LBB7_4
# %bb.1:                                # %next.764
    movq	%rax, %r12
    movzbl	40(%rsi), %r9d
    movq	%rdi, %rcx
    movq	%rax, %rdx
    movq	%r13, %r8
    callq	asmx_remember_address
    testq	%rax, %rax
    je	.LBB7_20
# %bb.2:                                # %next.777
    leaq	native_data_page_kill(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    movq	%r12, %r9
    callq	asmx_render
.LBB7_3:                                # %common.ret
    movl	$1, %eax
    jmp	.LBB7_21
.LBB7_4:                                # %bb.maybe_low
    cmpq	$0, 64(%rdi)
    je	.LBB7_13
# %bb.5:                                # %next.792
    movq	%r15, %rax
    orq	$2, %rax
    cmpq	$11, %rax
    jne	.LBB7_14
# %bb.6:                                # %next.801
    xorl	%eax, %eax
    cmpq	$11, %r15
    sete	%al
    movq	24(%rbx,%rax,8), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB7_20
# %bb.7:                                # %next.814
    movq	%rax, %r13
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_address_register
    testq	%rax, %rax
    je	.LBB7_20
# %bb.8:                                # %next.821
    movq	%rax, %r12
    movq	(%rax), %rax
    movq	16(%rax), %rcx
    movq	%rcx, 48(%rsp)                  # 8-byte Spill
    movq	32(%rax), %rbp
    movq	8(%rbx), %rcx
    xorl	%edx, %edx
    cmpb	$119, (%rcx)
    setne	%dl
    addq	$119, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB7_11
# %bb.9:                                # %next.844
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_address_register
    testq	%rax, %rax
    je	.LBB7_11
# %bb.10:                               # %next.844
    cmpq	%r12, %rax
    jne	.LBB7_20
.LBB7_11:                               # %bb.apply
    movb	%bpl, 40(%rsi)
    movq	48(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%r14, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r15, %r9
    callq	asmx_arm_page_pair
    testq	%rax, %rax
    je	.LBB7_20
# %bb.12:                               # %next.877
    movq	%r12, %rcx
    callq	asmx_discard_address
    jmp	.LBB7_3
.LBB7_14:                               # %bb.ordinary_alu
    cmpq	$4, %r15
    jb	.LBB7_20
# %bb.15:                               # %next.884
    movq	(%rbx), %r14
    leaq	native_data_page_safe(%rip), %r15
    .p2align	4
.LBB7_16:                               # %next.891
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB7_18
# %bb.17:                               # %bb.look_alu
                                        #   in Loop: Header=BB7_16 Depth=1
    cmpb	$0, 4(%r15)
    leaq	4(%r15), %r15
    jne	.LBB7_16
    jmp	.LBB7_20
.LBB7_18:                               # %bb.checked_alu
    movq	8(%rbx), %rcx
    xorl	%edx, %edx
    cmpb	$119, (%rcx)
    setne	%dl
    addq	$119, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB7_20
# %bb.19:                               # %next.917
    movq	%rdi, %rcx
    movq	%rax, %rdx
    callq	asmx_address_register
    testq	%rax, %rax
    je	.LBB7_13
.LBB7_20:                               # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB7_21
.LBB7_13:
    xorl	%eax, %eax
.LBB7_21:                               # %common.ret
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
    .seh_endproc
                                        # -- End function
    .def	native_data_text;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_text                # -- Begin function native_data_text
    .p2align	4
native_data_text:                       # @native_data_text
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	native_external_data;
    .scl	2;
    .type	32;
    .endef
    .globl	native_external_data            # -- Begin function native_external_data
    .p2align	4
native_external_data:                   # @native_external_data
.seh_proc native_external_data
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
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %rbx
    leaq	56(%rcx), %r12
    movq	(%rdx), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    leaq	104(%rdx), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    addq	$120, %rdi
    xorl	%r13d, %r13d
    movq	$-1, %r14
    .p2align	4
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r12), %r12
    testq	%r12, %r12
    je	.LBB9_2
# %bb.3:                                # %next.952
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	8(%r12), %rbp
    movq	%rbp, %rcx
    movq	%rbx, %rdx
    callq	asmx_get_native_signature
    testq	%rax, %rax
    jne	.LBB9_6
# %bb.4:                                # %next.961
                                        #   in Loop: Header=BB9_1 Depth=1
    movq	16(%r12), %r15
    xorl	%edx, %edx
    testq	%r15, %r15
    sete	%dl
    orl	$-2, %edx
    movq	%rdi, 32(%rsp)
    movq	%rbp, %rcx
    movl	$1, %r8d
    movq	48(%rsp), %r9                   # 8-byte Reload
    callq	asmx_reference_function
    testl	%eax, %eax
    je	.LBB9_6
# %bb.5:                                # %next.980
                                        #   in Loop: Header=BB9_1 Depth=1
    orq	%r15, %r13
    testq	%r15, %r15
    leaq	native_thread_external(%rip), %rdx
    leaq	native_section_external(%rip), %rax
    cmoveq	%rax, %rdx
    movq	%rsi, %rcx
    leaq	8192(%rsi), %r8
    movq	%rbp, %r9
    callq	asmx_render
    movq	%rsi, %rcx
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    jne	.LBB9_1
    jmp	.LBB9_6
.LBB9_2:
    movq	%r13, %r14
.LBB9_6:                                # %common.ret
    movq	%r14, %rax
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
    .seh_endproc
                                        # -- End function
    .def	native_data_blob;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_data_blob
.LCPI10_0:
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
.LCPI10_1:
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
.LCPI10_2:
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
.LCPI10_3:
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
.LCPI10_4:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI10_5:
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
    .byte	255                             # 0xff
    .text
    .globl	native_data_blob
    .p2align	4
native_data_blob:                       # @native_data_blob
.seh_proc native_data_blob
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %rax
    movq	%rdx, %r14
    movq	%rcx, %rsi
    movq	176(%rsp), %rdi
    leaq	8192(%rdi), %r10
    movq	8(%r8), %rbx
    movq	16(%r8), %rdx
    movq	32(%r8), %r12
    movq	40(%r8), %r15
    movq	%r15, %xmm2
    movq	64(%r8), %rbp
    testb	$1, %dl
    leaq	native_section_const(%rip), %r8
    leaq	native_section_global(%rip), %rcx
    cmoveq	%r8, %rcx
    movq	%rcx, %xmm0
    testl	$1024, %edx                     # imm = 0x400
    leaq	native_section_public(%rip), %rdx
    leaq	native_thread_local(%rip), %r9
    cmoveq	%rdx, %r9
    movd	%eax, %xmm1
    movq	%rax, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$40, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	.LCPI10_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm7
    packuswb	%xmm4, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    punpckldq	%xmm7, %xmm1            # xmm1 = xmm1[0],xmm7[0],xmm1[1],xmm7[1]
    movdqa	%xmm2, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm2, %xmm4               # xmm4 = xmm2[0,1,0,1]
    movdqa	%xmm4, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    movdqa	%xmm2, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm3, %xmm7                    # xmm7 = xmm3[0],xmm7[1]
    andpd	%xmm6, %xmm7
    andpd	%xmm6, %xmm5
    packuswb	%xmm7, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    movdqa	.LCPI10_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm3, %xmm7
    pandn	%xmm2, %xmm7
    por	%xmm5, %xmm7
    psrlq	$40, %xmm2
    psrlq	$48, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movdqa	.LCPI10_2(%rip), %xmm5          # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm7
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm2              # xmm2 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm2, %xmm2            # xmm2 = xmm2[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm2, %xmm2              # xmm2 = xmm2[0,1,0,2,4,5,6,7]
    pandn	%xmm2, %xmm5
    por	%xmm7, %xmm5
    movq	%r15, %rax
    shrq	$56, %rax
    movdqa	.LCPI10_3(%rip), %xmm2          # xmm2 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm5
    movd	%eax, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    punpcklqdq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0]
    movdqu	%xmm1, 8192(%rdi)
    pshufd	$68, %xmm0, %xmm4               # xmm4 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm5
    psrlq	$8, %xmm5
    movdqa	%xmm4, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm5, %xmm1                    # xmm1 = xmm5[0],xmm1[1]
    pandn	%xmm0, %xmm3
    psrlq	$24, %xmm0
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm1
    packuswb	%xmm4, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm3, %xmm1
    movq	%rcx, %rax
    shrq	$40, %rax
    movdqa	.LCPI10_4(%rip), %xmm0          # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%eax, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm0
    por	%xmm1, %xmm0
    movq	%rcx, %rax
    shrq	$48, %rax
    movdqa	.LCPI10_5(%rip), %xmm1          # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8208(%rdi)
    leaq	native_section_header(%rip), %rdx
    movq	%rdi, %rcx
    movq	%r10, %r8
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	fputs
    movl	$1, %r13d
    cmpl	$-1, %eax
    je	.LBB10_6
# %bb.1:                                # %next.1066
    cmpq	$8, %rbx
    jne	.LBB10_2
# %bb.3:                                # %bb.zero
    leaq	native_section_zero(%rip), %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    jne	.LBB10_4
    jmp	.LBB10_6
.LBB10_2:                               # %next.1070
    addq	%r14, %r12
    movq	%rsi, %rcx
    movq	%r12, %rdx
    movq	%r15, %r8
    movq	%rdi, %r9
    callq	asmx_emit_native_hex
    testq	%rax, %rax
    jne	.LBB10_6
.LBB10_4:                               # %bb.align
    cmpq	$1, %rbp
    adcq	$0, %rbp
    leaq	-1(%rbp), %rax
    testq	%rax, %rbp
    jne	.LBB10_6
# %bb.5:                                # %next.1102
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
    movq	%xmm0, 8192(%rdi)
    leaq	native_section_align(%rip), %rdx
    movq	%rdi, %rcx
    leaq	8192(%rdi), %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%r13d, %r13d
    cmpl	$-1, %eax
    sete	%r13b
.LBB10_6:                               # %common.ret
    movq	%r13, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_native_hex;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_emit_native_hex            # -- Begin function asmx_emit_native_hex
    .p2align	4
asmx_emit_native_hex:                   # @asmx_emit_native_hex
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rsi
    pushq	%rdi
    pushq	%rbp
    pushq	%rbx
    subq	$40, %rsp
    movq	%rcx, %rsi
    testq	%r8, %r8
    je	.LBB11_1
# %bb.2:                                # %next.1128
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %r15
    leaq	native_section_open(%rip), %rcx
    movq	%rsi, %rdx
    callq	fputs
    movl	$1, %edi
    cmpl	$-1, %eax
    je	.LBB11_8
# %bb.3:                                # %bb.byte.preheader
    xorl	%r13d, %r13d
    leaq	native_section_hex(%rip), %rbp
    leaq	native_section_close(%rip), %r12
    movq	%rbx, %rax
    .p2align	4
.LBB11_4:                               # %bb.byte
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r15,%r13), %ecx
    movl	%ecx, %edx
    shrl	$4, %edx
    andl	$15, %ecx
    movzbl	(%rdx,%rbp), %edx
    movzbl	(%rcx,%rbp), %ecx
    movb	$92, (%rax)
    movb	%dl, 1(%rax)
    movb	%cl, 2(%rax)
    addq	$3, %rax
    incq	%r13
    movq	%rax, %rcx
    subq	%rbx, %rcx
    cmpq	$240, %rcx
    setb	%cl
    cmpq	%r14, %r13
    setb	%dl
    testb	%dl, %cl
    jne	.LBB11_4
# %bb.5:                                # %bb.flush
                                        #   in Loop: Header=BB11_4 Depth=1
    movb	$0, (%rax)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB11_8
# %bb.6:                                # %next.1184
                                        #   in Loop: Header=BB11_4 Depth=1
    movq	%rbx, %rax
    cmpq	%r14, %r13
    jb	.LBB11_4
    jmp	.LBB11_7
.LBB11_1:
    leaq	native_section_zero(%rip), %r12
.LBB11_7:                               # %bb.finish
    movq	%r12, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%edi, %edi
    cmpl	$-1, %eax
    sete	%dil
.LBB11_8:                               # %bb.done
    movq	%rdi, %rax
    addq	$40, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
                                        # -- End function
    .def	native_data_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_symbol              # -- Begin function native_data_symbol
    .p2align	4
native_data_symbol:                     # @native_data_symbol
.seh_proc native_data_symbol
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
    subq	$88, %rsp
    .seh_stackalloc 88
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %r12
    movq	208(%rsp), %rsi
    movzbl	8240(%rsi), %ebp
    movzbl	8241(%rsi), %r13d
    xorl	%edi, %edi
    movl	$4, %r8d
    xorl	%edx, %edx
    movq	%r13, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB12_15
# %bb.1:                                # %next.1219
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	asmx_elf_string
    movl	$1, %edi
    testq	%rax, %rax
    je	.LBB12_15
# %bb.2:                                # %next.1228
    movq	%rax, %rbx
    testb	%bpl, %bpl
    je	.LBB12_3
# %bb.4:                                # %bb.elf64
    movzbl	4(%r12), %r14d
    movzbl	5(%r12), %ebp
    movl	$8, %edx
    movl	$8, %r8d
    movq	%r12, %rcx
    movq	%r13, %r9
    callq	asmx_elf_word
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movl	$16, %edx
    movl	$8, %r8d
    jmp	.LBB12_5
.LBB12_3:                               # %next.1230
    movzbl	12(%r12), %r14d
    movzbl	13(%r12), %ebp
    movl	$4, %edx
    movl	$4, %r8d
    movq	%r12, %rcx
    movq	%r13, %r9
    callq	asmx_elf_word
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movl	$8, %edx
    movl	$4, %r8d
.LBB12_5:                               # %bb.metadata
    movq	%r12, %rcx
    movq	%r13, %r9
    callq	asmx_elf_word
    movzbl	%r14b, %ecx
    movl	%ecx, %r13d
    shrl	$4, %r13d
    andq	$15, %rcx
    sete	%r8b
    cmpq	$6, %rcx
    sete	%dl
    orb	%r8b, %dl
    cmpb	$36, (%rbx)
    jne	.LBB12_9
# %bb.6:                                # %bb.metadata
    testq	%r13, %r13
    jne	.LBB12_9
# %bb.7:                                # %bb.metadata
    testb	%dl, %dl
    je	.LBB12_9
# %bb.8:
    xorl	%edi, %edi
.LBB12_15:                              # %common.ret
    movq	%rdi, %rax
.LBB12_16:                              # %common.ret
    .seh_startepilogue
    addq	$88, %rsp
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
.LBB12_9:                               # %next.1291
    movq	16(%r15), %r12
    xorl	%r8d, %r8d
    cmpl	$2, %ecx
    setb	%r8b
    testl	$1024, %r12d                    # imm = 0x400
    movzbl	%dl, %ecx
    cmovnel	%ecx, %r8d
    cmpb	$47, %r14b
    ja	.LBB12_15
# %bb.10:                               # %next.1291
    testb	%r8b, %r8b
    je	.LBB12_15
# %bb.11:                               # %next.1313
    testb	$1, %bpl
    jne	.LBB12_15
# %bb.12:                               # %next.1324
    movq	40(%r15), %rcx
    subq	80(%rsp), %rcx                  # 8-byte Folded Reload
    setb	%dl
    cmpq	%rcx, %rax
    seta	%cl
    orb	%dl, %cl
    jne	.LBB12_15
# %bb.13:                               # %next.1339
    movq	%rax, %r15
    leaq	native_section_reserved(%rip), %rdx
    movl	$10, %r8d
    movq	%rbx, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB12_15
# %bb.14:                               # %next.1348
    movq	200(%rsp), %r14
    xorl	%edx, %edx
    testl	$1024, %r12d                    # imm = 0x400
    sete	%dl
    leaq	104(%r14), %r9
    leaq	120(%r14), %rax
    orl	$-2, %edx
    movq	%rax, 32(%rsp)
    movq	%rbx, %rcx
    movl	$1, %r8d
    callq	asmx_reference_function
    testl	%eax, %eax
    je	.LBB12_15
# %bb.17:                               # %next.1366
    andb	$3, %bpl
    cmpq	$2, %r13
    leaq	native_section_weak(%rip), %rax
    leaq	native_section_public(%rip), %rcx
    cmovneq	%rcx, %rax
    testq	%r13, %r13
    leaq	native_section_local(%rip), %rdx
    cmovneq	%rax, %rdx
    leaq	native_section_hidden(%rip), %rax
    cmoveq	%rcx, %rax
    movq	192(%rsp), %r8
    cmpb	$2, %bpl
    cmovneq	%rcx, %rax
    testl	$1024, %r12d                    # imm = 0x400
    leaq	native_thread_alias(%rip), %r9
    cmoveq	%rcx, %r9
    movq	80(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, 40(%rsp)
    movq	%r8, 32(%rsp)
    movq	%r9, 64(%rsp)
    movq	%rax, 56(%rsp)
    movq	%rdx, 48(%rsp)
    movq	%r14, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r15, %r9
    callq	native_data_alias
    jmp	.LBB12_16
    .seh_endproc
                                        # -- End function
    .def	native_data_alias;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_data_alias
.LCPI13_0:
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
    .globl	native_data_alias
    .p2align	4
native_data_alias:                      # @native_data_alias
.seh_proc native_data_alias
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$48, %rsp
    .seh_stackalloc 48
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rax
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	8192(%rdx), %rbx
    movd	%r9d, %xmm0
    movq	%r9, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI13_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	128(%rsp), %xmm1                # xmm1 = mem[0],zero,zero,zero
    movq	128(%rsp), %xmm2                # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 8192(%rdx)
    movd	136(%rsp), %xmm0                # xmm0 = mem[0],zero,zero,zero
    movq	136(%rsp), %xmm1                # xmm1 = mem[0],zero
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
    movd	144(%rsp), %xmm1                # xmm1 = mem[0],zero,zero,zero
    movq	144(%rsp), %xmm2                # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 8208(%rdx)
    leaq	native_alias_head(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r8
    movq	%rax, %r9
    callq	asmx_render
    movd	112(%rsp), %xmm0                # xmm0 = mem[0],zero,zero,zero
    movq	112(%rsp), %xmm1                # xmm1 = mem[0],zero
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
    movq	%xmm0, 8200(%rsi)
    movd	120(%rsp), %xmm0                # xmm0 = mem[0],zero,zero,zero
    movq	120(%rsp), %xmm1                # xmm1 = mem[0],zero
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
    movq	%xmm0, 8216(%rsi)
    leaq	native_alias_tail(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	(%rdi), %rdx
    movq	%rsi, %rcx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	native_data_symbols;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_symbols             # -- Begin function native_data_symbols
    .p2align	4
native_data_symbols:                    # @native_data_symbols
.seh_proc native_data_symbols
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
    .seh_endprologue
    movq	%r9, %rdi
    movq	%rcx, %r15
    movq	248(%rsp), %r9
    movq	224(%rsp), %rax
    movzbl	8240(%r9), %ebp
    xorl	%ecx, %ecx
    testb	%bpl, %bpl
    setne	%cl
    leaq	16(,%rcx,8), %r14
    movl	$1, %esi
    cmpq	%r14, 72(%rax)
    jne	.LBB14_18
# %bb.1:                                # %next.1495
    movzbl	8241(%r9), %r12d
    movq	40(%rax), %rbx
    movq	48(%rax), %r9
    movq	32(%rax), %r13
    addq	%r15, %r13
    movq	%rdi, 32(%rsp)
    movq	%r15, %rcx
    movq	%rdx, 96(%rsp)                  # 8-byte Spill
    movq	%r8, 80(%rsp)                   # 8-byte Spill
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB14_18
# %bb.2:                                # %next.1520
    cmpq	$3, 8(%rdi)
    jne	.LBB14_18
# %bb.3:                                # %next.1526
    xorl	%eax, %eax
    testb	%bpl, %bpl
    sete	%cl
    testq	%rbx, %rbx
    je	.LBB14_17
# %bb.4:                                # %next.1542.lr.ph
    movq	40(%rdi), %rdx
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    movq	32(%rdi), %rdx
    addq	%r15, %rdx
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rdx), %rdx
    movq	%rdx, 104(%rsp)                 # 8-byte Spill
    movb	%cl, %al
    leaq	6(,%rax,8), %rax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    xorl	%eax, %eax
    testb	%bpl, %bpl
    sete	%al
    leaq	4(,%rax,8), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    jmp	.LBB14_5
    .p2align	4
.LBB14_16:                              # %bb.advance
                                        #   in Loop: Header=BB14_5 Depth=1
    addq	%r14, %r13
    testq	%rbx, %rbx
    je	.LBB14_17
.LBB14_5:                               # %next.1542
                                        # =>This Inner Loop Header: Depth=1
    subq	%r14, %rbx
    jb	.LBB14_18
# %bb.6:                                # %next.1550
                                        #   in Loop: Header=BB14_5 Depth=1
    movl	$2, %r8d
    movq	%r13, %rcx
    movq	112(%rsp), %rdx                 # 8-byte Reload
    movq	%r12, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB14_11
# %bb.7:                                # %next.1560
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	%rax, %rbp
    cmpq	104(%rsp), %rax                 # 8-byte Folded Reload
    jae	.LBB14_16
# %bb.8:                                # %next.1565
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	232(%rsp), %rax
    cmpb	$0, (%rbp,%rax)
    je	.LBB14_16
# %bb.9:                                # %next.1570
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	%rdi, 32(%rsp)
    movq	%r15, %rcx
    movq	96(%rsp), %rdx                  # 8-byte Reload
    movq	80(%rsp), %r8                   # 8-byte Reload
    movq	%rbp, %r9
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB14_18
# %bb.10:                               # %next.1583
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	248(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	240(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	%rbp, 32(%rsp)
    movq	%r13, %rcx
    movq	64(%rsp), %rdx                  # 8-byte Reload
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	%rdi, %r9
    callq	native_data_symbol
    testq	%rax, %rax
    je	.LBB14_16
    jmp	.LBB14_18
    .p2align	4
.LBB14_11:                              # %bb.undefined
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	88(%rsp), %rax                  # 8-byte Reload
    movzbl	(%rax,%r13), %eax
    andb	$15, %al
    cmpb	$6, %al
    jne	.LBB14_16
# %bb.12:                               # %next.1611
                                        #   in Loop: Header=BB14_5 Depth=1
    movl	$4, %r8d
    movq	%r13, %rcx
    xorl	%edx, %edx
    movq	%r12, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB14_18
# %bb.13:                               # %next.1620
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	64(%rsp), %rcx                  # 8-byte Reload
    movq	72(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    callq	asmx_elf_string
    testq	%rax, %rax
    je	.LBB14_18
# %bb.14:                               # %next.1629
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	240(%rsp), %rcx
    movq	144(%rcx), %rdx
    movq	%rax, %rcx
    callq	asmx_find_native_external_data
    testq	%rax, %rax
    je	.LBB14_16
# %bb.15:                               # %next.1638
                                        #   in Loop: Header=BB14_5 Depth=1
    movq	$1, 16(%rax)
    jmp	.LBB14_16
.LBB14_17:
    xorl	%esi, %esi
.LBB14_18:                              # %common.ret
    movq	%rsi, %rax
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
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_native_elf_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_native_elf_data
.LCPI15_0:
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
.LCPI15_1:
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
.LCPI15_2:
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
.LCPI15_3:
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
    .globl	asmx_emit_native_elf_data
    .p2align	4
asmx_emit_native_elf_data:              # @asmx_emit_native_elf_data
.seh_proc asmx_emit_native_elf_data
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
    subq	$216, %rsp
    .seh_stackalloc 216
    movdqa	%xmm9, 192(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 192
    movdqa	%xmm8, 176(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 176
    movdqa	%xmm7, 160(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 160
    movapd	%xmm6, 144(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 144
    .seh_endprologue
    movq	%r8, %r12
    cmpq	$2, (%r8)
    movq	320(%rsp), %r15
    sete	8240(%r15)
    movq	%r9, %rsi
    cmpq	$2, 8(%r8)
    movq	%rdx, %rbx
    sete	8241(%r15)
    movq	%rcx, %rbp
    leaq	8248(%r15), %rax
    movq	56(%r8), %rdi
    movq	64(%r8), %r9
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movq	%rax, 32(%rsp)
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB15_1
# %bb.2:                                # %next.1685
    movq	%rsi, 104(%rsp)                 # 8-byte Spill
    movq	8288(%r15), %rax
    movq	%rax, 136(%rsp)                 # 8-byte Spill
    movq	8280(%r15), %r14
    addq	%rbp, %r14
    movl	$1, %r13d
    movl	$1, %edx
    movq	%rdi, %rcx
    callq	calloc
    testq	%rax, %rax
    je	.LBB15_60
# %bb.3:                                # %bb.sections.preheader
    movq	%rdi, %rcx
    movq	%rax, %rdi
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    cmpq	$2, %rcx
    jb	.LBB15_4
# %bb.5:                                # %next.1703.lr.ph
    movq	%rdi, 72(%rsp)                  # 8-byte Spill
    leaq	8328(%r15), %rax
    movq	%rax, 128(%rsp)                 # 8-byte Spill
    movl	$1, %r13d
    movl	$1, %edi
    movq	$0, 120(%rsp)                   # 8-byte Folded Spill
    movq	$0, 112(%rsp)                   # 8-byte Folded Spill
    movq	%rbx, 80(%rsp)                  # 8-byte Spill
    leaq	8248(%r15), %rsi
    jmp	.LBB15_6
    .p2align	4
.LBB15_12:                              #   in Loop: Header=BB15_6 Depth=1
    movq	320(%rsp), %r15
.LBB15_23:                              # %bb.next_section
                                        #   in Loop: Header=BB15_6 Depth=1
    incq	%rdi
    cmpq	96(%rsp), %rdi                  # 8-byte Folded Reload
    je	.LBB15_24
.LBB15_6:                               # %next.1703
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_14 Depth 2
    movq	%rsi, 32(%rsp)
    movq	%rbp, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB15_7
# %bb.8:                                # %next.1716
                                        #   in Loop: Header=BB15_6 Depth=1
    movq	8256(%r15), %rax
    cmpq	$8, %rax
    je	.LBB15_10
# %bb.9:                                # %next.1716
                                        #   in Loop: Header=BB15_6 Depth=1
    cmpq	$1, %rax
    jne	.LBB15_23
.LBB15_10:                              # %next.1727
                                        #   in Loop: Header=BB15_6 Depth=1
    movq	(%rsi), %r8
    movq	%r14, %rcx
    movq	136(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_elf_string
    testq	%rax, %rax
    je	.LBB15_7
# %bb.11:                               # %next.1738
                                        #   in Loop: Header=BB15_6 Depth=1
    movq	%rax, %r15
    cmpb	$46, (%rax)
    jne	.LBB15_12
# %bb.13:                               # %next.11.i.preheader
                                        #   in Loop: Header=BB15_6 Depth=1
    leaq	native_data_sections+9(%rip), %rsi
    leaq	native_data_sections(%rip), %rbx
    jmp	.LBB15_14
    .p2align	4
.LBB15_17:                              # %bb.advance.i
                                        #   in Loop: Header=BB15_14 Depth=2
    movq	%rsi, %rbx
    cmpb	$0, (%rsi)
    leaq	9(%rsi), %rsi
    je	.LBB15_18
.LBB15_14:                              # %next.11.i
                                        #   Parent Loop BB15_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rbx, %rcx
    callq	strlen
    movq	%rax, %r13
    movq	%r15, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB15_17
# %bb.15:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    movzbl	(%r15,%r13), %eax
    testl	%eax, %eax
    je	.LBB15_19
# %bb.16:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    cmpl	$46, %eax
    jne	.LBB15_17
.LBB15_19:                              # %next.1743
                                        #   in Loop: Header=BB15_6 Depth=1
    movq	320(%rsp), %rax
    movq	8264(%rax), %rsi
    movl	%esi, %eax
    andl	$6, %eax
    cmpl	$2, %eax
    movq	80(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB15_20
# %bb.21:                               # %next.1751
                                        #   in Loop: Header=BB15_6 Depth=1
    movl	$12, %r8d
    movq	%r15, %rcx
    leaq	native_section_relro(%rip), %rdx
    callq	strncmp
    andl	$1024, %esi                     # imm = 0x400
    orq	%rsi, 112(%rsp)                 # 8-byte Folded Spill
    cmpl	$1, %eax
    movl	$0, %eax
    adcb	$1, %al
    testq	%rsi, %rsi
    movzbl	%al, %eax
    movl	$3, %ecx
    cmovnel	%ecx, %eax
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movb	%al, (%rdi,%rcx)
    incq	120(%rsp)                       # 8-byte Folded Spill
    movl	$1, %r13d
    movq	320(%rsp), %r15
    jmp	.LBB15_22
.LBB15_18:                              #   in Loop: Header=BB15_6 Depth=1
    movl	$1, %r13d
    movq	320(%rsp), %r15
    movq	80(%rsp), %rbx                  # 8-byte Reload
.LBB15_22:                              # %bb.next_section
                                        #   in Loop: Header=BB15_6 Depth=1
    movq	88(%rsp), %rsi                  # 8-byte Reload
    jmp	.LBB15_23
.LBB15_1:
    movl	$1, %r13d
    jmp	.LBB15_60
.LBB15_4:
    xorl	%ebx, %ebx
    xorl	%esi, %esi
    movq	104(%rsp), %r14                 # 8-byte Reload
.LBB15_53:                              # %bb.externals
    movq	144(%r14), %rcx
    movq	%r14, %rdx
    movq	%r15, %r8
    callq	native_external_data
    movl	$1, %r13d
    testq	%rax, %rax
    js	.LBB15_59
# %bb.54:                               # %next.1984
    orq	%rsi, %rax
    je	.LBB15_55
# %bb.56:                               # %next.1989
    movq	136(%r14), %rax
    movq	8(%rax), %rcx
    testq	%rcx, %rcx
    je	.LBB15_58
# %bb.57:                               # %next.1995
    leaq	native_thread_target(%rip), %rdx
    callq	strstr
    testq	%rax, %rax
    je	.LBB15_59
.LBB15_58:                              # %bb.tls_declaration
    movq	(%r14), %rdx
    leaq	native_thread_intrinsic(%rip), %rcx
    callq	fputs
    xorl	%r13d, %r13d
    cmpl	$-1, %eax
    sete	%r13b
    jmp	.LBB15_59
.LBB15_7:
    movq	72(%rsp), %rdi                  # 8-byte Reload
    xorl	%ebx, %ebx
    jmp	.LBB15_59
.LBB15_24:                              # %bb.relocation_check
    cmpq	$0, 120(%rsp)                   # 8-byte Folded Reload
    je	.LBB15_25
# %bb.26:                               # %next.1780
    movl	$8, %edx
    movq	96(%rsp), %rcx                  # 8-byte Reload
    callq	calloc
    testq	%rax, %rax
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movq	104(%rsp), %r14                 # 8-byte Reload
    je	.LBB15_27
# %bb.28:                               # %next.1791.lr.ph
    movq	%rax, %rbx
    movl	$1, %r13d
    movapd	.LCPI15_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movl	$1, %esi
    jmp	.LBB15_29
.LBB15_36:                              # %next.1838
                                        #   in Loop: Header=BB15_29 Depth=1
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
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
    movq	%xmm0, (%rbx,%rax,8)
.LBB15_37:                              # %bb.next_relocation
                                        #   in Loop: Header=BB15_29 Depth=1
    incq	%rsi
    cmpq	%rsi, 96(%rsp)                  # 8-byte Folded Reload
    je	.LBB15_38
.LBB15_29:                              # %next.1791
                                        # =>This Inner Loop Header: Depth=1
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rbp, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %r8
    movq	%rsi, %r9
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB15_59
# %bb.30:                               # %next.1804
                                        #   in Loop: Header=BB15_29 Depth=1
    movq	8256(%r15), %rax
    cmpq	$9, %rax
    je	.LBB15_32
# %bb.31:                               # %next.1804
                                        #   in Loop: Header=BB15_29 Depth=1
    cmpq	$4, %rax
    jne	.LBB15_37
.LBB15_32:                              # %next.1815
                                        #   in Loop: Header=BB15_29 Depth=1
    movq	8304(%r15), %rax
    cmpq	96(%rsp), %rax                  # 8-byte Folded Reload
    jae	.LBB15_59
# %bb.33:                               # %next.1822
                                        #   in Loop: Header=BB15_29 Depth=1
    movzbl	(%rax,%rdi), %ecx
    testl	%ecx, %ecx
    je	.LBB15_37
# %bb.34:                               # %next.1822
                                        #   in Loop: Header=BB15_29 Depth=1
    cmpl	$3, %ecx
    je	.LBB15_59
# %bb.35:                               # %next.1831
                                        #   in Loop: Header=BB15_29 Depth=1
    cmpq	$0, (%rbx,%rax,8)
    je	.LBB15_36
    jmp	.LBB15_59
.LBB15_55:
    xorl	%r13d, %r13d
    jmp	.LBB15_59
.LBB15_25:
    xorl	%ebx, %ebx
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movq	104(%rsp), %r14                 # 8-byte Reload
.LBB15_47:                              # %next.1931.lr.ph
    movl	$1, %r13d
    movl	$1, %esi
    jmp	.LBB15_48
    .p2align	4
.LBB15_51:                              # %bb.next_table
                                        #   in Loop: Header=BB15_48 Depth=1
    incq	%rsi
    cmpq	%rsi, 96(%rsp)                  # 8-byte Folded Reload
    je	.LBB15_52
.LBB15_48:                              # %next.1931
                                        # =>This Inner Loop Header: Depth=1
    movq	128(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rbp, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %r8
    movq	%rsi, %r9
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB15_59
# %bb.49:                               # %next.1944
                                        #   in Loop: Header=BB15_48 Depth=1
    cmpq	$2, 8336(%r15)
    jne	.LBB15_51
# %bb.50:                               # %next.1950
                                        #   in Loop: Header=BB15_48 Depth=1
    movq	%r15, 56(%rsp)
    movq	%r14, 48(%rsp)
    movq	%rdi, 40(%rsp)
    movq	128(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rbp, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %r8
    movq	88(%rsp), %r9                   # 8-byte Reload
    callq	native_data_symbols
    testq	%rax, %rax
    je	.LBB15_51
    jmp	.LBB15_59
.LBB15_27:
    xorl	%ebx, %ebx
    jmp	.LBB15_59
.LBB15_52:
    movq	112(%rsp), %rsi                 # 8-byte Reload
    jmp	.LBB15_53
.LBB15_20:
    movq	72(%rsp), %rdi                  # 8-byte Reload
    xorl	%ebx, %ebx
    movl	$1, %r13d
    jmp	.LBB15_59
.LBB15_38:                              # %bb.emit
    movq	(%r14), %rsi
    movq	%rbx, %r15
    leaq	8(%rbx), %rdi
    movl	$1, %r14d
    movdqa	.LCPI15_1(%rip), %xmm7          # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI15_2(%rip), %xmm8          # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI15_3(%rip), %xmm9          # xmm9 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movl	$1, %r13d
    jmp	.LBB15_39
.LBB15_43:                              # %next.1888
                                        #   in Loop: Header=BB15_39 Depth=1
    movq	%rdx, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rbp, %rdx
    movq	88(%rsp), %r8                   # 8-byte Reload
    movq	%r14, %r9
    callq	native_data_blob
    testq	%rax, %rax
    je	.LBB15_45
    jmp	.LBB15_41
.LBB15_39:                              # %next.1851
                                        # =>This Inner Loop Header: Depth=1
    movq	72(%rsp), %rax                  # 8-byte Reload
    movzbl	(%rax,%r14), %ebx
    testb	%bl, %bl
    je	.LBB15_45
# %bb.40:                               # %next.1856
                                        #   in Loop: Header=BB15_39 Depth=1
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rbp, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %r8
    movq	%r14, %r9
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB15_41
# %bb.42:                               # %next.1869
                                        #   in Loop: Header=BB15_39 Depth=1
    movq	320(%rsp), %rdx
    movq	8264(%rdx), %rcx
    xorl	%eax, %eax
    cmpb	$2, %bl
    sete	%al
    notq	%rax
    andq	%rcx, %rax
    movq	%rax, %xmm0
    movdqa	%xmm7, %xmm3
    pandn	%xmm0, %xmm3
    movq	%rcx, %xmm2
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm4, %xmm0                    # xmm0 = xmm4[0],xmm0[1]
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    andpd	%xmm6, %xmm5
    andpd	%xmm6, %xmm0
    packuswb	%xmm5, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    pand	%xmm8, %xmm0
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm8, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    pand	%xmm9, %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 8264(%rdx)
    movq	(%rdi), %rcx
    testq	%rcx, %rcx
    je	.LBB15_43
# %bb.61:                               # %bb.emit_relocated
                                        #   in Loop: Header=BB15_39 Depth=1
    andl	$1, %eax
    movq	%rdx, 56(%rsp)
    movq	104(%rsp), %rdx                 # 8-byte Reload
    movq	%rdx, 48(%rsp)
    movq	%rcx, 40(%rsp)
    movq	%r14, 32(%rsp)
    movq	%rax, 64(%rsp)
    movq	%rbp, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r12, %r8
    movq	72(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_native_relocated
    testq	%rax, %rax
    jne	.LBB15_41
.LBB15_45:                              # %bb.next_blob
                                        #   in Loop: Header=BB15_39 Depth=1
    incq	%r14
    addq	$8, %rdi
    cmpq	%r14, 96(%rsp)                  # 8-byte Folded Reload
    jne	.LBB15_39
# %bb.46:
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rbx
    movq	104(%rsp), %r14                 # 8-byte Reload
    movq	320(%rsp), %r15
    jmp	.LBB15_47
.LBB15_41:
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rbx
.LBB15_59:                              # %common.ret.sink.split
    movq	%rbx, %rcx
    callq	free
    movq	%rdi, %rcx
    callq	free
.LBB15_60:                              # %common.ret
    movq	%r13, %rax
    movaps	144(%rsp), %xmm6                # 16-byte Reload
    movaps	160(%rsp), %xmm7                # 16-byte Reload
    movaps	176(%rsp), %xmm8                # 16-byte Reload
    movaps	192(%rsp), %xmm9                # 16-byte Reload
    .seh_startepilogue
    addq	$216, %rsp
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
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_data_sections            # @native_data_sections
native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"

    .globl	native_section_header           # @native_section_header
native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "

    .globl	native_section_global           # @native_section_global
native_section_global:
    .asciz	"global"

    .globl	native_section_const            # @native_section_const
native_section_const:
    .asciz	"constant"

    .globl	native_section_open             # @native_section_open
native_section_open:
    .asciz	"c\""

    .globl	native_section_close            # @native_section_close
native_section_close:
    .asciz	"\""

    .globl	native_section_zero             # @native_section_zero
native_section_zero:
    .asciz	"zeroinitializer"

    .globl	native_section_align            # @native_section_align
native_section_align:
    .asciz	", align #0\n"

    .globl	native_section_hex              # @native_section_hex
native_section_hex:
    .ascii	"0123456789ABCDEF"

    .globl	native_section_public           # @native_section_public
native_section_public:
    .zero	1

    .globl	native_section_local            # @native_section_local
native_section_local:
    .asciz	"private"

    .globl	native_section_weak             # @native_section_weak
native_section_weak:
    .asciz	"weak"

    .globl	native_section_hidden           # @native_section_hidden
native_section_hidden:
    .asciz	" hidden"

    .globl	native_section_reserved         # @native_section_reserved
native_section_reserved:
    .asciz	"asmx.data."

    .globl	native_section_relro            # @native_section_relro
native_section_relro:
    .asciz	".data.rel.ro"

    .globl	native_thread_local             # @native_thread_local
native_thread_local:
    .asciz	"thread_local "

    .globl	native_thread_alias             # @native_thread_alias
native_thread_alias:
    .asciz	" thread_local"

    .globl	native_thread_intrinsic         # @native_thread_intrinsic
native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"

    .globl	native_thread_target            # @native_thread_target
native_thread_target:
    .asciz	"-linux-"

    .globl	native_alias_head               # @native_alias_head
native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."

    .globl	native_alias_tail               # @native_alias_tail
native_alias_tail:
    .asciz	"#1, i64 #3)\n"

    .globl	native_section_external         # @native_section_external
native_section_external:
    .asciz	"@#s = external global i8\n"

    .globl	native_thread_external          # @native_thread_external
native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"

    .globl	native_data_text_section        # @native_data_text_section
native_data_text_section:
    .asciz	".text"

    .globl	native_data_section_directive   # @native_data_section_directive
native_data_section_directive:
    .asciz	".section"

    .globl	native_data_stack               # @native_data_stack
native_data_stack:
    .asciz	".note.GNU-stack"

    .globl	native_data_stack_quoted        # @native_data_stack_quoted
native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""

    .globl	native_data_a64_adr             # @native_data_a64_adr
native_data_a64_adr:
    .asciz	"adr"

    .globl	native_data_rv_adr              # @native_data_rv_adr
native_data_rv_adr:
    .asciz	"lla"

    .globl	native_data_address             # @native_data_address
native_data_address:
    .asciz	"    addr #b, #s\n"

    .globl	native_data_adrp                # @native_data_adrp
native_data_adrp:
    .asciz	"adrp"

    .globl	native_data_a64_add             # @native_data_a64_add
native_data_a64_add:
    .asciz	"add"

    .globl	native_data_lo12                # @native_data_lo12
native_data_lo12:
    .asciz	"lo12"

    .globl	native_data_got                 # @native_data_got
native_data_got:
    .asciz	"got"

    .globl	native_data_got_lo12            # @native_data_got_lo12
native_data_got_lo12:
    .asciz	"got_lo12"

    .globl	native_data_ldr                 # @native_data_ldr
native_data_ldr:
    .asciz	"ldr"

    .globl	native_data_page_safe           # @native_data_page_safe
native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"

    .globl	native_data_a64_memory          # @native_data_a64_memory
native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"

    .globl	native_data_address_temp        # @native_data_address_temp
native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"

    .globl	native_data_page_kill           # @native_data_page_kill
native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	native_data_page_load           # @native_data_page_load
native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"

    .globl	native_data_page_store          # @native_data_page_store
native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"

    .globl	native_data_width8              # @native_data_width8
native_data_width8:
    .asciz	"8"

    .globl	native_data_width16             # @native_data_width16
native_data_width16:
    .asciz	"16"

    .globl	native_data_width32             # @native_data_width32
native_data_width32:
    .asciz	"32"

    .globl	native_data_signed32            # @native_data_signed32
native_data_signed32:
    .asciz	"32s"

    .globl	native_data_width64             # @native_data_width64
native_data_width64:
    .asciz	"64"

    .globl	native_data_directives          # @native_data_directives
native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"

