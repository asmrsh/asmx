    .file	"<stdin>"
    .text
    .globl	emit_call_text                  # -- Begin function emit_call_text
    .p2align	1
    .type	emit_call_text,@function
emit_call_text:                         # @emit_call_text
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    aghi	%r15, -160
    lgr	%r0, %r2
    lgr	%r2, %r3
    lgr	%r3, %r0
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end0:
    .size	emit_call_text, .Lfunc_end0-emit_call_text
                                        # -- End function
    .globl	asmx_emit_call                  # -- Begin function asmx_emit_call
    .p2align	1
    .type	asmx_emit_call,@function
asmx_emit_call:                         # @asmx_emit_call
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
    aghi	%r15, -240
    .cfi_def_cfa_offset 400
    ltgr	%r12, %r4
    lgr	%r13, %r5
    je	.LBB1_11
# %bb.1:
    lghi	%r0, 2
    lghi	%r1, 8
.LBB1_2:                                # %bb.signature
    tmll	%r3, 1
    lhi	%r8, 1
    jne	.LBB1_15
# %bb.3:                                # %bb.signature
    clgrjl	%r3, %r0, .LBB1_15
# %bb.4:                                # %next.42
    stg	%r6, 200(%r15)                  # 8-byte Spill
    stg	%r0, 224(%r15)                  # 8-byte Spill
    stg	%r3, 216(%r15)                  # 8-byte Spill
    lb	%r0, 6(%r2,%r1)
    lb	%r3, 7(%r2,%r1)
    lb	%r4, 5(%r2,%r1)
    lb	%r5, 4(%r2,%r1)
    lb	%r9, 0(%r2,%r1)
    lb	%r6, 1(%r2,%r1)
    lb	%r14, 3(%r2,%r1)
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lb	%r10, 2(%r2,%r1)
    llgcr	%r1, %r9
    rosbg	%r1, %r6, 48, 55, 8
    stg	%r14, 232(%r15)                 # 8-byte Spill
    rosbg	%r1, %r14, 32, 39, 24
    rosbg	%r1, %r10, 40, 47, 16
    risbg	%r7, %r5, 24, 159, 32
    rosbg	%r7, %r4, 16, 23, 40
    lr	%r7, %r1
    sllg	%r11, %r3, 56
    rosbg	%r11, %r0, 8, 15, 48
    ogr	%r11, %r7
    la	%r3, 112(%r13)
    lgr	%r2, %r11
    brasl	%r14, asmx_find_contract@PLT
    cgije	%r2, 0, .LBB1_14
# %bb.5:                                # %next.58
    lrvg	%r0, 0(%r2)
    cghi	%r0, 6
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    cgrjlh	%r12, %r0, .LBB1_14
# %bb.6:                                # %next.67
    llgc	%r0, 12(%r2)
    llgc	%r1, 13(%r2)
    sllg	%r3, %r0, 32
    llgc	%r4, 14(%r2)
    lgb	%r5, 15(%r2)
    rosbg	%r3, %r1, 0, 23, 40
    lrv	%r0, 8(%r2)
    sllg	%r1, %r4, 48
    rosbg	%r1, %r5, 0, 7, 56
    ogr	%r1, %r3
    lr	%r1, %r0
    lg	%r3, 216(%r15)                  # 8-byte Reload
    sg	%r3, 224(%r15)                  # 8-byte Folded Reload
    srlg	%r3, %r3, 1
    cgrjlh	%r3, %r1, .LBB1_14
# %bb.7:                                # %next.79
    stg	%r2, 232(%r15)                  # 8-byte Spill
    llgfr	%r0, %r0
    lgfr	%r3, %r0
    la	%r5, 104(%r13)
    la	%r6, 120(%r13)
    lghi	%r4, 0
    lghi	%r9, 0
    lgr	%r2, %r11
    brasl	%r14, asmx_reference_function@PLT
    lg	%r0, 200(%r15)                  # 8-byte Reload
    lg	%r14, 208(%r15)                 # 8-byte Reload
    cije	%r2, 0, .LBB1_15
# %bb.8:                                # %next.91
    lg	%r5, 424(%r15)
    lg	%r4, 416(%r15)
    lg	%r3, 408(%r15)
    lg	%r1, 400(%r15)
    lg	%r2, 224(%r15)                  # 8-byte Reload
    sllg	%r2, %r2, 3
    agr	%r2, %r14
    cgijlh	%r12, 0, .LBB1_10
# %bb.9:                                # %next.98
    lrvg	%r9, 8(%r14)
.LBB1_10:                               # %bb.emit
    stg	%r5, 192(%r15)
    stg	%r4, 184(%r15)
    stg	%r3, 176(%r15)
    stg	%r1, 168(%r15)
    stg	%r0, 160(%r15)
    lg	%r3, 232(%r15)                  # 8-byte Reload
    lgr	%r4, %r11
    lgr	%r5, %r9
    lgr	%r6, %r13
    brasl	%r14, asmx_emit_bound_call@PLT
    lmg	%r6, %r15, 288(%r15)
    br	%r14
.LBB1_11:                               # %next.21
    lhi	%r8, 1
    clgijl	%r3, 4, .LBB1_15
# %bb.12:                               # %next.25
    lrvg	%r1, 16(%r2)
    cli	0(%r1), 44
    jlh	.LBB1_15
# %bb.13:
    lghi	%r0, 4
    lghi	%r1, 24
    j	.LBB1_2
.LBB1_14:                               # %bb.invalid_signature
    srlg	%r0, %r7, 32
    srlg	%r1, %r7, 40
    srlg	%r2, %r11, 48
    srlg	%r3, %r11, 56
    stc	%r9, 128(%r13)
    stc	%r6, 129(%r13)
    stc	%r3, 135(%r13)
    stc	%r2, 134(%r13)
    stc	%r1, 133(%r13)
    stc	%r0, 132(%r13)
    stc	%r10, 130(%r13)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 131(%r13)
    lhi	%r8, 2
.LBB1_15:                               # %common.ret
    llgfr	%r2, %r8
    lmg	%r6, %r15, 288(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_emit_call, .Lfunc_end1-asmx_emit_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_indirect_call         # -- Begin function asmx_emit_indirect_call
    .p2align	1
    .type	asmx_emit_indirect_call,@function
asmx_emit_indirect_call:                # @asmx_emit_indirect_call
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
    aghi	%r15, -248
    .cfi_def_cfa_offset 408
    lghi	%r11, 6
    cgije	%r4, 0, .LBB2_2
# %bb.1:                                # %entry
    lghi	%r11, 4
.LBB2_2:                                # %entry
    tmll	%r3, 1
    jne	.LBB2_12
# %bb.3:                                # %entry
    clgrjl	%r3, %r11, .LBB2_12
# %bb.4:                                # %next.148
    lghi	%r13, 0
    cgijlh	%r4, 0, .LBB2_7
# %bb.5:                                # %next.150
    lrvg	%r1, 16(%r2)
    cli	0(%r1), 44
    jlh	.LBB2_12
# %bb.6:
    lrvg	%r13, 8(%r2)
.LBB2_7:                                # %bb.fetch
    sllg	%r12, %r11, 3
    lrvg	%r1, -16(%r12,%r2)
    cli	0(%r1), 44
    jlh	.LBB2_12
# %bb.8:                                # %next.178
    lrvg	%r0, -24(%r12,%r2)
    lrvg	%r8, -8(%r12,%r2)
    lgr	%r9, %r3
    la	%r3, 112(%r5)
    stg	%r2, 240(%r15)                  # 8-byte Spill
    lgr	%r2, %r0
    lgr	%r10, %r5
    lgr	%r7, %r4
    brasl	%r14, asmx_find_contract@PLT
    cgije	%r2, 0, .LBB2_12
# %bb.9:                                # %next.192
    lgr	%r1, %r9
    lrvg	%r3, 8(%r2)
    sgr	%r1, %r11
    srlg	%r1, %r1, 1
    cgrjlh	%r1, %r3, .LBB2_12
# %bb.10:                               # %next.204
    lrvg	%r1, 0(%r2)
    cghi	%r1, 6
    ipm	%r1
    afi	%r1, -268435456
    risbg	%r1, %r1, 63, 191, 33
    cgrjlh	%r7, %r1, .LBB2_12
# %bb.11:                               # %next.213
    lgr	%r4, %r10
    lg	%r7, 408(%r15)
    lg	%r5, 424(%r15)
    lgr	%r9, %r7
    aghi	%r9, 8624
    stg	%r2, 232(%r15)                  # 8-byte Spill
    lgr	%r2, %r8
    lgr	%r3, %r9
    brasl	%r14, asmx_read_operand@PLT
    cije	%r2, 0, .LBB2_13
.LBB2_12:                               # %common.ret
    lghi	%r2, 1
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.LBB2_13:                               # %next.226
    lb	%r0, 22(%r10)
    lb	%r2, 23(%r10)
    lb	%r3, 21(%r10)
    lb	%r4, 20(%r10)
    lb	%r5, 16(%r10)
    lb	%r8, 17(%r10)
    lb	%r14, 19(%r10)
    lb	%r11, 18(%r10)
    stg	%r5, 208(%r15)                  # 8-byte Spill
    llgcr	%r5, %r5
    stg	%r8, 200(%r15)                  # 8-byte Spill
    rosbg	%r5, %r8, 48, 55, 8
    stg	%r14, 224(%r15)                 # 8-byte Spill
    rosbg	%r5, %r14, 32, 39, 24
    stg	%r11, 216(%r15)                 # 8-byte Spill
    rosbg	%r5, %r11, 40, 47, 16
    risbg	%r11, %r4, 24, 159, 32
    rosbg	%r11, %r3, 16, 23, 40
    lr	%r11, %r5
    sllg	%r8, %r2, 56
    rosbg	%r8, %r0, 8, 15, 48
    ogr	%r8, %r11
    la	%r0, 1(%r8)
    la	%r2, 1(%r8)
    srl	%r2, 8
    la	%r3, 1(%r8)
    srl	%r3, 16
    srlg	%r4, %r0, 56
    stc	%r4, 23(%r10)
    srlg	%r4, %r0, 48
    stc	%r4, 22(%r10)
    srlg	%r4, %r0, 40
    stc	%r4, 21(%r10)
    srlg	%r4, %r0, 32
    stc	%r0, 16(%r10)
    srl	%r0, 24
    stc	%r4, 20(%r10)
    stc	%r0, 19(%r10)
    stc	%r3, 18(%r10)
    stc	%r2, 17(%r10)
    lay	%r3, 8576(%r7)
    lghi	%r4, 3
    mvghi	160(%r15), 1
    lgr	%r2, %r7
    lgr	%r5, %r9
    lgr	%r9, %r6
    lgr	%r6, %r8
    brasl	%r14, asmx_render_cast@PLT
    lrvg	%r3, 8(%r10)
    lgr	%r2, %r7
    brasl	%r14, fputs@PLT
    lg	%r1, 232(%r15)                  # 8-byte Reload
    lg	%r4, 240(%r15)                  # 8-byte Reload
    cije	%r2, -1, .LBB2_12
# %bb.14:                               # %next.255
    lgr	%r6, %r10
    lay	%r10, 8704(%r7)
    srlg	%r0, %r11, 32
    srlg	%r2, %r11, 40
    srlg	%r3, %r8, 48
    srlg	%r5, %r8, 56
    lg	%r14, 208(%r15)                 # 8-byte Reload
    stcy	%r14, 8576(%r7)
    lg	%r14, 200(%r15)                 # 8-byte Reload
    stcy	%r14, 8577(%r7)
    stcy	%r5, 8583(%r7)
    stcy	%r3, 8582(%r7)
    stcy	%r2, 8581(%r7)
    stcy	%r0, 8580(%r7)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stcy	%r0, 8578(%r7)
    lgrl	%r3, call_pointer@GOT
    lgr	%r11, %r4
    lgr	%r8, %r1
    lay	%r2, 8704(%r7)
    lay	%r4, 8576(%r7)
    lghi	%r5, 0
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stcy	%r0, 8579(%r7)
    brasl	%r14, asmx_render@PLT
    agr	%r12, %r11
    lg	%r0, 432(%r15)
    stg	%r0, 192(%r15)
    lg	%r0, 424(%r15)
    stg	%r0, 184(%r15)
    lg	%r0, 416(%r15)
    stg	%r0, 176(%r15)
    stg	%r7, 168(%r15)
    stg	%r9, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r8
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_emit_bound_call@PLT
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_emit_indirect_call, .Lfunc_end2-asmx_emit_indirect_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_bound_call            # -- Begin function asmx_emit_bound_call
    .p2align	1
    .type	asmx_emit_bound_call,@function
asmx_emit_bound_call:                   # @asmx_emit_bound_call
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
    aghi	%r15, -376
    .cfi_def_cfa_offset 536
    stg	%r6, 224(%r15)                  # 8-byte Spill
    ltg	%r14, 568(%r15)
    lg	%r11, 544(%r15)
    lg	%r1, 536(%r15)
    lrvg	%r0, 0(%r3)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    stg	%r3, 264(%r15)                  # 8-byte Spill
    lrvg	%r0, 8(%r3)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lrvg	%r0, 8(%r6)
    stg	%r0, 352(%r15)                  # 8-byte Spill
    lrvg	%r0, 0(%r6)
    stg	%r0, 272(%r15)                  # 8-byte Spill
    llgc	%r0, 0(%r1)
    stg	%r0, 328(%r15)                  # 8-byte Spill
    lb	%r0, 3(%r1)
    st	%r0, 232(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r4)
    st	%r0, 236(%r15)                  # 4-byte Spill
    stg	%r5, 248(%r15)                  # 8-byte Spill
    lgr	%r8, %r2
    stg	%r4, 256(%r15)                  # 8-byte Spill
    je	.LBB3_2
# %bb.1:                                # %next.328
    lgr	%r2, %r14
    brasl	%r14, asmx_target_class@PLT
    llgfr	%r0, %r2
    stg	%r0, 216(%r15)                  # 8-byte Spill
    j	.LBB3_3
.LBB3_2:
    mvghi	216(%r15), 0                    # 8-byte Folded Spill
.LBB3_3:                                # %bb.workspace
    lay	%r1, 8192(%r11)
    stg	%r1, 344(%r15)                  # 8-byte Spill
    lay	%r1, 8576(%r11)
    stg	%r1, 280(%r15)                  # 8-byte Spill
    cghsi	200(%r15), 0                    # 8-byte Folded Reload
    lay	%r0, 8624(%r11)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    je	.LBB3_15
# %bb.4:                                # %next.344.lr.ph
    lg	%r1, 264(%r15)                  # 8-byte Reload
    la	%r10, 16(%r1)
    lay	%r13, 8192(%r11)
    lg	%r9, 200(%r15)                  # 8-byte Reload
    j	.LBB3_6
.LBB3_5:                                # %bb.advance
                                        #   in Loop: Header=BB3_6 Depth=1
    aghi	%r1, -1
    lg	%r10, 368(%r15)                 # 8-byte Reload
    la	%r10, 8(%r10)
    la	%r13, 8(%r13)
    lg	%r8, 360(%r15)                  # 8-byte Reload
    la	%r8, 16(%r8)
    lg	%r11, 544(%r15)
    lgr	%r9, %r1
    je	.LBB3_15
.LBB3_6:                                # %next.344
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r1, 0(%r8)
    cli	0(%r1), 44
    mvhi	196(%r15), 1                    # 4-byte Folded Spill
    jlh	.LBB3_54
# %bb.7:                                # %next.357
                                        #   in Loop: Header=BB3_6 Depth=1
    lrvg	%r6, 0(%r10)
    lrvg	%r2, 8(%r8)
    stg	%r10, 368(%r15)                 # 8-byte Spill
    stg	%r8, 360(%r15)                  # 8-byte Spill
    clgijle	%r6, 6, .LBB3_13
# %bb.8:                                # %bb.vector_argument
                                        #   in Loop: Header=BB3_6 Depth=1
    stg	%r9, 336(%r15)                  # 8-byte Spill
    lg	%r5, 224(%r15)                  # 8-byte Reload
    lb	%r1, 16(%r5)
    stg	%r1, 312(%r15)                  # 8-byte Spill
    lb	%r9, 17(%r5)
    lb	%r0, 18(%r5)
    lb	%r7, 19(%r5)
    stg	%r2, 320(%r15)                  # 8-byte Spill
    llgcr	%r2, %r1
    rosbg	%r2, %r9, 48, 55, 8
    llgc	%r1, 20(%r5)
    rosbg	%r2, %r7, 32, 39, 24
    rosbg	%r2, %r0, 40, 47, 16
    llgc	%r3, 21(%r5)
    sllg	%r1, %r1, 32
    llgc	%r4, 22(%r5)
    lgb	%r14, 23(%r5)
    rosbg	%r1, %r3, 0, 23, 40
    lr	%r1, %r2
    sllg	%r4, %r4, 48
    rosbg	%r4, %r14, 0, 7, 56
    ogr	%r4, %r1
    la	%r2, 1(%r4)
    la	%r3, 1(%r4)
    srl	%r3, 8
    la	%r10, 1(%r4)
    srl	%r10, 16
    srlg	%r14, %r2, 32
    srlg	%r12, %r2, 40
    srlg	%r11, %r2, 56
    stc	%r11, 23(%r5)
    srlg	%r11, %r2, 48
    stc	%r2, 16(%r5)
    srl	%r2, 24
    stc	%r11, 22(%r5)
    stc	%r12, 21(%r5)
    stc	%r14, 20(%r5)
    stc	%r2, 19(%r5)
    stc	%r10, 18(%r5)
    stc	%r3, 17(%r5)
    srlg	%r11, %r1, 32
    srlg	%r10, %r1, 40
    srlg	%r1, %r4, 48
    srlg	%r8, %r4, 56
    stc	%r8, 7(%r13)
    stg	%r1, 288(%r15)                  # 8-byte Spill
    stc	%r1, 6(%r13)
    stc	%r10, 5(%r13)
    stc	%r11, 4(%r13)
    stg	%r7, 304(%r15)                  # 8-byte Spill
    stc	%r7, 3(%r13)
    stg	%r0, 296(%r15)                  # 8-byte Spill
    stc	%r0, 2(%r13)
    lgr	%r12, %r9
    stc	%r9, 1(%r13)
    lg	%r0, 312(%r15)                  # 8-byte Reload
    lgr	%r7, %r0
    stc	%r0, 0(%r13)
    lg	%r1, 560(%r15)
    stg	%r1, 168(%r15)
    lg	%r1, 552(%r15)
    stg	%r1, 160(%r15)
    lgr	%r2, %r6
    lg	%r3, 320(%r15)                  # 8-byte Reload
    lgr	%r9, %r6
    lg	%r6, 536(%r15)
    brasl	%r14, asmx_send_vector@PLT
    cijlh	%r2, 0, .LBB3_54
# %bb.9:                                # %next.439
                                        #   in Loop: Header=BB3_6 Depth=1
    lg	%r1, 336(%r15)                  # 8-byte Reload
    clgijl	%r9, 13, .LBB3_5
# %bb.10:                               # %next.439
                                        #   in Loop: Header=BB3_6 Depth=1
    l	%r0, 232(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB3_5
# %bb.11:                               # %next.445
                                        #   in Loop: Header=BB3_6 Depth=1
    lgr	%r2, %r9
    brasl	%r14, asmx_llvm_type@PLT
    lg	%r1, 544(%r15)
    stcy	%r12, 8577(%r1)
    stcy	%r7, 8576(%r1)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    stcy	%r0, 8578(%r1)
    lg	%r0, 304(%r15)                  # 8-byte Reload
    stcy	%r0, 8579(%r1)
    stcy	%r11, 8580(%r1)
    lgr	%r11, %r1
    stcy	%r10, 8581(%r1)
    lg	%r0, 288(%r15)                  # 8-byte Reload
    stcy	%r0, 8582(%r1)
    stcy	%r8, 8583(%r1)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8584(%r11)
    srl	%r2, 24
    stcy	%r14, 8591(%r11)
    stcy	%r5, 8590(%r11)
    stcy	%r4, 8589(%r11)
    stcy	%r3, 8588(%r11)
    stcy	%r2, 8587(%r11)
    stcy	%r1, 8586(%r11)
    stcy	%r0, 8585(%r11)
    lhi	%r1, 0
    sthy	%r1, 8597(%r11)
    l	%r0, 232(%r15)                  # 4-byte Reload
    stcy	%r0, 8592(%r11)
    sty	%r1, 8593(%r11)
    lay	%r4, 8576(%r11)
    lghi	%r5, 0
    mviy	8599(%r11), 0
    lgr	%r2, %r11
    lgrl	%r3, call_alloc_argument@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    lg	%r3, 272(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB3_54
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB3_6 Depth=1
    lay	%r4, 8576(%r11)
    lghi	%r5, 0
    lgr	%r2, %r11
    lgrl	%r3, call_store_argument@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    lg	%r1, 336(%r15)                  # 8-byte Reload
    cijlh	%r2, -1, .LBB3_5
    j	.LBB3_54
.LBB3_13:                               # %next.370
                                        #   in Loop: Header=BB3_6 Depth=1
    lay	%r3, 8624(%r11)
    lg	%r12, 224(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    lg	%r5, 560(%r15)
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB3_54
# %bb.14:                               # %next.381
                                        #   in Loop: Header=BB3_6 Depth=1
    lb	%r0, 20(%r12)
    lb	%r1, 21(%r12)
    lrv	%r4, 16(%r12)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r2, 22(%r12)
    lgb	%r3, 23(%r12)
    rosbg	%r5, %r1, 16, 23, 40
    lr	%r5, %r4
    lgr	%r4, %r6
    sllg	%r6, %r2, 48
    rosbg	%r6, %r3, 0, 7, 56
    ogr	%r6, %r5
    la	%r14, 1(%r6)
    srlg	%r5, %r14, 56
    stc	%r5, 23(%r12)
    srlg	%r5, %r14, 48
    stc	%r5, 22(%r12)
    srlg	%r5, %r14, 40
    stc	%r5, 21(%r12)
    srlg	%r5, %r14, 32
    stc	%r5, 20(%r12)
    l	%r5, 16(%r12)
    stc	%r14, 16(%r12)
    srl	%r14, 24
    stc	%r14, 19(%r12)
    la	%r14, 1(%r6)
    srl	%r14, 16
    stc	%r14, 18(%r12)
    la	%r14, 1(%r6)
    srl	%r14, 8
    stc	%r14, 17(%r12)
    stc	%r3, 7(%r13)
    stc	%r2, 6(%r13)
    stc	%r1, 5(%r13)
    stc	%r0, 4(%r13)
    st	%r5, 0(%r13)
    lay	%r3, 8576(%r11)
    lay	%r5, 8624(%r11)
    mvghi	160(%r15), 1
    lgr	%r2, %r11
    brasl	%r14, asmx_render_cast@PLT
    lgr	%r2, %r11
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    lgr	%r1, %r9
    cijlh	%r2, -1, .LBB3_5
    j	.LBB3_54
.LBB3_15:                               # %bb.header
    lg	%r2, 208(%r15)                  # 8-byte Reload
    clgfi	%r2, 12
    ipm	%r0
    risbg	%r0, %r0, 63, 191, 35
    l	%r1, 232(%r15)                  # 4-byte Reload
    tmll	%r1, 255
    ipm	%r1
    afi	%r1, 1879048192
    srl	%r1, 31
    nr	%r1, %r0
    llgfr	%r9, %r1
    cgijlh	%r2, 6, .LBB3_18
# %bb.16:                               # %bb.untyped_call
    llc	%r0, 239(%r15)                  # 4-byte Folded Reload
    lg	%r12, 344(%r15)                 # 8-byte Reload
    cijlh	%r0, 37, .LBB3_22
# %bb.17:
    lgrl	%r3, call_indirect_void@GOT
    j	.LBB3_23
.LBB3_18:                               # %next.500
    lg	%r14, 224(%r15)                 # 8-byte Reload
    lb	%r0, 20(%r14)
    lb	%r1, 21(%r14)
    lrv	%r4, 16(%r14)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r13, 22(%r14)
    lgb	%r3, 23(%r14)
    rosbg	%r5, %r1, 16, 23, 40
    lr	%r5, %r4
    sllg	%r10, %r13, 48
    rosbg	%r10, %r3, 0, 7, 56
    ogr	%r10, %r5
    la	%r4, 1(%r10)
    srlg	%r5, %r4, 56
    stc	%r5, 23(%r14)
    srlg	%r5, %r4, 48
    stc	%r5, 22(%r14)
    srlg	%r5, %r4, 40
    stc	%r5, 21(%r14)
    srlg	%r5, %r4, 32
    stc	%r5, 20(%r14)
    l	%r5, 16(%r14)
    stc	%r4, 16(%r14)
    srl	%r4, 24
    stc	%r4, 19(%r14)
    la	%r4, 1(%r10)
    srl	%r4, 16
    stc	%r4, 18(%r14)
    la	%r4, 1(%r10)
    srl	%r4, 8
    stc	%r4, 17(%r14)
    lg	%r4, 280(%r15)                  # 8-byte Reload
    stc	%r3, 7(%r4)
    stc	%r13, 6(%r4)
    stc	%r1, 5(%r4)
    stc	%r0, 4(%r4)
    st	%r5, 0(%r4)
    lg	%r12, 344(%r15)                 # 8-byte Reload
    cije	%r9, 0, .LBB3_24
# %bb.19:                               # %bb.hidden_result
    brasl	%r14, asmx_llvm_type@PLT
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8584(%r11)
    srl	%r2, 24
    stcy	%r14, 8591(%r11)
    stcy	%r5, 8590(%r11)
    stcy	%r4, 8589(%r11)
    stcy	%r3, 8588(%r11)
    stcy	%r2, 8587(%r11)
    stcy	%r1, 8586(%r11)
    stcy	%r0, 8585(%r11)
    lhi	%r0, 0
    sthy	%r0, 8597(%r11)
    l	%r1, 232(%r15)                  # 4-byte Reload
    stcy	%r1, 8592(%r11)
    lgrl	%r3, call_alloc_result@GOT
    sty	%r0, 8593(%r11)
    lay	%r4, 8576(%r11)
    lghi	%r5, 0
    mviy	8599(%r11), 0
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    lg	%r3, 272(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB3_28
# %bb.20:                               # %next.588
    llc	%r0, 239(%r15)                  # 4-byte Folded Reload
    cijlh	%r0, 37, .LBB3_29
# %bb.21:
    lgrl	%r3, call_indirect_void@GOT
    j	.LBB3_30
.LBB3_22:                               # %bb.untyped_call
    lgrl	%r3, call_void@GOT
.LBB3_23:                               # %bb.untyped_call
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lay	%r4, 8576(%r11)
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 0
    j	.LBB3_32
.LBB3_24:                               # %next.512
    lay	%r6, 8608(%r11)
    llc	%r13, 239(%r15)                 # 4-byte Folded Reload
    lg	%r3, 328(%r15)                  # 8-byte Reload
    lg	%r4, 216(%r15)                  # 8-byte Reload
    lg	%r5, 568(%r15)
    brasl	%r14, asmx_llvm_contract@PLT
    lg	%r0, 8608(%r11)
    stg	%r0, 8584(%r11)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8592(%r11)
    srl	%r2, 24
    stcy	%r14, 8599(%r11)
    stcy	%r5, 8598(%r11)
    stcy	%r4, 8597(%r11)
    stcy	%r3, 8596(%r11)
    stcy	%r2, 8595(%r11)
    stcy	%r1, 8594(%r11)
    stcy	%r0, 8593(%r11)
    cijlh	%r13, 37, .LBB3_26
# %bb.25:
    lgrl	%r3, call_indirect_result@GOT
    j	.LBB3_27
.LBB3_26:                               # %next.512
    lgrl	%r3, call_result@GOT
.LBB3_27:                               # %next.512
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lay	%r4, 8576(%r11)
    lgr	%r2, %r11
    j	.LBB3_31
.LBB3_28:
    mvhi	196(%r15), 1                    # 4-byte Folded Spill
    j	.LBB3_54
.LBB3_29:                               # %next.588
    lgrl	%r3, call_void@GOT
.LBB3_30:                               # %next.588
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lay	%r4, 8576(%r11)
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, call_hidden_result@GOT
    lay	%r4, 8576(%r11)
    lghi	%r5, 0
.LBB3_31:                               # %bb.parameters
    brasl	%r14, asmx_render@PLT
.LBB3_32:                               # %bb.parameters
    lgr	%r2, %r11
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    mvhi	196(%r15), 1                    # 4-byte Folded Spill
    cije	%r2, -1, .LBB3_54
# %bb.33:                               # %next.604
    stg	%r9, 360(%r15)                  # 8-byte Spill
    stg	%r10, 336(%r15)                 # 8-byte Spill
    cghsi	200(%r15), 0                    # 8-byte Folded Reload
    lg	%r1, 536(%r15)
    mvi	2(%r1), 0
    je	.LBB3_48
# %bb.34:                               # %next.613.lr.ph
    lg	%r1, 264(%r15)                  # 8-byte Reload
    la	%r13, 16(%r1)
    lghi	%r9, 0
    j	.LBB3_38
.LBB3_35:                               # %bb.native_parameter
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r11, 544(%r15)
    lay	%r6, 8608(%r11)
    lgr	%r2, %r7
    lg	%r3, 328(%r15)                  # 8-byte Reload
    lg	%r4, 216(%r15)                  # 8-byte Reload
    lg	%r5, 568(%r15)
    lgr	%r10, %r14
    brasl	%r14, asmx_llvm_contract@PLT
    lay	%r1, 8616(%r11)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stcy	%r2, 8584(%r11)
    srl	%r2, 24
    stcy	%r12, 8591(%r11)
    stcy	%r14, 8590(%r11)
    lgr	%r14, %r10
    stcy	%r5, 8589(%r11)
    stcy	%r4, 8588(%r11)
    lay	%r4, 8592(%r11)
    mvc	0(8,%r4), 0(%r1)
    stcy	%r2, 8587(%r11)
    stcy	%r3, 8586(%r11)
    stcy	%r0, 8585(%r11)
    lgrl	%r3, call_scalar_operand@GOT
.LBB3_36:                               # %bb.render_parameter
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r12, 344(%r15)                 # 8-byte Reload
    lay	%r4, 8576(%r11)
    lghi	%r5, 0
    lgr	%r2, %r14
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB3_54
.LBB3_37:                               # %bb.next_parameter
                                        #   in Loop: Header=BB3_38 Depth=1
    la	%r9, 1(%r9)
    la	%r13, 8(%r13)
    cg	%r9, 200(%r15)                  # 8-byte Folded Reload
    la	%r12, 8(%r12)
    je	.LBB3_48
.LBB3_38:                               # %next.613
                                        # =>This Inner Loop Header: Depth=1
    lb	%r0, 6(%r12)
    lb	%r1, 7(%r12)
    lb	%r2, 5(%r12)
    lb	%r3, 4(%r12)
    lb	%r11, 0(%r12)
    lb	%r8, 1(%r12)
    lb	%r5, 3(%r12)
    stg	%r12, 344(%r15)                 # 8-byte Spill
    lb	%r10, 2(%r12)
    llgcr	%r4, %r11
    rosbg	%r4, %r8, 48, 55, 8
    rosbg	%r4, %r5, 32, 39, 24
    rosbg	%r4, %r10, 40, 47, 16
    risbg	%r12, %r3, 24, 159, 32
    rosbg	%r12, %r2, 16, 23, 40
    lr	%r12, %r4
    sllg	%r6, %r1, 56
    rosbg	%r6, %r0, 8, 15, 48
    lrvg	%r7, 0(%r13)
    ogr	%r6, %r12
    lg	%r0, 328(%r15)                  # 8-byte Reload
    cijlh	%r0, 3, .LBB3_42
# %bb.39:                               # %next.625
                                        #   in Loop: Header=BB3_38 Depth=1
    clgijle	%r7, 6, .LBB3_41
# %bb.40:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r2, 352(%r15)                  # 8-byte Reload
    lgr	%r3, %r6
    lgr	%r4, %r9
    lg	%r5, 536(%r15)
    lg	%r6, 552(%r15)
    brasl	%r14, asmx_n64_argument@PLT
    lg	%r12, 344(%r15)                 # 8-byte Reload
    cije	%r2, 0, .LBB3_37
    j	.LBB3_54
.LBB3_41:                               # %next.629
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r1, 536(%r15)
    lb	%r0, 2(%r1)
    ahi	%r0, 1
    stc	%r0, 2(%r1)
.LBB3_42:                               # %bb.ordinary
                                        #   in Loop: Header=BB3_38 Depth=1
    lgr	%r1, %r9
    og	%r1, 360(%r15)                  # 8-byte Folded Reload
    je	.LBB3_44
# %bb.43:                               # %next.642
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r2, 544(%r15)
    lay	%r4, 8576(%r2)
    stg	%r8, 368(%r15)                  # 8-byte Spill
    lgr	%r8, %r11
    lgr	%r11, %r7
    lgr	%r7, %r10
    lgr	%r10, %r5
    lghi	%r5, 0
    lgrl	%r3, call_comma@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r5, %r10
    lgr	%r10, %r7
    lgr	%r7, %r11
    lgr	%r11, %r8
    lg	%r8, 368(%r15)                  # 8-byte Reload
    lgr	%r14, %r2
    j	.LBB3_45
.LBB3_44:                               #   in Loop: Header=BB3_38 Depth=1
    lg	%r14, 544(%r15)
.LBB3_45:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_38 Depth=1
    srlg	%r0, %r12, 32
    srlg	%r1, %r12, 40
    srlg	%r2, %r6, 48
    srlg	%r3, %r6, 56
    lg	%r4, 280(%r15)                  # 8-byte Reload
    stc	%r11, 0(%r4)
    stc	%r8, 1(%r4)
    stc	%r3, 7(%r4)
    stc	%r2, 6(%r4)
    stc	%r1, 5(%r4)
    stc	%r0, 4(%r4)
    stc	%r10, 2(%r4)
    stc	%r5, 3(%r4)
    clgijl	%r7, 13, .LBB3_35
# %bb.46:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_38 Depth=1
    l	%r0, 232(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB3_35
# %bb.47:                               # %next.660
                                        #   in Loop: Header=BB3_38 Depth=1
    lg	%r11, 544(%r15)
    lhi	%r1, 0
    sthy	%r1, 8589(%r11)
    l	%r0, 232(%r15)                  # 4-byte Reload
    stcy	%r0, 8584(%r11)
    sty	%r1, 8585(%r11)
    mviy	8591(%r11), 0
    lgrl	%r3, call_wide_operand@GOT
    j	.LBB3_36
.LBB3_48:                               # %bb.close
    lgrl	%r2, call_close@GOT
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    st	%r0, 196(%r15)                  # 4-byte Spill
    cije	%r2, -1, .LBB3_54
# %bb.49:                               # %bb.close
    cghsi	208(%r15), 6                    # 8-byte Folded Reload
    je	.LBB3_54
# %bb.50:                               # %next.724
    lg	%r11, 336(%r15)                 # 8-byte Reload
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    lg	%r12, 280(%r15)                 # 8-byte Reload
    stc	%r11, 0(%r12)
    lr	%r14, %r11
    srl	%r14, 24
    stc	%r5, 7(%r12)
    stc	%r4, 6(%r12)
    stc	%r3, 5(%r12)
    stc	%r2, 4(%r12)
    stc	%r14, 3(%r12)
    stc	%r1, 2(%r12)
    lgrl	%r3, call_temporary@GOT
    lg	%r13, 544(%r15)
    lay	%r2, 8624(%r13)
    lay	%r4, 8576(%r13)
    lghi	%r5, 0
    stc	%r0, 1(%r12)
    brasl	%r14, asmx_render@PLT
    lg	%r4, 208(%r15)                  # 8-byte Reload
    clgijle	%r4, 6, .LBB3_52
# %bb.51:                               # %bb.receive_vector
    lg	%r0, 560(%r15)
    stg	%r0, 184(%r15)
    lg	%r0, 552(%r15)
    stg	%r0, 176(%r15)
    lg	%r1, 536(%r15)
    stg	%r1, 168(%r15)
    lghi	%r6, 0
    mvc	160(8,%r15), 224(%r15)          # 8-byte Folded Reload
    lgr	%r2, %r4
    lg	%r3, 248(%r15)                  # 8-byte Reload
    lg	%r4, 240(%r15)                  # 8-byte Reload
    lgr	%r5, %r11
    brasl	%r14, asmx_receive_vector@PLT
    lmg	%r6, %r15, 424(%r15)
    br	%r14
.LBB3_52:                               # %next.740
    lay	%r3, 8576(%r13)
    lay	%r5, 8624(%r13)
    mvghi	160(%r15), 0
    lgr	%r2, %r13
    lgr	%r6, %r11
    brasl	%r14, asmx_render_cast@PLT
    lgr	%r10, %r2
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lg	%r3, 224(%r15)                  # 8-byte Reload
    lg	%r4, 560(%r15)
    brasl	%r14, asmx_write_register@PLT
    mvhi	196(%r15), 1                    # 4-byte Folded Spill
    cgije	%r2, 0, .LBB3_54
# %bb.53:                               # %next.761
    lgrl	%r3, call_assign_result@GOT
    lay	%r4, 8576(%r13)
    lgr	%r2, %r10
    lg	%r5, 248(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lg	%r3, 352(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    st	%r0, 196(%r15)                  # 4-byte Spill
.LBB3_54:                               # %common.ret
    llgf	%r2, 196(%r15)                  # 4-byte Folded Reload
    lmg	%r6, %r15, 424(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_emit_bound_call, .Lfunc_end3-asmx_emit_bound_call
    .cfi_endproc
                                        # -- End function
    .type	call_result,@object             # @call_result
    .section	.rodata,"a",@progbits
    .globl	call_result
call_result:
    .asciz	"  %call.#0 = call #b#c @#s("
    .size	call_result, 28

    .type	call_void,@object               # @call_void
    .globl	call_void
call_void:
    .asciz	"  call void @#s("
    .size	call_void, 17

    .type	call_indirect_result,@object    # @call_indirect_result
    .globl	call_indirect_result
call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("
    .size	call_indirect_result, 27

    .type	call_indirect_void,@object      # @call_indirect_void
    .globl	call_indirect_void
call_indirect_void:
    .asciz	"  call void #s("
    .size	call_indirect_void, 16

    .type	call_pointer,@object            # @call_pointer
    .globl	call_pointer
call_pointer:
    .asciz	"%out.#0"
    .size	call_pointer, 8

    .type	call_temporary,@object          # @call_temporary
    .globl	call_temporary
call_temporary:
    .asciz	"%call.#0"
    .size	call_temporary, 9

    .type	call_scalar_operand,@object     # @call_scalar_operand
    .globl	call_scalar_operand
call_scalar_operand:
    .asciz	"#b#c %out.#0"
    .size	call_scalar_operand, 13

    .type	call_wide_operand,@object       # @call_wide_operand
    .globl	call_wide_operand
call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"
    .size	call_wide_operand, 25

    .type	call_alloc_argument,@object     # @call_alloc_argument
    .globl	call_alloc_argument
call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"
    .size	call_alloc_argument, 37

    .type	call_alloc_result,@object       # @call_alloc_result
    .globl	call_alloc_result
call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"
    .size	call_alloc_result, 34

    .type	call_store_argument,@object     # @call_store_argument
    .globl	call_store_argument
call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"
    .size	call_store_argument, 47

    .type	call_hidden_result,@object      # @call_hidden_result
    .globl	call_hidden_result
call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"
    .size	call_hidden_result, 31

    .type	call_assign_result,@object      # @call_assign_result
    .globl	call_assign_result
call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	call_assign_result, 30

    .type	call_comma,@object              # @call_comma
    .globl	call_comma
call_comma:
    .asciz	", "
    .size	call_comma, 3

    .type	call_close,@object              # @call_close
    .globl	call_close
call_close:
    .asciz	")\n"
    .size	call_close, 3

    .section	".note.GNU-stack","",@progbits
