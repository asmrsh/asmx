    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_clear_reservation          # -- Begin function asmx_clear_reservation
    .type	asmx_clear_reservation,@function
asmx_clear_reservation:                 # @asmx_clear_reservation
# %bb.0:                                # %entry
    pushq	%rbx
    movq	%rdi, %rbx
    movq	80(%rdi), %rdi
    callq	free@PLT
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rbx)
    popq	%rbx
    retq
    .size	asmx_clear_reservation,.-asmx_clear_reservation
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_reservation_label,@function
asmx_reservation_label:                 # @asmx_reservation_label
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	%rsi, %r14
    movq	%rdi, %rbx
    movq	80(%rdi), %rdi
    callq	free@PLT
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rbx)
    movq	%r14, %rdi
    callq	strdup@PLT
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
    movq	%xmm0, 80(%rbx)
    xorl	%ecx, %ecx
    testq	%rax, %rax
    setne	%cl
    movq	%rcx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .size	asmx_reservation_label,.-asmx_reservation_label
                                        # -- End function
    .globl	reserve_punct                   # -- Begin function reserve_punct
    .type	reserve_punct,@function
reserve_punct:                          # @reserve_punct
# %bb.0:                                # %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
    .size	reserve_punct,.-reserve_punct
                                        # -- End function
    .globl	reserve_width                   # -- Begin function reserve_width
    .type	reserve_width,@function
reserve_width:                          # @reserve_width
# %bb.0:                                # %entry
    movzbl	3(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,2), %rcx
    cmpb	$119, %al
    movl	$2, %eax
    cmovneq	%rcx, %rax
    retq
    .size	reserve_width,.-reserve_width
                                        # -- End function
    .globl	reserve_order                   # -- Begin function reserve_order
    .type	reserve_order,@function
reserve_order:                          # @reserve_order
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$0, 4(%rdi)
    je	.LBB4_1
# %bb.2:                                # %next.58
    movq	%rdi, %rbx
    addq	$4, %rbx
    movq	reservation_acquire@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB4_3
.LBB4_5:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB4_1:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB4_3:                                # %next.66
    .cfi_def_cfa_offset 16
    movq	reservation_release@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB4_5
# %bb.4:                                # %next.74
    movq	reservation_full@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    setae	%cl
    leaq	-1(,%rcx,4), %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	reserve_order,.-reserve_order
    .cfi_endproc
                                        # -- End function
    .globl	reserve_address                 # -- Begin function reserve_address
    .type	reserve_address,@function
reserve_address:                        # @reserve_address
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rsi, %rax
    subq	%rdx, %rax
    addq	$-3, %rax
    cmpq	$1, %rax
    jbe	.LBB5_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB5_2:                                # %next.100
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	-24(%rdi,%rsi,8), %r8
    cmpb	$40, (%r8)
    jne	.LBB5_11
# %bb.3:                                # %next.111
    movq	-8(%rdi,%rsi,8), %r8
    cmpb	$41, (%r8)
    jne	.LBB5_11
# %bb.4:                                # %next.121
    testq	%rax, %rax
    je	.LBB5_10
# %bb.5:                                # %next.123
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdi,%rdx,8), %rdi
    movq	%rcx, %r15
    movq	%rcx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_11
# %bb.6:                                # %next.135
    cmpq	$0, (%r15)
    movq	%rbx, %rsi
    movq	%r14, %rdi
    je	.LBB5_10
.LBB5_11:
    xorl	%eax, %eax
.LBB5_12:
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.LBB5_10:                               # %bb.known
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	-16(%rdi,%rsi,8), %rdi
    callq	asmx_rv_register@PLT
    jmp	.LBB5_12
    .size	reserve_address,.-reserve_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	reserve_load,@function
reserve_load:                           # @reserve_load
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    cmpq	$0, 80(%r8)
    sete	%al
    cmpq	$6, %rcx
    setb	%r10b
    orb	%al, %r10b
    movq	$-1, %rax
    jne	.LBB6_31
# %bb.1:                                # %next.166
    movq	(%rdx), %r12
    movzbl	3(%r12), %ebp
    xorl	%r10d, %r10d
    cmpb	$100, %bpl
    sete	%r10b
    leaq	(%r10,%r10,2), %r10
    cmpb	$119, %bpl
    movl	$2, %r14d
    cmovneq	%r10, %r14
    testq	%r14, %r14
    je	.LBB6_31
# %bb.2:                                # %next.173
    cmpq	$11, %r9
    jne	.LBB6_4
# %bb.3:                                # %next.173
    cmpb	$100, %bpl
    je	.LBB6_31
.LBB6_4:                                # %next.182
    movq	%rcx, %rbx
    movq	%rdx, %r15
    movq	%r8, %r13
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
    movq	%r9, 32(%rsp)                   # 8-byte Spill
    movq	%rsi, (%rsp)                    # 8-byte Spill
    cmpb	$0, 4(%r12)
    je	.LBB6_8
# %bb.5:                                # %next.58.i
    addq	$4, %r12
    movq	reservation_acquire@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    movl	$1, %r8d
    testq	%rcx, %rcx
    jne	.LBB6_9
# %bb.6:                                # %next.66.i
    movq	reservation_release@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_20
.LBB6_7:
    movq	$-1, %rax
    jmp	.LBB6_31
.LBB6_8:
    xorl	%r8d, %r8d
.LBB6_9:                                # %next.194
    movq	16(%r15), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB6_31
# %bb.10:                               # %next.201
    leaq	-6(%rbx), %rsi
    cmpq	$1, %rsi
    ja	.LBB6_31
# %bb.11:                               # %next.100.i
    movq	%r15, %rcx
    movq	%rbx, %rdx
    movq	-24(%r15,%rbx,8), %rdi
    cmpb	$40, (%rdi)
    jne	.LBB6_31
# %bb.12:                               # %next.111.i
    movq	-8(%rcx,%rdx,8), %rdi
    cmpb	$41, (%rdi)
    jne	.LBB6_31
# %bb.13:                               # %next.121.i
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    testq	%rsi, %rsi
    je	.LBB6_16
# %bb.14:                               # %next.123.i
    movq	24(%rcx), %rdi
    movq	(%rsp), %rsi                    # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_7
# %bb.15:                               # %next.135.i
    movq	(%rsp), %rax                    # 8-byte Reload
    cmpq	$0, (%rax)
    movq	$-1, %rax
    movq	%r15, %rcx
    movq	%rbx, %rdx
    jne	.LBB6_31
.LBB6_16:                               # %reserve_address.exit
    movq	-16(%rcx,%rdx,8), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_7
# %bb.17:                               # %next.211
    movq	%rax, %r12
    movq	8(%r15), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_7
# %bb.18:                               # %next.218
    cmpb	$48, (%rax)
    je	.LBB6_7
# %bb.24:                               # %next.224
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	%rax, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB6_31
# %bb.25:                               # %next.231
    movl	$1, %eax
    movq	%rax, %xmm1
    movd	%r12d, %xmm2
    movq	%r12, %xmm0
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
    movdqu	%xmm1, 88(%r13)
    movq	8(%rsp), %rax                   # 8-byte Reload
    movd	%eax, %xmm1
    movq	%rax, %xmm2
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
    movd	%r14d, %xmm0
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 104(%r13)
    movq	16(%rsp), %r10                  # 8-byte Reload
    movq	%r10, 120(%r13)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	reservation_load@GOTPCREL(%rip), %rax
    movq	reservation_observed@GOTPCREL(%rip), %rdx
    movq	reservation_zero@GOTPCREL(%rip), %r8
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%r12, %rcx
    movq	%r14, %r9
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    cmpq	$11, 32(%rsp)                   # 8-byte Folded Reload
    jne	.LBB6_27
# %bb.26:                               # %next.231
    movq	reservation_lr32@GOTPCREL(%rip), %rsi
    jmp	.LBB6_28
.LBB6_20:                               # %next.74.i
    movq	reservation_full@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movl	$3, %r8d
    testq	%rax, %rax
    movq	$-1, %rax
    jne	.LBB6_9
.LBB6_31:                               # %common.ret
    addq	$40, %rsp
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
.LBB6_27:
    .cfi_def_cfa_offset 96
    movq	reservation_lr32s@GOTPCREL(%rip), %rsi
.LBB6_28:                               # %next.231
    cmpb	$100, %bpl
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jne	.LBB6_30
# %bb.29:                               # %next.231
    movq	reservation_lr64@GOTPCREL(%rip), %rsi
.LBB6_30:                               # %next.231
    movq	%rax, %rdi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB6_31
    .size	reserve_load,.-reserve_load
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	reserve_store,@function
reserve_store:                          # @reserve_store
    .cfi_startproc
# %bb.0:                                # %entry
    movq	$-1, %rax
    cmpq	$8, %rcx
    jb	.LBB7_26
# %bb.1:                                # %next.298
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	(%rdx), %r14
    movzbl	3(%r14), %r10d
    xorl	%r11d, %r11d
    cmpb	$100, %r10b
    sete	%r11b
    leaq	(%r11,%r11,2), %r11
    cmpb	$119, %r10b
    movl	$2, %ebx
    cmovneq	%r11, %rbx
    cmpq	112(%r8), %rbx
    jne	.LBB7_25
# %bb.2:                                # %next.310
    cmpb	$0, 4(%r14)
    je	.LBB7_5
# %bb.3:                                # %next.58.i
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	%r9, %rbp
    movq	%r8, %r13
    movq	%rdi, %r15
    movq	%rsi, %r12
    addq	$4, %r14
    movq	reservation_acquire@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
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
    movq	reservation_release@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_8
# %bb.7:
    movl	$2, %r11d
    xorl	%r10d, %r10d
    jmp	.LBB7_10
.LBB7_8:                                # %next.74.i
    movq	reservation_full@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.9:
    movl	$3, %r11d
    movb	$1, %r10b
.LBB7_10:                               # %next.322
    movq	%r12, %rsi
    movq	$-1, %rax
    movq	%r15, %rdi
    movq	%r13, %r8
    movq	%rbp, %r9
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
.LBB7_11:                               # %next.322
    movq	120(%r8), %r14
    orq	%r14, %r11
    cmpq	$3, %r11
    movl	$4, %r15d
    cmovneq	%r11, %r15
    cmpq	$3, %r14
    cmoveq	%r14, %r15
    testb	%r10b, %r10b
    movl	$3, %ebp
    cmoveq	%r15, %rbp
    movq	16(%rdx), %r10
    cmpb	$44, (%r10)
    jne	.LBB7_25
# %bb.12:                               # %next.349
    movq	32(%rdx), %r10
    cmpb	$44, (%r10)
    jne	.LBB7_25
# %bb.13:                               # %next.356
    leaq	-8(%rcx), %r10
    cmpq	$1, %r10
    ja	.LBB7_25
# %bb.14:                               # %next.100.i
    movq	-24(%rdx,%rcx,8), %r11
    cmpb	$40, (%r11)
    jne	.LBB7_25
# %bb.15:                               # %next.111.i
    movq	-8(%rdx,%rcx,8), %r11
    cmpb	$41, (%r11)
    jne	.LBB7_25
# %bb.16:                               # %next.121.i
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movq	%r8, %r12
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    testq	%r10, %r10
    je	.LBB7_19
# %bb.17:                               # %next.123.i
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	40(%rdx), %rdi
    movq	%rsi, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.18:                               # %next.135.i
    movq	%r13, %rsi
    cmpq	$0, (%r13)
    movq	$-1, %rax
    movq	%r15, %rdx
    movq	%r14, %rcx
    je	.LBB7_19
.LBB7_25:
    addq	$40, %rsp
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
.LBB7_26:                               # %common.ret
    retq
.LBB7_19:                               # %reserve_address.exit
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    movq	%rdx, %r14
    movq	-16(%rdx,%rcx,8), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.20:                               # %next.366
    movq	%rax, %r15
    movq	96(%r12), %rsi
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.21:                               # %next.375
    movq	8(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.22:                               # %next.382
    cmpb	$48, (%rax)
    je	.LBB7_24
# %bb.31:                               # %next.388
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB7_24
# %bb.33:                               # %next.395
    movq	24(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB7_24
# %bb.34:                               # %next.402
    movq	%rax, %r13
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB7_36
# %bb.35:                               # %next.404
    movq	128(%r12), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_25
.LBB7_36:                               # %bb.emit
    movq	$3, 88(%r12)
    movq	24(%rsp), %rax                  # 8-byte Reload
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 136(%r12)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	reservation_observed@GOTPCREL(%rip), %rax
    movq	reservation_cas@GOTPCREL(%rip), %r10
    movq	reservation_received@GOTPCREL(%rip), %rdx
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rsi
    movq	%r15, %rcx
    movq	%r13, %r8
    movq	%rbx, %r9
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%rbp
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movq	reservation_status@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	24(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB7_25
    .size	reserve_store,.-reserve_store
    .cfi_endproc
                                        # -- End function
    .globl	reserve_gp                      # -- Begin function reserve_gp
    .type	reserve_gp,@function
reserve_gp:                             # @reserve_gp
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$2, %rsi
    jne	asmx_rv_register@PLT            # TAILCALL
# %bb.1:                                # %bb.a64
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jae	.LBB8_3
# %bb.2:                                # %common.ret
    xorl	%eax, %eax
    retq
.LBB8_3:                                # %next.475
    movzbl	%al, %esi
    jmp	asmx_arm_register@PLT           # TAILCALL
    .size	reserve_gp,.-reserve_gp
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	reserve_prepare,@function
reserve_prepare:                        # @reserve_prepare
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
    movq	$-1, %r14
    cmpq	$6, %rsi
    jne	.LBB9_19
# %bb.1:                                # %next.494
    movq	%rcx, %r15
    movq	%rdx, %rbx
    movq	%rdi, %r12
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	(%rdi), %rbp
    movq	reservation_alu@GOTPCREL(%rip), %r13
    .p2align	4
.LBB9_3:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_4
# %bb.2:                                # %bb.next
                                        #   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	.LBB9_3
    jmp	.LBB9_19
.LBB9_4:                                # %bb.registers
    movq	8(%r12), %rdi
    cmpq	$2, %r15
    jne	.LBB9_5
# %bb.6:                                # %bb.a64.i
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	.LBB9_19
# %bb.7:                                # %next.475.i
    movzbl	%al, %esi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    jne	.LBB9_9
    jmp	.LBB9_19
.LBB9_5:                                # %next.459.i
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB9_19
.LBB9_9:                                # %next.521
    movq	96(%rbx), %rsi
    movq	%rax, %r13
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_10
.LBB9_19:                               # %common.ret
    movq	%r14, %rax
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
.LBB9_10:                               # %next.530
    .cfi_def_cfa_offset 64
    movq	24(%r12), %rdi
    cmpq	$2, %r15
    jne	.LBB9_11
# %bb.12:                               # %bb.a64.i40
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	.LBB9_19
# %bb.13:                               # %next.475.i45
    movzbl	%al, %esi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	asmx_arm_register@PLT
    jmp	.LBB9_14
.LBB9_11:                               # %next.459.i37
    callq	asmx_rv_register@PLT
.LBB9_14:                               # %reserve_gp.exit48
    testq	%rax, %rax
    je	.LBB9_19
# %bb.15:                               # %next.541
    movq	104(%rbx), %rbp
    movq	%rax, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_16
.LBB9_18:                               # %bb.keep
    movq	$2, 88(%rbx)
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
    movq	%xmm0, 128(%rbx)
    xorl	%r14d, %r14d
    jmp	.LBB9_19
.LBB9_16:                               # %next.550
    movq	40(%r12), %rdi
    movq	%r15, %rsi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	reserve_gp@PLT
    testq	%rax, %rax
    je	.LBB9_19
# %bb.17:                               # %next.561
    movq	%rax, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_18
    jmp	.LBB9_19
    .size	reserve_prepare,.-reserve_prepare
    .cfi_endproc
                                        # -- End function
    .globl	reserve_retry                   # -- Begin function reserve_retry
    .type	reserve_retry,@function
reserve_retry:                          # @reserve_retry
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
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, (%rsp)                    # 8-byte Spill
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdi), %r13
    cmpq	$2, %rcx
    je	.LBB10_1
# %bb.2:                                # %entry
    movq	reservation_bnez@GOTPCREL(%rip), %rsi
    jmp	.LBB10_3
.LBB10_1:
    movq	reservation_cbnz@GOTPCREL(%rip), %rsi
.LBB10_3:                               # %entry
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_11
# %bb.4:                                # %next.597
    movq	$-1, %r15
    cmpq	$4, %rbx
    jne	.LBB10_20
# %bb.5:                                # %next.601
    movq	8(%r14), %rdi
    cmpq	$2, %rbp
    je	.LBB10_7
# %bb.6:                                # %next.459.i
    callq	asmx_rv_register@PLT
    jmp	.LBB10_9
.LBB10_11:                              # %bb.explicit
    cmpq	$2, %rbp
    setne	%al
    cmpq	$6, %rbx
    sete	%cl
    andb	%al, %cl
    movq	$-1, %r15
    cmpb	$1, %cl
    jne	.LBB10_20
# %bb.12:                               # %next.629
    movq	reservation_bne@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_20
# %bb.13:                               # %next.637
    movq	8(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB10_20
# %bb.14:                               # %next.644
    movq	%rax, %r12
    movq	24(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB10_20
# %bb.15:                               # %next.651
    movzbl	(%r12), %ecx
    cmpb	$48, %cl
    sete	%dl
    cmpb	$48, (%rax)
    setne	%sil
    xorb	%dl, %sil
    jne	.LBB10_20
# %bb.16:                               # %next.664
    cmpb	$48, %cl
    cmoveq	%rax, %r12
    movq	(%rsp), %rbx                    # 8-byte Reload
    movq	136(%rbx), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movl	$40, %ecx
    jmp	.LBB10_17
.LBB10_7:                               # %bb.a64.i
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	.LBB10_20
# %bb.8:                                # %next.475.i
    movzbl	%al, %esi
    movq	%r12, %rdx
    callq	asmx_arm_register@PLT
.LBB10_9:                               # %reserve_gp.exit
    testq	%rax, %rax
    movq	(%rsp), %rbx                    # 8-byte Reload
    je	.LBB10_20
# %bb.10:                               # %next.612
    movq	136(%rbx), %rsi
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    movl	$24, %ecx
.LBB10_17:                              # %next.664
    testq	%rax, %rax
    je	.LBB10_20
# %bb.18:                               # %bb.target
    movq	(%r14,%rcx), %rdi
    movq	80(%rbx), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_19
# %bb.21:                               # %next.688
    movq	80(%rbx), %rdi
    callq	free@PLT
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%rbx)
    xorl	%r15d, %r15d
    jmp	.LBB10_20
.LBB10_19:
    movq	$-1, %r15
.LBB10_20:                              # %common.ret
    movq	%r15, %rax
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
    .size	reserve_retry,.-reserve_retry
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_reservation       # -- Begin function asmx_lower_rv_reservation
    .type	asmx_lower_rv_reservation,@function
asmx_lower_rv_reservation:              # @asmx_lower_rv_reservation
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rsi, %r10
    movq	88(%r8), %rsi
    cmpq	$3, %rsi
    jne	.LBB11_1
# %bb.17:                               # %bb.retry
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r8, %rdx
    movq	%r9, %rcx
    movq	%r10, %r8
    jmp	reserve_retry@PLT               # TAILCALL
.LBB11_1:                               # %next.704
    movq	(%rdx), %rax
    movzwl	(%rax), %r11d
    cmpq	$29292, %r11                    # imm = 0x726C
    je	.LBB11_3
# %bb.2:                                # %next.704
    cmpl	$25459, %r11d                   # imm = 0x6373
    jne	.LBB11_11
.LBB11_3:                               # %next.717
    cmpb	$46, 2(%rax)
    jne	.LBB11_11
# %bb.4:                                # %next.723
    cmpl	$29292, %r11d                   # imm = 0x726C
    jne	.LBB11_5
# %bb.9:                                # %bb.load
    movq	$-1, %rax
    testq	%rsi, %rsi
    je	.LBB11_10
.LBB11_7:                               # %common.ret
    retq
.LBB11_11:                              # %bb.other
    cmpq	$1, %rsi
    je	.LBB11_16
# %bb.12:                               # %bb.other
    movq	$-1, %rax
    testq	%rsi, %rsi
    jne	.LBB11_7
# %bb.13:                               # %next.767
    movd	%r11d, %xmm0
    movd	%xmm0, %eax
    cmpb	$46, %al
    jne	.LBB11_15
# %bb.14:
    xorl	%eax, %eax
    retq
.LBB11_16:                              # %bb.prepare
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r8, %rdx
    movq	%r9, %rcx
    movq	%r10, %r8
    jmp	reserve_prepare@PLT             # TAILCALL
.LBB11_5:                               # %next.725
    testq	%rsi, %rsi
    je	.LBB11_6
# %bb.8:                                # %next.727
    xorl	%r9d, %r9d
    cmpq	$2, %rsi
    sete	%r9b
    movq	%r10, %rsi
    jmp	reserve_store@PLT               # TAILCALL
.LBB11_15:                              # %next.773
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	80(%r8), %rdi
    movq	%r8, %rbx
    callq	free@PLT
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 80(%rbx)
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    retq
.LBB11_10:                              # %next.746
    movq	%r10, %rsi
    jmp	reserve_load@PLT                # TAILCALL
.LBB11_6:
    movq	$-1, %rax
    retq
    .size	asmx_lower_rv_reservation,.-asmx_lower_rv_reservation
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	reserve_arm_memory,@function
reserve_arm_memory:                     # @reserve_arm_memory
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	112(%rsp), %r13
    xorl	%eax, %eax
    testq	%r13, %r13
    sete	%al
    leaq	6(,%rax,2), %r10
    movq	$-1, %rax
    cmpq	%r10, %rcx
    jne	.LBB12_8
# %bb.1:                                # %next.818
    movq	16(%rdx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB12_8
# %bb.2:                                # %next.825
    movl	$24, %ecx
    testq	%r13, %r13
    jne	.LBB12_4
# %bb.3:                                # %next.827
    movq	32(%rdx), %r10
    movl	$40, %ecx
    cmpb	$44, (%r10)
    jne	.LBB12_8
.LBB12_4:                               # %bb.shape
    movq	(%rcx,%rdx), %r10
    cmpb	$91, (%r10)
    jne	.LBB12_8
# %bb.5:                                # %next.844
    movq	16(%rdx,%rcx), %r10
    cmpb	$93, (%r10)
    jne	.LBB12_8
# %bb.6:                                # %next.854
    movq	%r9, %rbp
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    movq	%rdx, %r14
    movq	8(%rdx,%rcx), %rdi
    movq	%rsi, %rdx
    movl	$120, %esi
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB12_7
# %bb.9:                                # %next.869
    xorl	%ecx, %ecx
    testq	%r13, %r13
    sete	%cl
    shll	$4, %ecx
    movq	8(%r14,%rcx), %rdi
    movzbl	(%rdi), %r12d
    leal	-121(%r12), %ecx
    cmpb	$-2, %cl
    jb	.LBB12_7
# %bb.10:                               # %next.885
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movzbl	%r12b, %esi
    movq	24(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB12_7
# %bb.11:                               # %next.894
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    xorl	%ebx, %ebx
    cmpb	$119, %r12b
    sete	%r15b
    movq	%rbp, %rdi
    callq	strlen@PLT
    movq	(%r14), %rsi
    movzbl	(%rsi,%rax), %edi
    testb	%dil, %dil
    je	.LBB12_12
# %bb.13:                               # %next.906
    cmpb	$119, %r12b
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jne	.LBB12_7
# %bb.14:                               # %next.908
    movq	%rax, %r8
    cmpb	$104, %dil
    movq	$-1, %rax
    je	.LBB12_16
# %bb.15:                               # %next.908
    movzbl	%dil, %r9d
    cmpl	$98, %r9d
    jne	.LBB12_8
.LBB12_16:                              # %next.917
    xorl	%ebx, %ebx
    cmpb	$104, %dil
    sete	%dil
    cmpb	$0, 1(%r8,%rsi)
    jne	.LBB12_8
# %bb.17:
    movb	%dil, %bl
    jmp	.LBB12_18
.LBB12_12:
    movb	%r15b, %bl
    xorq	$3, %rbx
    movq	$-1, %rax
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
.LBB12_18:                              # %bb.apply
    movq	120(%rsp), %r15
    movq	88(%rdx), %rbp
    testq	%r13, %r13
    je	.LBB12_28
# %bb.19:                               # %next.929
    testq	%rbp, %rbp
    jne	.LBB12_8
# %bb.20:                               # %next.931
    cmpq	$0, 80(%rdx)
    je	.LBB12_8
# %bb.21:                               # %next.935
    movq	32(%rsp), %rdi                  # 8-byte Reload
    cmpb	$48, (%rdi)
    je	.LBB12_8
# %bb.22:                               # %next.941
    movq	%rbx, %r14
    movq	%rcx, %rsi
    movq	%rdi, %rbx
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    jne	.LBB12_8
# %bb.23:                               # %next.948
    movl	$1, %eax
    movq	%rax, %xmm1
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movd	%ecx, %xmm2
    movq	%rcx, %xmm0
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
    movq	%r15, %r10
    movq	16(%rsp), %r15                  # 8-byte Reload
    movdqu	%xmm1, 88(%r15)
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
    movq	%r14, %r9
    movd	%r9d, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 104(%r15)
    movd	%r10d, %xmm1
    movq	%r10, %xmm2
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
    movq	%xmm1, 120(%r15)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	reservation_load@GOTPCREL(%rip), %rax
    movq	reservation_observed@GOTPCREL(%rip), %rdx
    movq	reservation_zero@GOTPCREL(%rip), %r8
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	32(%rsp), %rsi                  # 8-byte Reload
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    cmpb	$120, %r12b
    jne	.LBB12_24
# %bb.25:                               # %next.948
    movq	reservation_lr64@GOTPCREL(%rip), %rsi
    jmp	.LBB12_26
.LBB12_28:                              # %bb.store
    testq	%rbp, %rbp
    je	.LBB12_8
# %bb.29:                               # %next.1001
    cmpq	%rbx, 112(%rdx)
    jne	.LBB12_8
# %bb.30:                               # %next.1008
    movq	96(%rdx), %rsi
    movq	%rcx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB12_7
# %bb.31:                               # %next.1017
    movq	8(%r14), %rdi
    movl	$119, %esi
    movq	24(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB12_7
# %bb.32:                               # %next.1027
    cmpb	$48, (%rax)
    je	.LBB12_7
# %bb.33:                               # %next.1033
    movq	%rbx, %r12
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB12_7
# %bb.34:                               # %next.1040
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB12_35
.LBB12_7:
    movq	$-1, %rax
.LBB12_8:                               # %common.ret
    addq	$56, %rsp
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
.LBB12_24:
    .cfi_def_cfa_offset 112
    movq	reservation_lr32@GOTPCREL(%rip), %rsi
.LBB12_26:                              # %next.948
    movq	%rax, %rdi
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	32(%rsp), %rcx                  # 8-byte Reload
.LBB12_27:                              # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB12_8
.LBB12_35:                              # %next.1047
    cmpq	$2, %rbp
    movq	32(%rsp), %r14                  # 8-byte Reload
    jne	.LBB12_37
# %bb.36:                               # %next.1051
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	128(%rax), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB12_8
.LBB12_37:                              # %bb.exchange
    movq	%r15, %rcx
    movq	16(%rsp), %r15                  # 8-byte Reload
    orq	120(%r15), %rcx
    cmpq	$3, %rcx
    movl	$4, %eax
    cmovneq	%rcx, %rax
    movq	$3, 88(%r15)
    movq	40(%rsp), %rbp                  # 8-byte Reload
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
    movapd	.LCPI12_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 136(%r15)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	reservation_observed@GOTPCREL(%rip), %r10
    movq	reservation_cas@GOTPCREL(%rip), %r11
    movq	reservation_received@GOTPCREL(%rip), %rdx
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rsi
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %r8
    movq	%r12, %r9
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%r11
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movq	reservation_status@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    jmp	.LBB12_27
    .size	reserve_arm_memory,.-reserve_arm_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_reservation      # -- Begin function asmx_lower_arm_reservation
    .type	asmx_lower_arm_reservation,@function
asmx_lower_arm_reservation:             # @asmx_lower_arm_reservation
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r14
    movq	%rsi, %rbx
    movq	88(%r8), %rbp
    cmpq	$3, %rbp
    jne	.LBB13_1
# %bb.19:                               # %bb.retry
    movl	$2, %ecx
    movq	%rdx, %rdi
    movq	%r14, %rsi
    movq	%r8, %rdx
    movq	%rbx, %r8
    addq	$24, %rsp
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
    jmp	reserve_retry@PLT               # TAILCALL
.LBB13_1:                               # %next.1120
    .cfi_def_cfa_offset 80
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%r8, %r15
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	(%rdx), %r13
    movq	reservation_a64_ldxr@GOTPCREL(%rip), %r12
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB13_2
# %bb.4:                                # %next.1131
    movq	reservation_a64_ldaxr@GOTPCREL(%rip), %r12
    movl	$5, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB13_5
# %bb.7:                                # %next.1140
    movq	reservation_a64_stxr@GOTPCREL(%rip), %r12
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB13_8
# %bb.9:                                # %next.1149
    movq	reservation_a64_stlxr@GOTPCREL(%rip), %r12
    movl	$5, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB13_10
# %bb.11:                               # %next.1158
    cmpq	$1, %rbp
    movq	8(%rsp), %rdi                   # 8-byte Reload
    je	.LBB13_18
# %bb.12:                               # %next.1158
    movq	$-1, %rax
    testq	%rbp, %rbp
    jne	.LBB13_16
# %bb.13:                               # %next.1164
    cmpb	$46, (%r13)
    je	.LBB13_15
# %bb.14:                               # %next.1170
    movq	80(%r15), %rdi
    callq	free@PLT
    xorps	%xmm0, %xmm0
    movups	%xmm0, 80(%r15)
.LBB13_15:                              # %common.ret
    xorl	%eax, %eax
.LBB13_16:                              # %common.ret
    addq	$24, %rsp
    .cfi_def_cfa_offset 56
    jmp	.LBB13_17
.LBB13_2:
    .cfi_def_cfa_offset 80
    movl	$1, %eax
    xorl	%r10d, %r10d
    jmp	.LBB13_6
.LBB13_5:
    movl	$1, %eax
    movl	$1, %r10d
    jmp	.LBB13_6
.LBB13_8:
    xorl	%eax, %eax
    xorl	%r10d, %r10d
    jmp	.LBB13_6
.LBB13_10:
    movl	$2, %r10d
    xorl	%eax, %eax
.LBB13_6:                               # %bb.emit
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rsi
    movq	%r14, %rcx
    movq	%r15, %r8
    movq	%r12, %r9
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    callq	reserve_arm_memory@PLT
    addq	$40, %rsp
    .cfi_adjust_cfa_offset -40
.LBB13_17:                              # %common.ret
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
.LBB13_18:                              # %bb.alu
    .cfi_def_cfa_offset 80
    movl	$2, %ecx
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%rbx, %r8
    addq	$24, %rsp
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
    jmp	reserve_prepare@PLT             # TAILCALL
    .size	asmx_lower_arm_reservation,.-asmx_lower_arm_reservation
    .cfi_endproc
                                        # -- End function
    .type	reservation_alu,@object         # @reservation_alu
    .section	.rodata,"a",@progbits
    .globl	reservation_alu
reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"
    .size	reservation_alu, 73

    .type	reservation_acquire,@object     # @reservation_acquire
    .globl	reservation_acquire
reservation_acquire:
    .asciz	".aq"
    .size	reservation_acquire, 4

    .type	reservation_release,@object     # @reservation_release
    .globl	reservation_release
reservation_release:
    .asciz	".rl"
    .size	reservation_release, 4

    .type	reservation_full,@object        # @reservation_full
    .globl	reservation_full
reservation_full:
    .asciz	".aqrl"
    .size	reservation_full, 6

    .type	reservation_bnez,@object        # @reservation_bnez
    .globl	reservation_bnez
reservation_bnez:
    .asciz	"bnez"
    .size	reservation_bnez, 5

    .type	reservation_bne,@object         # @reservation_bne
    .globl	reservation_bne
reservation_bne:
    .asciz	"bne"
    .size	reservation_bne, 4

    .type	reservation_cbnz,@object        # @reservation_cbnz
    .globl	reservation_cbnz
reservation_cbnz:
    .asciz	"cbnz"
    .size	reservation_cbnz, 5

    .type	reservation_a64_ldxr,@object    # @reservation_a64_ldxr
    .globl	reservation_a64_ldxr
reservation_a64_ldxr:
    .asciz	"ldxr"
    .size	reservation_a64_ldxr, 5

    .type	reservation_a64_ldaxr,@object   # @reservation_a64_ldaxr
    .globl	reservation_a64_ldaxr
reservation_a64_ldaxr:
    .asciz	"ldaxr"
    .size	reservation_a64_ldaxr, 6

    .type	reservation_a64_stxr,@object    # @reservation_a64_stxr
    .globl	reservation_a64_stxr
reservation_a64_stxr:
    .asciz	"stxr"
    .size	reservation_a64_stxr, 5

    .type	reservation_a64_stlxr,@object   # @reservation_a64_stlxr
    .globl	reservation_a64_stlxr
reservation_a64_stlxr:
    .asciz	"stlxr"
    .size	reservation_a64_stlxr, 6

    .type	reservation_load,@object        # @reservation_load
    .globl	reservation_load
reservation_load:
    .asciz	"load"
    .size	reservation_load, 5

    .type	reservation_cas,@object         # @reservation_cas
    .globl	reservation_cas
reservation_cas:
    .asciz	"cas"
    .size	reservation_cas, 4

    .type	reservation_zero,@object        # @reservation_zero
    .globl	reservation_zero
reservation_zero:
    .asciz	"0"
    .size	reservation_zero, 2

    .type	reservation_observed,@object    # @reservation_observed
    .globl	reservation_observed
reservation_observed:
    .asciz	"__asmx_lr_value"
    .size	reservation_observed, 16

    .type	reservation_received,@object    # @reservation_received
    .globl	reservation_received
reservation_received:
    .asciz	"__asmx_sc_value"
    .size	reservation_received, 16

    .type	reservation_lr64,@object        # @reservation_lr64
    .globl	reservation_lr64
reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"
    .size	reservation_lr64, 29

    .type	reservation_lr32,@object        # @reservation_lr32
    .globl	reservation_lr32
reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"
    .size	reservation_lr32, 31

    .type	reservation_lr32s,@object       # @reservation_lr32s
    .globl	reservation_lr32s
reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"
    .size	reservation_lr32s, 32

    .type	reservation_status,@object      # @reservation_status
    .globl	reservation_status
reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"
    .size	reservation_status, 45

    .section	".note.GNU-stack","",@progbits
