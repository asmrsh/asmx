    .file	"<stdin>"
    .text
    .globl	asmx_emit_trap_if               # -- Begin function asmx_emit_trap_if
    .p2align	1
    .type	asmx_emit_trap_if,@function
asmx_emit_trap_if:                      # @asmx_emit_trap_if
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
    lhi	%r10, 1
    cgijlh	%r3, 2, .LBB0_3
# %bb.1:                                # %next.8
    lgr	%r13, %r5
    lgr	%r12, %r4
    lrvg	%r2, 8(%r2)
    lgr	%r11, %r5
    aghi	%r11, 8224
    lgr	%r3, %r11
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB0_3
# %bb.2:                                # %next.25
    lb	%r0, 20(%r12)
    lb	%r1, 21(%r12)
    lrv	%r4, 16(%r12)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r2, 22(%r12)
    lgb	%r3, 23(%r12)
    rosbg	%r5, %r1, 16, 23, 40
    lr	%r5, %r4
    sllg	%r4, %r2, 48
    rosbg	%r4, %r3, 0, 7, 56
    ogr	%r4, %r5
    la	%r5, 1(%r4)
    l	%r4, 16(%r12)
    lr	%r14, %r5
    srl	%r14, 8
    lr	%r10, %r5
    srl	%r10, 16
    srlg	%r9, %r5, 32
    srlg	%r8, %r5, 40
    srlg	%r7, %r5, 48
    srlg	%r6, %r5, 56
    stc	%r5, 16(%r12)
    srl	%r5, 24
    stc	%r6, 23(%r12)
    stc	%r7, 22(%r12)
    stc	%r8, 21(%r12)
    stc	%r9, 20(%r12)
    stc	%r5, 19(%r12)
    stc	%r10, 18(%r12)
    stc	%r14, 17(%r12)
    llihh	%r5, 256
    stg	%r5, 168(%r12)
    stcy	%r3, 8199(%r13)
    stcy	%r2, 8198(%r13)
    stcy	%r1, 8197(%r13)
    stcy	%r0, 8196(%r13)
    sty	%r4, 8192(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    lr	%r2, %r11
    srl	%r2, 24
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stcy	%r14, 8207(%r13)
    stcy	%r5, 8206(%r13)
    stcy	%r4, 8205(%r13)
    stcy	%r3, 8204(%r13)
    stcy	%r2, 8203(%r13)
    stcy	%r1, 8202(%r13)
    lgrl	%r3, ir_trap_branch@GOT
    stcy	%r0, 8201(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    stcy	%r11, 8200(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r12)
    lgr	%r2, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r10
    afi	%r10, -268435456
    srl	%r10, 31
.LBB0_3:                                # %common.ret
    llgfr	%r2, %r10
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_emit_trap_if, .Lfunc_end0-asmx_emit_trap_if
    .cfi_endproc
                                        # -- End function
    .globl	control_target                  # -- Begin function control_target
    .p2align	1
    .type	control_target,@function
control_target:                         # @control_target
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    la	%r6, 48(%r3)
    la	%r4, 88(%r3)
    la	%r5, 96(%r3)
    lghi	%r3, 0
    lghi	%r13, 0
    brasl	%r14, asmx_reference_label@PLT
    cgije	%r2, 0, .LBB1_2
# %bb.1:                                # %next.81
    lghi	%r3, 16
    lgr	%r4, %r6
    brasl	%r14, asmx_host_graph_item@PLT
    lgr	%r13, %r2
.LBB1_2:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end1:
    .size	control_target, .Lfunc_end1-control_target
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_control               # -- Begin function asmx_emit_control
    .p2align	1
    .type	asmx_emit_control,@function
asmx_emit_control:                      # @asmx_emit_control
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
    lgr	%r13, %r5
    lgr	%r11, %r4
    lgr	%r9, %r3
    lgr	%r10, %r2
    lrvg	%r8, 0(%r2)
    lrvg	%r0, 8(%r4)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    la	%r7, 48(%r4)
    cgijlh	%r3, 2, .LBB2_8
# %bb.1:                                # %next.110
    lrvg	%r1, 8(%r10)
    cli	0(%r1), 58
    jlh	.LBB2_9
# %bb.2:                                # %bb.label
    la	%r4, 88(%r11)
    la	%r5, 96(%r11)
    la	%r6, 48(%r11)
    lghi	%r3, 1
    lgr	%r2, %r8
    brasl	%r14, asmx_reference_label@PLT
    lhi	%r12, 1
    cgije	%r2, 0, .LBB2_47
# %bb.3:                                # %next.166
    lg	%r10, 384(%r15)
    cli	0(%r10), 0
    lgr	%r0, %r13
    jlh	.LBB2_6
# %bb.4:                                # %next.171
    la	%r4, 48(%r11)
    lghi	%r3, 16
    lgr	%r10, %r2
    brasl	%r14, asmx_host_graph_item@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.5:                                # %next.179
    lgrl	%r3, ir_jump@GOT
    lay	%r4, 8192(%r13)
    lgr	%r2, %r13
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lgr	%r2, %r10
    lg	%r10, 384(%r15)
.LBB2_6:                                # %bb.bind_label
    lr	%r1, %r2
    srl	%r1, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r3, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r2, 80(%r11)
    srl	%r2, 24
    stc	%r12, 87(%r11)
    stc	%r14, 86(%r11)
    stc	%r5, 85(%r11)
    stc	%r3, 84(%r11)
    lgrl	%r3, ir_label@GOT
    stc	%r2, 83(%r11)
    stc	%r4, 82(%r11)
    lay	%r4, 8192(%r13)
    stc	%r1, 81(%r11)
    lgr	%r2, %r0
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    mvi	0(%r10), 0
.LBB2_7:                                # %bb.write
    lgr	%r2, %r11
    brasl	%r14, asmx_clear_defined@PLT
    j	.LBB2_14
.LBB2_8:                                # %bb.classify.thread
    lgrl	%r3, control_jump@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lhi	%r12, 1
    cgijlh	%r2, 0, .LBB2_47
    j	.LBB2_15
.LBB2_9:                                # %bb.classify
    lgrl	%r3, control_jump@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_15
# %bb.10:                               # %next.210
    lrvg	%r10, 8(%r10)
    la	%r4, 88(%r11)
    la	%r5, 96(%r11)
    lghi	%r3, 0
    lgr	%r2, %r10
    lgr	%r6, %r7
    brasl	%r14, asmx_reference_label@PLT
    lhi	%r12, 1
    cgije	%r2, 0, .LBB2_47
# %bb.11:                               # %control_target.exit
    lghi	%r3, 16
    lgr	%r4, %r7
    brasl	%r14, asmx_host_graph_item@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.12:                               # %next.219
    lgrl	%r3, ir_jump@GOT
    lay	%r4, 8192(%r13)
    lgr	%r2, %r13
    lgr	%r5, %r10
.LBB2_13:                               # %bb.write
    brasl	%r14, asmx_render@PLT
    lg	%r1, 384(%r15)
    mvi	0(%r1), 1
.LBB2_14:                               # %bb.write
    lgr	%r2, %r13
    lg	%r3, 216(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r12
    afi	%r12, -268435456
    srl	%r12, 31
    j	.LBB2_47
.LBB2_15:                               # %next.126
    lgrl	%r3, control_branch@GOT
    lay	%r7, 8224(%r13)
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_17
# %bb.16:                               # %next.134
    lgrl	%r3, control_branch_zero@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_24
.LBB2_17:                               # %bb.branch
    lhi	%r12, 1
    cgijlh	%r9, 4, .LBB2_47
# %bb.18:                               # %next.235
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB2_47
# %bb.19:                               # %next.243
    stg	%r6, 208(%r15)                  # 8-byte Spill
    lb	%r0, 30(%r10)
    lb	%r1, 31(%r10)
    lb	%r2, 29(%r10)
    lb	%r3, 28(%r10)
    lb	%r4, 24(%r10)
    lb	%r5, 25(%r10)
    lb	%r14, 27(%r10)
    lb	%r9, 26(%r10)
    stg	%r4, 200(%r15)                  # 8-byte Spill
    llgcr	%r4, %r4
    stg	%r5, 192(%r15)                  # 8-byte Spill
    rosbg	%r4, %r5, 48, 55, 8
    stg	%r14, 184(%r15)                 # 8-byte Spill
    rosbg	%r4, %r14, 32, 39, 24
    stg	%r9, 176(%r15)                  # 8-byte Spill
    rosbg	%r4, %r9, 40, 47, 16
    risbg	%r7, %r3, 24, 159, 32
    rosbg	%r7, %r2, 16, 23, 40
    lr	%r7, %r4
    sllg	%r9, %r1, 56
    rosbg	%r9, %r0, 8, 15, 48
    ogr	%r9, %r7
    la	%r4, 88(%r11)
    la	%r5, 96(%r11)
    la	%r6, 48(%r11)
    lghi	%r3, 0
    lgr	%r2, %r9
    brasl	%r14, asmx_reference_label@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.20:                               # %control_target.exit138
    la	%r4, 48(%r11)
    lghi	%r3, 16
    brasl	%r14, asmx_host_graph_item@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.21:                               # %next.252
    lrvg	%r2, 8(%r10)
    lay	%r3, 8224(%r13)
    lgr	%r4, %r11
    lg	%r5, 208(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB2_47
# %bb.22:                               # %next.265
    lb	%r1, 20(%r11)
    lb	%r2, 21(%r11)
    lrv	%r0, 16(%r11)
    stg	%r1, 208(%r15)                  # 8-byte Spill
    risbg	%r1, %r1, 24, 159, 32
    llgc	%r10, 22(%r11)
    lgb	%r6, 23(%r11)
    stg	%r2, 168(%r15)                  # 8-byte Spill
    rosbg	%r1, %r2, 16, 23, 40
    lr	%r1, %r0
    sllg	%r2, %r10, 48
    rosbg	%r2, %r6, 0, 7, 56
    ogr	%r2, %r1
    la	%r0, 1(%r2)
    mvc	164(4,%r15), 16(%r11)           # 4-byte Folded Spill
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r4, %r0, 32
    srlg	%r3, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 16(%r11)
    srl	%r0, 24
    stc	%r14, 23(%r11)
    stc	%r5, 22(%r11)
    stc	%r3, 21(%r11)
    lgrl	%r3, control_branch_zero@GOT
    stc	%r4, 20(%r11)
    stc	%r0, 19(%r11)
    stc	%r2, 18(%r11)
    stc	%r1, 17(%r11)
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_32
# %bb.23:
    lgrl	%r0, ir_branch_nonzero@GOT
    j	.LBB2_33
.LBB2_24:                               # %next.142
    lgrl	%r3, control_switch@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lhi	%r12, 1
    cgije	%r2, 0, .LBB2_47
# %bb.25:                               # %next.142
    clgijl	%r9, 4, .LBB2_47
# %bb.26:                               # %next.142
    risbg	%r0, %r9, 62, 191, 0
    jlh	.LBB2_47
# %bb.27:                               # %next.331
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB2_47
# %bb.28:                               # %next.339
    lrvg	%r8, 24(%r10)
    lgr	%r2, %r8
    lgr	%r3, %r11
    brasl	%r14, control_target@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.29:                               # %next.348
    lrvg	%r2, 8(%r10)
    lay	%r3, 8224(%r13)
    lgr	%r4, %r11
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB2_47
# %bb.30:                               # %next.361
    lay	%r0, 8224(%r13)
    srl	%r0, 8
    lay	%r1, 8224(%r13)
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    stcy	%r7, 8200(%r13)
    srl	%r7, 24
    stcy	%r5, 8207(%r13)
    stcy	%r4, 8206(%r13)
    stcy	%r3, 8205(%r13)
    stcy	%r2, 8204(%r13)
    lgrl	%r3, ir_switch_header@GOT
    stcy	%r7, 8203(%r13)
    stcy	%r1, 8202(%r13)
    lay	%r4, 8192(%r13)
    stcy	%r0, 8201(%r13)
    lgr	%r2, %r13
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    clgijl	%r9, 5, .LBB2_48
# %bb.31:                               # %next.381.lr.ph
    lghi	%r8, 0
    lghi	%r3, 4
    j	.LBB2_37
.LBB2_32:                               # %next.265
    lgrl	%r0, ir_branch_zero@GOT
.LBB2_33:                               # %next.265
    stcy	%r6, 8199(%r13)
    stcy	%r10, 8198(%r13)
    lg	%r1, 168(%r15)                  # 8-byte Reload
    stcy	%r1, 8197(%r13)
    lg	%r1, 208(%r15)                  # 8-byte Reload
    stcy	%r1, 8196(%r13)
    l	%r1, 164(%r15)                  # 4-byte Reload
    sty	%r1, 8192(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 8200(%r13)
    srl	%r0, 24
    stcy	%r14, 8207(%r13)
    stcy	%r5, 8206(%r13)
    stcy	%r4, 8205(%r13)
    stcy	%r3, 8204(%r13)
    stcy	%r0, 8203(%r13)
    stcy	%r2, 8202(%r13)
    stcy	%r1, 8201(%r13)
    lay	%r0, 8224(%r13)
    srl	%r0, 8
    lay	%r1, 8224(%r13)
    srl	%r1, 16
    lay	%r2, 8224(%r13)
    srl	%r2, 24
    lay	%r10, 8224(%r13)
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stcy	%r14, 8215(%r13)
    stcy	%r5, 8214(%r13)
    stcy	%r4, 8213(%r13)
    stcy	%r3, 8212(%r13)
    stcy	%r2, 8211(%r13)
    stcy	%r1, 8210(%r13)
    stcy	%r0, 8209(%r13)
    stcy	%r10, 8208(%r13)
    srlg	%r0, %r7, 32
    srlg	%r1, %r7, 40
    srlg	%r2, %r9, 48
    srlg	%r3, %r9, 56
    stcy	%r3, 8223(%r13)
    stcy	%r2, 8222(%r13)
    stcy	%r1, 8221(%r13)
    stcy	%r0, 8220(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stcy	%r0, 8219(%r13)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stcy	%r0, 8218(%r13)
    lgrl	%r3, ir_branch@GOT
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stcy	%r0, 8217(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stcy	%r0, 8216(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    la	%r2, 48(%r11)
    brasl	%r14, asmx_host_graph_block@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.34:                               # %next.310
    lgr	%r10, %r2
    la	%r4, 48(%r11)
    lghi	%r3, 16
    brasl	%r14, asmx_host_graph_item@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.35:                               # %next.318
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 80(%r11)
    srl	%r10, 24
    stc	%r5, 87(%r11)
    stc	%r4, 86(%r11)
    stc	%r3, 85(%r11)
    stc	%r2, 84(%r11)
    stc	%r10, 83(%r11)
    stc	%r1, 82(%r11)
    stc	%r0, 81(%r11)
    j	.LBB2_7
.LBB2_36:                               # %bb.new_case
                                        #   in Loop: Header=BB2_37 Depth=1
    srlg	%r0, %r5, 32
    srlg	%r5, %r5, 40
    srlg	%r7, %r14, 48
    srlg	%r14, %r14, 56
    lay	%r6, 8192(%r13)
    lg	%r3, 176(%r15)                  # 8-byte Reload
    stc	%r3, 0(%r6)
    stc	%r4, 1(%r6)
    stc	%r14, 7(%r6)
    stc	%r7, 6(%r6)
    stc	%r5, 5(%r6)
    stc	%r0, 4(%r6)
    stc	%r1, 2(%r6)
    lay	%r4, 8192(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r6)
    lgrl	%r3, ir_switch_case@GOT
    lg	%r5, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lg	%r3, 200(%r15)                  # 8-byte Reload
    la	%r3, 4(%r3)
    la	%r8, 8(%r8)
    clgrjhe	%r3, %r9, .LBB2_48
.LBB2_37:                               # %next.381
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_43 Depth 2
    sllg	%r6, %r3, 3
    lrvg	%r1, 0(%r10,%r6)
    cli	0(%r1), 44
    jlh	.LBB2_47
# %bb.38:                               # %next.394
                                        #   in Loop: Header=BB2_37 Depth=1
    stg	%r3, 200(%r15)                  # 8-byte Spill
    lrvg	%r1, 16(%r6,%r10)
    cli	0(%r1), 44
    jlh	.LBB2_47
# %bb.39:                               # %next.402
                                        #   in Loop: Header=BB2_37 Depth=1
    lgr	%r7, %r2
    lrvg	%r2, 24(%r6,%r10)
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgr	%r3, %r11
    brasl	%r14, control_target@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.40:                               # %next.411
                                        #   in Loop: Header=BB2_37 Depth=1
    lrvg	%r2, 8(%r6,%r10)
    lgr	%r6, %r8
    lay	%r1, 8256(%r13)
    agr	%r6, %r1
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB2_47
# %bb.41:                               # %next.423
                                        #   in Loop: Header=BB2_37 Depth=1
    lb	%r0, 6(%r6)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lb	%r14, 7(%r6)
    lb	%r2, 5(%r6)
    lb	%r5, 4(%r6)
    lb	%r4, 0(%r6)
    lb	%r0, 1(%r6)
    lb	%r1, 3(%r6)
    lb	%r3, 2(%r6)
    stg	%r4, 176(%r15)                  # 8-byte Spill
    llgcr	%r6, %r4
    lgr	%r4, %r0
    rosbg	%r6, %r0, 48, 55, 8
    stg	%r1, 184(%r15)                  # 8-byte Spill
    rosbg	%r6, %r1, 32, 39, 24
    lgr	%r1, %r3
    rosbg	%r6, %r3, 40, 47, 16
    risbg	%r5, %r5, 24, 159, 32
    rosbg	%r5, %r2, 16, 23, 40
    lr	%r5, %r6
    sllg	%r14, %r14, 56
    lg	%r0, 208(%r15)                  # 8-byte Reload
    rosbg	%r14, %r0, 8, 15, 48
    ogr	%r14, %r5
    lgr	%r2, %r7
    lay	%r6, 8256(%r13)
    cgije	%r8, 0, .LBB2_36
# %bb.42:                               # %next.430.preheader
                                        #   in Loop: Header=BB2_37 Depth=1
    lghi	%r7, 0
.LBB2_43:                               # %next.430
                                        #   Parent Loop BB2_37 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r0, 0(%r7,%r6)
    cgrje	%r0, %r14, .LBB2_47
# %bb.44:                               # %bb.duplicate
                                        #   in Loop: Header=BB2_43 Depth=2
    la	%r0, 8(%r7)
    clgrjhe	%r0, %r8, .LBB2_36
# %bb.45:                               # %next.430.1
                                        #   in Loop: Header=BB2_43 Depth=2
    lrvg	%r0, 8264(%r7,%r13)
    cgrje	%r0, %r14, .LBB2_47
# %bb.46:                               # %bb.duplicate.1
                                        #   in Loop: Header=BB2_43 Depth=2
    la	%r7, 16(%r7)
    clgrjl	%r7, %r8, .LBB2_43
    j	.LBB2_36
.LBB2_47:                               # %common.ret
    llgfr	%r2, %r12
    lmg	%r6, %r15, 272(%r15)
    br	%r14
.LBB2_48:                               # %bb.close_switch
    lgrl	%r3, ir_switch_end@GOT
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    j	.LBB2_13
.Lfunc_end2:
    .size	asmx_emit_control, .Lfunc_end2-asmx_emit_control
    .cfi_endproc
                                        # -- End function
    .type	control_jump,@object            # @control_jump
    .section	.rodata,"a",@progbits
    .globl	control_jump
control_jump:
    .asciz	"jmp"
    .size	control_jump, 4

    .type	control_branch,@object          # @control_branch
    .globl	control_branch
control_branch:
    .asciz	"br"
    .size	control_branch, 3

    .type	control_branch_zero,@object     # @control_branch_zero
    .globl	control_branch_zero
control_branch_zero:
    .asciz	"brz"
    .size	control_branch_zero, 4

    .type	control_switch,@object          # @control_switch
    .globl	control_switch
control_switch:
    .asciz	"switch"
    .size	control_switch, 7

    .type	ir_jump,@object                 # @ir_jump
    .globl	ir_jump
ir_jump:
    .asciz	"  br label %bb.#s\n"
    .size	ir_jump, 19

    .type	ir_label,@object                # @ir_label
    .globl	ir_label
ir_label:
    .asciz	"bb.#s:\n"
    .size	ir_label, 8

    .type	ir_branch,@object               # @ir_branch
    .globl	ir_branch
ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"
    .size	ir_branch, 88

    .type	ir_branch_zero,@object          # @ir_branch_zero
    .globl	ir_branch_zero
ir_branch_zero:
    .asciz	"eq"
    .size	ir_branch_zero, 3

    .type	ir_branch_nonzero,@object       # @ir_branch_nonzero
    .globl	ir_branch_nonzero
ir_branch_nonzero:
    .asciz	"ne"
    .size	ir_branch_nonzero, 3

    .type	ir_switch_header,@object        # @ir_switch_header
    .globl	ir_switch_header
ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"
    .size	ir_switch_header, 33

    .type	ir_switch_case,@object          # @ir_switch_case
    .globl	ir_switch_case
ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"
    .size	ir_switch_case, 26

    .type	ir_switch_end,@object           # @ir_switch_end
    .globl	ir_switch_end
ir_switch_end:
    .asciz	"  ]\n"
    .size	ir_switch_end, 5

    .type	ir_trap_branch,@object          # @ir_trap_branch
    .globl	ir_trap_branch
ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"
    .size	ir_trap_branch, 158

    .section	".note.GNU-stack","",@progbits
