    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_clear_reservation;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_clear_reservation          # -- Begin function asmx_clear_reservation
    .p2align	4
asmx_clear_reservation:                 # @asmx_clear_reservation
# %bb.0:                                # %entry
    pushq	%rsi
    subq	$32, %rsp
    movq	%rcx, %rsi
    movq	80(%rcx), %rcx
    callq	free
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rsi)
    addq	$32, %rsp
    popq	%rsi
    retq
                                        # -- End function
    .def	asmx_reservation_label;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_reservation_label
.LCPI1_0:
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
    .globl	asmx_reservation_label
    .p2align	4
asmx_reservation_label:                 # @asmx_reservation_label
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    subq	$40, %rsp
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	80(%rcx), %rcx
    callq	free
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rsi)
    movq	%rdi, %rcx
    callq	strdup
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 80(%rsi)
    xorl	%ecx, %ecx
    testq	%rax, %rax
    setne	%cl
    movq	%rcx, %rax
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    retq
                                        # -- End function
    .def	reserve_punct;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_punct                   # -- Begin function reserve_punct
    .p2align	4
reserve_punct:                          # @reserve_punct
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %r8
    sete	%al
    retq
                                        # -- End function
    .def	reserve_width;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_width                   # -- Begin function reserve_width
    .p2align	4
reserve_width:                          # @reserve_width
# %bb.0:                                # %entry
    movzbl	3(%rcx), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,2), %rcx
    cmpb	$119, %al
    movl	$2, %eax
    cmovneq	%rcx, %rax
    retq
                                        # -- End function
    .def	reserve_order;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_order                   # -- Begin function reserve_order
    .p2align	4
reserve_order:                          # @reserve_order
.seh_proc reserve_order
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$0, 4(%rcx)
    je	.LBB4_1
# %bb.2:                                # %next.58
    movq	%rcx, %rsi
    addq	$4, %rsi
    leaq	reservation_acquire(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB4_5
# %bb.3:                                # %next.66
    leaq	reservation_release(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB4_5
# %bb.4:                                # %next.74
    leaq	reservation_full(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    setae	%cl
    leaq	-1(,%rcx,4), %rax
    jmp	.LBB4_5
.LBB4_1:
    xorl	%eax, %eax
.LBB4_5:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	reserve_address;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_address                 # -- Begin function reserve_address
    .p2align	4
reserve_address:                        # @reserve_address
.seh_proc reserve_address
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
    movq	%rdx, %rax
    subq	%r8, %rax
    addq	$-3, %rax
    cmpq	$1, %rax
    ja	.LBB5_6
# %bb.1:                                # %next.100
    movq	-24(%rcx,%rdx,8), %r10
    cmpb	$40, (%r10)
    jne	.LBB5_6
# %bb.2:                                # %next.111
    movq	-8(%rcx,%rdx,8), %r10
    cmpb	$41, (%r10)
    jne	.LBB5_6
# %bb.3:                                # %next.121
    testq	%rax, %rax
    je	.LBB5_8
# %bb.4:                                # %next.123
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%rcx,%r8,8), %rcx
    movq	%r9, %rbx
    movq	%r9, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_6
# %bb.5:                                # %next.135
    cmpq	$0, (%rbx)
    movq	%rsi, %rdx
    movq	%rdi, %rcx
    je	.LBB5_8
.LBB5_6:
    xorl	%eax, %eax
.LBB5_7:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB5_8:                                # %bb.known
    movq	-16(%rcx,%rdx,8), %rcx
    callq	asmx_rv_register
    jmp	.LBB5_7
    .seh_endproc
                                        # -- End function
    .def	reserve_load;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function reserve_load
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
    .globl	reserve_load
    .p2align	4
reserve_load:                           # @reserve_load
.seh_proc reserve_load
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
    movq	192(%rsp), %r15
    cmpq	$0, 80(%r15)
    sete	%al
    cmpq	$6, %r9
    setb	%r10b
    orb	%al, %r10b
    movq	$-1, %rax
    jne	.LBB6_26
# %bb.1:                                # %next.166
    movq	(%r8), %rbx
    movzbl	3(%rbx), %ebp
    xorl	%r10d, %r10d
    cmpb	$100, %bpl
    sete	%r10b
    leaq	(%r10,%r10,2), %r10
    cmpb	$119, %bpl
    movl	$2, %r13d
    cmovneq	%r10, %r13
    testq	%r13, %r13
    je	.LBB6_26
# %bb.2:                                # %next.173
    movq	200(%rsp), %r12
    cmpq	$11, %r12
    jne	.LBB6_4
# %bb.3:                                # %next.173
    cmpb	$100, %bpl
    je	.LBB6_26
.LBB6_4:                                # %next.182
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rcx, 80(%rsp)                  # 8-byte Spill
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    cmpb	$0, 4(%rbx)
    je	.LBB6_8
# %bb.5:                                # %next.58.i
    addq	$4, %rbx
    leaq	reservation_acquire(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    movl	$1, %r14d
    testq	%rcx, %rcx
    jne	.LBB6_9
# %bb.6:                                # %next.66.i
    leaq	reservation_release(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_20
.LBB6_7:
    movq	$-1, %rax
    jmp	.LBB6_26
.LBB6_8:
    xorl	%r14d, %r14d
.LBB6_9:                                # %next.194
    movq	16(%rdi), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB6_26
# %bb.10:                               # %next.201
    leaq	-6(%rsi), %r8
    cmpq	$1, %r8
    ja	.LBB6_26
# %bb.11:                               # %next.100.i
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	-24(%rdi,%rsi,8), %r9
    cmpb	$40, (%r9)
    jne	.LBB6_26
# %bb.12:                               # %next.111.i
    movq	-8(%rcx,%rdx,8), %r9
    cmpb	$41, (%r9)
    jne	.LBB6_26
# %bb.13:                               # %next.121.i
    testq	%r8, %r8
    je	.LBB6_16
# %bb.14:                               # %next.123.i
    movq	24(%rcx), %rcx
    movq	72(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_7
# %bb.15:                               # %next.135.i
    movq	72(%rsp), %rax                  # 8-byte Reload
    cmpq	$0, (%rax)
    movq	$-1, %rax
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    jne	.LBB6_26
.LBB6_16:                               # %reserve_address.exit
    movq	-16(%rcx,%rdx,8), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_7
# %bb.17:                               # %next.211
    movq	%rax, %rbx
    movq	8(%rdi), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_7
# %bb.18:                               # %next.218
    cmpb	$48, (%rax)
    je	.LBB6_7
# %bb.24:                               # %next.224
    movq	%rax, %rdi
    movq	%rax, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB6_26
# %bb.25:                               # %next.231
    movl	$1, %eax
    movq	%rax, %xmm1
    movd	%ebx, %xmm2
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	.LCPI6_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 88(%r15)
    movd	%edi, %xmm1
    movq	%rdi, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movd	%r13d, %xmm0
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 104(%r15)
    movq	%r14, 120(%r15)
    leaq	reservation_load(%rip), %rax
    movq	%rax, 56(%rsp)
    movq	%r14, 48(%rsp)
    movq	%r13, 40(%rsp)
    leaq	reservation_zero(%rip), %rax
    movq	%rax, 32(%rsp)
    movq	$0, 64(%rsp)
    leaq	reservation_observed(%rip), %r8
    movq	80(%rsp), %rcx                  # 8-byte Reload
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %rdx
    movq	%rbx, %r9
    callq	asmx_native_atomic_emit
    cmpq	$11, %r12
    leaq	reservation_lr32(%rip), %rcx
    leaq	reservation_lr32s(%rip), %r8
    cmoveq	%rcx, %r8
    cmpb	$100, %bpl
    leaq	reservation_lr64(%rip), %rdx
    cmovneq	%r8, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB6_26
.LBB6_20:                               # %next.74.i
    leaq	reservation_full(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movl	$3, %r14d
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB6_9
.LBB6_26:                               # %common.ret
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
    .seh_endproc
                                        # -- End function
    .def	reserve_store;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function reserve_store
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
    .globl	reserve_store
    .p2align	4
reserve_store:                          # @reserve_store
.seh_proc reserve_store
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
    .seh_endprologue
    movq	$-1, %rax
    cmpq	$8, %r9
    jb	.LBB7_25
# %bb.1:                                # %next.298
    movq	176(%rsp), %r15
    movq	(%r8), %rsi
    movzbl	3(%rsi), %r10d
    xorl	%r11d, %r11d
    cmpb	$100, %r10b
    sete	%r11b
    leaq	(%r11,%r11,2), %r11
    cmpb	$119, %r10b
    movl	$2, %r12d
    cmovneq	%r11, %r12
    cmpq	112(%r15), %r12
    jne	.LBB7_25
# %bb.2:                                # %next.310
    cmpb	$0, 4(%rsi)
    je	.LBB7_5
# %bb.3:                                # %next.58.i
    movq	%r9, %rbx
    movq	%r8, %rdi
    movq	%rcx, %r14
    movq	%rdx, %r13
    addq	$4, %rsi
    leaq	reservation_acquire(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_6
.LBB7_24:
    movq	$-1, %rax
    jmp	.LBB7_25
.LBB7_5:
    xorl	%r10d, %r10d
    xorl	%r11d, %r11d
    jmp	.LBB7_11
.LBB7_6:                                # %next.66.i
    leaq	reservation_release(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_8
# %bb.7:
    movl	$2, %r11d
    xorl	%r10d, %r10d
    jmp	.LBB7_10
.LBB7_8:                                # %next.74.i
    leaq	reservation_full(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_24
# %bb.9:
    movl	$3, %r11d
    movb	$1, %r10b
.LBB7_10:                               # %next.322
    movq	$-1, %rax
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rdi, %r8
    movq	%rbx, %r9
.LBB7_11:                               # %next.322
    movq	120(%r15), %rsi
    orq	%rsi, %r11
    cmpq	$3, %r11
    movl	$4, %edi
    cmovneq	%r11, %rdi
    cmpq	$3, %rsi
    cmoveq	%rsi, %rdi
    testb	%r10b, %r10b
    movl	$3, %r13d
    cmoveq	%rdi, %r13
    movq	16(%r8), %r10
    cmpb	$44, (%r10)
    jne	.LBB7_25
# %bb.12:                               # %next.349
    movq	32(%r8), %r10
    cmpb	$44, (%r10)
    jne	.LBB7_25
# %bb.13:                               # %next.356
    leaq	-8(%r9), %r10
    cmpq	$1, %r10
    ja	.LBB7_25
# %bb.14:                               # %next.100.i
    movq	-24(%r8,%r9,8), %r11
    cmpb	$40, (%r11)
    jne	.LBB7_25
# %bb.15:                               # %next.111.i
    movq	-8(%r8,%r9,8), %r11
    cmpb	$41, (%r11)
    jne	.LBB7_25
# %bb.16:                               # %next.121.i
    movq	%rcx, %rsi
    testq	%r10, %r10
    je	.LBB7_19
# %bb.17:                               # %next.123.i
    movq	%r9, %rdi
    movq	%r8, %rbx
    movq	40(%r8), %rcx
    movq	%rdx, %r14
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB7_24
# %bb.18:                               # %next.135.i
    movq	%r14, %rdx
    cmpq	$0, (%r14)
    movq	$-1, %rax
    movq	%rbx, %r8
    movq	%rdi, %r9
    je	.LBB7_19
.LBB7_25:                               # %common.ret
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
.LBB7_19:                               # %reserve_address.exit
    movq	%rdx, %rbp
    movq	%r8, %rbx
    movq	-16(%r8,%r9,8), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB7_24
# %bb.20:                               # %next.366
    movq	%rax, %rdi
    movq	96(%r15), %rdx
    movq	%rax, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_24
# %bb.21:                               # %next.375
    movq	8(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB7_24
# %bb.22:                               # %next.382
    cmpb	$48, (%rax)
    je	.LBB7_24
# %bb.30:                               # %next.388
    movq	%rax, %r14
    movq	%rax, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB7_24
# %bb.32:                               # %next.395
    movq	24(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB7_24
# %bb.33:                               # %next.402
    movq	%rax, %rbx
    cmpq	$0, 184(%rsp)
    je	.LBB7_35
# %bb.34:                               # %next.404
    movq	128(%r15), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_25
.LBB7_35:                               # %bb.emit
    movq	$3, 88(%r15)
    movd	%r14d, %xmm0
    movq	%r14, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 136(%r15)
    leaq	reservation_observed(%rip), %rax
    movq	%rax, 64(%rsp)
    leaq	reservation_cas(%rip), %rax
    movq	%rax, 56(%rsp)
    movq	%r13, 48(%rsp)
    movq	%r12, 40(%rsp)
    movq	%rbx, 32(%rsp)
    leaq	reservation_received(%rip), %r8
    movq	%rsi, %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r9
    callq	asmx_native_atomic_emit
    leaq	reservation_status(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbp, %r8
    movq	%r14, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB7_25
    .seh_endproc
                                        # -- End function
    .def	reserve_gp;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_gp                      # -- Begin function reserve_gp
    .p2align	4
reserve_gp:                             # @reserve_gp
# %bb.0:                                # %entry
    cmpq	$2, %rdx
    jne	asmx_rv_register                # TAILCALL
# %bb.1:                                # %bb.a64
    movzbl	(%rcx), %eax
    leal	-121(%rax), %edx
    cmpb	$-2, %dl
    jae	.LBB8_3
# %bb.2:                                # %common.ret
    xorl	%eax, %eax
    retq
.LBB8_3:                                # %next.475
    movzbl	%al, %edx
    jmp	asmx_arm_register               # TAILCALL
                                        # -- End function
    .def	reserve_prepare;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function reserve_prepare
.LCPI9_0:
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
    .globl	reserve_prepare
    .p2align	4
reserve_prepare:                        # @reserve_prepare
.seh_proc reserve_prepare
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
    movq	$-1, %rdi
    cmpq	$6, %rdx
    jne	.LBB9_19
# %bb.1:                                # %next.494
    movq	%r9, %rbx
    movq	%r8, %rsi
    movq	%rcx, %r14
    movq	128(%rsp), %r15
    movq	(%rcx), %r12
    leaq	reservation_alu(%rip), %r13
    .p2align	4
.LBB9_3:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rcx
    movq	%r13, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_4
# %bb.2:                                # %bb.next
                                        #   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	.LBB9_3
    jmp	.LBB9_19
.LBB9_4:                                # %bb.registers
    movq	8(%r14), %rcx
    cmpq	$2, %rbx
    jne	.LBB9_5
# %bb.6:                                # %bb.a64.i
    movzbl	(%rcx), %eax
    leal	-121(%rax), %edx
    cmpb	$-2, %dl
    jb	.LBB9_19
# %bb.7:                                # %next.475.i
    movzbl	%al, %edx
    movq	%r15, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    jne	.LBB9_9
    jmp	.LBB9_19
.LBB9_5:                                # %next.459.i
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB9_19
.LBB9_9:                                # %next.521
    movq	96(%rsi), %rdx
    movq	%rax, %r13
    movq	%rax, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_10
.LBB9_19:                               # %common.ret
    movq	%rdi, %rax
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
.LBB9_10:                               # %next.530
    movq	24(%r14), %rcx
    cmpq	$2, %rbx
    jne	.LBB9_11
# %bb.12:                               # %bb.a64.i40
    movzbl	(%rcx), %eax
    leal	-121(%rax), %edx
    cmpb	$-2, %dl
    jb	.LBB9_19
# %bb.13:                               # %next.475.i45
    movzbl	%al, %edx
    movq	%r15, %r8
    callq	asmx_arm_register
    jmp	.LBB9_14
.LBB9_11:                               # %next.459.i37
    callq	asmx_rv_register
.LBB9_14:                               # %reserve_gp.exit48
    testq	%rax, %rax
    je	.LBB9_19
# %bb.15:                               # %next.541
    movq	104(%rsi), %r12
    movq	%rax, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_16
.LBB9_18:                               # %bb.keep
    movq	$2, 88(%rsi)
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 128(%rsi)
    xorl	%edi, %edi
    jmp	.LBB9_19
.LBB9_16:                               # %next.550
    movq	40(%r14), %rcx
    movq	%rbx, %rdx
    movq	%r15, %r8
    callq	reserve_gp
    testq	%rax, %rax
    je	.LBB9_19
# %bb.17:                               # %next.561
    movq	%rax, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_18
    jmp	.LBB9_19
    .seh_endproc
                                        # -- End function
    .def	reserve_retry;
    .scl	2;
    .type	32;
    .endef
    .globl	reserve_retry                   # -- Begin function reserve_retry
    .p2align	4
reserve_retry:                          # @reserve_retry
.seh_proc reserve_retry
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rsi
    movq	%rdx, %r12
    movq	%rcx, %rbx
    movq	(%rcx), %r14
    cmpq	$2, %r9
    leaq	reservation_bnez(%rip), %rax
    leaq	reservation_cbnz(%rip), %rdx
    cmovneq	%rax, %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_8
# %bb.1:                                # %next.597
    movq	$-1, %rdi
    cmpq	$4, %r12
    jne	.LBB10_17
# %bb.2:                                # %next.601
    movq	8(%rbx), %rcx
    cmpq	$2, %r15
    je	.LBB10_4
# %bb.3:                                # %next.459.i
    callq	asmx_rv_register
    testq	%rax, %rax
    jne	.LBB10_7
    jmp	.LBB10_17
.LBB10_8:                               # %bb.explicit
    cmpq	$2, %r15
    setne	%al
    cmpq	$6, %r12
    sete	%cl
    andb	%al, %cl
    movq	$-1, %rdi
    cmpb	$1, %cl
    jne	.LBB10_17
# %bb.9:                                # %next.629
    leaq	reservation_bne(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_17
# %bb.10:                               # %next.637
    movq	8(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB10_17
# %bb.11:                               # %next.644
    movq	%rax, %r14
    movq	24(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB10_17
# %bb.12:                               # %next.651
    movzbl	(%r14), %ecx
    cmpb	$48, %cl
    sete	%dl
    cmpb	$48, (%rax)
    setne	%r8b
    xorb	%dl, %r8b
    jne	.LBB10_17
# %bb.13:                               # %next.664
    cmpb	$48, %cl
    cmoveq	%rax, %r14
    movq	136(%rsi), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$40, %ecx
    jmp	.LBB10_14
.LBB10_4:                               # %bb.a64.i
    movzbl	(%rcx), %eax
    leal	-121(%rax), %edx
    cmpb	$-2, %dl
    jb	.LBB10_17
# %bb.5:                                # %next.475.i
    movq	128(%rsp), %r8
    movzbl	%al, %edx
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB10_17
.LBB10_7:                               # %next.612
    movq	136(%rsi), %rdx
    movq	%rax, %rcx
    callq	asmx_streq
    movl	$24, %ecx
.LBB10_14:                              # %next.664
    testq	%rax, %rax
    je	.LBB10_17
# %bb.15:                               # %bb.target
    movq	(%rbx,%rcx), %rcx
    movq	80(%rsi), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_16
# %bb.18:                               # %next.688
    movq	80(%rsi), %rcx
    callq	free
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rsi)
    xorl	%edi, %edi
    jmp	.LBB10_17
.LBB10_16:
    movq	$-1, %rdi
.LBB10_17:                              # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_rv_reservation;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_rv_reservation       # -- Begin function asmx_lower_rv_reservation
    .p2align	4
asmx_lower_rv_reservation:              # @asmx_lower_rv_reservation
.seh_proc asmx_lower_rv_reservation
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%r8, %r11
    movq	120(%rsp), %r10
    movq	112(%rsp), %r8
    movq	88(%r8), %rsi
    cmpq	$3, %rsi
    jne	.LBB11_1
# %bb.17:                               # %bb.retry
    movq	%rdx, 32(%rsp)
    movq	%r11, %rcx
    movq	%r9, %rdx
    movq	%r10, %r9
    callq	reserve_retry
    nop
.LBB11_7:                               # %common.ret
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB11_1:                               # %next.704
    movq	(%r11), %rax
    movzwl	(%rax), %edi
    cmpq	$29292, %rdi                    # imm = 0x726C
    je	.LBB11_3
# %bb.2:                                # %next.704
    cmpl	$25459, %edi                    # imm = 0x6373
    jne	.LBB11_11
.LBB11_3:                               # %next.717
    cmpb	$46, 2(%rax)
    jne	.LBB11_11
# %bb.4:                                # %next.723
    cmpl	$29292, %edi                    # imm = 0x726C
    jne	.LBB11_5
# %bb.9:                                # %bb.load
    movq	$-1, %rax
    testq	%rsi, %rsi
    jne	.LBB11_7
# %bb.10:                               # %next.746
    movq	%r11, %r8
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	reserve_load                    # TAILCALL
.LBB11_11:                              # %bb.other
    cmpq	$1, %rsi
    je	.LBB11_16
# %bb.12:                               # %bb.other
    movq	$-1, %rax
    testq	%rsi, %rsi
    jne	.LBB11_7
# %bb.13:                               # %next.767
    movd	%edi, %xmm0
    movd	%xmm0, %eax
    cmpb	$46, %al
    jne	.LBB11_15
# %bb.14:
    xorl	%eax, %eax
    jmp	.LBB11_7
.LBB11_16:                              # %bb.prepare
    movq	%rdx, 32(%rsp)
    movq	%r11, %rcx
    movq	%r9, %rdx
    movq	%r10, %r9
    callq	reserve_prepare
    jmp	.LBB11_7
.LBB11_5:                               # %next.725
    testq	%rsi, %rsi
    je	.LBB11_6
# %bb.8:                                # %next.727
    xorl	%eax, %eax
    cmpq	$2, %rsi
    sete	%al
    movq	%r8, 32(%rsp)
    movq	%rax, 40(%rsp)
    movq	%r11, %r8
    callq	reserve_store
    jmp	.LBB11_7
.LBB11_15:                              # %next.773
    movq	80(%r8), %rcx
    movq	%r8, %rsi
    callq	free
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 80(%rsi)
    xorl	%eax, %eax
    jmp	.LBB11_7
.LBB11_6:
    movq	$-1, %rax
    jmp	.LBB11_7
    .seh_endproc
                                        # -- End function
    .def	reserve_arm_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function reserve_arm_memory
.LCPI12_0:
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
    .globl	reserve_arm_memory
    .p2align	4
reserve_arm_memory:                     # @reserve_arm_memory
.seh_proc reserve_arm_memory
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
    movq	208(%rsp), %rbp
    xorl	%eax, %eax
    testq	%rbp, %rbp
    sete	%al
    leaq	6(,%rax,2), %r10
    movq	$-1, %rax
    cmpq	%r10, %r9
    jne	.LBB12_27
# %bb.1:                                # %next.818
    movq	16(%r8), %r9
    cmpb	$44, (%r9)
    jne	.LBB12_27
# %bb.2:                                # %next.825
    movl	$24, %r9d
    testq	%rbp, %rbp
    jne	.LBB12_4
# %bb.3:                                # %next.827
    movq	32(%r8), %r10
    movl	$40, %r9d
    cmpb	$44, (%r10)
    jne	.LBB12_27
.LBB12_4:                               # %bb.shape
    movq	(%r9,%r8), %r10
    cmpb	$91, (%r10)
    jne	.LBB12_27
# %bb.5:                                # %next.844
    movq	16(%r8,%r9), %r10
    cmpb	$93, (%r10)
    jne	.LBB12_27
# %bb.6:                                # %next.854
    movq	%rcx, %rsi
    movq	%r8, %r13
    movq	8(%r8,%r9), %rcx
    movq	%rdx, %r8
    movl	$120, %edx
    movq	%r8, %rdi
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB12_26
# %bb.7:                                # %next.869
    xorl	%ecx, %ecx
    testq	%rbp, %rbp
    sete	%cl
    shll	$4, %ecx
    movq	8(%r13,%rcx), %rcx
    movzbl	(%rcx), %r15d
    leal	-121(%r15), %edx
    cmpb	$-2, %dl
    jb	.LBB12_26
# %bb.10:                               # %next.885
    movq	%rax, %r14
    movzbl	%r15b, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB12_26
# %bb.11:                               # %next.894
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	200(%rsp), %rcx
    xorl	%r12d, %r12d
    cmpb	$119, %r15b
    sete	%bl
    callq	strlen
    movq	(%r13), %rcx
    movzbl	(%rcx,%rax), %edx
    testb	%dl, %dl
    je	.LBB12_18
# %bb.12:                               # %next.906
    cmpb	$119, %r15b
    jne	.LBB12_26
# %bb.13:                               # %next.908
    movq	%r14, %r8
    movq	%rax, %r9
    cmpb	$104, %dl
    movq	$-1, %rax
    je	.LBB12_15
# %bb.14:                               # %next.908
    movzbl	%dl, %r10d
    cmpl	$98, %r10d
    jne	.LBB12_27
.LBB12_15:                              # %next.917
    xorl	%r12d, %r12d
    cmpb	$104, %dl
    sete	%dl
    cmpb	$0, 1(%r9,%rcx)
    jne	.LBB12_27
# %bb.16:
    movb	%dl, %r12b
    jmp	.LBB12_19
.LBB12_18:
    movb	%bl, %r12b
    xorq	$3, %r12
    movq	$-1, %rax
    movq	%r14, %r8
.LBB12_19:                              # %bb.apply
    movq	216(%rsp), %rdx
    movq	192(%rsp), %rcx
    movq	88(%rcx), %rbx
    testq	%rbp, %rbp
    je	.LBB12_28
# %bb.20:                               # %next.929
    testq	%rbx, %rbx
    jne	.LBB12_27
# %bb.21:                               # %next.931
    cmpq	$0, 80(%rcx)
    je	.LBB12_27
# %bb.22:                               # %next.935
    movq	80(%rsp), %rbx                  # 8-byte Reload
    cmpb	$48, (%rbx)
    je	.LBB12_27
# %bb.23:                               # %next.941
    movq	%rdx, %rbp
    movq	%rcx, %r13
    movq	%rbx, %rcx
    movq	%r8, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    jne	.LBB12_27
# %bb.24:                               # %next.948
    movl	$1, %eax
    movq	%rax, %xmm1
    movd	%r14d, %xmm2
    movq	%r14, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	.LCPI12_0(%rip), %xmm0          # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 88(%r13)
    movd	%ebx, %xmm1
    movq	%rbx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movd	%r12d, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 104(%r13)
    movd	%ebp, %xmm1
    movq	%rbp, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 120(%r13)
    leaq	reservation_load(%rip), %rax
    movq	%rax, 56(%rsp)
    movq	%rbp, 48(%rsp)
    movq	%r12, 40(%rsp)
    leaq	reservation_zero(%rip), %rax
    movq	%rax, 32(%rsp)
    movq	$0, 64(%rsp)
    leaq	reservation_observed(%rip), %r8
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r9
    callq	asmx_native_atomic_emit
    cmpb	$120, %r15b
    leaq	reservation_lr64(%rip), %rcx
    leaq	reservation_lr32(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%rbx, %r9
.LBB12_25:                              # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB12_27
.LBB12_28:                              # %bb.store
    testq	%rbx, %rbx
    je	.LBB12_27
# %bb.29:                               # %next.1001
    cmpq	%r12, 112(%rcx)
    jne	.LBB12_27
# %bb.30:                               # %next.1008
    movq	%rdx, %r15
    movq	%rcx, %rbp
    movq	96(%rcx), %rdx
    movq	%r8, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB12_26
# %bb.31:                               # %next.1017
    movq	8(%r13), %rcx
    movl	$119, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB12_26
# %bb.32:                               # %next.1027
    cmpb	$48, (%rax)
    je	.LBB12_26
# %bb.36:                               # %next.1033
    movq	%rax, %r13
    movq	%rax, %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB12_26
# %bb.38:                               # %next.1040
    movq	%r13, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB12_40
.LBB12_26:
    movq	$-1, %rax
.LBB12_27:                              # %common.ret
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
.LBB12_40:                              # %next.1047
    cmpq	$2, %rbx
    movq	80(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB12_42
# %bb.41:                               # %next.1051
    movq	128(%rbp), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB12_27
.LBB12_42:                              # %bb.exchange
    orq	120(%rbp), %r15
    cmpq	$3, %r15
    movl	$4, %eax
    cmovneq	%r15, %rax
    movq	$3, 88(%rbp)
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI12_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 136(%rbp)
    leaq	reservation_observed(%rip), %rcx
    movq	%rcx, 64(%rsp)
    leaq	reservation_cas(%rip), %rcx
    movq	%rcx, 56(%rsp)
    movq	%rax, 48(%rsp)
    movq	%r12, 40(%rsp)
    movq	%rbx, 32(%rsp)
    leaq	reservation_received(%rip), %r8
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r9
    callq	asmx_native_atomic_emit
    leaq	reservation_status(%rip), %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    movq	%r13, %r9
    jmp	.LBB12_25
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm_reservation;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_reservation      # -- Begin function asmx_lower_arm_reservation
    .p2align	4
asmx_lower_arm_reservation:             # @asmx_lower_arm_reservation
.seh_proc asmx_lower_arm_reservation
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
    .seh_endprologue
    movq	%r9, %rdi
    movq	176(%rsp), %rsi
    movq	88(%rsi), %rbp
    cmpq	$3, %rbp
    jne	.LBB13_1
# %bb.18:                               # %bb.retry
    movq	%rdx, 32(%rsp)
    movl	$2, %r9d
    movq	%r8, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    callq	reserve_retry
    jmp	.LBB13_16
.LBB13_1:                               # %next.1120
    movq	%rcx, %rbx
    movq	%rdx, %r12
    movq	%r8, %r13
    movq	(%r8), %r15
    leaq	reservation_a64_ldxr(%rip), %r14
    movl	$4, %r8d
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB13_2
# %bb.5:                                # %next.1131
    leaq	reservation_a64_ldaxr(%rip), %r14
    movl	$5, %r8d
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB13_6
# %bb.7:                                # %next.1140
    leaq	reservation_a64_stxr(%rip), %r14
    movl	$4, %r8d
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB13_8
# %bb.9:                                # %next.1149
    leaq	reservation_a64_stlxr(%rip), %r14
    movl	$5, %r8d
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB13_10
# %bb.11:                               # %next.1158
    cmpq	$1, %rbp
    je	.LBB13_17
# %bb.12:                               # %next.1158
    movq	$-1, %rax
    testq	%rbp, %rbp
    jne	.LBB13_16
# %bb.13:                               # %next.1164
    cmpb	$46, (%r15)
    je	.LBB13_15
# %bb.14:                               # %next.1170
    movq	80(%rsi), %rcx
    callq	free
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rsi)
.LBB13_15:                              # %common.ret
    xorl	%eax, %eax
    jmp	.LBB13_16
.LBB13_2:
    movl	$1, %eax
    jmp	.LBB13_3
.LBB13_6:
    movl	$1, %eax
    movl	$1, %ecx
    jmp	.LBB13_4
.LBB13_8:
    xorl	%eax, %eax
.LBB13_3:                               # %bb.emit
    xorl	%ecx, %ecx
.LBB13_4:                               # %bb.emit
    movq	%r13, %r8
    movq	%r12, %rdx
    movq	%rcx, 56(%rsp)
    movq	%rax, 48(%rsp)
    movq	%r14, 40(%rsp)
    movq	%rsi, 32(%rsp)
    movq	%rbx, %rcx
    movq	%rdi, %r9
    callq	reserve_arm_memory
    nop
.LBB13_16:                              # %common.ret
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
.LBB13_10:
    movl	$2, %ecx
    xorl	%eax, %eax
    jmp	.LBB13_4
.LBB13_17:                              # %bb.alu
    movq	%r13, %rcx
    movq	%r12, 32(%rsp)
    movl	$2, %r9d
    movq	%rdi, %rdx
    movq	%rsi, %r8
    callq	reserve_prepare
    jmp	.LBB13_16
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	reservation_alu                 # @reservation_alu
reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"

    .globl	reservation_acquire             # @reservation_acquire
reservation_acquire:
    .asciz	".aq"

    .globl	reservation_release             # @reservation_release
reservation_release:
    .asciz	".rl"

    .globl	reservation_full                # @reservation_full
reservation_full:
    .asciz	".aqrl"

    .globl	reservation_bnez                # @reservation_bnez
reservation_bnez:
    .asciz	"bnez"

    .globl	reservation_bne                 # @reservation_bne
reservation_bne:
    .asciz	"bne"

    .globl	reservation_cbnz                # @reservation_cbnz
reservation_cbnz:
    .asciz	"cbnz"

    .globl	reservation_a64_ldxr            # @reservation_a64_ldxr
reservation_a64_ldxr:
    .asciz	"ldxr"

    .globl	reservation_a64_ldaxr           # @reservation_a64_ldaxr
reservation_a64_ldaxr:
    .asciz	"ldaxr"

    .globl	reservation_a64_stxr            # @reservation_a64_stxr
reservation_a64_stxr:
    .asciz	"stxr"

    .globl	reservation_a64_stlxr           # @reservation_a64_stlxr
reservation_a64_stlxr:
    .asciz	"stlxr"

    .globl	reservation_load                # @reservation_load
reservation_load:
    .asciz	"load"

    .globl	reservation_cas                 # @reservation_cas
reservation_cas:
    .asciz	"cas"

    .globl	reservation_zero                # @reservation_zero
reservation_zero:
    .asciz	"0"

    .globl	reservation_observed            # @reservation_observed
reservation_observed:
    .asciz	"__asmx_lr_value"

    .globl	reservation_received            # @reservation_received
reservation_received:
    .asciz	"__asmx_sc_value"

    .globl	reservation_lr64                # @reservation_lr64
reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"

    .globl	reservation_lr32                # @reservation_lr32
reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"

    .globl	reservation_lr32s               # @reservation_lr32s
reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"

    .globl	reservation_status              # @reservation_status
reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"

