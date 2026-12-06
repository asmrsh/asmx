    .file	"<stdin>"
    .text
    .globl	asmx_scan_line                  # -- Begin function asmx_scan_line
    .p2align	1
    .type	asmx_scan_line,@function
asmx_scan_line:                         # @asmx_scan_line
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -160
    lghi	%r6, 0
    brasl	%r14, asmx_scan_mode@PLT
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_scan_line, .Lfunc_end0-asmx_scan_line
                                        # -- End function
    .globl	asmx_scan_mode                  # -- Begin function asmx_scan_mode
    .p2align	1
    .type	asmx_scan_mode,@function
asmx_scan_mode:                         # @asmx_scan_mode
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -208
    lgr	%r1, %r2
    clgfi	%r3, 4000
    lghi	%r2, -1
    jle	.LBB1_2
.LBB1_1:                                # %common.ret
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB1_2:                                # %bb.scan.preheader
    cgije	%r3, 0, .LBB1_44
# %bb.3:                                # %next.29.lr.ph
    lgr	%r11, %r6
    stg	%r3, 160(%r15)                  # 8-byte Spill
    lcgr	%r14, %r3
    lghi	%r7, 0
    llihh	%r0, 40
    oilf	%r0, 262163
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lghi	%r9, 1
    lghi	%r3, 0
    lghi	%r2, 0
    lghi	%r10, 0
    lghi	%r8, 0
    lghi	%r6, 0
    stg	%r14, 184(%r15)                 # 8-byte Spill
    stg	%r5, 176(%r15)                  # 8-byte Spill
    j	.LBB1_6
.LBB1_4:                                # %bb.string_open
                                        #   in Loop: Header=BB1_6 Depth=1
    stc	%r10, 0(%r4,%r7)
    la	%r7, 1(%r7)
    lghi	%r10, 1
    lhi	%r12, 0
    lghi	%r2, 1
.LBB1_5:                                # %bb.advance
                                        #   in Loop: Header=BB1_6 Depth=1
    la	%r0, 1(%r9,%r14)
    la	%r9, 1(%r9)
    la	%r1, 1(%r1)
    cgije	%r0, 1, .LBB1_46
.LBB1_6:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r1)
    cije	%r0, 0, .LBB1_45
# %bb.7:                                # %next.34
                                        #   in Loop: Header=BB1_6 Depth=1
    cghi	%r10, 0
    lr	%r10, %r0
    je	.LBB1_11
# %bb.8:                                # %bb.string_byte
                                        #   in Loop: Header=BB1_6 Depth=1
    stc	%r10, 0(%r4,%r7)
    la	%r13, 1(%r7)
    lghi	%r10, 1
    lhi	%r12, 0
    cgije	%r8, 0, .LBB1_20
.LBB1_9:                                #   in Loop: Header=BB1_6 Depth=1
    lghi	%r8, 0
.LBB1_10:                               # %bb.advance
                                        #   in Loop: Header=BB1_6 Depth=1
    lgr	%r7, %r13
    j	.LBB1_5
.LBB1_11:                               # %next.36
                                        #   in Loop: Header=BB1_6 Depth=1
    stg	%r8, 200(%r15)                  # 8-byte Spill
    lgr	%r8, %r2
    cgije	%r11, 0, .LBB1_23
# %bb.12:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_6 Depth=1
    cghi	%r11, 2
    ipm	%r13
    cghi	%r11, 3
    ipm	%r12
    afi	%r12, -268435456
    srl	%r12, 31
    chi	%r0, 33
    ipm	%r2
    afi	%r2, -268435456
    srl	%r2, 31
    nr	%r2, %r12
    chi	%r0, 64
    ipm	%r12
    cijlh	%r2, 0, .LBB1_50
# %bb.13:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_6 Depth=1
    afi	%r13, -268435456
    srl	%r13, 31
    afi	%r12, -268435456
    srl	%r12, 31
    nr	%r12, %r13
    jl	.LBB1_50
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB1_6 Depth=1
    lgr	%r2, %r8
    cije	%r0, 34, .LBB1_32
# %bb.15:                               # %next.60
                                        #   in Loop: Header=BB1_6 Depth=1
    cijlh	%r0, 47, .LBB1_25
# %bb.16:                               # %next.64
                                        #   in Loop: Header=BB1_6 Depth=1
    clg	%r9, 160(%r15)                  # 8-byte Folded Reload
    lhi	%r12, 0
    jhe	.LBB1_18
# %bb.17:                               # %next.71
                                        #   in Loop: Header=BB1_6 Depth=1
    cli	1(%r1), 47
    je	.LBB1_50
.LBB1_18:                               # %next.125
                                        #   in Loop: Header=BB1_6 Depth=1
    llgfr	%r6, %r12
    cgije	%r2, 0, .LBB1_40
# %bb.19:                               #   in Loop: Header=BB1_6 Depth=1
    lg	%r14, 184(%r15)                 # 8-byte Reload
    lg	%r8, 200(%r15)                  # 8-byte Reload
    j	.LBB1_35
.LBB1_20:                               # %next.178
                                        #   in Loop: Header=BB1_6 Depth=1
    cije	%r0, 92, .LBB1_38
# %bb.21:                               # %next.178
                                        #   in Loop: Header=BB1_6 Depth=1
    cijlh	%r0, 34, .LBB1_9
# %bb.22:                               # %next.186
                                        #   in Loop: Header=BB1_6 Depth=1
    lhi	%r0, 0
    stc	%r0, 1(%r4,%r7)
    la	%r7, 2(%r7)
    lhi	%r12, 1
    lghi	%r8, 0
    lghi	%r10, 0
    j	.LBB1_37
.LBB1_23:                               # %next.38
                                        #   in Loop: Header=BB1_6 Depth=1
    cije	%r0, 34, .LBB1_32
# %bb.24:                               # %next.38
                                        #   in Loop: Header=BB1_6 Depth=1
    cije	%r0, 35, .LBB1_50
.LBB1_25:                               # %next.84
                                        #   in Loop: Header=BB1_6 Depth=1
    stg	%r3, 192(%r15)                  # 8-byte Spill
    lgr	%r2, %r11
    chi	%r0, 40
    ipm	%r12
    afi	%r12, -268435456
    srl	%r12, 31
    chi	%r0, 41
    ipm	%r5
    afi	%r5, -268435456
    chi	%r0, 44
    ipm	%r13
    afi	%r13, -268435456
    chi	%r0, 58
    ipm	%r11
    afi	%r11, -268435456
    chi	%r0, 91
    ipm	%r3
    afi	%r3, -268435456
    chi	%r0, 93
    ipm	%r14
    afi	%r14, -268435456
    rosbg	%r12, %r3, 63, 63, 33
    rosbg	%r12, %r14, 63, 63, 33
    rosbg	%r12, %r5, 63, 63, 33
    rosbg	%r12, %r13, 63, 63, 33
    rosbg	%r12, %r11, 63, 63, 33
    lr	%r13, %r0
    ahi	%r13, -9
    clijh	%r13, 84, .LBB1_43
# %bb.26:                               # %next.84
                                        #   in Loop: Header=BB1_6 Depth=1
    llgfr	%r3, %r13
    sllg	%r3, %r3, 2
    larl	%r14, .LJTI1_0
    agf	%r14, 0(%r3,%r14)
    lgr	%r11, %r2
    lg	%r5, 176(%r15)                  # 8-byte Reload
    lg	%r3, 192(%r15)                  # 8-byte Reload
    lgr	%r2, %r8
    br	%r14
.LBB1_27:                               # %bb.delimiter
                                        #   in Loop: Header=BB1_6 Depth=1
    cgije	%r2, 0, .LBB1_29
# %bb.28:                               # %next.193
                                        #   in Loop: Header=BB1_6 Depth=1
    lhi	%r2, 0
    stc	%r2, 0(%r4,%r7)
    la	%r7, 1(%r7)
.LBB1_29:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_6 Depth=1
    lg	%r14, 184(%r15)                 # 8-byte Reload
    lg	%r8, 200(%r15)                  # 8-byte Reload
    lhi	%r12, 1
    ahi	%r0, -40
    lghi	%r6, 0
    clijh	%r0, 53, .LBB1_42
# %bb.30:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_6 Depth=1
    llgfr	%r3, %r0
    lghi	%r0, 1
    sllg	%r0, %r0, 0(%r3)
    ng	%r0, 168(%r15)                  # 8-byte Folded Reload
    je	.LBB1_41
# %bb.31:                               #   in Loop: Header=BB1_6 Depth=1
    lghi	%r6, 1
    lhi	%r0, 0
    lg	%r3, 192(%r15)                  # 8-byte Reload
    clgijle	%r3, 95, .LBB1_34
    j	.LBB1_45
.LBB1_32:                               # %bb.string_start
                                        #   in Loop: Header=BB1_6 Depth=1
    lhi	%r0, 1
    lg	%r8, 200(%r15)                  # 8-byte Reload
    cgijlh	%r2, 0, .LBB1_45
# %bb.33:                               # %bb.start_token
                                        #   in Loop: Header=BB1_6 Depth=1
    clgijh	%r3, 95, .LBB1_45
.LBB1_34:                               # %next.131
                                        #   in Loop: Header=BB1_6 Depth=1
    lgr	%r13, %r3
    sllg	%r3, %r3, 1
    stc	%r7, 0(%r5,%r3)
    lr	%r2, %r7
    srl	%r2, 8
    stc	%r2, 1(%r5,%r3)
    la	%r3, 1(%r13)
    cijlh	%r0, 0, .LBB1_4
.LBB1_35:                               # %bb.word_byte
                                        #   in Loop: Header=BB1_6 Depth=1
    stc	%r10, 0(%r4,%r7)
    lhi	%r12, 1
    cgije	%r6, 0, .LBB1_39
# %bb.36:                               # %next.157
                                        #   in Loop: Header=BB1_6 Depth=1
    lhi	%r0, 0
    stc	%r0, 1(%r4,%r7)
    la	%r7, 2(%r7)
    lghi	%r10, 0
    lghi	%r6, 1
.LBB1_37:                               # %bb.advance
                                        #   in Loop: Header=BB1_6 Depth=1
    lghi	%r2, 0
    j	.LBB1_5
.LBB1_38:                               # %bb.string_escape
                                        #   in Loop: Header=BB1_6 Depth=1
    lghi	%r8, 1
    j	.LBB1_10
.LBB1_39:                               #   in Loop: Header=BB1_6 Depth=1
    la	%r7, 1(%r7)
    lghi	%r2, 1
    lghi	%r6, 0
    lghi	%r10, 0
    j	.LBB1_5
.LBB1_40:                               #   in Loop: Header=BB1_6 Depth=1
    lhi	%r0, 0
    lg	%r14, 184(%r15)                 # 8-byte Reload
    lg	%r8, 200(%r15)                  # 8-byte Reload
    clgijle	%r3, 95, .LBB1_34
    j	.LBB1_45
.LBB1_41:                               #   in Loop: Header=BB1_6 Depth=1
    lghi	%r10, 0
    lghi	%r2, 0
    lg	%r3, 192(%r15)                  # 8-byte Reload
    j	.LBB1_5
.LBB1_42:                               #   in Loop: Header=BB1_6 Depth=1
    lghi	%r10, 0
    j	.LBB1_37
.LBB1_43:                               #   in Loop: Header=BB1_6 Depth=1
    lgr	%r11, %r2
    lg	%r5, 176(%r15)                  # 8-byte Reload
    lg	%r3, 192(%r15)                  # 8-byte Reload
    lgr	%r2, %r8
    j	.LBB1_18
.LBB1_44:
    lghi	%r2, 0
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB1_45:
    lghi	%r2, -1
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB1_46:                               # %bb.finish
    lgr	%r8, %r2
    lgr	%r1, %r3
    lghi	%r2, -1
    cije	%r12, 0, .LBB1_1
# %bb.47:                               # %next.204
    cgije	%r8, 0, .LBB1_49
.LBB1_48:                               # %next.206
    lhi	%r0, 0
    stc	%r0, 0(%r4,%r7)
.LBB1_49:                               # %common.ret
    lgr	%r2, %r1
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB1_50:
    lgr	%r1, %r3
    cgijlh	%r8, 0, .LBB1_48
    j	.LBB1_49
.Lfunc_end1:
    .size	asmx_scan_mode, .Lfunc_end1-asmx_scan_mode
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
