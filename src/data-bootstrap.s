    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_data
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .globl	asmx_emit_data
    .type	asmx_emit_data,@function
asmx_emit_data:                         # @asmx_emit_data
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
    movl	$1, %ebp
    cmpq	$4, %r8
    jb	.LBB0_24
# %bb.1:                                # %next.9
    movq	16(%rcx), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_24
# %bb.2:                                # %next.17
    movq	%r8, %r12
    leaq	20480(%r9), %r8
    movq	24(%rcx), %rax
    testq	%rdx, %rdx
    je	.LBB0_6
# %bb.3:                                # %bb.zero_count
    cmpq	$4, %r12
    jne	.LBB0_24
# %bb.4:                                # %next.95
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, 40(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%r8, %rsi
    movq	%r8, %rbx
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_24
# %bb.5:                                # %next.102
    movq	(%rbx), %r15
    testq	%r15, %r15
    movq	%rbx, %r8
    jns	.LBB0_19
    jmp	.LBB0_24
.LBB0_6:                                # %next.23
    cmpb	$34, (%rax)
    jne	.LBB0_9
# %bb.7:                                # %bb.string_value
    cmpq	$4, %r12
    jne	.LBB0_24
# %bb.8:                                # %next.82
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rdi, 40(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%r9, %rsi
    movq	%r8, %rbx
    callq	asmx_decode_string@PLT
    movq	%rbx, %r8
    movq	%rax, %r15
    cmpq	$-1, %rax
    jne	.LBB0_19
    jmp	.LBB0_24
.LBB0_9:                                # %bb.byte_value.preheader
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rdi, 40(%rsp)                  # 8-byte Spill
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    leaq	24(%rcx), %r13
    movl	$4, %eax
    subq	%r12, %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movl	$5, %ebx
    movq	$-1, %r15
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%r9, %r14
    .p2align	4
.LBB0_10:                               # %bb.byte_value
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r13), %rdi
    movq	%r8, %rsi
    movq	%r8, %rbp
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_16
# %bb.11:                               # %next.41
                                        #   in Loop: Header=BB0_10 Depth=1
    movq	(%rbp), %rax
    cmpq	$255, %rax
    ja	.LBB0_16
# %bb.12:                               # %next.47
                                        #   in Loop: Header=BB0_10 Depth=1
    movq	%rbp, %r8
    movb	%al, (%r14)
    movq	48(%rsp), %rax                  # 8-byte Reload
    addq	%rbx, %rax
    cmpq	$5, %rax
    je	.LBB0_18
# %bb.13:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
    cmpq	%r12, %rbx
    jae	.LBB0_16
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
    movq	8(%r13), %rax
    addq	$16, %r13
    addq	$2, %rbx
    decq	%r15
    incq	%r14
    cmpb	$44, (%rax)
    je	.LBB0_10
.LBB0_16:
    movl	$1, %ebp
    jmp	.LBB0_24
.LBB0_18:                               # %bb.header.loopexit
    negq	%r15
.LBB0_19:                               # %bb.header
    movq	8(%rsp), %rax                   # 8-byte Reload
    leaq	4096(%rax), %r12
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	8(%rcx), %rcx
    movq	%rcx, %xmm1
    movq	%r15, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%r15, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI0_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%r15, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI0_3(%rip), %xmm5           # xmm5 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm3
    movd	%edx, %xmm4
    psllq	$48, %xmm4
    pandn	%xmm4, %xmm5
    por	%xmm3, %xmm5
    movq	%r15, %rdx
    shrq	$56, %rdx
    movdqa	.LCPI0_4(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm5
    movd	%edx, %xmm3
    psllq	$56, %xmm3
    por	%xmm5, %xmm3
    movdqa	%xmm1, %xmm6
    psrlq	$8, %xmm6
    pshufd	$68, %xmm1, %xmm5               # xmm5 = xmm1[0,1,0,1]
    movdqa	%xmm5, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movdqa	%xmm1, %xmm6
    psrlq	$24, %xmm6
    movdqa	%xmm5, %xmm8
    psrlq	$32, %xmm8
    movsd	%xmm6, %xmm8                    # xmm8 = xmm6[0],xmm8[1]
    andpd	%xmm0, %xmm8
    andpd	%xmm0, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    pandn	%xmm1, %xmm2
    por	%xmm7, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm5
    movsd	%xmm1, %xmm5                    # xmm5 = xmm1[0],xmm5[1]
    movdqa	.LCPI0_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3]
    pshuflw	$232, %xmm5, %xmm5              # xmm5 = xmm5[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm5, %xmm5            # xmm5 = xmm5[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm5, %xmm5              # xmm5 = xmm5[0,1,0,2,4,5,6,7]
    pandn	%xmm5, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	%xmm4, %xmm1
    movd	%ecx, %xmm2
    psllq	$56, %xmm2
    por	%xmm1, %xmm2
    punpcklqdq	%xmm2, %xmm3            # xmm3 = xmm3[0],xmm2[0]
    movdqu	%xmm3, 20480(%rax)
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movd	%ecx, %xmm1
    movq	%rcx, %xmm2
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
    movq	%rax, %rbx
    movq	%xmm1, 20496(%rax)
    movq	data_ir_header@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r8, %r14
    movq	%r8, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	data_ir_zero@GOTPCREL(%rip), %rsi
    cmpq	$0, 32(%rsp)                    # 8-byte Folded Reload
    jne	.LBB0_23
# %bb.20:                               # %bb.header
    testq	%r15, %r15
    je	.LBB0_23
# %bb.21:                               # %next.134
    movq	data_ir_open@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	data_ir_hex@GOTPCREL(%rip), %rcx
    movq	data_ir_close@GOTPCREL(%rip), %rsi
    .p2align	4
.LBB0_22:                               # %bb.hex_byte
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %edx
    movl	%edx, %edi
    shrl	$4, %edi
    andl	$15, %edx
    movzbl	(%rdi,%rcx), %edi
    movzbl	(%rdx,%rcx), %edx
    movb	$92, (%rax)
    movb	%dil, 1(%rax)
    movb	%dl, 2(%rax)
    addq	$3, %rax
    incq	%rbx
    decq	%r15
    jne	.LBB0_22
.LBB0_23:
    movq	%r14, %rdx
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	40(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
.LBB0_24:                               # %common.ret
    movl	%ebp, %eax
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
.Lfunc_end0:
    .size	asmx_emit_data, .Lfunc_end0-asmx_emit_data
    .cfi_endproc
                                        # -- End function
    .type	data_ir_header,@object          # @data_ir_header
    .section	.rodata,"a",@progbits
    .globl	data_ir_header
data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "
    .size	data_ir_header, 20

    .type	data_ir_zero,@object            # @data_ir_zero
    .globl	data_ir_zero
data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"
    .size	data_ir_zero, 26

    .type	data_ir_open,@object            # @data_ir_open
    .globl	data_ir_open
data_ir_open:
    .asciz	"c\""
    .size	data_ir_open, 3

    .type	data_ir_close,@object           # @data_ir_close
    .globl	data_ir_close
data_ir_close:
    .asciz	"\", align 1\n"
    .size	data_ir_close, 12

    .type	data_ir_hex,@object             # @data_ir_hex
    .globl	data_ir_hex
data_ir_hex:
    .ascii	"0123456789ABCDEF"
    .size	data_ir_hex, 16

    .section	".note.GNU-stack","",@progbits
