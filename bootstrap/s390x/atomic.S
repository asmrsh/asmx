    .file	"<stdin>"
    .text
    .globl	atomic_record                   # -- Begin function atomic_record
    .p2align	1
    .type	atomic_record,@function
atomic_record:                          # @atomic_record
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 0
    lghi	%r13, 0
    je	.LBB0_5
# %bb.1:                                # %next.6.preheader
    lgr	%r12, %r2
    lgr	%r11, %r4
    lgr	%r10, %r3
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_4
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    agr	%r12, %r10
    cli	0(%r12), 0
    jlh	.LBB0_2
    j	.LBB0_5
.LBB0_4:
    lgr	%r13, %r12
.LBB0_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end0:
    .size	atomic_record, .Lfunc_end0-atomic_record
    .cfi_endproc
                                        # -- End function
    .globl	atomic_type                     # -- Begin function atomic_type
    .p2align	1
    .type	atomic_type,@function
atomic_type:                            # @atomic_type
# %bb.0:                                # %entry
    sllg	%r2, %r2, 2
    larl	%r1, atomic_widths@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end1:
    .size	atomic_type, .Lfunc_end1-atomic_type
                                        # -- End function
    .globl	atomic_write                    # -- Begin function atomic_write
    .p2align	1
    .type	atomic_write,@function
atomic_write:                           # @atomic_write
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
.Lfunc_end2:
    .size	atomic_write, .Lfunc_end2-atomic_write
                                        # -- End function
    .globl	asmx_emit_fence                 # -- Begin function asmx_emit_fence
    .p2align	1
    .type	asmx_emit_fence,@function
asmx_emit_fence:                        # @asmx_emit_fence
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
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
    cgijlh	%r3, 2, .LBB3_7
# %bb.1:                                # %next.47
    lgr	%r13, %r5
    lgr	%r9, %r4
    lrvg	%r11, 8(%r2)
    lgrl	%r12, atomic_orders@GOT
.LBB3_2:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB3_2 Depth=1
    cli	21(%r12), 0
    la	%r12, 21(%r12)
    jlh	.LBB3_2
    j	.LBB3_7
.LBB3_4:                                # %atomic_record.exit
    cgije	%r12, 0, .LBB3_7
# %bb.5:                                # %next.58
    cli	20(%r12), 0
    je	.LBB3_7
# %bb.6:                                # %next.62
    lgrl	%r3, atomic_fence_ir@GOT
    lay	%r4, 8192(%r13)
    lgr	%r2, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r9)
    lgr	%r2, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r10
    afi	%r10, -268435456
    srl	%r10, 31
.LBB3_7:                                # %common.ret
    llgfr	%r2, %r10
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_emit_fence, .Lfunc_end3-asmx_emit_fence
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_atomic                # -- Begin function asmx_emit_atomic
    .p2align	1
    .type	asmx_emit_atomic,@function
asmx_emit_atomic:                       # @asmx_emit_atomic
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
    aghi	%r15, -296
    .cfi_def_cfa_offset 456
    lgr	%r0, %r3
    oill	%r0, 2
    lhi	%r7, 1
    cgijlh	%r0, 14, .LBB4_72
# %bb.1:                                # %next.103.preheader
    la	%r1, 16(%r2)
    lghi	%r14, 2
.LBB4_2:                                # %next.103
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r13, 0(%r1)
    cli	0(%r13), 44
    jlh	.LBB4_72
# %bb.3:                                # %bb.separators
                                        #   in Loop: Header=BB4_2 Depth=1
    la	%r14, 2(%r14)
    la	%r1, 16(%r1)
    clgrjl	%r14, %r3, .LBB4_2
# %bb.4:                                # %bb.operation
    lgr	%r9, %r3
    lgr	%r11, %r5
    lgr	%r13, %r4
    lgr	%r8, %r2
    lrvg	%r10, 88(%r2)
    lgrl	%r12, atomic_actions@GOT
.LBB4_5:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_7
# %bb.6:                                # %next.13.i
                                        #   in Loop: Header=BB4_5 Depth=1
    cli	17(%r12), 0
    la	%r12, 17(%r12)
    jlh	.LBB4_5
    j	.LBB4_72
.LBB4_7:                                # %atomic_record.exit
    cgije	%r12, 0, .LBB4_72
# %bb.8:                                # %next.127
    cghi	%r9, 14
    llc	%r2, 16(%r12)
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    chi	%r2, 5
    ipm	%r1
    afi	%r1, -268435456
    rxsbg	%r0, %r1, 63, 63, 33
    cijlh	%r0, 0, .LBB4_72
# %bb.9:                                # %next.138
    st	%r2, 164(%r15)                  # 4-byte Spill
    lrvg	%r9, 72(%r8)
    lgrl	%r10, atomic_orders@GOT
    la	%r12, 8(%r12)
.LBB4_10:                               # %next.6.i156
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_12
# %bb.11:                               # %next.13.i161
                                        #   in Loop: Header=BB4_10 Depth=1
    cli	21(%r10), 0
    la	%r10, 21(%r10)
    jlh	.LBB4_10
    j	.LBB4_72
.LBB4_12:                               # %atomic_record.exit167
    cgije	%r10, 0, .LBB4_72
# %bb.13:                               # %next.153
    llc	%r0, 20(%r10)
    l	%r2, 164(%r15)                  # 4-byte Reload
    lr	%r1, %r2
    xilf	%r1, 7
    xilf	%r2, 6
    lr	%r3, %r0
    nilf	%r3, 254
    xilf	%r3, 2
    or	%r3, %r2
    nill	%r0, 65533
    xilf	%r0, 1
    or	%r0, %r1
    chi	%r0, 0
    ipm	%r0
    cije	%r3, 0, .LBB4_72
# %bb.14:                               # %next.153
    afi	%r0, -268435456
    srl	%r0, 31
    cijlh	%r0, 0, .LBB4_72
# %bb.15:                               # %next.180
    stg	%r12, 288(%r15)                 # 8-byte Spill
    lrvg	%r2, 56(%r8)
    lgr	%r12, %r11
    aghi	%r12, 8192
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB4_72
# %bb.16:                               # %next.191
    lb	%r0, 6(%r12)
    lb	%r1, 7(%r12)
    lb	%r2, 5(%r12)
    lb	%r3, 4(%r12)
    lb	%r5, 0(%r12)
    lb	%r14, 1(%r12)
    lb	%r9, 3(%r12)
    stg	%r12, 280(%r15)                 # 8-byte Spill
    lb	%r12, 2(%r12)
    llgcr	%r4, %r5
    rosbg	%r4, %r14, 48, 55, 8
    stg	%r9, 272(%r15)                  # 8-byte Spill
    rosbg	%r4, %r9, 32, 39, 24
    stg	%r12, 264(%r15)                 # 8-byte Spill
    rosbg	%r4, %r12, 40, 47, 16
    risbg	%r9, %r3, 24, 159, 32
    rosbg	%r9, %r2, 16, 23, 40
    lr	%r9, %r4
    sllg	%r2, %r1, 56
    rosbg	%r2, %r0, 8, 15, 48
    ogr	%r2, %r9
    lay	%r0, -1(%r2)
    lgr	%r1, %r2
    xgr	%r1, %r0
    clgrjle	%r1, %r0, .LBB4_72
# %bb.17:                               # %next.191.split
    lay	%r1, -1(%r2)
    ngr	%r1, %r2
    xgr	%r1, %r0
    flogr	%r0, %r1
    lghi	%r12, 64
    sgr	%r12, %r0
    cgijh	%r12, 3, .LBB4_72
# %bb.18:                               # %bb.operands
    stg	%r14, 248(%r15)                 # 8-byte Spill
    stg	%r5, 256(%r15)                  # 8-byte Spill
    stg	%r2, 168(%r15)                  # 8-byte Spill
    lrvg	%r2, 24(%r8)
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_72
# %bb.19:                               # %next.215
    stg	%r12, 240(%r15)                 # 8-byte Spill
    lgr	%r1, %r11
    la	%r0, 32(%r11)
    stg	%r0, 232(%r15)                  # 8-byte Spill
    chsi	164(%r15), 6                    # 4-byte Folded Reload
    la	%r0, 64(%r11)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    jlh	.LBB4_22
.LBB4_20:                               # %bb.setup
    lb	%r0, 20(%r13)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    lg	%r2, 240(%r15)                  # 8-byte Reload
    sllg	%r14, %r2, 2
    lb	%r2, 21(%r13)
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lrv	%r5, 16(%r13)
    risbg	%r0, %r0, 24, 159, 32
    llgc	%r4, 22(%r13)
    lgb	%r12, 23(%r13)
    rosbg	%r0, %r2, 16, 23, 40
    mvc	180(4,%r15), 16(%r13)           # 4-byte Folded Spill
    lr	%r0, %r5
    sllg	%r2, %r4, 48
    lgr	%r5, %r4
    rosbg	%r2, %r12, 0, 7, 56
    ogr	%r2, %r0
    la	%r0, 1(%r2)
    srlg	%r2, %r0, 56
    stc	%r2, 23(%r13)
    srlg	%r2, %r0, 48
    stc	%r2, 22(%r13)
    srlg	%r2, %r0, 40
    stc	%r2, 21(%r13)
    srlg	%r2, %r0, 32
    stc	%r2, 20(%r13)
    lr	%r4, %r0
    lr	%r2, %r0
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r0, 19(%r13)
    srl	%r4, 8
    srl	%r2, 16
    stc	%r2, 18(%r13)
    stc	%r4, 17(%r13)
    lb	%r0, 160(%r13)
    larl	%r2, atomic_widths@GOT
    ag	%r14, 0(%r2)
    stg	%r14, 224(%r15)                 # 8-byte Spill
    lghi	%r2, 1
    lg	%r4, 240(%r15)                  # 8-byte Reload
    sllg	%r2, %r2, 0(%r4)
    rosbg	%r0, %r2, 32, 63, 0
    stc	%r0, 160(%r13)
    la	%r0, 128(%r1)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    stcy	%r12, 8199(%r1)
    lg	%r14, 168(%r15)                 # 8-byte Reload
    stcy	%r5, 8198(%r1)
    lg	%r0, 208(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r1)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r1)
    l	%r0, 180(%r15)                  # 4-byte Reload
    sty	%r0, 8192(%r1)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    lr	%r3, %r1
    srl	%r3, 24
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 56
    stcy	%r5, 8207(%r1)
    srlg	%r5, %r1, 48
    stcy	%r5, 8206(%r1)
    srlg	%r5, %r1, 40
    stcy	%r5, 8205(%r1)
    stcy	%r4, 8204(%r1)
    stcy	%r3, 8203(%r1)
    stcy	%r2, 8202(%r1)
    stcy	%r0, 8201(%r1)
    stcy	%r1, 8200(%r1)
    lay	%r0, -1(%r14)
    srl	%r0, 8
    lay	%r2, -1(%r14)
    srl	%r2, 16
    lay	%r3, -1(%r14)
    srl	%r3, 24
    lay	%r5, -1(%r14)
    srlg	%r4, %r5, 56
    stcy	%r4, 8215(%r1)
    srlg	%r4, %r5, 48
    stcy	%r4, 8214(%r1)
    srlg	%r4, %r5, 40
    stcy	%r4, 8213(%r1)
    srlg	%r4, %r5, 32
    lay	%r14, -1(%r14)
    stg	%r14, 184(%r15)                 # 8-byte Spill
    stcy	%r4, 8212(%r1)
    stcy	%r3, 8211(%r1)
    stcy	%r2, 8210(%r1)
    lgrl	%r3, atomic_address@GOT
    stcy	%r0, 8209(%r1)
    la	%r2, 128(%r1)
    lgr	%r12, %r1
    lghi	%r5, 0
    stcy	%r14, 8208(%r1)
    lg	%r4, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    stg	%r2, 240(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 32
    srlg	%r1, %r9, 40
    lg	%r2, 168(%r15)                  # 8-byte Reload
    srlg	%r3, %r2, 48
    srlg	%r4, %r2, 56
    stcy	%r4, 8207(%r12)
    stcy	%r3, 8206(%r12)
    stcy	%r1, 8205(%r12)
    stcy	%r0, 8204(%r12)
    lg	%r0, 272(%r15)                  # 8-byte Reload
    stcy	%r0, 8203(%r12)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stcy	%r0, 8202(%r12)
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stcy	%r0, 8201(%r12)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stcy	%r0, 8200(%r12)
    lgr	%r1, %r12
    lg	%r12, 224(%r15)                 # 8-byte Reload
    lr	%r2, %r12
    srl	%r2, 8
    lr	%r0, %r12
    srl	%r0, 16
    lr	%r3, %r12
    srl	%r3, 24
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r9, %r12, 56
    stcy	%r9, 8215(%r1)
    stcy	%r14, 8214(%r1)
    stcy	%r5, 8213(%r1)
    stcy	%r4, 8212(%r1)
    stcy	%r3, 8211(%r1)
    stcy	%r0, 8210(%r1)
    stcy	%r2, 8209(%r1)
    cghsi	184(%r15), 0                    # 8-byte Folded Reload
    stcy	%r12, 8208(%r1)
    je	.LBB4_25
# %bb.21:                               # %next.296
    lgrl	%r3, atomic_endian@GOT
    lghi	%r5, 0
    lg	%r2, 240(%r15)                  # 8-byte Reload
    lg	%r12, 280(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    l	%r0, 164(%r15)                  # 4-byte Reload
    j	.LBB4_26
.LBB4_22:                               # %next.217
    lrvg	%r2, 40(%r8)
    la	%r3, 32(%r1)
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_72
# %bb.23:                               # %next.230
    chsi	164(%r15), 5                    # 4-byte Folded Reload
    lgr	%r1, %r11
    jlh	.LBB4_20
# %bb.24:                               # %next.232
    lrvg	%r2, 104(%r8)
    la	%r3, 64(%r1)
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    lgr	%r1, %r11
    cijlh	%r2, 0, .LBB4_72
    j	.LBB4_20
.LBB4_25:
    l	%r0, 164(%r15)                  # 4-byte Reload
    lg	%r12, 280(%r15)                 # 8-byte Reload
    lg	%r2, 240(%r15)                  # 8-byte Reload
.LBB4_26:                               # %bb.lower
    cijlh	%r0, 6, .LBB4_28
# %bb.27:                               # %bb.load_value
    lgrl	%r3, atomic_load@GOT
    lgr	%r4, %r12
    lgr	%r5, %r10
    j	.LBB4_62
.LBB4_28:                               # %next.307
    lgr	%r1, %r11
    cghsi	168(%r15), 8                    # 8-byte Folded Reload
    stg	%r2, 240(%r15)                  # 8-byte Spill
    jlh	.LBB4_30
# %bb.29:
    lgrl	%r0, atomic_value_long@GOT
    j	.LBB4_31
.LBB4_30:                               # %next.307
    lgrl	%r0, atomic_value_short@GOT
.LBB4_31:                               # %next.307
    stg	%r0, 272(%r15)                  # 8-byte Spill
    la	%r2, 32(%r1)
    srl	%r2, 8
    la	%r4, 32(%r1)
    srl	%r4, 16
    lg	%r0, 232(%r15)                  # 8-byte Reload
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r9, %r0, 48
    srlg	%r3, %r0, 56
    stcy	%r0, 8216(%r1)
    srl	%r0, 24
    stcy	%r3, 8223(%r1)
    stcy	%r9, 8222(%r1)
    stcy	%r14, 8221(%r1)
    stcy	%r5, 8220(%r1)
    stcy	%r0, 8219(%r1)
    stcy	%r4, 8218(%r1)
    lghi	%r5, 0
    stcy	%r2, 8217(%r1)
    lg	%r2, 240(%r15)                  # 8-byte Reload
    lg	%r3, 272(%r15)                  # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    l	%r0, 164(%r15)                  # 4-byte Reload
    lgr	%r14, %r2
    cijlh	%r0, 5, .LBB4_34
# %bb.32:                               # %bb.compare_exchange
    cghsi	168(%r15), 8                    # 8-byte Folded Reload
    jlh	.LBB4_37
# %bb.33:
    lgrl	%r12, atomic_cmp_long@GOT
    j	.LBB4_38
.LBB4_34:                               # %next.326
    cije	%r0, 7, .LBB4_42
# %bb.35:                               # %next.328
    lgrl	%r3, atomic_start@GOT
    lghi	%r5, 0
    lgr	%r2, %r14
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    cghsi	168(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB4_47
# %bb.36:
    lgrl	%r3, atomic_byte_decode@GOT
    j	.LBB4_48
.LBB4_37:                               # %bb.compare_exchange
    lgrl	%r12, atomic_cmp_short@GOT
.LBB4_38:                               # %bb.compare_exchange
    la	%r2, 64(%r11)
    srl	%r2, 8
    la	%r4, 64(%r11)
    srl	%r4, 16
    lg	%r0, 200(%r15)                  # 8-byte Reload
    srlg	%r3, %r0, 32
    stg	%r3, 288(%r15)                  # 8-byte Spill
    srlg	%r5, %r0, 40
    srlg	%r9, %r0, 48
    srlg	%r3, %r0, 56
    stcy	%r0, 8216(%r11)
    srl	%r0, 24
    stcy	%r3, 8223(%r11)
    stcy	%r9, 8222(%r11)
    stcy	%r5, 8221(%r11)
    lg	%r3, 288(%r15)                  # 8-byte Reload
    stcy	%r3, 8220(%r11)
    stcy	%r0, 8219(%r11)
    stcy	%r4, 8218(%r11)
    lghi	%r5, 0
    stcy	%r2, 8217(%r11)
    lgr	%r2, %r14
    lgr	%r3, %r12
    lg	%r4, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    cghsi	168(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB4_40
# %bb.39:
    lgrl	%r3, atomic_byte_expected@GOT
    j	.LBB4_41
.LBB4_40:                               # %bb.compare_exchange
    lgrl	%r3, atomic_encode_expected@GOT
.LBB4_41:                               # %bb.compare_exchange
    lghi	%r5, 0
    lg	%r12, 280(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    lgr	%r14, %r2
.LBB4_42:                               # %bb.encode
    lgrl	%r3, atomic_exchange@GOT
    lghi	%r5, 0
    lgr	%r2, %r14
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    cghsi	168(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB4_44
# %bb.43:
    lgrl	%r3, atomic_byte_update@GOT
    j	.LBB4_45
.LBB4_44:                               # %bb.encode
    lgrl	%r3, atomic_encode_update@GOT
.LBB4_45:                               # %bb.encode
    lghi	%r5, 0
    lg	%r12, 280(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    chsi	164(%r15), 7                    # 4-byte Folded Reload
    jlh	.LBB4_57
# %bb.46:                               # %bb.commit_store
    lgrl	%r3, atomic_store@GOT
    lgr	%r4, %r12
    lgr	%r5, %r10
    j	.LBB4_71
.LBB4_47:                               # %next.328
    lgrl	%r3, atomic_decode@GOT
.LBB4_48:                               # %next.328
    lghi	%r5, 0
    lg	%r4, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    l	%r0, 164(%r15)                  # 4-byte Reload
    ahi	%r0, -1
    clijh	%r0, 3, .LBB4_72
# %bb.49:                               # %next.328
    llgfr	%r0, %r0
    sllg	%r1, %r0, 2
    larl	%r4, .LJTI4_0
    agf	%r4, 0(%r1,%r4)
    lgrl	%r3, atomic_update@GOT
    br	%r4
.LBB4_50:                               # %bb.exchange
    lgrl	%r3, atomic_exchange@GOT
    j	.LBB4_53
.LBB4_51:                               # %bb.clear
    lgrl	%r3, atomic_clear@GOT
    j	.LBB4_53
.LBB4_52:                               # %bb.minimum_maximum
    lgrl	%r3, atomic_minmax@GOT
.LBB4_53:                               # %bb.encode.thread
    lg	%r4, 280(%r15)                  # 8-byte Reload
    lg	%r5, 288(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    cghsi	168(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB4_55
# %bb.54:
    lgrl	%r3, atomic_byte_update@GOT
    j	.LBB4_56
.LBB4_55:                               # %bb.encode.thread
    lgrl	%r3, atomic_encode_update@GOT
.LBB4_56:                               # %bb.encode.thread
    lghi	%r5, 0
    lg	%r4, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
.LBB4_57:                               # %next.421
    la	%r5, 10(%r10)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r9, %r10, 56
    stcy	%r10, 8216(%r11)
    srl	%r10, 24
    stcy	%r9, 8223(%r11)
    stcy	%r14, 8222(%r11)
    stcy	%r4, 8221(%r11)
    stcy	%r3, 8220(%r11)
    stcy	%r10, 8219(%r11)
    stcy	%r1, 8218(%r11)
    chsi	164(%r15), 5                    # 4-byte Folded Reload
    stcy	%r0, 8217(%r11)
    jlh	.LBB4_59
# %bb.58:
    lgrl	%r3, atomic_strong_exchange@GOT
    j	.LBB4_60
.LBB4_59:                               # %next.421
    lgrl	%r3, atomic_weak_exchange@GOT
.LBB4_60:                               # %next.421
    lg	%r12, 280(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    chsi	164(%r15), 5                    # 4-byte Folded Reload
    jlh	.LBB4_65
# %bb.61:                               # %bb.cas_read
    lgrl	%r3, atomic_cas_read@GOT
    lghi	%r5, 0
    lgr	%r4, %r12
.LBB4_62:                               # %bb.decode_read
    brasl	%r14, asmx_render@PLT
    cghsi	168(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB4_64
# %bb.63:
    lgrl	%r3, atomic_byte_read@GOT
    j	.LBB4_66
.LBB4_64:                               # %bb.decode_read
    lgrl	%r3, atomic_decode_read@GOT
    j	.LBB4_66
.LBB4_65:                               # %next.441
    lgrl	%r3, atomic_retry@GOT
.LBB4_66:                               # %bb.decode_read
    lghi	%r5, 0
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    lgr	%r10, %r2
    lrvg	%r11, 8(%r8)
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r6
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB4_72
# %bb.67:                               # %next.494
    cghsi	168(%r15), 8                    # 8-byte Folded Reload
    jlh	.LBB4_69
# %bb.68:
    lgrl	%r3, atomic_result_long@GOT
    j	.LBB4_70
.LBB4_69:                               # %next.494
    lgrl	%r3, atomic_result_short@GOT
.LBB4_70:                               # %next.494
    lghi	%r5, 0
    lgr	%r2, %r10
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, atomic_assign@GOT
    lgr	%r4, %r12
    lgr	%r5, %r11
.LBB4_71:                               # %bb.write
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r13)
    lg	%r2, 192(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r7
    afi	%r7, -268435456
    srl	%r7, 31
.LBB4_72:                               # %common.ret
    llgfr	%r2, %r7
    lmg	%r7, %r15, 352(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_emit_atomic, .Lfunc_end4-asmx_emit_atomic
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI4_0:
    .long	.LBB4_53-.LJTI4_0
    .long	.LBB4_50-.LJTI4_0
    .long	.LBB4_51-.LJTI4_0
    .long	.LBB4_52-.LJTI4_0
                                        # -- End function
    .text
    .globl	asmx_declare_atomics            # -- Begin function asmx_declare_atomics
    .p2align	1
    .type	asmx_declare_atomics,@function
asmx_declare_atomics:                   # @asmx_declare_atomics
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lhi	%r9, 0
    cgije	%r3, 0, .LBB5_9
# %bb.1:                                # %next.543
    lgr	%r13, %r4
    lgr	%r11, %r3
    lgr	%r12, %r2
    lgrl	%r2, atomic_declarations@GOT
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    lhi	%r9, 1
    cije	%r2, -1, .LBB5_9
# %bb.2:                                # %next.551
    lgr	%r10, %r13
    aghi	%r10, 8192
    tmll	%r11, 2
    je	.LBB5_4
# %bb.3:                                # %next.564
    larl	%r1, atomic_widths@GOT
    lghi	%r5, 4
    ag	%r5, 0(%r1)
    lgrl	%r3, atomic_bswap_decl@GOT
    lgr	%r2, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_9
.LBB5_4:                                # %bb.advance
    tmll	%r11, 4
    je	.LBB5_6
# %bb.5:                                # %next.564.1
    larl	%r1, atomic_widths@GOT
    lghi	%r5, 8
    ag	%r5, 0(%r1)
    lgrl	%r3, atomic_bswap_decl@GOT
    lgr	%r2, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_9
.LBB5_6:                                # %bb.advance.1
    tmll	%r11, 8
    je	.LBB5_8
# %bb.7:                                # %next.564.2
    larl	%r1, atomic_widths@GOT
    lghi	%r5, 12
    ag	%r5, 0(%r1)
    lgrl	%r3, atomic_bswap_decl@GOT
    lgr	%r2, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_9
.LBB5_8:                                # %bb.advance.2
    lhi	%r9, 0
.LBB5_9:                                # %common.ret
    llgfr	%r2, %r9
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_declare_atomics, .Lfunc_end5-asmx_declare_atomics
    .cfi_endproc
                                        # -- End function
    .type	atomic_orders,@object           # @atomic_orders
    .section	.rodata,"a",@progbits
    .globl	atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"
    .size	atomic_orders, 106

    .type	atomic_actions,@object          # @atomic_actions
    .globl	atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"
    .size	atomic_actions, 239

    .type	atomic_widths,@object           # @atomic_widths
    .globl	atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"
    .size	atomic_widths, 16

    .type	atomic_address,@object          # @atomic_address
    .globl	atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"
    .size	atomic_address, 258

    .type	atomic_endian,@object           # @atomic_endian
    .globl	atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"
    .size	atomic_endian, 104

    .type	atomic_value_short,@object      # @atomic_value_short
    .globl	atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"
    .size	atomic_value_short, 39

    .type	atomic_value_long,@object       # @atomic_value_long
    .globl	atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"
    .size	atomic_value_long, 34

    .type	atomic_cmp_short,@object        # @atomic_cmp_short
    .globl	atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"
    .size	atomic_cmp_short, 41

    .type	atomic_cmp_long,@object         # @atomic_cmp_long
    .globl	atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"
    .size	atomic_cmp_long, 36

    .type	atomic_start,@object            # @atomic_start
    .globl	atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"
    .size	atomic_start, 217

    .type	atomic_decode,@object           # @atomic_decode
    .globl	atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"
    .size	atomic_decode, 157

    .type	atomic_byte_decode,@object      # @atomic_byte_decode
    .globl	atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"
    .size	atomic_byte_decode, 48

    .type	atomic_update,@object           # @atomic_update
    .globl	atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"
    .size	atomic_update, 56

    .type	atomic_exchange,@object         # @atomic_exchange
    .globl	atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"
    .size	atomic_exchange, 44

    .type	atomic_clear,@object            # @atomic_clear
    .globl	atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"
    .size	atomic_clear, 98

    .type	atomic_minmax,@object           # @atomic_minmax
    .globl	atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"
    .size	atomic_minmax, 141

    .type	atomic_encode_update,@object    # @atomic_encode_update
    .globl	atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"
    .size	atomic_encode_update, 152

    .type	atomic_byte_update,@object      # @atomic_byte_update
    .globl	atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"
    .size	atomic_byte_update, 45

    .type	atomic_encode_expected,@object  # @atomic_encode_expected
    .globl	atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"
    .size	atomic_encode_expected, 158

    .type	atomic_byte_expected,@object    # @atomic_byte_expected
    .globl	atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"
    .size	atomic_byte_expected, 50

    .type	atomic_weak_exchange,@object    # @atomic_weak_exchange
    .globl	atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_weak_exchange, 110

    .type	atomic_strong_exchange,@object  # @atomic_strong_exchange
    .globl	atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_strong_exchange, 105

    .type	atomic_retry,@object            # @atomic_retry
    .globl	atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"
    .size	atomic_retry, 214

    .type	atomic_cas_read,@object         # @atomic_cas_read
    .globl	atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"
    .size	atomic_cas_read, 71

    .type	atomic_load,@object             # @atomic_load
    .globl	atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_load, 73

    .type	atomic_store,@object            # @atomic_store
    .globl	atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_store, 66

    .type	atomic_decode_read,@object      # @atomic_decode_read
    .globl	atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"
    .size	atomic_decode_read, 165

    .type	atomic_byte_read,@object        # @atomic_byte_read
    .globl	atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"
    .size	atomic_byte_read, 52

    .type	atomic_result_short,@object     # @atomic_result_short
    .globl	atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"
    .size	atomic_result_short, 51

    .type	atomic_result_long,@object      # @atomic_result_long
    .globl	atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"
    .size	atomic_result_long, 47

    .type	atomic_assign,@object           # @atomic_assign
    .globl	atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"
    .size	atomic_assign, 40

    .type	atomic_fence_ir,@object         # @atomic_fence_ir
    .globl	atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"
    .size	atomic_fence_ir, 12

    .type	atomic_declarations,@object     # @atomic_declarations
    .globl	atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"
    .size	atomic_declarations, 87

    .type	atomic_bswap_decl,@object       # @atomic_bswap_decl
    .globl	atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"
    .size	atomic_bswap_decl, 31

    .section	".note.GNU-stack","",@progbits
