    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_clear_x86_tls              # -- Begin function asmx_clear_x86_tls
    .type	asmx_clear_x86_tls,@function
asmx_clear_x86_tls:                     # @asmx_clear_x86_tls
# %bb.0:                                # %entry
    pushq	%rbx
    movq	%rdi, %rbx
    movq	176(%rdi), %rdi
    testq	%rdi, %rdi
    je	.LBB0_2
# %bb.1:                                # %next.4
    callq	free@PLT
.LBB0_2:                                # %bb.cleared
    xorps	%xmm0, %xmm0
    movups	%xmm0, 176(%rbx)
    movups	%xmm0, 192(%rbx)
    movq	$0, 208(%rbx)
    popq	%rbx
    retq
.Lfunc_end0:
    .size	asmx_clear_x86_tls, .Lfunc_end0-asmx_clear_x86_tls
                                        # -- End function
    .globl	ie_address                      # -- Begin function ie_address
    .type	ie_address,@function
ie_address:                             # @ie_address
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$5, %rdx
    jb	.LBB1_13
# %bb.1:                                # %next.25
    movq	%r8, %r12
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rsi,%rdi), %rdi
    movq	ie_fs@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_13
# %bb.2:                                # %next.36
    movq	8(%r14,%rbx), %rax
    cmpb	$58, (%rax)
    jne	.LBB1_13
# %bb.3:                                # %next.47
    movq	16(%rbx,%r14), %rdi
    cmpb	$40, (%rdi)
    jne	.LBB1_5
# %bb.4:
    addq	$16, %rbx
.LBB1_9:                                # %bb.open_paren
    movq	8(%r14,%rbx), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    cmpq	%r15, %rax
    jne	.LBB1_13
# %bb.10:                               # %next.94
    movq	16(%rbx,%r14), %rax
    cmpb	$41, (%rax)
    jne	.LBB1_13
# %bb.11:
    addq	$16, %rbx
    jmp	.LBB1_12
.LBB1_5:                                # %next.58
    cmpq	$5, %r13
    je	.LBB1_13
# %bb.6:                                # %next.62
    movq	%r12, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_13
# %bb.7:                                # %next.69
    movq	24(%rbx,%r14), %rax
    cmpb	$40, (%rax)
    jne	.LBB1_13
# %bb.8:
    addq	$24, %rbx
    jmp	.LBB1_9
.LBB1_13:                               # %bb.no
    xorl	%ebx, %ebx
.LBB1_12:                               # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	ie_address, .Lfunc_end1-ie_address
    .cfi_endproc
                                        # -- End function
    .globl	ie_register                     # -- Begin function ie_register
    .type	ie_register,@function
ie_register:                            # @ie_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB2_3
# %bb.1:                                # %next.115
    movl	$52, %esi
    movq	%rbx, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB2_3
# %bb.2:                                # %next.121
    movl	$50, %esi
    movq	%rbx, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_3:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB2_4:                                # %next.127
    .cfi_def_cfa_offset 16
    movl	$49, %esi
    movq	%rbx, %rdi
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_x86_register@PLT           # TAILCALL
.Lfunc_end2:
    .size	ie_register, .Lfunc_end2-ie_register
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_preserves_basis         # -- Begin function x86_tls_preserves_basis
    .type	x86_tls_preserves_basis,@function
x86_tls_preserves_basis:                # @x86_tls_preserves_basis
# %bb.0:                                # %entry
    movzwl	(%rdi), %eax
    movzbl	2(%rdi), %ecx
    cmpq	$28525, %rax                    # imm = 0x6F6D
    sete	%dl
    cmpb	$118, %cl
    sete	%sil
    andb	%dl, %sil
    cmpq	$25697, %rax                    # imm = 0x6461
    sete	%dl
    cmpb	$100, %cl
    sete	%dil
    andb	%dl, %dil
    cmpq	$25964, %rax                    # imm = 0x656C
    sete	%al
    cmpb	$97, %cl
    sete	%cl
    andb	%al, %cl
    orb	%sil, %dil
    orb	%cl, %dil
    movzbl	%dil, %eax
    retq
.Lfunc_end3:
    .size	x86_tls_preserves_basis, .Lfunc_end3-x86_tls_preserves_basis
                                        # -- End function
    .globl	x86_add_thread_pointer          # -- Begin function x86_add_thread_pointer
    .type	x86_add_thread_pointer,@function
x86_add_thread_pointer:                 # @x86_add_thread_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$6, %rcx
    jne	.LBB4_8
# %bb.1:                                # %next.176
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rdi, %r14
    movq	%rsi, %rbx
    movq	%r8, %r12
    movq	(%rdx), %rdi
    movq	ie_add@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_14
# %bb.2:                                # %next.186
    movq	8(%r15), %rdi
    movq	ie_fs@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_14
# %bb.3:                                # %next.196
    movq	16(%r15), %rax
    cmpb	$58, (%rax)
    jne	.LBB4_14
# %bb.4:                                # %next.204
    movq	24(%r15), %rdi
    movq	ie_zero@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_14
# %bb.5:                                # %next.214
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_14
# %bb.6:                                # %next.222
    movq	40(%r15), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    cmpq	%r12, %rax
    jne	.LBB4_14
# %bb.7:                                # %next.233
    movq	%r12, %rcx
    movq	ie_materialize@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB4_15
.LBB4_8:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB4_14:
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    xorl	%eax, %eax
.LBB4_15:
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.Lfunc_end4:
    .size	x86_add_thread_pointer, .Lfunc_end4-x86_add_thread_pointer
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_initial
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
    .globl	asmx_lower_x86_tls_initial
    .type	asmx_lower_x86_tls_initial,@function
asmx_lower_x86_tls_initial:             # @asmx_lower_x86_tls_initial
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
    movq	%r8, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r15
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    movq	%rdi, %r14
    movq	(%rdx), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	192(%r8), %rbp
    cmpq	$7, %rcx
    jne	.LBB5_10
# %bb.1:                                # %next.258
    movq	ie_mov@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_10
# %bb.2:                                # %next.266
    movq	8(%r15), %r12
    movq	%r12, %rdi
    callq	asmx_x86_initial_symbol@PLT
    testq	%rax, %rax
    je	.LBB5_10
# %bb.3:                                # %next.273
    movq	16(%r15), %rcx
    movq	$-1, %rax
    cmpb	$40, (%rcx)
    jne	.LBB5_21
# %bb.4:                                # %next.281
    movq	24(%r15), %rdi
    movq	gd_rip@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_22
# %bb.5:                                # %next.291
    movq	32(%r15), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB5_21
# %bb.6:                                # %next.299
    movq	40(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_21
# %bb.7:                                # %next.307
    movq	48(%r15), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB5_22
# %bb.8:                                # %next.315
    movq	%rax, %r15
    movq	ie_rsp@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_52
.LBB5_22:
    movq	$-1, %rax
    jmp	.LBB5_21
.LBB5_10:                               # %bb.boundary
    testq	%rbp, %rbp
    je	.LBB5_20
# %bb.11:                               # %next.351
    movq	%r14, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    callq	x86_add_thread_pointer@PLT
    testq	%rax, %rax
    je	.LBB5_15
# %bb.12:                               # %bb.release
    movq	$0, 192(%rbx)
    movq	$0, 40(%rbx)
.LBB5_13:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_21
.LBB5_15:                               # %next.364
    movq	8(%rsp), %rax                   # 8-byte Reload
    movzbl	(%rax), %eax
    cmpl	$46, %eax
    je	.LBB5_19
# %bb.16:                               # %next.364
    cmpl	$106, %eax
    je	.LBB5_19
# %bb.17:                               # %next.375
    movq	gd_call@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_19
# %bb.18:                               # %next.383
    movq	gd_callq@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_23
.LBB5_19:                               # %bb.clear
    movq	$0, 192(%rbx)
.LBB5_20:                               # %common.ret
    xorl	%eax, %eax
.LBB5_21:                               # %common.ret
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
.LBB5_23:                               # %next.391
    .cfi_def_cfa_offset 112
    cmpq	$2, %r13
    jne	.LBB5_26
# %bb.24:                               # %next.395
    movq	8(%r15), %rax
    cmpb	$58, (%rax)
    je	.LBB5_19
    jmp	.LBB5_27
.LBB5_26:                               # %bb.scan
    jb	.LBB5_19
.LBB5_27:                               # %next.408.lr.ph
    movl	$5, %eax
    subq	%r13, %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movl	$1, %ecx
    movb	$1, %al
    movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB5_28:                               # %next.408.outer
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_30 Depth 2
    leaq	(,%rcx,8), %r14
    movq	%r13, %rax
    subq	%rcx, %rax
    jmp	.LBB5_30
.LBB5_29:                               # %bb.advance
                                        #   in Loop: Header=BB5_30 Depth=2
    incq	%rcx
    addq	$8, %r14
    movq	48(%rsp), %rax                  # 8-byte Reload
    decq	%rax
    cmpq	%r13, %rcx
    jae	.LBB5_49
.LBB5_30:                               # %next.408
                                        #   Parent Loop BB5_28 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    cmpq	$5, %rax
    jb	.LBB5_42
# %bb.31:                               # %next.25.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	(%r15,%r14), %rdi
    movq	ie_fs@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_42
# %bb.32:                               # %next.36.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	8(%r15,%r14), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_42
# %bb.33:                               # %next.47.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	16(%r15,%r14), %rdi
    cmpb	$40, (%rdi)
    jne	.LBB5_38
# %bb.34:                               #   in Loop: Header=BB5_30 Depth=2
    movq	24(%rsp), %rax                  # 8-byte Reload
    leaq	(,%rax,8), %r12
    addq	$16, %r12
.LBB5_35:                               # %bb.open_paren.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	8(%r12,%r15), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    cmpq	%rbp, %rax
    jne	.LBB5_42
# %bb.36:                               # %next.94.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	%r12, %rcx
    addq	$16, %rcx
    je	.LBB5_42
# %bb.37:                               # %next.94.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	16(%r12,%r15), %rax
    cmpb	$41, (%rax)
    jne	.LBB5_42
    jmp	.LBB5_48
.LBB5_38:                               # %next.58.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	40(%rsp), %rax                  # 8-byte Reload
    addq	24(%rsp), %rax                  # 8-byte Folded Reload
    je	.LBB5_42
# %bb.39:                               # %next.62.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_42
# %bb.40:                               # %next.69.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	24(%r15,%r14), %rax
    cmpb	$40, (%rax)
    jne	.LBB5_42
# %bb.41:                               #   in Loop: Header=BB5_30 Depth=2
    leaq	24(%r14), %r12
    jmp	.LBB5_35
.LBB5_42:                               # %bb.other
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	(%r15,%r14), %r12
    movl	$56, %esi
    movq	%r12, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.43:                               # %next.115.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$52, %esi
    movq	%r12, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.44:                               # %next.121.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$50, %esi
    movq	%r12, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.45:                               # %next.127.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$49, %esi
    movq	%r12, %rdi
    callq	asmx_x86_register@PLT
.LBB5_46:                               # %ie_register.exit
                                        #   in Loop: Header=BB5_30 Depth=2
    cmpq	%rbp, %rax
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB5_29
# %bb.47:                               # %next.443
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	$0, 192(%rbx)
    jmp	.LBB5_29
.LBB5_48:                               # %bb.advance.thread
                                        #   in Loop: Header=BB5_28 Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rcx, %r14
    callq	asmx_x86_mark_initial_tls@PLT
    shrq	$3, %r14
    incq	%r14
    movl	$0, 20(%rsp)                    # 4-byte Folded Spill
    movq	%r14, %rcx
    cmpq	%r13, %r14
    jb	.LBB5_28
    jmp	.LBB5_50
.LBB5_49:                               # %bb.continuation
    testb	$1, 20(%rsp)                    # 1-byte Folded Reload
    jne	.LBB5_19
.LBB5_50:                               # %next.449
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	x86_tls_preserves_basis@PLT
    testq	%rax, %rax
    jne	.LBB5_20
    jmp	.LBB5_19
.LBB5_52:                               # %next.323
    movq	ie_initial@GOTPCREL(%rip), %rcx
    movq	%r14, %rdi
    movq	32(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	asmx_x86_initial_tls@PLT
    movq	%rax, %rdi
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB5_21
# %bb.53:                               # %next.335
    movq	ie_kill@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 192(%rbx)
    jmp	.LBB5_13
.Lfunc_end5:
    .size	asmx_lower_x86_tls_initial, .Lfunc_end5-asmx_lower_x86_tls_initial
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_local_name              # -- Begin function x86_tls_local_name
    .type	x86_tls_local_name,@function
x86_tls_local_name:                     # @x86_tls_local_name
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %rbx
    movq	%rdi, %r15
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB6_1
# %bb.2:                                # %next.470
    addq	$56, %rbx
    xorl	%r14d, %r14d
    .p2align	4
.LBB6_3:                                # %bb.externs
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB6_4
# %bb.5:                                # %next.474
                                        #   in Loop: Header=BB6_3 Depth=1
    movq	8(%rbx), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_3
    jmp	.LBB6_6
.LBB6_1:
    xorl	%r14d, %r14d
    jmp	.LBB6_6
.LBB6_4:
    movl	$1, %r14d
.LBB6_6:                                # %common.ret
    movq	%r14, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end6:
    .size	x86_tls_local_name, .Lfunc_end6-x86_tls_local_name
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_module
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
    .globl	asmx_lower_x86_tls_module
    .type	asmx_lower_x86_tls_module,@function
asmx_lower_x86_tls_module:              # @asmx_lower_x86_tls_module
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    cmpq	$0, 200(%r8)
    je	.LBB7_27
# %bb.1:                                # %next.496
    movq	%rcx, %rbx
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	ld_rax@GOTPCREL(%rip), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    cmpq	$2, %rbx
    jb	.LBB7_26
# %bb.2:                                # %next.506.lr.ph.lr.ph
    movq	8(%rsp), %rax                   # 8-byte Reload
    addq	$56, %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movb	$1, %dl
    movl	$1, %ecx
    xorl	%eax, %eax
    movq	%r15, 16(%rsp)                  # 8-byte Spill
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movq	%r14, 48(%rsp)                  # 8-byte Spill
.LBB7_3:                                # %next.506.lr.ph
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
                                        #     Child Loop BB7_19 Depth 2
    movl	%edx, 32(%rsp)                  # 4-byte Spill
    movl	%eax, 36(%rsp)                  # 4-byte Spill
    leaq	(,%rcx,8), %r15
    movq	$-24, %r13
    subq	%r15, %r13
    movq	$-16, %r14
    subq	%r15, %r14
    movq	%r15, %r12
    xorq	$-8, %r12
    jmp	.LBB7_5
    .p2align	4
.LBB7_4:                                # %bb.advance
                                        #   in Loop: Header=BB7_5 Depth=2
    incq	%rcx
    addq	$-8, %r13
    addq	$-8, %r14
    addq	$-8, %r12
    addq	$8, %r15
    cmpq	%rbx, %rcx
    jae	.LBB7_22
.LBB7_5:                                # %next.506
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	(%rax,%r15), %rbp
    movq	%rbp, %rdi
    callq	asmx_x86_module_symbol@PLT
    testq	%rax, %rax
    jne	.LBB7_13
# %bb.6:                                # %bb.other
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$56, %esi
    movq	%rbp, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB7_8
# %bb.7:                                #   in Loop: Header=BB7_5 Depth=2
    movq	(%rsp), %rbx                    # 8-byte Reload
    jmp	.LBB7_11
    .p2align	4
.LBB7_8:                                # %next.115.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$52, %esi
    movq	%rbp, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    movq	(%rsp), %rbx                    # 8-byte Reload
    jne	.LBB7_11
# %bb.9:                                # %next.121.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$50, %esi
    movq	%rbp, %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    jne	.LBB7_11
# %bb.10:                               # %next.127.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$49, %esi
    movq	%rbp, %rdi
    callq	asmx_x86_register@PLT
    .p2align	4
.LBB7_11:                               # %ie_register.exit
                                        #   in Loop: Header=BB7_5 Depth=2
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB7_4
# %bb.12:                               # %next.585
                                        #   in Loop: Header=BB7_5 Depth=2
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	$0, 200(%rax)
    jmp	.LBB7_4
    .p2align	4
.LBB7_13:                               # %next.516
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%rax, %rbx
    movq	(%rsp), %rax                    # 8-byte Reload
    subq	24(%rsp), %rax                  # 8-byte Folded Reload
    cmpq	$4, %rax
    setb	%al
    movl	36(%rsp), %ecx                  # 4-byte Reload
    orb	%al, %cl
    movq	$-1, %rax
    testb	$1, %cl
    jne	.LBB7_28
# %bb.14:                               # %next.525
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	16(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    subq	%r12, %rcx
    movq	(%rcx), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB7_28
# %bb.15:                               # %next.536
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%r15, %rax
    subq	%r14, %rax
    movq	(%rax), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    jne	.LBB7_31
# %bb.16:                               # %next.550
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%r15, %rax
    subq	%r13, %rax
    movq	(%rax), %rax
    cmpb	$41, (%rax)
    jne	.LBB7_31
# %bb.17:                               # %next.561
                                        #   in Loop: Header=BB7_3 Depth=1
    movb	$0, (%rbx)
    movq	%rbp, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB7_29
# %bb.18:                               # %bb.externs.i.preheader
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	56(%rsp), %r14                  # 8-byte Reload
    .p2align	4
.LBB7_19:                               # %bb.externs.i
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%r14), %r14
    testq	%r14, %r14
    je	.LBB7_21
# %bb.20:                               # %next.474.i
                                        #   in Loop: Header=BB7_19 Depth=2
    movq	8(%r14), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_19
    jmp	.LBB7_29
.LBB7_21:                               # %next.572
                                        #   in Loop: Header=BB7_3 Depth=1
    movb	$64, (%rbx)
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 64(%rsp)
    movzwl	%bp, %eax
    movzbl	64(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	72(%rsp), %eax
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	48(%rsp), %r14                  # 8-byte Reload
    movq	%xmm2, 32(%r14)
    movq	24(%rsp), %rcx                  # 8-byte Reload
    addq	$4, %rcx
    movb	$1, %al
    xorl	%edx, %edx
    movq	(%rsp), %rbx                    # 8-byte Reload
    cmpq	%rbx, %rcx
    jb	.LBB7_3
    jmp	.LBB7_23
.LBB7_22:                               # %bb.completed
    testb	$1, 32(%rsp)                    # 1-byte Folded Reload
    movq	16(%rsp), %r15                  # 8-byte Reload
    jne	.LBB7_26
.LBB7_23:                               # %next.591
    movq	(%r15), %rax
    movzwl	(%rax), %edi
    movzbl	2(%rax), %r8d
    cmpq	$28525, %rdi                    # imm = 0x6F6D
    setne	%r9b
    cmpb	$118, %r8b
    setne	%dl
    cmpq	$25697, %rdi                    # imm = 0x6461
    setne	%cl
    cmpb	$100, %r8b
    setne	%sil
    cmpq	$25964, %rdi                    # imm = 0x656C
    sete	%dil
    cmpb	$97, %r8b
    sete	%r8b
    xorl	%eax, %eax
    testb	%r8b, %dil
    jne	.LBB7_28
# %bb.24:                               # %next.591
    orb	%dl, %r9b
    je	.LBB7_28
# %bb.25:                               # %next.591
    orb	%sil, %cl
    je	.LBB7_28
.LBB7_26:                               # %bb.clear
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	$0, 200(%rax)
.LBB7_27:                               # %common.ret
    xorl	%eax, %eax
.LBB7_28:                               # %common.ret
    addq	$88, %rsp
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
.LBB7_29:                               # %x86_tls_local_name.exit.thread
    .cfi_def_cfa_offset 144
    movb	$64, (%rbx)
.LBB7_31:
    movq	$-1, %rax
    jmp	.LBB7_28
.Lfunc_end7:
    .size	asmx_lower_x86_tls_module, .Lfunc_end7-asmx_lower_x86_tls_module
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_resolve_tls_descriptor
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
    .globl	x86_resolve_tls_descriptor
    .type	x86_resolve_tls_descriptor,@function
x86_resolve_tls_descriptor:             # @x86_resolve_tls_descriptor
    .cfi_startproc
# %bb.0:                                # %entry
    movq	$-1, %rax
    cmpq	$5, %rcx
    jne	.LBB8_11
# %bb.1:                                # %next.612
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
    movq	16(%rdx), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB8_10
# %bb.2:                                # %next.620
    movq	%rdi, %r15
    movq	%rsi, %r14
    movq	%r9, %rbx
    movq	%r8, %rbp
    movq	%rdx, %r12
    movq	24(%rdx), %rdi
    movq	ld_rax@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_9
# %bb.3:                                # %next.630
    movq	32(%r12), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB8_10
# %bb.4:                                # %next.638
    movq	8(%r12), %r12
    cmpb	$42, (%r12)
    jne	.LBB8_10
# %bb.5:                                # %next.646
    incq	%r12
    movq	%r12, %r13
    .p2align	4
.LBB8_6:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r13), %ecx
    testl	%ecx, %ecx
    je	.LBB8_10
# %bb.7:                                # %bb.scan
                                        #   in Loop: Header=BB8_6 Depth=1
    cmpl	$64, %ecx
    je	.LBB8_12
# %bb.8:                                # %next.657
                                        #   in Loop: Header=BB8_6 Depth=1
    incq	%r13
    jmp	.LBB8_6
.LBB8_12:                               # %bb.relocation
    movq	descriptor_call@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB8_14
# %bb.13:                               # %next.667
    movq	descriptor_lower_call@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_9
.LBB8_14:                               # %bb.descriptor
    movb	$0, (%r13)
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    movb	$64, (%r13)
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB8_10
# %bb.15:                               # %next.686
    movq	descriptor_load@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	%rbp, %rdi
    callq	asmx_clear_x86_tls@PLT
    movq	ld_rax@GOTPCREL(%rip), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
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
    movapd	.LCPI8_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 192(%rbp)
    movq	$0, 40(%rbp)
    movl	$1, %eax
    jmp	.LBB8_10
.LBB8_9:
    movq	$-1, %rax
.LBB8_10:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
.LBB8_11:                               # %common.ret
    retq
.Lfunc_end8:
    .size	x86_resolve_tls_descriptor, .Lfunc_end8-x86_resolve_tls_descriptor
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_dynamic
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
.LCPI9_1:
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
.LCPI9_2:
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
.LCPI9_3:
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
    .globl	asmx_lower_x86_tls_dynamic
    .type	asmx_lower_x86_tls_dynamic,@function
asmx_lower_x86_tls_dynamic:             # @asmx_lower_x86_tls_dynamic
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
    movq	%rcx, %rbp
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	176(%r8), %r13
    movq	%r8, 24(%rsp)                   # 8-byte Spill
    movq	184(%r8), %r12
    movq	(%rdx), %r14
    movq	gd_data16@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_2
# %bb.1:                                # %bb.data_prefix
    cmpq	$1, %r13
    movl	$2, %eax
    sbbq	$0, %rax
    cmpq	%rax, %r12
    setb	%al
    cmpq	$1, %rbp
    sete	%cl
    testb	%cl, %al
    movq	24(%rsp), %r15                  # 8-byte Reload
    jne	.LBB9_4
    jmp	.LBB9_5
.LBB9_2:                                # %next.729
    movq	%r15, (%rsp)                    # 8-byte Spill
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    movq	gd_rex64@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_10
# %bb.3:                                # %bb.rex_prefix
    testq	%r13, %r13
    setne	%al
    cmpq	$3, %r12
    setb	%cl
    andb	%al, %cl
    cmpq	$1, %rbp
    sete	%al
    andb	%cl, %al
    cmpb	$1, %al
    movq	24(%rsp), %r15                  # 8-byte Reload
    jne	.LBB9_5
.LBB9_4:                                # %next.916
    cmpq	$2, 208(%r15)
    jne	.LBB9_6
.LBB9_5:                                # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB9_9
.LBB9_6:                                # %next.922
    incq	%r12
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 184(%r15)
.LBB9_7:                                # %common.ret
    movq	16(%rsp), %rax                  # 8-byte Reload
    movb	$0, (%rax)
.LBB9_8:                                # %common.ret
    movl	$1, %eax
.LBB9_9:                                # %common.ret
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
.LBB9_10:                               # %next.737
    .cfi_def_cfa_offset 96
    testq	%r13, %r13
    movq	24(%rsp), %rbx                  # 8-byte Reload
    je	.LBB9_17
# %bb.11:                               # %bb.resolver
    movq	gd_callq@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_13
# %bb.12:                               # %next.938
    movq	gd_call@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
.LBB9_13:                               # %bb.resolver_target
    movl	24(%rbx), %eax
    andl	$15, %eax
    cmpl	$8, %eax
    jne	.LBB9_5
# %bb.14:                               # %next.954
    cmpb	$0, 49(%rbx)
    jne	.LBB9_5
# %bb.15:                               # %next.958
    cmpq	$2, 208(%rbx)
    jne	.LBB9_24
# %bb.16:                               # %bb.descriptor_resolver
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	32(%rsp), %rsi                  # 8-byte Reload
    movq	(%rsp), %rdx                    # 8-byte Reload
    movq	%rbp, %rcx
    movq	%rbx, %r8
    movq	%r13, %r9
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
    jmp	x86_resolve_tls_descriptor@PLT  # TAILCALL
.LBB9_17:                               # %next.739
    .cfi_def_cfa_offset 96
    movq	gd_lea@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    setne	%al
    cmpq	$7, %rbp
    sete	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB9_47
# %bb.18:                               # %next.751
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	8(%rax), %r13
    movq	%r13, %r14
    .p2align	4
.LBB9_19:                               # %bb.relocation
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB9_47
# %bb.20:                               # %bb.relocation
                                        #   in Loop: Header=BB9_19 Depth=1
    cmpl	$64, %eax
    je	.LBB9_22
# %bb.21:                               # %next.762
                                        #   in Loop: Header=BB9_19 Depth=1
    incq	%r14
    jmp	.LBB9_19
.LBB9_22:                               # %bb.model
    movq	gd_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_31
# %bb.30:                               # %next.772
    movq	gd_lower_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_42
.LBB9_31:
    xorl	%ebp, %ebp
.LBB9_32:                               # %bb.validate
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	16(%rax), %rax
    cmpb	$40, (%rax)
    jne	.LBB9_5
# %bb.33:                               # %next.822
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	24(%rax), %rdi
    movq	gd_rip@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
# %bb.34:                               # %next.832
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$41, (%rax)
    jne	.LBB9_5
# %bb.35:                               # %next.840
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	40(%rax), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_5
# %bb.36:                               # %next.848
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	48(%rax), %rdi
    cmpl	$2, %ebp
    jne	.LBB9_51
# %bb.37:                               # %next.848
    movq	ld_rax@GOTPCREL(%rip), %rsi
    jmp	.LBB9_52
.LBB9_24:                               # %next.964
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	8(%rax), %rdi
    cmpq	$2, %rbp
    je	.LBB9_38
# %bb.25:                               # %next.964
    cmpq	$5, %rbp
    jne	.LBB9_5
# %bb.26:                               # %next.974
    movq	gd_got@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
# %bb.27:                               # %next.982
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	16(%rax), %rax
    cmpb	$40, (%rax)
    jne	.LBB9_5
# %bb.28:                               # %next.990
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	24(%rax), %rdi
    movq	gd_rip@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
# %bb.29:                               # %next.1000
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$41, (%rax)
    jne	.LBB9_5
    jmp	.LBB9_40
.LBB9_38:                               # %bb.classic
    callq	asmx_native_call_symbol@PLT
    testq	%rax, %rax
    je	.LBB9_5
# %bb.39:                               # %next.1013
    movq	gd_resolver@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
.LBB9_40:                               # %bb.lower
    movq	208(%rbx), %r14
    movq	%r14, %xmm0
    movdqa	%xmm0, (%rsp)                   # 16-byte Spill
    testq	%r14, %r14
    jne	.LBB9_49
# %bb.41:                               # %bb.lower
    movq	gd_load@GOTPCREL(%rip), %rsi
    jmp	.LBB9_50
.LBB9_42:                               # %next.780
    movq	ld_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movl	$1, %ebp
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.43:                               # %next.788
    movq	ld_lower_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.44:                               # %next.796
    movq	descriptor_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movl	$2, %ebp
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.45:                               # %next.804
    movq	descriptor_lower_relocation@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_47
.LBB9_46:                               # %bb.unprefixed
    testq	%r12, %r12
    jne	.LBB9_5
    jmp	.LBB9_32
.LBB9_47:                               # %bb.outside
    testq	%r12, %r12
    jne	.LBB9_5
# %bb.48:
    xorl	%eax, %eax
    jmp	.LBB9_9
.LBB9_49:
    movq	ld_module@GOTPCREL(%rip), %rsi
.LBB9_50:                               # %bb.lower
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	asmx_emit_x86_call_clobbers@PLT
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdi
    callq	asmx_clear_x86_tls@PLT
    movdqa	(%rsp), %xmm4                   # 16-byte Reload
    movdqa	%xmm4, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm4, %xmm0               # xmm0 = xmm4[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	%xmm4, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm3
    andpd	%xmm1, %xmm2
    packuswb	%xmm3, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    movdqa	.LCPI9_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm4, %xmm1
    por	%xmm2, %xmm1
    psrlq	$40, %xmm4
    psrlq	$48, %xmm0
    movsd	%xmm4, %xmm0                    # xmm0 = xmm4[0],xmm0[1]
    movdqa	.LCPI9_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %r14
    pand	.LCPI9_3(%rip), %xmm2
    movd	%r14d, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 200(%rbx)
    movq	$0, 40(%rbx)
    jmp	.LBB9_8
.LBB9_51:
    movq	gd_rdi@GOTPCREL(%rip), %rsi
.LBB9_52:                               # %next.848
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_5
# %bb.53:                               # %next.865
    movb	$0, (%r14)
    movq	%r13, %rdi
    cmpl	$1, %ebp
    jne	.LBB9_55
# %bb.54:                               # %bb.local_symbol
    movq	%rbx, %rsi
    callq	x86_tls_local_name@PLT
    jmp	.LBB9_56
.LBB9_55:                               # %next.871
    callq	asmx_is_data_name@PLT
.LBB9_56:                               # %bb.descriptor
    testq	%rax, %rax
    je	.LBB9_5
# %bb.57:                               # %next.881
    movq	%r13, %rdi
    callq	strdup@PLT
    movb	$64, (%r14)
    testq	%rax, %rax
    je	.LBB9_5
# %bb.58:                               # %next.888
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, %xmm0                    # xmm0 = xmm0[0],zero
    movdqu	%xmm0, 176(%rbx)
    movq	%rbp, 208(%rbx)
    jmp	.LBB9_7
.Lfunc_end9:
    .size	asmx_lower_x86_tls_dynamic, .Lfunc_end9-asmx_lower_x86_tls_dynamic
    .cfi_endproc
                                        # -- End function
    .type	gd_lea,@object                  # @gd_lea
    .section	.rodata,"a",@progbits
    .globl	gd_lea
gd_lea:
    .asciz	"leaq"
    .size	gd_lea, 5

    .type	gd_data16,@object               # @gd_data16
    .globl	gd_data16
gd_data16:
    .asciz	"data16"
    .size	gd_data16, 7

    .type	gd_rex64,@object                # @gd_rex64
    .globl	gd_rex64
gd_rex64:
    .asciz	"rex64"
    .size	gd_rex64, 6

    .type	gd_relocation,@object           # @gd_relocation
    .globl	gd_relocation
gd_relocation:
    .asciz	"@TLSGD"
    .size	gd_relocation, 7

    .type	gd_lower_relocation,@object     # @gd_lower_relocation
    .globl	gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"
    .size	gd_lower_relocation, 7

    .type	ld_relocation,@object           # @ld_relocation
    .globl	ld_relocation
ld_relocation:
    .asciz	"@TLSLD"
    .size	ld_relocation, 7

    .type	ld_lower_relocation,@object     # @ld_lower_relocation
    .globl	ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"
    .size	ld_lower_relocation, 7

    .type	ld_rax,@object                  # @ld_rax
    .globl	ld_rax
ld_rax:
    .asciz	"%rax"
    .size	ld_rax, 5

    .type	ld_module,@object               # @ld_module
    .globl	ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"
    .size	ld_module, 65

    .type	gd_rip,@object                  # @gd_rip
    .globl	gd_rip
gd_rip:
    .asciz	"%rip"
    .size	gd_rip, 5

    .type	gd_rdi,@object                  # @gd_rdi
    .globl	gd_rdi
gd_rdi:
    .asciz	"%rdi"
    .size	gd_rdi, 5

    .type	gd_call,@object                 # @gd_call
    .globl	gd_call
gd_call:
    .asciz	"call"
    .size	gd_call, 5

    .type	gd_callq,@object                # @gd_callq
    .globl	gd_callq
gd_callq:
    .asciz	"callq"
    .size	gd_callq, 6

    .type	gd_resolver,@object             # @gd_resolver
    .globl	gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"
    .size	gd_resolver, 15

    .type	gd_got,@object                  # @gd_got
    .globl	gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"
    .size	gd_got, 25

    .type	gd_load,@object                 # @gd_load
    .globl	gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"
    .size	gd_load, 28

    .type	descriptor_relocation,@object   # @descriptor_relocation
    .globl	descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"
    .size	descriptor_relocation, 9

    .type	descriptor_lower_relocation,@object # @descriptor_lower_relocation
    .globl	descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"
    .size	descriptor_lower_relocation, 9

    .type	descriptor_call,@object         # @descriptor_call
    .globl	descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"
    .size	descriptor_call, 9

    .type	descriptor_lower_call,@object   # @descriptor_lower_call
    .globl	descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"
    .size	descriptor_lower_call, 9

    .type	descriptor_load,@object         # @descriptor_load
    .globl	descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"
    .size	descriptor_load, 66

    .type	ie_mov,@object                  # @ie_mov
    .globl	ie_mov
ie_mov:
    .asciz	"movq"
    .size	ie_mov, 5

    .type	ie_add,@object                  # @ie_add
    .globl	ie_add
ie_add:
    .asciz	"addq"
    .size	ie_add, 5

    .type	ie_zero,@object                 # @ie_zero
    .globl	ie_zero
ie_zero:
    .asciz	"0"
    .size	ie_zero, 2

    .type	ie_fs,@object                   # @ie_fs
    .globl	ie_fs
ie_fs:
    .asciz	"%fs"
    .size	ie_fs, 4

    .type	ie_rsp,@object                  # @ie_rsp
    .globl	ie_rsp
ie_rsp:
    .asciz	"rsp"
    .size	ie_rsp, 4

    .type	ie_initial,@object              # @ie_initial
    .globl	ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"
    .size	ie_initial, 23

    .type	ie_kill,@object                 # @ie_kill
    .globl	ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	ie_kill, 19

    .type	ie_materialize,@object          # @ie_materialize
    .globl	ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"
    .size	ie_materialize, 36

    .section	".note.GNU-stack","",@progbits
