    .file	"<stdin>"
    .text
    .globl	asmx_arm32_register             # -- Begin function asmx_arm32_register
    .p2align	1
    .type	asmx_arm32_register,@function
asmx_arm32_register:                    # @asmx_arm32_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r13, arm32_names@GOT
    lgr	%r12, %r2
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_6
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    cli	4(%r13), 0
    la	%r13, 4(%r13)
    jlh	.LBB0_1
# %bb.3:                                # %bb.alias
    lgrl	%r2, arm32_ip@GOT
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_5
# %bb.4:
    lgrl	%r13, arm32_r12@GOT
    j	.LBB0_6
.LBB0_5:                                # %bb.alias
    lghi	%r13, 0
.LBB0_6:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_arm32_register, .Lfunc_end0-asmx_arm32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm32_operand              # -- Begin function asmx_arm32_operand
    .p2align	1
    .type	asmx_arm32_operand,@function
asmx_arm32_operand:                     # @asmx_arm32_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r12, %r2
    cli	0(%r2), 35
    jlh	.LBB1_3
# %bb.1:                                # %bb.number
    la	%r12, 1(%r12)
    lgr	%r2, %r12
    brasl	%r14, asmx_literal@PLT
    lghi	%r13, 0
    cgije	%r2, 0, .LBB1_9
# %bb.2:                                # %bb.number
    lgr	%r13, %r12
    j	.LBB1_9
.LBB1_3:                                # %next.5.i.preheader
    lgrl	%r13, arm32_names@GOT
.LBB1_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_9
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB1_4 Depth=1
    cli	4(%r13), 0
    la	%r13, 4(%r13)
    jlh	.LBB1_4
# %bb.6:                                # %bb.alias.i
    lgrl	%r2, arm32_ip@GOT
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_8
# %bb.7:
    lgrl	%r13, arm32_r12@GOT
    j	.LBB1_9
.LBB1_8:                                # %bb.alias.i
    lghi	%r13, 0
.LBB1_9:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_arm32_operand, .Lfunc_end1-asmx_arm32_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm32                # -- Begin function asmx_lower_arm32
    .p2align	1
    .type	asmx_lower_arm32,@function
asmx_lower_arm32:                       # @asmx_lower_arm32
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r8, %r4
    lrvg	%r0, 0(%r4)
    lgr	%r13, %r3
    lgr	%r12, %r2
    cgijlh	%r5, 2, .LBB2_4
# %bb.1:                                # %bb.return_instruction
    lgrl	%r2, arm32_bx@GOT
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    lghi	%r10, 0
    cgije	%r2, 0, .LBB2_31
# %bb.2:                                # %next.168
    lrvg	%r11, 8(%r8)
    lgrl	%r2, arm32_lr@GOT
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    lgrl	%r8, arm32_return@GOT
    lghi	%r9, 2
    cgijlh	%r2, 0, .LBB2_30
# %bb.3:                                # %next.178
    lgrl	%r2, arm32_r14@GOT
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_30
    j	.LBB2_31
.LBB2_4:                                # %next.61
    lgr	%r1, %r5
    oill	%r1, 2
    lghi	%r10, 0
    cgijlh	%r1, 6, .LBB2_31
# %bb.5:                                # %next.70
    lgr	%r6, %r5
    lgrl	%r2, arm32_codes@GOT
    lgr	%r3, %r0
    brasl	%r14, asmx_risc_table@PLT
    cgije	%r2, 0, .LBB2_31
# %bb.6:                                # %next.78
    lb	%r0, 16(%r2)
    st	%r0, 164(%r15)                  # 4-byte Spill
    lrvg	%r9, 8(%r8)
    lgrl	%r11, arm32_names@GOT
    la	%r7, 8(%r2)
.LBB2_7:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_11
# %bb.8:                                # %next.12.i
                                        #   in Loop: Header=BB2_7 Depth=1
    cli	4(%r11), 0
    la	%r11, 4(%r11)
    jlh	.LBB2_7
# %bb.9:                                # %bb.alias.i
    lgrl	%r2, arm32_ip@GOT
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_31
# %bb.10:
    lgrl	%r11, arm32_r12@GOT
    j	.LBB2_12
.LBB2_11:                               # %asmx_arm32_register.exit
    cgije	%r11, 0, .LBB2_31
.LBB2_12:                               # %next.89
    lrvg	%r1, 16(%r8)
    cli	0(%r1), 44
    jlh	.LBB2_31
# %bb.13:                               # %next.97
    stg	%r7, 168(%r15)                  # 8-byte Spill
    lrvg	%r7, 24(%r8)
    cli	0(%r7), 35
    jlh	.LBB2_16
# %bb.14:                               # %bb.number.i
    la	%r9, 1(%r7)
    lgr	%r2, %r9
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB2_31
.LBB2_15:                               # %asmx_arm32_operand.exit
    cgijlh	%r9, 0, .LBB2_21
    j	.LBB2_31
.LBB2_16:                               # %next.5.i.i.preheader
    lgrl	%r9, arm32_names@GOT
.LBB2_17:                               # %next.5.i.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_15
# %bb.18:                               # %next.12.i.i
                                        #   in Loop: Header=BB2_17 Depth=1
    cli	4(%r9), 0
    la	%r9, 4(%r9)
    jlh	.LBB2_17
# %bb.19:                               # %bb.alias.i.i
    lgrl	%r2, arm32_ip@GOT
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_31
# %bb.20:
    lgrl	%r9, arm32_r12@GOT
.LBB2_21:                               # %next.106
    llc	%r0, 167(%r15)                  # 4-byte Folded Reload
    cijlh	%r0, 109, .LBB2_24
# %bb.22:                               # %bb.one_operand
    lg	%r7, 168(%r15)                  # 8-byte Reload
    cgijlh	%r6, 4, .LBB2_31
# %bb.23:
    lgrl	%r8, arm32_move@GOT
    j	.LBB2_29
.LBB2_24:                               # %next.110
    lg	%r7, 168(%r15)                  # 8-byte Reload
    cgijlh	%r6, 4, .LBB2_26
# %bb.25:
    lgr	%r0, %r11
    j	.LBB2_28
.LBB2_26:                               # %next.114
    lrvg	%r1, 32(%r8)
    cli	0(%r1), 44
    jlh	.LBB2_31
# %bb.27:                               # %next.122
    lrvg	%r2, 40(%r8)
    lgr	%r3, %r13
    brasl	%r14, asmx_arm32_operand@PLT
    lgr	%r0, %r9
    ltgr	%r9, %r2
    je	.LBB2_31
.LBB2_28:                               # %bb.two_operands
    lr	%r1, %r9
    srl	%r1, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 24(%r13)
    srl	%r9, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    lgrl	%r8, arm32_binary@GOT
    stc	%r9, 27(%r13)
    stc	%r2, 26(%r13)
    stc	%r1, 25(%r13)
    lgr	%r9, %r0
.LBB2_29:                               # %bb.render
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    stc	%r7, 0(%r13)
    srl	%r7, 24
    stc	%r5, 7(%r13)
    stc	%r4, 6(%r13)
    stc	%r3, 5(%r13)
    stc	%r2, 4(%r13)
    stc	%r7, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 16(%r13)
    srl	%r9, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r9, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lghi	%r9, 1
.LBB2_30:                               # %common.ret.sink.split
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r3, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r10, %r9
.LBB2_31:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_lower_arm32, .Lfunc_end2-asmx_lower_arm32
    .cfi_endproc
                                        # -- End function
    .type	arm32_codes,@object             # @arm32_codes
    .section	.rodata,"a",@progbits
    .globl	arm32_codes
arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm32_codes, 320

    .type	arm32_names,@object             # @arm32_names
    .globl	arm32_names
arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"
    .size	arm32_names, 24

    .type	arm32_ip,@object                # @arm32_ip
    .globl	arm32_ip
arm32_ip:
    .asciz	"ip"
    .size	arm32_ip, 3

    .type	arm32_r12,@object               # @arm32_r12
    .globl	arm32_r12
arm32_r12:
    .asciz	"r12"
    .size	arm32_r12, 4

    .type	arm32_bx,@object                # @arm32_bx
    .globl	arm32_bx
arm32_bx:
    .asciz	"bx"
    .size	arm32_bx, 3

    .type	arm32_lr,@object                # @arm32_lr
    .globl	arm32_lr
arm32_lr:
    .asciz	"lr"
    .size	arm32_lr, 3

    .type	arm32_r14,@object               # @arm32_r14
    .globl	arm32_r14
arm32_r14:
    .asciz	"r14"
    .size	arm32_r14, 4

    .type	arm32_return,@object            # @arm32_return
    .globl	arm32_return
arm32_return:
    .asciz	"    ret r0\n"
    .size	arm32_return, 12

    .type	arm32_move,@object              # @arm32_move
    .globl	arm32_move
arm32_move:
    .asciz	"    #a #b, #c\n"
    .size	arm32_move, 15

    .type	arm32_binary,@object            # @arm32_binary
    .globl	arm32_binary
arm32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	arm32_binary, 19

    .section	".note.GNU-stack","",@progbits
