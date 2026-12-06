    .file	"<stdin>"
    .text
    .globl	native_atomic_punct             # -- Begin function native_atomic_punct
    .p2align	1
    .type	native_atomic_punct,@function
native_atomic_punct:                    # @native_atomic_punct
# %bb.0:                                # %entry
    sllg	%r1, %r3, 3
    lrvg	%r1, 0(%r2,%r1)
    llgc	%r0, 0(%r1)
    cgr	%r4, %r0
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    br	%r14
.Lfunc_end0:
    .size	native_atomic_punct, .Lfunc_end0-native_atomic_punct
                                        # -- End function
    .globl	native_atomic_order             # -- Begin function native_atomic_order
    .p2align	1
    .type	native_atomic_order,@function
native_atomic_order:                    # @native_atomic_order
# %bb.0:                                # %entry
    aghi	%r2, -1
    clgijh	%r2, 3, .LBB1_2
# %bb.1:                                # %switch.lookup
    sllg	%r1, %r2, 3
    larl	%r2, .Lswitch.table.asmx_native_atomic_emit
    lg	%r2, 0(%r1,%r2)
    br	%r14
.LBB1_2:
    lgrl	%r2, native_atomic_relaxed@GOT
    br	%r14
.Lfunc_end1:
    .size	native_atomic_order, .Lfunc_end1-native_atomic_order
                                        # -- End function
    .globl	asmx_native_atomic_emit         # -- Begin function asmx_native_atomic_emit
    .p2align	1
    .type	asmx_native_atomic_emit,@function
asmx_native_atomic_emit:                # @asmx_native_atomic_emit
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lg	%r14, 320(%r15)
    lghi	%r1, -1
    ag	%r1, 328(%r15)
    lgr	%r0, %r5
    lgr	%r13, %r3
    sllg	%r5, %r14, 1
    larl	%r3, native_atomic_sizes@GOT
    clgijh	%r1, 3, .LBB2_2
# %bb.1:                                # %switch.lookup
    sllg	%r1, %r1, 3
    larl	%r14, .Lswitch.table.asmx_native_atomic_emit
    lg	%r1, 0(%r1,%r14)
    j	.LBB2_3
.LBB2_2:
    lgrl	%r1, native_atomic_relaxed@GOT
.LBB2_3:                                # %native_atomic_order.exit
    lg	%r12, 344(%r15)
    ag	%r5, 0(%r3)
    cli	0(%r4), 48
    lg	%r11, 336(%r15)
    jlh	.LBB2_5
# %bb.4:
    lgrl	%r4, native_atomic_ignored@GOT
.LBB2_5:                                # %native_atomic_order.exit
    lr	%r3, %r1
    srl	%r3, 8
    lr	%r14, %r1
    srl	%r14, 16
    srlg	%r10, %r1, 32
    srlg	%r9, %r1, 40
    srlg	%r8, %r1, 48
    srlg	%r7, %r1, 56
    stc	%r1, 0(%r13)
    srl	%r1, 24
    stc	%r7, 7(%r13)
    stc	%r8, 6(%r13)
    stc	%r9, 5(%r13)
    stc	%r10, 4(%r13)
    stc	%r1, 3(%r13)
    stc	%r14, 2(%r13)
    stc	%r3, 1(%r13)
    lr	%r1, %r4
    srl	%r1, 8
    lr	%r3, %r4
    srl	%r3, 16
    srlg	%r14, %r4, 32
    srlg	%r10, %r4, 40
    srlg	%r9, %r4, 48
    srlg	%r8, %r4, 56
    stc	%r4, 8(%r13)
    srl	%r4, 24
    stc	%r8, 15(%r13)
    stc	%r9, 14(%r13)
    stc	%r10, 13(%r13)
    stc	%r14, 12(%r13)
    stc	%r4, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r10, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r9, 23(%r13)
    stc	%r10, 22(%r13)
    stc	%r14, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r4, %r6, 32
    srlg	%r3, %r6, 40
    srlg	%r14, %r6, 48
    srlg	%r10, %r6, 56
    stc	%r6, 24(%r13)
    srl	%r6, 24
    stc	%r10, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r3, 29(%r13)
    lgrl	%r3, native_atomic_head@GOT
    stc	%r4, 28(%r13)
    stc	%r6, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, native_atomic_argument@GOT
    lgr	%r4, %r13
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    cgije	%r12, 0, .LBB2_7
# %bb.6:                                # %next.92
    lgrl	%r3, native_atomic_argument@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
.LBB2_7:                                # %bb.finish
    lgrl	%r3, native_atomic_newline@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r6, %r15, 208(%r15)
    jg	asmx_render@PLT
.Lfunc_end2:
    .size	asmx_native_atomic_emit, .Lfunc_end2-asmx_native_atomic_emit
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_rv_order          # -- Begin function native_atomic_rv_order
    .p2align	1
    .type	native_atomic_rv_order,@function
native_atomic_rv_order:                 # @native_atomic_rv_order
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 0
    je	.LBB3_3
# %bb.1:                                # %next.117
    lgr	%r13, %r2
    lgrl	%r3, native_atomic_rv_aq@GOT
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB3_4
.LBB3_2:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB3_3:
    lghi	%r2, 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB3_4:                                # %next.125
    lgrl	%r3, native_atomic_rv_rl@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 2
    jlh	.LBB3_2
# %bb.5:                                # %next.133
    lgrl	%r3, native_atomic_rv_aqrl@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, -1
    je	.LBB3_2
# %bb.6:                                # %next.133
    lghi	%r2, 3
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end3:
    .size	native_atomic_rv_order, .Lfunc_end3-native_atomic_rv_order
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_operand     # -- Begin function native_atomic_fence_operand
    .p2align	1
    .type	native_atomic_fence_operand,@function
native_atomic_fence_operand:            # @native_atomic_fence_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r11, native_atomic_fence_rv@GOT
    lgr	%r12, %r2
    lghi	%r13, 1
.LBB4_1:                                # %next.152
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_4
# %bb.2:                                # %next.159
                                        #   in Loop: Header=BB4_1 Depth=1
    cli	5(%r11), 0
    la	%r11, 5(%r11)
    la	%r13, 1(%r13)
    jlh	.LBB4_1
# %bb.3:
    lghi	%r13, 0
.LBB4_4:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end4:
    .size	native_atomic_fence_operand, .Lfunc_end4-native_atomic_fence_operand
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_riscv       # -- Begin function native_atomic_fence_riscv
    .p2align	1
    .type	native_atomic_fence_riscv,@function
native_atomic_fence_riscv:              # @native_atomic_fence_riscv
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r11, %r4
    lrvg	%r9, 0(%r4)
    lgrl	%r0, native_atomic_rv_tso@GOT
    lgr	%r10, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r9
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_3
# %bb.1:                                # %bb.ordering_tso
    lghi	%r2, 0
    cgijlh	%r10, 1, .LBB5_19
# %bb.2:
    lgrl	%r5, native_atomic_acqrel@GOT
    j	.LBB5_24
.LBB5_3:                                # %next.180
    lgrl	%r3, native_atomic_fence@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB5_19
# %bb.4:                                # %next.188
    cgije	%r10, 1, .LBB5_23
# %bb.5:                                # %next.188
    cgijlh	%r10, 4, .LBB5_19
# %bb.6:                                # %next.196
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB5_19
# %bb.7:                                # %next.203
    lrvg	%r10, 8(%r11)
    lgrl	%r9, native_atomic_fence_rv@GOT
    lghi	%r8, 0
.LBB5_8:                                # %next.152.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_10
# %bb.9:                                # %next.159.i
                                        #   in Loop: Header=BB5_8 Depth=1
    aghi	%r8, -1
    cli	5(%r9), 0
    la	%r9, 5(%r9)
    lghi	%r2, 0
    jlh	.LBB5_8
    j	.LBB5_19
.LBB5_10:                               # %native_atomic_fence_operand.exit
    lghi	%r2, 0
    cgije	%r8, 1, .LBB5_19
# %bb.11:                               # %next.210
    lrvg	%r11, 24(%r11)
    lgrl	%r10, native_atomic_fence_rv@GOT
    lghi	%r9, 3
.LBB5_12:                               # %next.152.i20
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_15
# %bb.13:                               # %next.159.i26
                                        #   in Loop: Header=BB5_12 Depth=1
    aghi	%r9, -1
    cli	5(%r10), 0
    la	%r10, 5(%r10)
    jlh	.LBB5_12
# %bb.14:
    lghi	%r2, 0
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB5_15:                               # %native_atomic_fence_operand.exit33
    lghi	%r2, 0
    cgije	%r9, 4, .LBB5_19
# %bb.16:                               # %next.217
    cghi	%r8, -3
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    cghi	%r9, 0
    ipm	%r1
    afi	%r1, 1879048192
    srl	%r1, 31
    crje	%r0, %r1, .LBB5_19
# %bb.17:                               # %next.226
    lgr	%r0, %r9
    xilf	%r0, 1
    ogr	%r0, %r8
    cghi	%r0, 0
    ipm	%r0
    afi	%r0, -268435456
    xihf	%r8, 4294967295
    xilf	%r8, 4294967294
    xilf	%r9, 2
    ogr	%r9, %r8
    cghi	%r9, 0
    jlh	.LBB5_20
# %bb.18:
    lgrl	%r5, native_atomic_release@GOT
    j	.LBB5_21
.LBB5_19:                               # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB5_20:                               # %next.226
    lgrl	%r5, native_atomic_acquire@GOT
.LBB5_21:                               # %next.226
    je	.LBB5_24
# %bb.22:                               # %next.226
    srl	%r0, 31
    cijlh	%r0, 0, .LBB5_24
.LBB5_23:                               # %bb.sequential.i
    lgrl	%r5, native_atomic_seq@GOT
.LBB5_24:                               # %native_atomic_order.exit
    lgrl	%r3, native_atomic_fence_ir@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end5:
    .size	native_atomic_fence_riscv, .Lfunc_end5-native_atomic_fence_riscv
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_atomic            # -- Begin function asmx_lower_rv_atomic
    .p2align	1
    .type	asmx_lower_rv_atomic,@function
asmx_lower_rv_atomic:                   # @asmx_lower_rv_atomic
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
    aghi	%r15, -224
    .cfi_def_cfa_offset 384
    lrvg	%r9, 0(%r4)
    llh	%r0, 0(%r9)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 28001
    jlh	.LBB6_3
# %bb.1:                                # %bb.operation
    lgr	%r12, %r5
    aghi	%r12, -8
    lghi	%r13, 0
    clgijle	%r12, 1, .LBB6_4
.LBB6_2:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 272(%r15)
    br	%r14
.LBB6_3:                                # %next.277
    lmg	%r6, %r15, 272(%r15)
    jg	native_atomic_fence_riscv@PLT
.LBB6_4:                                # %next.299.preheader
    stg	%r5, 216(%r15)                  # 8-byte Spill
    lgr	%r11, %r4
    stg	%r2, 200(%r15)                  # 8-byte Spill
    stg	%r3, 208(%r15)                  # 8-byte Spill
    lgrl	%r8, native_atomic_rv@GOT
    la	%r7, 8(%r8)
    j	.LBB6_6
.LBB6_5:                                # %bb.advance
                                        #   in Loop: Header=BB6_6 Depth=1
    cli	9(%r7), 0
    la	%r0, 17(%r7)
    la	%r8, 9(%r7)
    lgr	%r7, %r0
    je	.LBB6_2
.LBB6_6:                                # %next.299
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    lgr	%r10, %r2
    lgr	%r2, %r9
    lgr	%r3, %r8
    lgr	%r4, %r10
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB6_5
# %bb.7:                                # %next.311
                                        #   in Loop: Header=BB6_6 Depth=1
    agr	%r10, %r9
    cli	0(%r10), 46
    jlh	.LBB6_5
# %bb.8:                                # %bb.size
    llc	%r0, 1(%r10)
    ahi	%r0, -98
    lghi	%r13, 0
    clijh	%r0, 21, .LBB6_2
# %bb.9:                                # %bb.size
    lgr	%r1, %r11
    llgfr	%r0, %r0
    sllg	%r2, %r0, 2
    larl	%r3, .LJTI6_0
    agf	%r3, 0(%r2,%r3)
    lhi	%r8, 0
    br	%r3
.LBB6_10:                               # %bb.double
    cgije	%r6, 11, .LBB6_2
# %bb.11:
    lghi	%r13, 3
    lhi	%r8, 1
    j	.LBB6_14
.LBB6_12:                               # %bb.half
    lghi	%r13, 1
    j	.LBB6_14
.LBB6_13:                               # %bb.word
    lghi	%r13, 2
.LBB6_14:                               # %bb.syntax
    la	%r10, 2(%r10)
    cli	0(%r10), 0
    stg	%r13, 192(%r15)                 # 8-byte Spill
    lghi	%r13, 0
    lghi	%r9, 0
    je	.LBB6_18
# %bb.15:                               # %next.117.i
    lgrl	%r3, native_atomic_rv_aq@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lgr	%r1, %r11
    lghi	%r9, 1
    cgijlh	%r2, 0, .LBB6_18
# %bb.16:                               # %next.125.i
    lgrl	%r3, native_atomic_rv_rl@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lgr	%r1, %r11
    lghi	%r9, 2
    cgijlh	%r2, 0, .LBB6_18
# %bb.17:                               # %next.133.i
    lgrl	%r3, native_atomic_rv_aqrl@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lgr	%r1, %r11
    lghi	%r9, 3
    cgije	%r2, 0, .LBB6_2
.LBB6_18:                               # %next.339
    lrvg	%r2, 16(%r1)
    cli	0(%r2), 44
    jlh	.LBB6_2
# %bb.19:                               # %next.346
    lghi	%r3, 4
    lgr	%r2, %r1
    lghi	%r4, 44
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.20:                               # %next.353
    lg	%r3, 216(%r15)                  # 8-byte Reload
    aghi	%r3, -3
    lghi	%r4, 40
    lgr	%r2, %r11
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.21:                               # %next.363
    lg	%r3, 216(%r15)                  # 8-byte Reload
    aghi	%r3, -1
    lghi	%r4, 41
    lgr	%r2, %r11
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.22:                               # %next.373
    cgije	%r12, 0, .LBB6_25
# %bb.23:                               # %next.375
    lrvg	%r2, 40(%r11)
    lg	%r3, 208(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.24:                               # %next.384
    lg	%r1, 208(%r15)                  # 8-byte Reload
    llc	%r0, 7(%r1)
    llc	%r2, 6(%r1)
    llc	%r3, 5(%r1)
    llc	%r4, 0(%r1)
    llc	%r5, 1(%r1)
    llc	%r14, 2(%r1)
    llc	%r12, 3(%r1)
    llc	%r1, 4(%r1)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r12
    or	%r5, %r1
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    jl	.LBB6_2
.LBB6_25:                               # %bb.operands
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.26:                               # %next.395
    lgr	%r10, %r2
    lrvg	%r2, 24(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.27:                               # %next.402
    lgr	%r12, %r2
    lg	%r0, 216(%r15)                  # 8-byte Reload
    sllg	%r1, %r0, 3
    lrvg	%r2, -16(%r1,%r11)
    brasl	%r14, asmx_rv_register@PLT
    ltgr	%r5, %r2
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lg	%r2, 200(%r15)                  # 8-byte Reload
    je	.LBB6_2
# %bb.28:                               # %next.414
    lgr	%r1, %r12
    lgr	%r12, %r6
    cli	8(%r7), 2
    lgr	%r0, %r10
    je	.LBB6_30
# %bb.29:                               # %next.414
    lghi	%r0, 0
.LBB6_30:                               # %next.414
    stg	%r0, 184(%r15)
    stg	%r7, 176(%r15)
    stg	%r9, 168(%r15)
    lg	%r11, 192(%r15)                 # 8-byte Reload
    stg	%r11, 160(%r15)
    lgr	%r4, %r10
    lgr	%r6, %r1
    brasl	%r14, asmx_native_atomic_emit@PLT
    cli	0(%r10), 48
    ipm	%r0
    afi	%r0, -268435456
    rosbg	%r8, %r0, 63, 63, 33
    lghi	%r13, 1
    cijlh	%r8, 0, .LBB6_2
# %bb.31:                               # %next.452
    lhi	%r0, -8
    sll	%r0, 0(%r11)
    ahi	%r0, 64
    lg	%r4, 208(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r4)
    mvi	7(%r4), 0
    mvhhi	5(%r4), 0
    mvhi	1(%r4), 0
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r3, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r11, %r10, 56
    stc	%r10, 8(%r4)
    srl	%r10, 24
    stc	%r11, 15(%r4)
    stc	%r14, 14(%r4)
    stc	%r5, 13(%r4)
    stc	%r3, 12(%r4)
    lgrl	%r3, native_atomic_extend@GOT
    stc	%r10, 11(%r4)
    stc	%r1, 10(%r4)
    lghi	%r5, 0
    stc	%r0, 9(%r4)
    brasl	%r14, asmx_render@PLT
    cgijlh	%r12, 11, .LBB6_2
# %bb.32:                               # %next.475
    lgrl	%r3, native_atomic_32@GOT
    lghi	%r5, 0
    lg	%r4, 208(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    j	.LBB6_2
.Lfunc_end6:
    .size	asmx_lower_rv_atomic, .Lfunc_end6-asmx_lower_rv_atomic
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_14-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_10-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_12-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_13-.LJTI6_0
                                        # -- End function
    .text
    .globl	native_atomic_fence_a64         # -- Begin function native_atomic_fence_a64
    .p2align	1
    .type	native_atomic_fence_a64,@function
native_atomic_fence_a64:                # @native_atomic_fence_a64
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r7, %r15, 56(%r15)
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lghi	%r11, 0
    cgijlh	%r5, 2, .LBB7_13
# %bb.1:                                # %next.494
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgrl	%r9, native_atomic_fence_arm@GOT
    lrvg	%r10, 8(%r4)
    la	%r7, 4(%r9)
.LBB7_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    lgr	%r2, %r10
    lgr	%r3, %r9
    lgr	%r4, %r8
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB7_10
# %bb.3:                                # %bb.scope
                                        #   in Loop: Header=BB7_2 Depth=1
    cli	0(%r7), 0
    la	%r0, 4(%r7)
    lgr	%r9, %r7
    lgr	%r7, %r0
    jlh	.LBB7_2
# %bb.4:                                # %bb.suffix
    cli	0(%r10), 0
    je	.LBB7_11
.LBB7_5:                                # %next.522
    llh	%r0, 0(%r10)
    lrvr	%r0, %r0
    lr	%r1, %r0
    srl	%r1, 16
    chi	%r1, 29811
    je	.LBB7_7
# %bb.6:                                # %next.522
    chi	%r1, 25708
    jlh	.LBB7_13
.LBB7_7:                                # %next.533
    cli	2(%r10), 0
    jlh	.LBB7_13
# %bb.8:                                # %next.537
    risbg	%r0, %r0, 48, 191, 48
    cghi	%r0, 25708
    jlh	.LBB7_14
# %bb.9:
    lgrl	%r5, native_atomic_acquire@GOT
    j	.LBB7_12
.LBB7_10:                               # %bb.scoped
    agr	%r10, %r8
    cli	0(%r10), 0
    jlh	.LBB7_5
.LBB7_11:
    lgrl	%r5, native_atomic_seq@GOT
.LBB7_12:                               # %native_atomic_order.exit
    lgrl	%r3, native_atomic_fence_ir@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r11, 1
.LBB7_13:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB7_14:                               # %next.537
    lgrl	%r5, native_atomic_release@GOT
    j	.LBB7_12
.Lfunc_end7:
    .size	native_atomic_fence_a64, .Lfunc_end7-native_atomic_fence_a64
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_atomic           # -- Begin function asmx_lower_arm_atomic
    .p2align	1
    .type	asmx_lower_arm_atomic,@function
asmx_lower_arm_atomic:                  # @asmx_lower_arm_atomic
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
    aghi	%r15, -216
    .cfi_def_cfa_offset 376
    lgr	%r10, %r4
    lrvg	%r8, 0(%r4)
    lgrl	%r0, native_atomic_dmb@GOT
    lgr	%r9, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r8
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_2
# %bb.1:                                # %bb.fence
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r10
    lgr	%r5, %r9
    lmg	%r6, %r15, 264(%r15)
    jg	native_atomic_fence_a64@PLT
.LBB8_2:                                # %next.568
    lghi	%r14, 0
    cgije	%r9, 8, .LBB8_4
# %bb.3:                                # %next.568
    cgijlh	%r9, 6, .LBB8_23
.LBB8_4:                                # %next.577
    lgrl	%r6, native_atomic_arm@GOT
    la	%r11, 8(%r6)
.LBB8_5:                                # %next.582
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r6
    brasl	%r14, strlen@PLT
    lgr	%r7, %r2
    lgr	%r2, %r8
    lgr	%r3, %r6
    lgr	%r4, %r7
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB8_8
# %bb.6:                                # %next.594
                                        #   in Loop: Header=BB8_5 Depth=1
    cli	9(%r11), 0
    la	%r0, 17(%r11)
    la	%r6, 9(%r11)
    lgr	%r11, %r0
    jlh	.LBB8_5
.LBB8_7:
    lghi	%r14, 0
    j	.LBB8_23
.LBB8_8:                                # %bb.suffix
    cghi	%r9, 6
    llc	%r6, 8(%r11)
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    chi	%r6, 2
    ipm	%r1
    risbg	%r1, %r1, 63, 191, 36
    lghi	%r14, 0
    crje	%r0, %r1, .LBB8_23
# %bb.9:                                # %next.608
    llc	%r4, 0(%r7,%r8)
    la	%r1, 0(%r7,%r8)
    chi	%r4, 97
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    llc	%r5, 0(%r2,%r1)
    chi	%r5, 108
    ipm	%r0
    lghi	%r3, 2
    je	.LBB8_11
# %bb.10:                               # %next.608
    lghi	%r3, 0
.LBB8_11:                               # %next.608
    cijlh	%r6, 2, .LBB8_13
# %bb.12:                               # %next.608
    cije	%r4, 97, .LBB8_23
.LBB8_13:                               # %next.634
    chi	%r5, 108
    ipm	%r5
    chi	%r4, 97
    ipm	%r4
    cijl	%r6, 3, .LBB8_15
# %bb.14:                               # %next.634
    afi	%r5, -268435456
    afi	%r4, -268435456
    srl	%r4, 31
    rosbg	%r4, %r5, 63, 63, 33
    cijlh	%r4, 0, .LBB8_23
.LBB8_15:                               # %next.643
    lghi	%r4, 1
    cije	%r6, 3, .LBB8_17
# %bb.16:                               # %next.643
    ogr	%r3, %r2
    lgr	%r4, %r3
.LBB8_17:                               # %next.643
    lghi	%r8, 2
    cije	%r6, 4, .LBB8_19
# %bb.18:                               # %next.643
    lgr	%r8, %r4
.LBB8_19:                               # %next.643
    lrvg	%r7, 8(%r10)
    lb	%r3, 0(%r7)
    lr	%r4, %r3
    ahi	%r4, -121
    llcr	%r4, %r4
    chi	%r4, 254
    jl	.LBB8_23
# %bb.20:                               # %next.666
    afi	%r0, -268435456
    la	%r1, 0(%r2,%r1)
    risbg	%r2, %r0, 63, 191, 33
    llc	%r0, 0(%r2,%r1)
    llgcr	%r3, %r3
    cije	%r0, 0, .LBB8_24
# %bb.21:                               # %next.670
    cije	%r3, 120, .LBB8_23
# %bb.22:                               # %next.672
    agr	%r1, %r2
    cli	1(%r1), 0
    je	.LBB8_37
.LBB8_23:                               # %common.ret
    lgr	%r2, %r14
    lmg	%r6, %r15, 264(%r15)
    br	%r14
.LBB8_24:                               # %bb.natural
    lghi	%r0, 2
    cije	%r3, 119, .LBB8_26
# %bb.25:                               # %bb.natural
    lghi	%r0, 3
.LBB8_26:                               # %bb.natural
    stg	%r3, 208(%r15)                  # 8-byte Spill
.LBB8_27:                               # %bb.shape
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lghi	%r3, 2
    lghi	%r4, 44
    lgr	%r2, %r10
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.28:                               # %next.696
    stg	%r8, 192(%r15)                  # 8-byte Spill
    lghi	%r8, 3
    cgije	%r9, 6, .LBB8_30
# %bb.29:                               # %next.696
    lghi	%r8, 5
.LBB8_30:                               # %next.696
    lghi	%r4, 91
    lgr	%r2, %r10
    lgr	%r3, %r8
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.31:                               # %next.706
    la	%r3, 2(%r8)
    lghi	%r4, 93
    lgr	%r2, %r10
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.32:                               # %next.716
    sllg	%r1, %r8, 3
    lrvg	%r2, 8(%r1,%r10)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.33:                               # %next.731
    lgr	%r8, %r2
    lgr	%r2, %r7
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.34:                               # %next.740
    lgr	%r7, %r2
    cgijlh	%r9, 6, .LBB8_40
# %bb.35:                               # %bb.short_form
    lghi	%r0, 0
    lg	%r2, 192(%r15)                  # 8-byte Reload
    cijlh	%r6, 3, .LBB8_44
# %bb.36:                               # %next.777
    lgrl	%r1, native_atomic_zero@GOT
    lgr	%r4, %r7
    lgr	%r7, %r1
    j	.LBB8_47
.LBB8_37:                               # %next.676
    cije	%r0, 104, .LBB8_39
# %bb.38:                               # %next.676
    cijlh	%r0, 98, .LBB8_23
.LBB8_39:                               # %next.685
    stg	%r3, 208(%r15)                  # 8-byte Spill
    chi	%r0, 98
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r0, %r0, 63, 191, 33
    j	.LBB8_27
.LBB8_40:                               # %next.744
    lghi	%r3, 4
    lghi	%r4, 44
    lgr	%r2, %r10
    brasl	%r14, native_atomic_punct@PLT
    cgije	%r2, 0, .LBB8_7
# %bb.41:                               # %next.751
    lrvg	%r2, 24(%r10)
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    lghi	%r14, 0
    cgije	%r2, 0, .LBB8_23
# %bb.42:                               # %next.762
    cijlh	%r6, 1, .LBB8_45
# %bb.43:
    lgr	%r4, %r7
    j	.LBB8_46
.LBB8_44:
    lgrl	%r4, native_atomic_zero@GOT
    j	.LBB8_47
.LBB8_45:                               # %next.762
    lgr	%r4, %r2
    lgr	%r2, %r7
    lghi	%r7, 0
.LBB8_46:                               # %next.762
    lgr	%r0, %r7
    lgr	%r7, %r2
    lg	%r2, 192(%r15)                  # 8-byte Reload
.LBB8_47:                               # %bb.emit
    lg	%r1, 200(%r15)                  # 8-byte Reload
    stg	%r0, 184(%r15)
    stg	%r11, 176(%r15)
    stg	%r2, 168(%r15)
    stg	%r1, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r5, %r8
    lgr	%r6, %r7
    brasl	%r14, asmx_native_atomic_emit@PLT
    lghi	%r14, 1
    j	.LBB8_23
.Lfunc_end8:
    .size	asmx_lower_arm_atomic, .Lfunc_end8-asmx_lower_arm_atomic
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_x64         # -- Begin function native_atomic_fence_x64
    .p2align	1
    .type	native_atomic_fence_x64,@function
native_atomic_fence_x64:                # @native_atomic_fence_x64
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r12, %r2
    lghi	%r2, 0
    cgijlh	%r5, 1, .LBB9_8
# %bb.1:                                # %next.821
    lgr	%r11, %r4
    lgr	%r13, %r3
    lgrl	%r3, native_atomic_mfence@GOT
    lgr	%r2, %r4
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_3
# %bb.2:
    lgrl	%r5, native_atomic_seq@GOT
    j	.LBB9_7
.LBB9_3:                                # %next.829
    lgrl	%r3, native_atomic_lfence@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_5
# %bb.4:
    lgrl	%r5, native_atomic_acquire@GOT
    j	.LBB9_7
.LBB9_5:                                # %next.837
    lgrl	%r3, native_atomic_sfence@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB9_8
# %bb.6:
    lgrl	%r5, native_atomic_release@GOT
.LBB9_7:                                # %bb.emit
    lgrl	%r3, native_atomic_fence_ir@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
.LBB9_8:                                # %common.ret
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end9:
    .size	native_atomic_fence_x64, .Lfunc_end9-native_atomic_fence_x64
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_atomic           # -- Begin function asmx_lower_x86_atomic
    .p2align	1
    .type	asmx_lower_x86_atomic,@function
asmx_lower_x86_atomic:                  # @asmx_lower_x86_atomic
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
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lgr	%r10, %r4
    lrvg	%r12, 0(%r4)
    lgrl	%r0, native_atomic_lock@GOT
    lgr	%r9, %r5
    lgr	%r13, %r3
    lgr	%r11, %r2
    lgr	%r2, %r12
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    ltgr	%r7, %r2
    je	.LBB10_3
# %bb.1:                                # %next.875
    lghi	%r2, 0
    clgijl	%r9, 2, .LBB10_25
# %bb.2:                                # %next.879
    lrvg	%r12, 8(%r10)
    la	%r10, 8(%r10)
    aghi	%r9, -1
    j	.LBB10_6
.LBB10_3:                               # %bb.unprefixed
    cgijlh	%r9, 1, .LBB10_6
# %bb.4:                                # %next.821.i
    lgrl	%r3, native_atomic_mfence@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_18
# %bb.5:
    lgrl	%r5, native_atomic_seq@GOT
    j	.LBB10_22
.LBB10_6:                               # %bb.opcode
    lgrl	%r8, native_atomic_x86@GOT
.LBB10_7:                               # %next.906
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB10_10
# %bb.8:                                # %next.913
                                        #   in Loop: Header=BB10_7 Depth=1
    cli	19(%r8), 0
    la	%r8, 19(%r8)
    jlh	.LBB10_7
.LBB10_9:
    lghi	%r2, 0
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_10:                              # %bb.decoded
    llc	%r12, 17(%r8)
    chi	%r12, 2
    ipm	%r0
    afi	%r0, -268435456
    rosbg	%r7, %r0, 63, 63, 33
    lghi	%r2, 0
    cgije	%r7, 0, .LBB10_25
# %bb.11:                               # %next.924
    llgc	%r7, 18(%r8)
    lgr	%r0, %r9
    cijlh	%r12, 4, .LBB10_14
# %bb.12:                               # %bb.unary_operands
    aghi	%r0, -10
    lghi	%r1, -6
    clgrjl	%r0, %r1, .LBB10_25
# %bb.13:
    lgrl	%r0, native_atomic_one@GOT
    stg	%r0, 192(%r15)                  # 8-byte Spill
    lghi	%r0, -1
    lghi	%r1, 8
    j	.LBB10_29
.LBB10_14:                              # %next.934
    aghi	%r0, -12
    lghi	%r1, -6
    clgrjl	%r0, %r1, .LBB10_25
# %bb.15:                               # %next.940
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB10_25
# %bb.16:                               # %next.947
    lgrl	%r1, native_atomic_x86_widths@GOT
    llgc	%r3, 0(%r1,%r7)
    lrvg	%r2, 8(%r10)
    cije	%r12, 0, .LBB10_26
# %bb.17:                               # %next.953
    brasl	%r14, asmx_x86_register@PLT
    j	.LBB10_27
.LBB10_18:                              # %next.829.i
    lgrl	%r3, native_atomic_lfence@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_20
# %bb.19:
    lgrl	%r5, native_atomic_acquire@GOT
    j	.LBB10_22
.LBB10_20:                              # %next.837.i
    lgrl	%r3, native_atomic_sfence@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_9
# %bb.21:
    lgrl	%r5, native_atomic_release@GOT
.LBB10_22:                              # %bb.emit.i
    lgrl	%r3, native_atomic_fence_ir@GOT
    lgr	%r2, %r11
.LBB10_23:                              # %common.ret
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB10_24:                              # %common.ret
    lghi	%r2, 1
.LBB10_25:                              # %common.ret
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_26:                              # %bb.literal
    lgr	%r4, %r13
    brasl	%r14, asmx_x86_operand@PLT
.LBB10_27:                              # %bb.memory
    cgije	%r2, 0, .LBB10_9
# %bb.28:
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lghi	%r0, -3
    lghi	%r1, 24
.LBB10_29:                              # %bb.render
    agr	%r10, %r1
    agr	%r9, %r0
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r9
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB10_25
# %bb.30:                               # %next.993
    lgrl	%r3, native_atomic_x86_base@GOT
    lghi	%r5, 0
    lgr	%r2, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    la	%r11, 9(%r8)
    cijlh	%r12, 3, .LBB10_32
# %bb.31:                               # %bb.compare
    lgrl	%r3, native_atomic_x86_cmp_before@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r4, native_atomic_rax@GOT
    lgrl	%r5, native_atomic_x86_address@GOT
    stg	%r4, 184(%r15)
    stg	%r11, 176(%r15)
    stg	%r7, 160(%r15)
    mvghi	168(%r15), 3
    lgr	%r3, %r13
    lgr	%r12, %r6
    lg	%r6, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_atomic_emit@PLT
    lgrl	%r3, native_atomic_x86_cmp_after@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    mvi	0(%r12), 56
    j	.LBB10_24
.LBB10_32:                              # %next.1060
    lr	%r0, %r12
    ahi	%r0, -1
    llcr	%r1, %r0
    rosbg	%r0, %r7, 32, 63, 0
    llcr	%r10, %r0
    cijl	%r1, 2, .LBB10_34
# %bb.33:
    lgrl	%r4, native_atomic_zero@GOT
    lg	%r0, 192(%r15)                  # 8-byte Reload
    j	.LBB10_35
.LBB10_34:                              # %next.1060
    lg	%r0, 192(%r15)                  # 8-byte Reload
    lgr	%r4, %r0
.LBB10_35:                              # %next.1060
    lgr	%r9, %r6
    cijh	%r10, 1, .LBB10_37
# %bb.36:
    lgrl	%r4, native_atomic_x86_old@GOT
.LBB10_37:                              # %next.1060
    lgrl	%r5, native_atomic_x86_address@GOT
    stg	%r11, 176(%r15)
    stg	%r7, 160(%r15)
    mvghi	184(%r15), 0
    mvghi	168(%r15), 3
    lgr	%r3, %r13
    lgr	%r6, %r0
    brasl	%r14, asmx_native_atomic_emit@PLT
    lgr	%r0, %r2
    cije	%r12, 2, .LBB10_39
# %bb.38:                               # %next.1062
    mvi	0(%r9), 0
.LBB10_39:                              # %bb.preserve
    lghi	%r2, 1
    cijh	%r10, 1, .LBB10_25
# %bb.40:                               # %next.1066
    cijlh	%r7, 0, .LBB10_42
# %bb.41:
    lgrl	%r5, native_atomic_keep_byte@GOT
    j	.LBB10_43
.LBB10_42:                              # %next.1066
    lgrl	%r5, native_atomic_keep_word@GOT
.LBB10_43:                              # %next.1066
    lg	%r11, 192(%r15)                 # 8-byte Reload
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r2, %r11
    srl	%r2, 16
    srlg	%r4, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r12, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r3, 13(%r13)
    lgrl	%r3, native_atomic_x86_low@GOT
    stc	%r4, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r1, 9(%r13)
    lgr	%r2, %r0
    j	.LBB10_23
.Lfunc_end10:
    .size	asmx_lower_x86_atomic, .Lfunc_end10-asmx_lower_x86_atomic
    .cfi_endproc
                                        # -- End function
    .type	native_atomic_rv,@object        # @native_atomic_rv
    .section	.rodata,"a",@progbits
    .globl	native_atomic_rv
native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"
    .size	native_atomic_rv, 171

    .type	native_atomic_arm,@object       # @native_atomic_arm
    .globl	native_atomic_arm
native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"
    .size	native_atomic_arm, 358

    .type	native_atomic_sizes,@object     # @native_atomic_sizes
    .globl	native_atomic_sizes
native_atomic_sizes:
    .asciz	"1\0002\0004\0008"
    .size	native_atomic_sizes, 8

    .type	native_atomic_relaxed,@object   # @native_atomic_relaxed
    .globl	native_atomic_relaxed
native_atomic_relaxed:
    .asciz	"monotonic"
    .size	native_atomic_relaxed, 10

    .type	native_atomic_acquire,@object   # @native_atomic_acquire
    .globl	native_atomic_acquire
native_atomic_acquire:
    .asciz	"acquire"
    .size	native_atomic_acquire, 8

    .type	native_atomic_release,@object   # @native_atomic_release
    .globl	native_atomic_release
native_atomic_release:
    .asciz	"release"
    .size	native_atomic_release, 8

    .type	native_atomic_seq,@object       # @native_atomic_seq
    .globl	native_atomic_seq
native_atomic_seq:
    .asciz	"seq_cst"
    .size	native_atomic_seq, 8

    .type	native_atomic_acqrel,@object    # @native_atomic_acqrel
    .globl	native_atomic_acqrel
native_atomic_acqrel:
    .asciz	"acq_rel"
    .size	native_atomic_acqrel, 8

    .type	native_atomic_ignored,@object   # @native_atomic_ignored
    .globl	native_atomic_ignored
native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"
    .size	native_atomic_ignored, 22

    .type	native_atomic_zero,@object      # @native_atomic_zero
    .globl	native_atomic_zero
native_atomic_zero:
    .asciz	"0"
    .size	native_atomic_zero, 2

    .type	native_atomic_rv_aq,@object     # @native_atomic_rv_aq
    .globl	native_atomic_rv_aq
native_atomic_rv_aq:
    .asciz	".aq"
    .size	native_atomic_rv_aq, 4

    .type	native_atomic_rv_rl,@object     # @native_atomic_rv_rl
    .globl	native_atomic_rv_rl
native_atomic_rv_rl:
    .asciz	".rl"
    .size	native_atomic_rv_rl, 4

    .type	native_atomic_rv_aqrl,@object   # @native_atomic_rv_aqrl
    .globl	native_atomic_rv_aqrl
native_atomic_rv_aqrl:
    .asciz	".aqrl"
    .size	native_atomic_rv_aqrl, 6

    .type	native_atomic_rv_tso,@object    # @native_atomic_rv_tso
    .globl	native_atomic_rv_tso
native_atomic_rv_tso:
    .asciz	"fence.tso"
    .size	native_atomic_rv_tso, 10

    .type	native_atomic_fence,@object     # @native_atomic_fence
    .globl	native_atomic_fence
native_atomic_fence:
    .asciz	"fence"
    .size	native_atomic_fence, 6

    .type	native_atomic_dmb,@object       # @native_atomic_dmb
    .globl	native_atomic_dmb
native_atomic_dmb:
    .asciz	"dmb"
    .size	native_atomic_dmb, 4

    .type	native_atomic_x86,@object       # @native_atomic_x86
    .globl	native_atomic_x86
native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"
    .size	native_atomic_x86, 704

    .type	native_atomic_lock,@object      # @native_atomic_lock
    .globl	native_atomic_lock
native_atomic_lock:
    .asciz	"lock"
    .size	native_atomic_lock, 5

    .type	native_atomic_mfence,@object    # @native_atomic_mfence
    .globl	native_atomic_mfence
native_atomic_mfence:
    .asciz	"mfence"
    .size	native_atomic_mfence, 7

    .type	native_atomic_lfence,@object    # @native_atomic_lfence
    .globl	native_atomic_lfence
native_atomic_lfence:
    .asciz	"lfence"
    .size	native_atomic_lfence, 7

    .type	native_atomic_sfence,@object    # @native_atomic_sfence
    .globl	native_atomic_sfence
native_atomic_sfence:
    .asciz	"sfence"
    .size	native_atomic_sfence, 7

    .type	native_atomic_x86_widths,@object # @native_atomic_x86_widths
    .globl	native_atomic_x86_widths
native_atomic_x86_widths:
    .ascii	"1248"
    .size	native_atomic_x86_widths, 4

    .type	native_atomic_one,@object       # @native_atomic_one
    .globl	native_atomic_one
native_atomic_one:
    .asciz	"1"
    .size	native_atomic_one, 2

    .type	native_atomic_rax,@object       # @native_atomic_rax
    .globl	native_atomic_rax
native_atomic_rax:
    .asciz	"rax"
    .size	native_atomic_rax, 4

    .type	native_atomic_x86_address,@object # @native_atomic_x86_address
    .globl	native_atomic_x86_address
native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"
    .size	native_atomic_x86_address, 26

    .type	native_atomic_x86_old,@object   # @native_atomic_x86_old
    .globl	native_atomic_x86_old
native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"
    .size	native_atomic_x86_old, 22

    .type	native_atomic_x86_base,@object  # @native_atomic_x86_base
    .globl	native_atomic_x86_base
native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"
    .size	native_atomic_x86_base, 43

    .type	native_atomic_x86_cmp_before,@object # @native_atomic_x86_cmp_before
    .globl	native_atomic_x86_cmp_before
native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"
    .size	native_atomic_x86_cmp_before, 25

    .type	native_atomic_x86_cmp_after,@object # @native_atomic_x86_cmp_after
    .globl	native_atomic_x86_cmp_after
native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"
    .size	native_atomic_x86_cmp_after, 26

    .type	native_atomic_x86_low,@object   # @native_atomic_x86_low
    .globl	native_atomic_x86_low
native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"
    .size	native_atomic_x86_low, 57

    .type	native_atomic_keep_byte,@object # @native_atomic_keep_byte
    .globl	native_atomic_keep_byte
native_atomic_keep_byte:
    .asciz	"-256"
    .size	native_atomic_keep_byte, 5

    .type	native_atomic_keep_word,@object # @native_atomic_keep_word
    .globl	native_atomic_keep_word
native_atomic_keep_word:
    .asciz	"-65536"
    .size	native_atomic_keep_word, 7

    .type	native_atomic_fence_rv,@object  # @native_atomic_fence_rv
    .globl	native_atomic_fence_rv
native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"
    .size	native_atomic_fence_rv, 21

    .type	native_atomic_fence_arm,@object # @native_atomic_fence_arm
    .globl	native_atomic_fence_arm
native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"
    .size	native_atomic_fence_arm, 17

    .type	native_atomic_head,@object      # @native_atomic_head
    .globl	native_atomic_head
native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"
    .size	native_atomic_head, 34

    .type	native_atomic_argument,@object  # @native_atomic_argument
    .globl	native_atomic_argument
native_atomic_argument:
    .asciz	", #s"
    .size	native_atomic_argument, 5

    .type	native_atomic_newline,@object   # @native_atomic_newline
    .globl	native_atomic_newline
native_atomic_newline:
    .asciz	"\n"
    .size	native_atomic_newline, 2

    .type	native_atomic_extend,@object    # @native_atomic_extend
    .globl	native_atomic_extend
native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"
    .size	native_atomic_extend, 40

    .type	native_atomic_32,@object        # @native_atomic_32
    .globl	native_atomic_32
native_atomic_32:
    .asciz	"    mov32 #b, #b\n"
    .size	native_atomic_32, 18

    .type	native_atomic_fence_ir,@object  # @native_atomic_fence_ir
    .globl	native_atomic_fence_ir
native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"
    .size	native_atomic_fence_ir, 20

    .type	.Lswitch.table.asmx_native_atomic_emit,@object # @switch.table.asmx_native_atomic_emit
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_native_atomic_emit:
    .quad	native_atomic_acquire
    .quad	native_atomic_release
    .quad	native_atomic_seq
    .quad	native_atomic_acqrel
    .size	.Lswitch.table.asmx_native_atomic_emit, 32

    .section	".note.GNU-stack","",@progbits
