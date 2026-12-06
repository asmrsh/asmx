    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	scalar_instruction;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function scalar_instruction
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
    .text
    .globl	scalar_instruction
    .p2align	4
scalar_instruction:                     # @scalar_instruction
.seh_proc scalar_instruction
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
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    leaq	scalar_operations(%rip), %r12
    xorl	%ebp, %ebp
    leaq	scalar_narrow(%rip), %r14
    leaq	scalar_narrow_signed(%rip), %r15
    movq	%r12, %rdi
    jmp	.LBB0_1
    .p2align	4
.LBB0_6:                                # %bb.next
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	8(%rdi), %r12
    incq	%rbp
    cmpb	$0, 8(%rdi)
    movq	%r12, %rdi
    je	.LBB0_7
.LBB0_1:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_17
# %bb.2:                                # %next.13
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$8, %rbp
    ja	.LBB0_6
# %bb.3:                                # %next.17
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%r12, %rcx
    callq	strlen
    movq	%rax, %r13
    movq	%rbx, %rcx
    movq	%r12, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB0_6
# %bb.4:                                # %next.29
                                        #   in Loop: Header=BB0_1 Depth=1
    addq	%rbx, %r13
    movq	%r13, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_14
# %bb.5:                                # %next.40
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_6
# %bb.15:                               # %bb.narrow_signed
    cmpq	$6, %rbp
    movl	$768, %r14d                     # imm = 0x300
    jmp	.LBB0_18
.LBB0_17:                               # %bb.plain
    xorl	%r14d, %r14d
    cmpq	$6, %rbp
    setae	%r14b
    cmpq	$9, %rbp
.LBB0_18:                               # %bb.found
    sbbq	$-1, %r14
.LBB0_19:                               # %bb.found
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r14d, %xmm2
    movq	%r14, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%rsi)
    movl	$1, %eax
.LBB0_20:                               # %common.ret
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
.LBB0_7:                                # %next.72.preheader
    movl	$3, %r14d
    leaq	scalar_wide_arithmetic(%rip), %rdi
    .p2align	4
.LBB0_8:                                # %next.72
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_19
# %bb.9:                                # %next.79
                                        #   in Loop: Header=BB0_8 Depth=1
    incq	%r14
    cmpb	$0, 8(%rdi)
    leaq	8(%rdi), %rdi
    jne	.LBB0_8
# %bb.10:                               # %next.88.preheader
    leaq	scalar_memory_operations(%rip), %rdi
    .p2align	4
.LBB0_11:                               # %next.88
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_16
# %bb.12:                               # %next.95
                                        #   in Loop: Header=BB0_11 Depth=1
    cmpb	$0, 9(%rdi)
    leaq	9(%rdi), %rdi
    jne	.LBB0_11
# %bb.13:
    xorl	%eax, %eax
    jmp	.LBB0_20
.LBB0_16:                               # %bb.memory_found
    movzbl	8(%rdi), %r14d
    jmp	.LBB0_19
.LBB0_14:                               # %bb.narrow_unsigned
    cmpq	$6, %rbp
    movl	$256, %r14d                     # imm = 0x100
    jmp	.LBB0_18
    .seh_endproc
                                        # -- End function
    .def	scalar_has_wide_words;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_has_wide_words           # -- Begin function scalar_has_wide_words
    .p2align	4
scalar_has_wide_words:                  # @scalar_has_wide_words
.seh_proc scalar_has_wide_words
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
    testq	%rcx, %rcx
    je	.LBB1_1
# %bb.2:                                # %bb.next.preheader
    movq	%rcx, %rdi
    leaq	scalar_wide_targets(%rip), %rbx
    xorl	%esi, %esi
    movq	%rbx, %r15
    jmp	.LBB1_3
    .p2align	4
.LBB1_6:                                # %bb.advance
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	(%r15,%r14), %rbx
    incq	%rbx
    cmpb	$0, 1(%r15,%r14)
    movq	%rbx, %r15
    je	.LBB1_7
.LBB1_3:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    callq	strlen
    movq	%rax, %r14
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB1_6
# %bb.4:                                # %next.127
                                        #   in Loop: Header=BB1_3 Depth=1
    cmpb	$45, (%rdi,%r14)
    jne	.LBB1_6
# %bb.5:
    movl	$1, %esi
    jmp	.LBB1_7
.LBB1_1:
    xorl	%esi, %esi
.LBB1_7:                                # %common.ret
    movq	%rsi, %rax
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
    .def	scalar_soft_divide;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_soft_divide              # -- Begin function scalar_soft_divide
    .p2align	4
scalar_soft_divide:                     # @scalar_soft_divide
.seh_proc scalar_soft_divide
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rsi
    testb	$1, %dil
    leaq	ir_div_signed_inputs(%rip), %rax
    leaq	ir_div_unsigned_inputs(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	ir_div_software(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	ir_div_soft_magnitude(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$5, %rdi
    leaq	ir_div_soft_remainder(%rip), %rcx
    leaq	ir_div_soft_quotient(%rip), %rdx
    cmovaeq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testb	$1, %dil
    jne	.LBB2_1
# %bb.3:                                # %bb.apply_sign
    cmpq	$5, %rdi
    leaq	ir_div_soft_rem_sign(%rip), %rcx
    leaq	ir_div_soft_quot_sign(%rip), %rdx
    cmovaeq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	ir_div_soft_sign_result(%rip), %rdx
    jmp	.LBB2_2
.LBB2_1:                                # %next.196
    leaq	ir_div_soft_result(%rip), %rdx
.LBB2_2:                                # %next.196
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	scalar_soft_mulhi;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_soft_mulhi               # -- Begin function scalar_soft_mulhi
    .p2align	4
scalar_soft_mulhi:                      # @scalar_soft_mulhi
.seh_proc scalar_soft_mulhi
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rdi
    movq	%rdx, %rsi
    leaq	ir_mulhi_software(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$7, %rdi
    leaq	ir_mulhi_lzero(%rip), %rcx
    leaq	ir_mulhi_lsign(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$8, %rdi
    leaq	ir_mulhi_rsign(%rip), %rcx
    leaq	ir_mulhi_rzero(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	ir_mulhi_result(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_scalar;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_scalar
.LCPI4_0:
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
.LCPI4_1:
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
.LCPI4_2:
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
.LCPI4_3:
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
.LCPI4_4:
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
.LCPI4_5:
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
    .text
    .globl	asmx_emit_scalar
    .p2align	4
asmx_emit_scalar:                       # @asmx_emit_scalar
.seh_proc asmx_emit_scalar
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
    movapd	%xmm7, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 96
    movdqa	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movl	$1, %eax
    cmpq	$4, %rdx
    jb	.LBB4_47
# %bb.1:                                # %next.297
    movq	16(%rcx), %r10
    cmpb	$44, (%r10)
    jne	.LBB4_47
# %bb.2:                                # %next.305
    movq	224(%rsp), %r13
    leaq	96(%r9), %rbx
    leaq	128(%r9), %rsi
    movq	8(%r8), %rdi
    cmpq	$4, %rdx
    je	.LBB4_14
# %bb.3:                                # %next.305
    leaq	32(%r9), %r12
    cmpq	$8, %rdx
    je	.LBB4_9
# %bb.4:                                # %next.305
    cmpq	$6, %rdx
    jne	.LBB4_47
# %bb.5:                                # %bb.binary
    movq	32(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB4_47
# %bb.6:                                # %next.323
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%r8, %r15
    movq	%rcx, %r14
    movq	(%rcx), %rcx
    movq	%rbx, %rdx
    callq	scalar_instruction
    testq	%rax, %rax
    je	.LBB4_24
# %bb.7:                                # %next.332
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    movq	%r12, %rdi
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	96(%rdx), %r12
    movq	104(%rdx), %rcx
    xorl	%eax, %eax
    movq	%rcx, %rbp
    testb	$64, %cl
    sete	%al
    shll	$4, %eax
    movq	8(%r14,%rax), %rcx
    movq	%r15, %r8
    movq	%r13, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.32:                               # %next.354
    movq	%r12, 56(%rsp)                  # 8-byte Spill
    xorl	%eax, %eax
    testb	$64, %bpl
    sete	%al
    shll	$4, %eax
    movq	24(%rax,%r14), %rcx
    movq	%rdi, %rdx
    movq	%r15, %r8
    movq	%r13, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.37:                               # %next.368
    movq	16(%r15), %r8
    movq	%r8, %xmm1
    leaq	1(%r8), %rcx
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%edx, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rcx
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r15)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    movq	%r8, %rax
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
    movq	40(%rsp), %rax                  # 8-byte Reload
    movd	%eax, %xmm2
    movq	%rax, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 96(%rax)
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
    movq	56(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$16, %xmm4
    movdqa	%xmm2, %xmm5
    psrlq	$24, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movapd	%xmm5, 64(%rsp)
    movzwl	%cx, %ecx
    movzbl	64(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	72(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm2, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm2
    movsd	%xmm3, %xmm2                    # xmm2 = xmm3[0],xmm2[1]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm4            # xmm4 = xmm4[0],xmm6[0],xmm4[1],xmm6[1]
    punpcklqdq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0]
    movdqu	%xmm1, 112(%rax)
    testb	$80, %bpl
    movq	%rbp, %r13
    je	.LBB4_42
# %bb.38:                               # %bb.address
    movq	%r8, %rbp
    leaq	ir_scalar_address(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	%r13d, %r12d
    andl	$15, %r12d
    testb	$64, %r13b
    movq	48(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB4_46
# %bb.39:                               # %next.602
    andl	$32, %r13d
    movq	%rbp, 32(%rsp)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%r13, %r9
    callq	asmx_render_load
    jmp	.LBB4_28
.LBB4_9:                                # %bb.selection
    movq	%r9, %rbp
    movq	%r8, %r15
    movq	%rcx, %r14
    movq	(%rcx), %rcx
    leaq	scalar_select(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_24
# %bb.10:                               # %next.756
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    movl	$1, %eax
    jne	.LBB4_47
# %bb.11:                               # %next.764
    movq	%r14, %rcx
    movq	48(%r14), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB4_47
# %bb.12:                               # %next.772
    movq	%r15, %r8
    movq	24(%rcx), %rcx
    movq	%rbp, %rdx
    movq	%r13, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.34:                               # %next.785
    movq	40(%r14), %rcx
    movq	%r12, %rdx
    movq	%r15, %r8
    movq	%r13, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.40:                               # %next.798
    movq	%r13, %r9
    leaq	64(%rbp), %r13
    movq	56(%r14), %rcx
    movq	%r13, %rdx
    movq	%r15, %r8
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.48:                               # %next.813
    movq	16(%r15), %rax
    movq	%rax, %xmm1
    leaq	1(%rax), %rdx
    movq	%rdx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rdx, %r8
    shrq	$40, %r8
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%r8d, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rdx, %r8
    shrq	$48, %r8
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%r8d, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rdx
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r15)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
    movd	%ebp, %xmm2
    movq	%rbp, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 96(%rbp)
    movd	%r12d, %xmm1
    movq	%r12, %xmm2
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
    movd	%r13d, %xmm2
    movq	%r13, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 112(%rbp)
    leaq	ir_scalar_select(%rip), %rdx
.LBB4_49:                               # %bb.assign
    movq	%rsi, %rcx
.LBB4_50:                               # %bb.assign
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    jmp	.LBB4_27
.LBB4_14:                               # %bb.move
    movq	%r9, %r12
    movq	%r8, %r15
    movq	%rcx, %r14
    movq	(%rcx), %rbp
    leaq	scalar_move(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_18
# %bb.15:                               # %bb.direct_move
    movq	24(%r14), %rcx
    movq	%r12, %rdx
    movq	%r15, %r8
    movq	%r13, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB4_24
# %bb.22:                               # %next.722
    movq	%r13, %r8
    movq	8(%r14), %r13
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_write_register
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB4_47
# %bb.23:                               # %next.733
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 104(%r12)
    leaq	ir_scalar_move(%rip), %rdx
    movq	%rsi, %rcx
    jmp	.LBB4_30
.LBB4_18:                               # %next.651
    leaq	scalar_move32(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	.LBB4_20
# %bb.19:                               # %next.659
    leaq	scalar_move32s(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_24
.LBB4_20:                               # %bb.narrow_move
    movq	24(%r14), %rcx
    movq	%r12, %rdx
    movq	%r15, %r8
    movq	224(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    je	.LBB4_25
.LBB4_24:
    movl	$1, %eax
.LBB4_47:                               # %common.ret
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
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
.LBB4_25:                               # %next.680
    movq	16(%r15), %rax
    leaq	1(%rax), %rdx
    movq	%rdx, %r9
    shrq	$40, %r9
    movq	%rdx, %r8
    shrq	$48, %r8
    movq	%rdx, %xmm0
    shrq	$56, %rdx
    movq	%rax, %xmm1
    shrq	$56, %rax
    testq	%r13, %r13
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%r9d, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%r8d, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    movdqa	.LCPI4_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r15)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
    movd	%r12d, %xmm2
    movq	%r12, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 96(%r12)
    leaq	ir_sign_extend(%rip), %rax
    leaq	ir_zero_extend(%rip), %r9
    cmoveq	%rax, %r9
    leaq	ir_narrow_move(%rip), %rdx
    movq	%rsi, %rcx
.LBB4_26:                               # %bb.assign
    movq	%rbx, %r8
.LBB4_27:                               # %bb.assign
    callq	asmx_render
.LBB4_28:                               # %bb.assign
    movq	%rax, %r12
    movq	8(%r14), %r13
    movq	%r13, %rcx
    movq	%r15, %rdx
    movq	224(%rsp), %r8
    callq	asmx_write_register
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB4_47
# %bb.29:                               # %next.852
    leaq	ir_scalar_assign(%rip), %rdx
    movq	%r12, %rcx
.LBB4_30:                               # %bb.write
    movq	%rbx, %r8
    movq	%r13, %r9
    callq	asmx_render
.LBB4_31:                               # %bb.write
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB4_47
.LBB4_42:                               # %next.391
    testl	$256, %r13d                     # imm = 0x100
    movq	48(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB4_51
# %bb.43:                               # %next.395
    movq	232(%rsp), %rcx
    cmpq	$6, %r13
    jbe	.LBB4_53
# %bb.44:                               # %bb.mulhi
    callq	scalar_has_wide_words
    testq	%rax, %rax
    je	.LBB4_59
# %bb.45:                               # %next.505
    cmpq	$7, %r13
    leaq	ir_zero_extend(%rip), %r12
    leaq	ir_sign_extend(%rip), %rbp
    movq	%rbp, %r9
    cmoveq	%r12, %r9
    leaq	ir_mulhi_left(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r8
    callq	asmx_render
    cmpq	$8, %r13
    cmoveq	%rbp, %r12
    leaq	ir_mulhi_right(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    movq	%r12, %r9
    jmp	.LBB4_27
.LBB4_46:                               # %bb.write_memory
    movq	%rax, %r13
    movq	40(%rsp), %rdx                  # 8-byte Reload
    addq	$64, %rdx
    movq	40(%r14), %rcx
    movq	%rdx, %r14
    movq	%r15, %r8
    movq	224(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    movl	$1, %eax
    jne	.LBB4_47
# %bb.52:                               # %next.630
    movq	%r14, 32(%rsp)
    movq	%r13, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%rbp, %r9
    callq	asmx_render_store
    jmp	.LBB4_31
.LBB4_51:                               # %bb.narrow_alu
    leaq	ir_narrow_inputs(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testb	$1, %r13b
    leaq	ir_narrow_plain(%rip), %rcx
    leaq	ir_narrow_shift(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testl	$512, %r13d                     # imm = 0x200
    leaq	ir_zero_extend(%rip), %rcx
    leaq	ir_sign_extend(%rip), %r9
    cmoveq	%rcx, %r9
    leaq	ir_narrow_extend(%rip), %rdx
    movq	%rax, %rcx
    jmp	.LBB4_26
.LBB4_53:                               # %next.399
    cmpq	$2, %r13
    jbe	.LBB4_56
# %bb.54:                               # %bb.divide
    leaq	ir_div_zero(%rip), %rdx
    movq	%rcx, %rbp
    movq	%rsi, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
    movq	%rbp, %rcx
    callq	scalar_has_wide_words
    testq	%rax, %rax
    je	.LBB4_60
# %bb.55:                               # %next.429
    testb	$1, %r13b
    leaq	ir_div_signed(%rip), %rax
    leaq	ir_div_unsigned(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r12, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	ir_div_operation(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$4, %r13
    leaq	ir_div_negate(%rip), %rcx
    leaq	ir_div_word(%rip), %r8
    cmoveq	%rcx, %r8
    leaq	ir_div_remainder(%rip), %rdx
    cmovbeq	%r8, %rdx
    movq	%rax, %rcx
    jmp	.LBB4_50
.LBB4_56:                               # %next.403
    testq	%r13, %r13
    je	.LBB4_61
# %bb.57:                               # %next.403
    cmpq	$2, %r13
    jne	.LBB4_62
# %bb.58:                               # %bb.compare
    leaq	ir_compare(%rip), %rdx
    jmp	.LBB4_49
.LBB4_59:                               # %bb.soft_mulhi
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    movq	%r13, %r8
    callq	scalar_soft_mulhi
    jmp	.LBB4_28
.LBB4_60:                               # %bb.soft_divide
    movq	%r12, %rcx
    movq	%rbx, %rdx
    movq	%r13, %r8
    callq	scalar_soft_divide
    cmpq	$5, %r13
    leaq	ir_div_remainder(%rip), %rcx
    leaq	ir_div_word(%rip), %rdx
    cmovaeq	%rcx, %rdx
    movq	%rax, %rcx
    jmp	.LBB4_50
.LBB4_61:
    leaq	ir_scalar(%rip), %rdx
    jmp	.LBB4_49
.LBB4_62:                               # %next.403
    leaq	ir_shift(%rip), %rdx
    jmp	.LBB4_49
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_address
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
.LCPI5_1:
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
.LCPI5_2:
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
.LCPI5_3:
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
.LCPI5_4:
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
.LCPI5_5:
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
    .text
    .globl	asmx_emit_address
    .p2align	4
asmx_emit_address:                      # @asmx_emit_address
.seh_proc asmx_emit_address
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
    subq	$104, %rsp
    .seh_stackalloc 104
    movapd	%xmm9, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm9, 80
    movapd	%xmm8, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 64
    movapd	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movl	$1, %esi
    movq	%rdx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_16
# %bb.1:                                # %next.887
    movq	16(%rcx), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_16
# %bb.2:                                # %next.895
    movq	%r8, %rdi
    movq	%rdx, %r15
    movq	%r9, %r14
    movq	216(%rsp), %r13
    leaq	104(%r8), %rdx
    movq	%rcx, %rbp
    movq	24(%rcx), %rbx
    movq	%rbx, %rcx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB5_3
# %bb.6:                                # %bb.known
    movl	$4294967294, %ecx               # imm = 0xFFFFFFFE
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    xorl	%edx, %edx
    cmpq	%rcx, %rax
    sete	%dl
    cmpq	%rdx, %r13
    jne	.LBB5_16
# %bb.7:                                # %next.932
    cmpq	$6, %r15
    jne	.LBB5_5
# %bb.8:                                # %next.934
    cmpl	%ecx, %eax
    jb	.LBB5_16
# %bb.9:                                # %next.938
    movq	%rbp, %rax
    movq	%r14, %rdx
    movq	32(%rbp), %rcx
    movzbl	(%rcx), %r15d
    cmpl	$45, %r15d
    je	.LBB5_11
# %bb.10:                               # %next.938
    cmpl	$43, %r15d
    jne	.LBB5_16
.LBB5_11:                               # %next.951
    cmpb	$0, 1(%rcx)
    jne	.LBB5_16
# %bb.12:                               # %next.955
    movq	40(%rax), %rcx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_16
# %bb.13:                               # %next.964
    movq	%r14, %rax
    movq	(%r14), %rdx
    movq	%rdx, %rcx
    negq	%rcx
    cmpb	$45, %r15b
    cmovneq	%rdx, %rcx
    jmp	.LBB5_14
.LBB5_3:                                # %next.906
    cmpq	$6, %r15
    sete	%al
    testq	%r13, %r13
    setne	%cl
    orb	%al, %cl
    jne	.LBB5_16
# %bb.4:                                # %next.910
    leaq	112(%rdi), %rdx
    movq	%rbx, %rcx
    callq	asmx_find_contract
    testq	%rax, %rax
    je	.LBB5_16
.LBB5_5:
    xorl	%ecx, %ecx
    movq	%r14, %rax
.LBB5_14:                               # %bb.emit
    movq	208(%rsp), %r12
    leaq	96(%rax), %r15
    leaq	128(%rax), %r14
    movq	16(%rdi), %rdx
    movq	%rdx, %xmm5
    leaq	1(%rdx), %r8
    movq	%r8, %xmm2
    pshufd	$68, %xmm2, %xmm0               # xmm0 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI5_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm6
    pandn	%xmm2, %xmm6
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm2, %xmm7                    # xmm7 = xmm2[0],xmm7[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI5_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm0
    andpd	%xmm4, %xmm7
    packuswb	%xmm0, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    por	%xmm7, %xmm6
    movq	%r8, %r9
    shrq	$40, %r9
    movdqa	.LCPI5_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm6
    movd	%r9d, %xmm2
    psllq	$40, %xmm2
    movdqa	%xmm0, %xmm3
    pandn	%xmm2, %xmm3
    por	%xmm6, %xmm3
    movq	%r8, %r9
    shrq	$48, %r9
    movdqa	.LCPI5_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%r9d, %xmm6
    psllq	$48, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm3, %xmm7
    shrq	$56, %r8
    movdqa	.LCPI5_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm7
    movd	%r8d, %xmm6
    psllq	$56, %xmm6
    por	%xmm7, %xmm6
    movq	%xmm6, 16(%rdi)
    movdqa	%xmm5, %xmm7
    psrlq	$8, %xmm7
    pshufd	$68, %xmm5, %xmm6               # xmm6 = xmm5[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$16, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    movdqa	%xmm5, %xmm7
    psrlq	$24, %xmm7
    movdqa	%xmm6, %xmm9
    psrlq	$32, %xmm9
    movsd	%xmm7, %xmm9                    # xmm9 = xmm7[0],xmm9[1]
    andpd	%xmm4, %xmm9
    andpd	%xmm4, %xmm8
    packuswb	%xmm9, %xmm8
    packuswb	%xmm8, %xmm8
    packuswb	%xmm8, %xmm8
    psllq	$8, %xmm8
    movdqa	%xmm1, %xmm7
    pandn	%xmm5, %xmm7
    por	%xmm8, %xmm7
    psrlq	$40, %xmm5
    psrlq	$48, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	.LCPI5_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm7
    shufps	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
    pshuflw	$232, %xmm6, %xmm5              # xmm5 = xmm6[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm5, %xmm5            # xmm5 = xmm5[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm5, %xmm5              # xmm5 = xmm5[0,1,0,2,4,5,6,7]
    pandn	%xmm5, %xmm8
    por	%xmm7, %xmm8
    shrq	$56, %rdx
    pand	%xmm3, %xmm8
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm8, %xmm5
    movq	%rcx, %xmm7
    pshufd	$68, %xmm7, %xmm8               # xmm8 = xmm7[0,1,0,1]
    movdqa	%xmm7, %xmm9
    psrlq	$8, %xmm9
    movdqa	%xmm8, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm9, %xmm6                    # xmm6 = xmm9[0],xmm6[1]
    pandn	%xmm7, %xmm1
    psrlq	$24, %xmm7
    psrlq	$32, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    andpd	%xmm4, %xmm8
    andpd	%xmm4, %xmm6
    packuswb	%xmm8, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm1, %xmm6
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm0, %xmm6
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm6, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm2, %xmm0
    movd	%edx, %xmm1
    psllq	$48, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    shrq	$56, %rcx
    pand	%xmm3, %xmm2
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    punpcklqdq	%xmm0, %xmm5            # xmm5 = xmm5[0],xmm0[0]
    movdqu	%xmm5, 96(%rax)
    testq	%r13, %r13
    leaq	ir_symbol_address(%rip), %rax
    leaq	ir_tls_address(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r14, %rcx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movq	%rax, %r13
    movq	8(%rbp), %rbx
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%r12, %r8
    callq	asmx_write_register
    testq	%rax, %rax
    je	.LBB5_16
# %bb.15:                               # %next.1015
    leaq	ir_scalar_assign(%rip), %rdx
    movq	%r13, %rcx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movq	8(%rdi), %rdx
    movq	%r14, %rcx
    callq	fputs
    xorl	%esi, %esi
    cmpl	$-1, %eax
    sete	%sil
.LBB5_16:                               # %common.ret
    movl	%esi, %eax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    movaps	64(%rsp), %xmm8                 # 16-byte Reload
    movaps	80(%rsp), %xmm9                 # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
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
    .def	asmx_emit_scalar_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_scalar_return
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
.LCPI6_1:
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
.LCPI6_2:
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
.LCPI6_3:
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
.LCPI6_4:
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
    .globl	asmx_emit_scalar_return
    .p2align	4
asmx_emit_scalar_return:                # @asmx_emit_scalar_return
.seh_proc asmx_emit_scalar_return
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
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	8(%r9), %rsi
    movl	$1, %eax
    cmpq	$6, %r8
    jne	.LBB6_1
# %bb.6:                                # %bb.void_value
    cmpq	$1, %rdx
    jne	.LBB6_9
# %bb.7:
    leaq	ir_return_void(%rip), %rcx
.LBB6_8:                                # %bb.write_return
    movq	%rsi, %rdx
    callq	fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB6_9
.LBB6_1:                                # %next.1049
    cmpq	$2, %rdx
    jne	.LBB6_9
# %bb.2:                                # %next.1053
    movq	%r8, %rdi
    movq	136(%rsp), %rax
    movq	128(%rsp), %rbx
    movq	8(%rcx), %rcx
    movq	%rbx, %rdx
    movq	%r9, %r14
    movq	%r9, %r8
    movq	%rax, %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    je	.LBB6_4
# %bb.3:
    movl	$1, %eax
.LBB6_9:                                # %common.ret
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB6_4:                                # %next.1066
    movq	16(%r14), %rax
    leaq	1(%rax), %rdx
    movq	%rdx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI6_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rdx, %r8
    shrq	$40, %r8
    movdqa	.LCPI6_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%r8d, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rdx, %r8
    shrq	$48, %r8
    movdqa	.LCPI6_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%r8d, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rdx
    pand	.LCPI6_4(%rip), %xmm1
    movd	%edx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%r14)
    leaq	96(%rbx), %r14
    leaq	128(%rbx), %rcx
    movq	%rax, 32(%rsp)
    movq	$1, 40(%rsp)
    movq	%rcx, %r15
    movq	%r14, %rdx
    movq	%rdi, %r8
    movq	%rbx, %r9
    callq	asmx_render_cast
    movq	%rax, %rbx
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB6_9
# %bb.5:                                # %next.1091
    movq	%rdi, %rcx
    callq	asmx_llvm_type
    leaq	ir_return_value(%rip), %rdx
    movq	%rbx, %rcx
    movq	%r14, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%r15, %rcx
    jmp	.LBB6_8
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	scalar_operations               # @scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"

    .globl	scalar_memory_operations        # @scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"

    .globl	scalar_narrow                   # @scalar_narrow
scalar_narrow:
    .asciz	"32"

    .globl	scalar_narrow_signed            # @scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"

    .globl	scalar_wide_arithmetic          # @scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"

    .globl	scalar_wide_targets             # @scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"

    .globl	ir_zero_extend                  # @ir_zero_extend
ir_zero_extend:
    .asciz	"zext"

    .globl	ir_sign_extend                  # @ir_sign_extend
ir_sign_extend:
    .asciz	"sext"

    .globl	ir_scalar                       # @ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"

    .globl	ir_shift                        # @ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"

    .globl	ir_compare                      # @ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"

    .globl	ir_narrow_inputs                # @ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"

    .globl	ir_narrow_plain                 # @ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"

    .globl	ir_narrow_shift                 # @ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"

    .globl	ir_narrow_extend                # @ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"

    .globl	ir_scalar_address               # @ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"

    .globl	ir_scalar_assign                # @ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	ir_div_zero                     # @ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"

    .globl	ir_div_signed                   # @ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"

    .globl	ir_div_unsigned                 # @ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"

    .globl	ir_div_operation                # @ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"

    .globl	ir_div_negate                   # @ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"

    .globl	ir_div_word                     # @ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"

    .globl	ir_div_remainder                # @ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"

    .globl	ir_mulhi_left                   # @ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"

    .globl	ir_mulhi_right                  # @ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"

    .globl	ir_div_unsigned_inputs          # @ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"

    .globl	ir_div_signed_inputs            # @ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"

    .globl	ir_div_software                 # @ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"

    .globl	ir_div_soft_quot_sign           # @ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"

    .globl	ir_div_soft_rem_sign            # @ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"

    .globl	ir_div_soft_quotient            # @ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"

    .globl	ir_div_soft_remainder           # @ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"

    .globl	ir_div_soft_sign_result         # @ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"

    .globl	ir_div_soft_result              # @ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"

    .globl	ir_div_soft_magnitude           # @ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "

    .globl	ir_mulhi_software               # @ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"

    .globl	ir_mulhi_lsign                  # @ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"

    .globl	ir_mulhi_lzero                  # @ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"

    .globl	ir_mulhi_rsign                  # @ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"

    .globl	ir_mulhi_rzero                  # @ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"

    .globl	ir_mulhi_result                 # @ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"

    .globl	scalar_move                     # @scalar_move
scalar_move:
    .asciz	"mov"

    .globl	scalar_move32                   # @scalar_move32
scalar_move32:
    .asciz	"mov32"

    .globl	scalar_move32s                  # @scalar_move32s
scalar_move32s:
    .asciz	"mov32s"

    .globl	scalar_select                   # @scalar_select
scalar_select:
    .asciz	"select"

    .globl	ir_scalar_move                  # @ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"

    .globl	ir_narrow_move                  # @ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"

    .globl	ir_scalar_select                # @ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"

    .globl	ir_symbol_address               # @ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	ir_tls_address                  # @ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	ir_return_value                 # @ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"

    .globl	ir_return_void                  # @ir_return_void
ir_return_void:
    .asciz	"  ret void\n"

