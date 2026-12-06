    .file	"<stdin>"
    .text
    .globl	lift_emit                       # -- Begin function lift_emit
    .p2align	1
    .type	lift_emit,@function
lift_emit:                              # @lift_emit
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
    .size	lift_emit, .Lfunc_end0-lift_emit
                                        # -- End function
    .globl	lift_gcc_marker                 # -- Begin function lift_gcc_marker
    .p2align	1
    .type	lift_gcc_marker,@function
lift_gcc_marker:                        # @lift_gcc_marker
# %bb.0:                                # %entry
    lrv	%r0, 0(%r2)
    llgfr	%r0, %r0
    lgr	%r1, %r0
    xilf	%r1, 1111903278
    xilf	%r0, 1162234926
    lgr	%r4, %r3
    xilf	%r4, 1
    xilf	%r3, 2
    ogr	%r3, %r0
    cghi	%r3, 0
    ipm	%r0
    ogr	%r4, %r1
    je	.LBB1_2
# %bb.1:                                # %entry
    afi	%r0, 1879048192
    srl	%r0, 31
    cijlh	%r0, 0, .LBB1_3
.LBB1_2:                                # %next.33
    lb	%r0, 4(%r2)
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jhe	.LBB1_5
.LBB1_3:
    lghi	%r2, 0
.LBB1_4:                                # %common.ret
    br	%r14
.LBB1_5:                                # %bb.digits.preheader
    la	%r1, 8(%r2)
    lghi	%r2, 1
.LBB1_6:                                # %bb.digits
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, -3(%r1)
    cije	%r0, 0, .LBB1_4
# %bb.7:                                # %next.49
                                        #   in Loop: Header=BB1_6 Depth=1
    ahi	%r0, -48
    llcr	%r0, %r0
    cijh	%r0, 9, .LBB1_3
# %bb.8:                                # %bb.digits.1
                                        #   in Loop: Header=BB1_6 Depth=1
    llc	%r0, -2(%r1)
    cije	%r0, 0, .LBB1_4
# %bb.9:                                # %next.49.1
                                        #   in Loop: Header=BB1_6 Depth=1
    ahi	%r0, -48
    llcr	%r0, %r0
    cijh	%r0, 9, .LBB1_3
# %bb.10:                               # %bb.digits.2
                                        #   in Loop: Header=BB1_6 Depth=1
    llc	%r0, -1(%r1)
    cije	%r0, 0, .LBB1_4
# %bb.11:                               # %next.49.2
                                        #   in Loop: Header=BB1_6 Depth=1
    ahi	%r0, -48
    llcr	%r0, %r0
    cijh	%r0, 9, .LBB1_3
# %bb.12:                               # %bb.digits.3
                                        #   in Loop: Header=BB1_6 Depth=1
    llc	%r0, 0(%r1)
    cije	%r0, 0, .LBB1_4
# %bb.13:                               # %next.49.3
                                        #   in Loop: Header=BB1_6 Depth=1
    ahi	%r0, -48
    llcr	%r0, %r0
    la	%r1, 4(%r1)
    cijl	%r0, 10, .LBB1_6
    j	.LBB1_3
.Lfunc_end1:
    .size	lift_gcc_marker, .Lfunc_end1-lift_gcc_marker
                                        # -- End function
    .globl	asmx_lift_native                # -- Begin function asmx_lift_native
    .p2align	1
    .type	asmx_lift_native,@function
asmx_lift_native:                       # @asmx_lift_native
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
    aghi	%r15, -456
    .cfi_def_cfa_offset 616
    stg	%r6, 280(%r15)                  # 8-byte Spill
    lgr	%r10, %r5
    lgr	%r9, %r4
    lgr	%r7, %r3
    stg	%r2, 416(%r15)                  # 8-byte Spill
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB2_235
# %bb.1:                                # %next.66
    lgr	%r6, %r2
    lrvg	%r1, 8(%r10)
    lghi	%r0, 0
    stg	%r1, 440(%r15)                  # 8-byte Spill
    stg	%r0, 9184(%r1)
    lb	%r1, 46(%r10)
    lb	%r2, 47(%r10)
    lb	%r0, 45(%r10)
    lb	%r3, 44(%r10)
    lb	%r4, 40(%r10)
    lb	%r5, 41(%r10)
    lb	%r14, 43(%r10)
    lb	%r13, 42(%r10)
    stg	%r4, 376(%r15)                  # 8-byte Spill
    llgcr	%r4, %r4
    stg	%r5, 368(%r15)                  # 8-byte Spill
    rosbg	%r4, %r5, 48, 55, 8
    stg	%r14, 360(%r15)                 # 8-byte Spill
    rosbg	%r4, %r14, 32, 39, 24
    stg	%r13, 352(%r15)                 # 8-byte Spill
    rosbg	%r4, %r13, 40, 47, 16
    risbg	%r5, %r3, 24, 159, 32
    rosbg	%r5, %r0, 16, 23, 40
    llc	%r0, 72(%r7)
    lr	%r5, %r4
    sllg	%r2, %r2, 56
    rosbg	%r2, %r1, 8, 15, 48
    stg	%r2, 424(%r15)                  # 8-byte Spill
    risbg	%r2, %r0, 56, 190, 0
    chi	%r0, 2
    ipm	%r1
    afi	%r1, -268435456
    chi	%r0, 3
    ipm	%r11
    chi	%r0, 11
    ipm	%r12
    chi	%r0, 14
    ipm	%r13
    stg	%r2, 216(%r15)                  # 8-byte Spill
    cghi	%r2, 4
    lghi	%r2, 2
    je	.LBB2_3
# %bb.2:                                # %next.66
    lghi	%r2, 0
.LBB2_3:                                # %next.66
    lg	%r3, 424(%r15)                  # 8-byte Reload
    stg	%r5, 344(%r15)                  # 8-byte Spill
    ogr	%r3, %r5
    stg	%r3, 424(%r15)                  # 8-byte Spill
    risbg	%r1, %r1, 63, 191, 33
    mvghi	272(%r15), 3                    # 8-byte Folded Spill
    cije	%r0, 16, .LBB2_5
# %bb.4:                                # %next.66
    ogr	%r2, %r1
    stg	%r2, 272(%r15)                  # 8-byte Spill
.LBB2_5:                                # %next.66
    stg	%r1, 384(%r15)                  # 8-byte Spill
    lrvg	%r1, 48(%r10)
    stg	%r1, 320(%r15)                  # 8-byte Spill
    lrvg	%r1, 32(%r10)
    stg	%r1, 224(%r15)                  # 8-byte Spill
    lb	%r1, 73(%r7)
    st	%r1, 288(%r15)                  # 4-byte Spill
    stg	%r7, 312(%r15)                  # 8-byte Spill
    lrvg	%r1, 64(%r7)
    stg	%r1, 328(%r15)                  # 8-byte Spill
    mvghi	160(%r9), 0
    mvghi	168(%r9), 0
    stg	%r9, 448(%r15)                  # 8-byte Spill
    lrvg	%r7, 16(%r9)
    lrvg	%r1, 0(%r10)
    stg	%r1, 240(%r15)                  # 8-byte Spill
    llgfr	%r8, %r0
    lg	%r10, 424(%r15)                 # 8-byte Reload
    cgije	%r7, 0, .LBB2_10
# %bb.6:
    lghi	%r9, 0
.LBB2_7:                                # %next.127
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, asmx_native_word_contract@PLT
    cgije	%r2, 0, .LBB2_234
# %bb.8:                                # %next.134
                                        #   in Loop: Header=BB2_7 Depth=1
    lay	%r3, 8192(%r10)
    lgr	%r2, %r10
    lgr	%r4, %r7
    brasl	%r14, asmx_native_extern_line@PLT
    lgr	%r2, %r10
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB2_234
# %bb.9:                                # %next.148
                                        #   in Loop: Header=BB2_7 Depth=1
    lrvg	%r7, 32(%r7)
    cgijlh	%r7, 0, .LBB2_7
.LBB2_10:                               # %bb.next_line.preheader
    afi	%r11, -268435456
    risbg	%r0, %r11, 63, 191, 33
    afi	%r12, -268435456
    afi	%r13, -268435456
    stg	%r0, 304(%r15)                  # 8-byte Spill
    rosbg	%r0, %r12, 63, 63, 33
    stg	%r0, 336(%r15)                  # 8-byte Spill
    lg	%r1, 448(%r15)                  # 8-byte Reload
    la	%r1, 40(%r1)
    stg	%r1, 232(%r15)                  # 8-byte Spill
    risbg	%r0, %r13, 63, 191, 33
    stg	%r0, 200(%r15)                  # 8-byte Spill
    chi	%r8, 11
    ipm	%r0
    risbg	%r0, %r0, 63, 191, 35
    stg	%r0, 296(%r15)                  # 8-byte Spill
    lghi	%r11, 0
    mvghi	192(%r15), 0                    # 8-byte Folded Spill
    mvghi	208(%r15), 0                    # 8-byte Folded Spill
    lghi	%r12, 0
    mvghi	184(%r15), 0                    # 8-byte Folded Spill
    mvghi	264(%r15), 0                    # 8-byte Folded Spill
    mvghi	248(%r15), 0                    # 8-byte Folded Spill
    stg	%r6, 408(%r15)                  # 8-byte Spill
    stg	%r8, 400(%r15)                  # 8-byte Spill
.LBB2_11:                               # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r7, %r6
    lg	%r2, 416(%r15)                  # 8-byte Reload
    lg	%r13, 440(%r15)                 # 8-byte Reload
    lgr	%r3, %r13
    lg	%r4, 272(%r15)                  # 8-byte Reload
    lg	%r5, 280(%r15)                  # 8-byte Reload
    lg	%r6, 616(%r15)
    brasl	%r14, asmx_host_tokenize@PLT
    cgije	%r2, -1, .LBB2_216
# %bb.12:                               # %bb.next_line
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r2, 0, .LBB2_217
# %bb.13:                               # %next.167
                                        #   in Loop: Header=BB2_11 Depth=1
    stg	%r11, 432(%r15)                 # 8-byte Spill
    lrvg	%r2, 24(%r13)
    lrvg	%r5, 792(%r13)
    lb	%r14, 9191(%r13)
    lb	%r7, 9184(%r13)
    lb	%r9, 9185(%r13)
    lb	%r8, 9186(%r13)
    lgr	%r4, %r10
    lb	%r10, 9190(%r13)
    lb	%r6, 9189(%r13)
    lb	%r11, 9188(%r13)
    lgr	%r3, %r13
    lb	%r13, 9187(%r13)
    lg	%r1, 448(%r15)                  # 8-byte Reload
    stc	%r10, 150(%r1)
    stc	%r6, 149(%r1)
    stc	%r11, 148(%r1)
    stc	%r13, 147(%r1)
    stc	%r8, 146(%r1)
    stc	%r9, 145(%r1)
    stc	%r7, 144(%r1)
    stc	%r14, 151(%r1)
    lghi	%r0, 0
    stg	%r0, 8224(%r4)
    cgije	%r12, 0, .LBB2_16
# %bb.14:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r3, lift_nop@GOT
    lgr	%r13, %r5
    brasl	%r14, asmx_streq@PLT
    lgr	%r5, %r13
    cgijlh	%r13, 1, .LBB2_19
# %bb.15:                               #   in Loop: Header=BB2_11 Depth=1
    risbg	%r0, %r2, 63, 191, 0
    j	.LBB2_20
.LBB2_16:                               # %next.180
                                        #   in Loop: Header=BB2_11 Depth=1
    st	%r14, 292(%r15)                 # 4-byte Spill
    stg	%r2, 392(%r15)                  # 8-byte Spill
    la	%r2, 24(%r3)
    lgr	%r3, %r5
    lg	%r4, 432(%r15)                  # 8-byte Reload
    lgr	%r12, %r5
    brasl	%r14, asmx_native_data_line@PLT
    cgije	%r2, 0, .LBB2_34
# %bb.17:                               # %next.180
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r2, -1, .LBB2_233
# %bb.18:                               # %next.193
                                        #   in Loop: Header=BB2_11 Depth=1
    cghi	%r2, 1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
    lghi	%r12, 0
    lg	%r6, 408(%r15)                  # 8-byte Reload
    lg	%r10, 424(%r15)                 # 8-byte Reload
    j	.LBB2_11
.LBB2_19:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r0, 0
.LBB2_20:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 408(%r15)                 # 8-byte Reload
    lg	%r6, 448(%r15)                  # 8-byte Reload
    lg	%r10, 424(%r15)                 # 8-byte Reload
    lg	%r1, 440(%r15)                  # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
    clgijle	%r12, 3, .LBB2_23
# %bb.21:                               # %bb.sparc_slot
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r12, 5, .LBB2_39
# %bb.22:                               # %bb.sparc_restore
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r1)
    lgr	%r2, %r10
    brasl	%r14, asmx_sparc_restore@PLT
    j	.LBB2_41
.LBB2_23:                               # %next.536
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r12, 1, .LBB2_47
# %bb.24:                               # %bb.mips_slot
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r6, %r13
    cgijlh	%r0, 0, .LBB2_28
# %bb.25:                               # %next.544
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	208(%r15), 0                    # 8-byte Folded Reload
    je	.LBB2_230
# %bb.26:                               # %next.546
                                        #   in Loop: Header=BB2_11 Depth=1
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 192(%r15)          # 8-byte Folded Reload
    lay	%r3, 8192(%r10)
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r4, 24(%r1)
    mvghi	160(%r15), 1
    lgr	%r2, %r10
    lg	%r6, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_mips_o32@PLT
    cgijlh	%r2, 1, .LBB2_231
# %bb.27:                               # %next.566
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
    lgr	%r6, %r13
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB2_230
.LBB2_28:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_11 Depth=1
    cghi	%r12, 2
    lghi	%r7, 1
    lg	%r1, 248(%r15)                  # 8-byte Reload
    jlh	.LBB2_30
# %bb.29:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r7, 2
.LBB2_30:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r9, 0
    jlh	.LBB2_33
# %bb.31:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r1, 0, .LBB2_33
# %bb.32:                               # %next.582
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvg	%r0, 16(%r1)
    lgrl	%r2, lift_void_return@GOT
    cgije	%r0, 6, .LBB2_70
.LBB2_33:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 224(%r15)                  # 8-byte Reload
    j	.LBB2_70
.LBB2_34:                               # %bb.text_line
                                        #   in Loop: Header=BB2_11 Depth=1
    stg	%r12, 256(%r15)                 # 8-byte Spill
    lg	%r1, 400(%r15)                  # 8-byte Reload
    lg	%r0, 184(%r15)                  # 8-byte Reload
    cijlh	%r1, 1, .LBB2_51
# %bb.35:                               # %bb.text_line
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r0, 1, .LBB2_51
# %bb.36:                               # %next.204
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r2, 24(%r1)
    lg	%r3, 256(%r15)                  # 8-byte Reload
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_x86_frame_registers@PLT
    cgije	%r2, 0, .LBB2_232
# %bb.37:                               # %next.213
                                        #   in Loop: Header=BB2_11 Depth=1
    llc	%r0, 175(%r12)
    llc	%r1, 174(%r12)
    llc	%r2, 173(%r12)
    llc	%r3, 168(%r12)
    llc	%r4, 169(%r12)
    llc	%r5, 170(%r12)
    llc	%r14, 171(%r12)
    llc	%r13, 172(%r12)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    lg	%r9, 408(%r15)                  # 8-byte Reload
    lg	%r10, 424(%r15)                 # 8-byte Reload
    lg	%r13, 440(%r15)                 # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
    je	.LBB2_64
.LBB2_38:                               # %bb.x86_setcc
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    la	%r6, 40(%r12)
    stg	%r12, 160(%r15)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_x86_setcc@PLT
    lg	%r0, 384(%r15)                  # 8-byte Reload
    lr	%r13, %r0
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lgr	%r6, %r9
    cgijlh	%r2, 0, .LBB2_76
    j	.LBB2_74
.LBB2_39:                               # %next.592
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r0, 0, .LBB2_43
# %bb.40:                               # %next.594
                                        #   in Loop: Header=BB2_11 Depth=1
    mvc	168(8,%r15), 224(%r15)          # 8-byte Folded Reload
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r1)
    mvghi	160(%r15), 1
    lgr	%r2, %r10
    brasl	%r14, asmx_lower_sparc@PLT
.LBB2_41:                               # %bb.sparc_slot_status
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r6, %r13
    cgijlh	%r2, 1, .LBB2_230
# %bb.42:                               # %next.623
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB2_231
.LBB2_43:                               # %bb.sparc_transfer
                                        #   in Loop: Header=BB2_11 Depth=1
    clgijh	%r12, 5, .LBB2_48
# %bb.44:                               # %bb.sparc_return
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r7, 2
    ltg	%r1, 248(%r15)                  # 8-byte Folded Reload
    lghi	%r9, 0
    je	.LBB2_56
# %bb.45:                               # %next.637
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvg	%r4, 16(%r1)
    lgr	%r6, %r13
    cgijlh	%r4, 6, .LBB2_57
# %bb.46:                               #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r2, lift_void_return@GOT
    j	.LBB2_70
.LBB2_47:                               # %next.540
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r12, 0
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lgr	%r6, %r13
    cgijlh	%r0, 0, .LBB2_11
    j	.LBB2_234
.LBB2_48:                               # %bb.sparc_branch
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r7, 1
    lghi	%r9, 0
    cgijlh	%r12, 7, .LBB2_50
# %bb.49:                               # %next.661
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 232(%r15)                  # 8-byte Reload
    mvghi	0(%r1), 0
.LBB2_50:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lgr	%r6, %r13
    j	.LBB2_70
.LBB2_51:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 400(%r15)                  # 8-byte Reload
    cijlh	%r1, 2, .LBB2_59
# %bb.52:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r0, 1, .LBB2_59
# %bb.53:                               # %next.289
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r2, 24(%r1)
    lg	%r1, 424(%r15)                  # 8-byte Reload
    lay	%r5, 8192(%r1)
    lg	%r3, 256(%r15)                  # 8-byte Reload
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lgr	%r4, %r12
    brasl	%r14, asmx_arm_frame_registers@PLT
    cgije	%r2, 0, .LBB2_232
# %bb.54:                               # %next.300
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r10, 424(%r15)                 # 8-byte Reload
    lay	%r3, 8192(%r10)
    lg	%r13, 440(%r15)                 # 8-byte Reload
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r11, 256(%r15)                 # 8-byte Reload
    lgr	%r5, %r11
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_arm_tls_pointer@PLT
    cgije	%r2, 0, .LBB2_72
# %bb.55:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r6, 408(%r15)                  # 8-byte Reload
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
    j	.LBB2_79
.LBB2_56:                               #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r2, lift_sparc_return@GOT
    lgr	%r6, %r13
    j	.LBB2_70
.LBB2_57:                               # %next.643
                                        #   in Loop: Header=BB2_11 Depth=1
    risbg	%r0, %r4, 0, 190, 0
    cgijlh	%r0, 4, .LBB2_69
# %bb.58:                               # %next.649
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lgr	%r2, %r10
    brasl	%r14, asmx_sparc_float_return@PLT
    lgr	%r2, %r10
    j	.LBB2_70
.LBB2_59:                               # %bb.try_rv32_pointer
                                        #   in Loop: Header=BB2_11 Depth=1
    cghi	%r0, 1
    ipm	%r0
    afi	%r0, 1879048192
    lg	%r1, 336(%r15)                  # 8-byte Reload
                                        # kill: def $r1l killed $r1l killed $r1d def $r1d
    xilf	%r1, 1
    rosbg	%r1, %r0, 63, 63, 33
    lg	%r4, 448(%r15)                  # 8-byte Reload
    cijlh	%r1, 0, .LBB2_61
# %bb.60:                               # %next.318
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r2, 24(%r1)
    lg	%r3, 256(%r15)                  # 8-byte Reload
    lg	%r5, 304(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_frame_registers@PLT
    cgije	%r2, 0, .LBB2_232
.LBB2_61:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lhi	%r13, 0
    cijlh	%r8, 11, .LBB2_73
# %bb.62:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 1                    # 8-byte Folded Reload
    lg	%r6, 408(%r15)                  # 8-byte Reload
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lg	%r10, 424(%r15)                 # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
    jlh	.LBB2_74
# %bb.63:                               # %next.334
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r4, 24(%r1)
    stg	%r12, 160(%r15)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lgr	%r9, %r6
    lg	%r6, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_rv32_pointer@PLT
    lgr	%r6, %r9
    lg	%r8, 400(%r15)                  # 8-byte Reload
    cgijlh	%r2, 0, .LBB2_76
    j	.LBB2_74
.LBB2_64:                               # %next.217
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r8, 256(%r15)                  # 8-byte Reload
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_x86_tls_dynamic@PLT
    cgijlh	%r2, 0, .LBB2_68
# %bb.65:                               # %next.230
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_x86_tls_module@PLT
    cgijlh	%r2, 0, .LBB2_68
# %bb.66:                               # %next.243
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_x86_tls_initial@PLT
    cgijlh	%r2, 0, .LBB2_68
# %bb.67:                               # %next.256
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_x86_tls_pointer@PLT
    cgije	%r2, 0, .LBB2_38
.LBB2_68:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lgr	%r6, %r9
    j	.LBB2_79
.LBB2_69:                               #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r2, lift_sparc_return@GOT
.LBB2_70:                               # %bb.emit
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lgr	%r12, %r9
    stg	%r7, 184(%r15)                  # 8-byte Spill
.LBB2_71:                               # %next.425
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r9, 264(%r15)                  # 8-byte Reload
    jlh	.LBB2_11
    j	.LBB2_234
.LBB2_72:                               # %bb.arm_reservation
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r11
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_arm_reservation@PLT
    lg	%r6, 408(%r15)                  # 8-byte Reload
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
    cgijlh	%r2, 0, .LBB2_79
    j	.LBB2_78
.LBB2_73:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r6, 408(%r15)                  # 8-byte Reload
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lg	%r10, 424(%r15)                 # 8-byte Reload
    lg	%r11, 432(%r15)                 # 8-byte Reload
.LBB2_74:                               # %next.354
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 1                    # 8-byte Folded Reload
    ipm	%r0
    afi	%r0, 1879048192
    lg	%r1, 336(%r15)                  # 8-byte Reload
                                        # kill: def $r1l killed $r1l killed $r1d def $r1d
    xilf	%r1, 1
    rosbg	%r1, %r0, 63, 63, 33
    cijlh	%r1, 0, .LBB2_77
# %bb.75:                               # %next.359
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r4, 24(%r1)
    stg	%r8, 160(%r15)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lgr	%r9, %r6
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_rv_reservation@PLT
    lgr	%r6, %r9
    lg	%r8, 400(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB2_77
.LBB2_76:                               #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 440(%r15)                 # 8-byte Reload
    j	.LBB2_79
.LBB2_77:                               # %bb.pointers
                                        #   in Loop: Header=BB2_11 Depth=1
    chi	%r13, 0
    lg	%r13, 440(%r15)                 # 8-byte Reload
    je	.LBB2_82
.LBB2_78:                               # %bb.arm_symbol
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lgr	%r9, %r6
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_arm_address@PLT
    lgr	%r6, %r9
    lg	%r8, 400(%r15)                  # 8-byte Reload
.LBB2_79:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 392(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB2_85
.LBB2_80:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r2, -1, .LBB2_230
# %bb.81:                               # %next.425
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lghi	%r12, 0
    j	.LBB2_71
.LBB2_82:                               # %next.392
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 392(%r15)                  # 8-byte Reload
    cijlh	%r8, 3, .LBB2_85
# %bb.83:                               # %next.392
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 1                    # 8-byte Folded Reload
    jlh	.LBB2_85
# %bb.84:                               # %next.397
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lgr	%r9, %r6
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_rv_address@PLT
    lg	%r1, 392(%r15)                  # 8-byte Reload
    lgr	%r6, %r9
    lg	%r8, 400(%r15)                  # 8-byte Reload
    cgijlh	%r2, 0, .LBB2_80
.LBB2_85:                               # %bb.labels
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r1
    lgrl	%r3, lift_globl@GOT
    lgr	%r9, %r1
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_87
# %bb.86:                               # %next.440
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r9
    lgrl	%r3, lift_global@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_94
.LBB2_87:                               # %bb.global_label
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	256(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB2_230
# %bb.88:                               # %next.668
                                        #   in Loop: Header=BB2_11 Depth=1
    ltg	%r2, 264(%r15)                  # 8-byte Folded Reload
    je	.LBB2_92
# %bb.89:                               # %next.670
                                        #   in Loop: Header=BB2_11 Depth=1
    l	%r0, 288(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    jne	.LBB2_238
# %bb.90:                               # %next.670
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB2_238
# %bb.91:                               # %next.676
                                        #   in Loop: Header=BB2_11 Depth=1
    brasl	%r14, free@PLT
    mvghi	184(%r15), 0                    # 8-byte Folded Spill
.LBB2_92:                               # %bb.copy_name
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvg	%r9, 32(%r13)
    lgr	%r2, %r9
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB2_237
# %bb.93:                               # %next.685
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r9
    brasl	%r14, strdup@PLT
    lghi	%r12, 0
    stg	%r2, 264(%r15)                  # 8-byte Spill
    lghi	%r9, 0
    cgijlh	%r2, 0, .LBB2_11
    j	.LBB2_234
.LBB2_94:                               # %next.448
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r5, 256(%r15)                  # 8-byte Reload
    cgijlh	%r5, 2, .LBB2_105
# %bb.95:                               # %next.452
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvg	%r1, 32(%r13)
    cli	0(%r1), 58
    jlh	.LBB2_105
# %bb.96:                               # %bb.label
                                        #   in Loop: Header=BB2_11 Depth=1
    ltg	%r3, 184(%r15)                  # 8-byte Folded Reload
    lg	%r2, 392(%r15)                  # 8-byte Reload
    je	.LBB2_130
# %bb.97:                               # %next.692
                                        #   in Loop: Header=BB2_11 Depth=1
    brasl	%r14, lift_gcc_marker@PLT
    lghi	%r12, 0
    cgijlh	%r2, 0, .LBB2_11
# %bb.98:                               # %next.699
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r4, 10
    lg	%r2, 392(%r15)                  # 8-byte Reload
    lgrl	%r3, lift_end@GOT
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB2_153
# %bb.99:                               # %bb.block
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 448(%r15)                 # 8-byte Reload
    cli	48(%r13), 0
    jlh	.LBB2_230
# %bb.100:                              # %next.716
                                        #   in Loop: Header=BB2_11 Depth=1
    mvi	49(%r13), 1
    mvghi	40(%r13), 0
    lg	%r2, 392(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_label@PLT
    cgije	%r2, 0, .LBB2_230
# %bb.101:                              # %next.725
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r10, %r2
    cijh	%r8, 11, .LBB2_104
# %bb.102:                              # %next.725
                                        #   in Loop: Header=BB2_11 Depth=1
    lhi	%r0, 1
    sll	%r0, 0(%r8)
    tmll	%r0, 2060
    je	.LBB2_104
# %bb.103:                              # %next.730
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r13
    lg	%r3, 392(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_reservation_label@PLT
    cgije	%r2, 0, .LBB2_230
.LBB2_104:                              # %bb.emit_block
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 424(%r15)                  # 8-byte Reload
    lay	%r4, 8192(%r2)
    lgrl	%r3, lift_block@GOT
    lgr	%r5, %r10
    lgr	%r10, %r2
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r10
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    mvghi	184(%r15), 1                    # 8-byte Folded Spill
    chi	%r2, -1
    j	.LBB2_71
.LBB2_105:                              # %bb.metadata
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 392(%r15)                  # 8-byte Reload
    cli	0(%r1), 46
    lg	%r0, 184(%r15)                  # 8-byte Reload
    jlh	.LBB2_116
# %bb.106:                              # %next.466
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	216(%r15), 14                   # 8-byte Folded Reload
    jlh	.LBB2_108
# %bb.107:                              # %next.468
                                        #   in Loop: Header=BB2_11 Depth=1
    la	%r2, 24(%r13)
    lgr	%r3, %r5
    lg	%r4, 208(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_mips_o32_reorder@PLT
    stg	%r2, 208(%r15)                  # 8-byte Spill
.LBB2_108:                              # %bb.known_metadata
                                        #   in Loop: Header=BB2_11 Depth=1
    cijlh	%r8, 16, .LBB2_110
# %bb.109:                              # %next.477
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_sparc_metadata@PLT
    lghi	%r12, 0
    cgijlh	%r2, 0, .LBB2_11
.LBB2_110:                              # %bb.general_metadata
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_metadata@PLT
    lghi	%r12, 0
    cgijlh	%r2, 0, .LBB2_11
# %bb.111:                              # %next.487
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    lgrl	%r3, lift_section@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_230
# %bb.112:                              # %next.487
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 2                    # 8-byte Folded Reload
    lg	%r0, 256(%r15)                  # 8-byte Reload
    jlh	.LBB2_230
# %bb.113:                              # %next.487
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r1, 440(%r15)                  # 8-byte Reload
    clgijl	%r0, 2, .LBB2_230
# %bb.114:                              # %next.503
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvg	%r9, 32(%r1)
    lgr	%r2, %r9
    lgrl	%r3, lift_gnu_stack@GOT
    brasl	%r14, asmx_streq@PLT
    mvghi	184(%r15), 2                    # 8-byte Folded Spill
    cgijlh	%r2, 0, .LBB2_11
# %bb.115:                              # %next.513
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r9
    lgrl	%r3, lift_quoted_stack@GOT
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    j	.LBB2_71
.LBB2_116:                              # %bb.opcode
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r0, 1, .LBB2_230
# %bb.117:                              # %next.849
                                        #   in Loop: Header=BB2_11 Depth=1
    cijle	%r8, 3, .LBB2_122
.LBB2_118:                              # %bb.registers
                                        #   in Loop: Header=BB2_11 Depth=1
    lr	%r0, %r8
    ahi	%r0, -1
    clijh	%r0, 15, .LBB2_154
# %bb.119:                              # %bb.registers
                                        #   in Loop: Header=BB2_11 Depth=1
    llgfr	%r0, %r0
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI2_0
    agf	%r2, 0(%r1,%r2)
    br	%r2
.LBB2_120:                              # %bb.maybe_rv_float
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r6, %r8
    brasl	%r14, asmx_lower_rv_atomic@PLT
    cgije	%r2, 0, .LBB2_177
.LBB2_121:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r2
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_158
.LBB2_122:                              # %next.853
                                        #   in Loop: Header=BB2_11 Depth=1
    la	%r3, 24(%r13)
    stg	%r10, 160(%r15)
    lgr	%r7, %r6
    lgr	%r2, %r6
    lgr	%r4, %r5
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lift_tail@PLT
    cghi	%r2, 0
    jl	.LBB2_216
# %bb.123:                              # %next.870
                                        #   in Loop: Header=BB2_11 Depth=1
    mvghi	184(%r15), 2                    # 8-byte Folded Spill
    lghi	%r12, 0
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lgr	%r6, %r7
    jlh	.LBB2_11
# %bb.124:                              # %next.872
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lg	%r1, 440(%r15)                  # 8-byte Reload
    lg	%r4, 256(%r15)                  # 8-byte Reload
    cijlh	%r8, 1, .LBB2_128
# %bb.125:                              # %next.876
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    cli	0(%r2), 106
    jlh	.LBB2_128
# %bb.126:                              # %next.882
                                        #   in Loop: Header=BB2_11 Depth=1
    cli	48(%r12), 0
    jlh	.LBB2_230
# %bb.127:                              # %next.886
                                        #   in Loop: Header=BB2_11 Depth=1
    mvi	49(%r12), 1
.LBB2_128:                              # %bb.stack
                                        #   in Loop: Header=BB2_11 Depth=1
    la	%r3, 24(%r1)
    stg	%r10, 160(%r15)
    lgr	%r2, %r6
    lgr	%r5, %r8
    lgr	%r6, %r12
    brasl	%r14, asmx_lift_stack@PLT
    cgije	%r2, 0, .LBB2_149
# %bb.129:                              # %bb.stack
                                        #   in Loop: Header=BB2_11 Depth=1
    mvghi	184(%r15), 1                    # 8-byte Folded Spill
    lghi	%r12, 0
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lgr	%r6, %r7
    cgijlh	%r2, -1, .LBB2_11
    j	.LBB2_234
.LBB2_130:                              # %bb.function_entry
                                        #   in Loop: Header=BB2_11 Depth=1
    ltg	%r13, 264(%r15)                 # 8-byte Folded Reload
    jlh	.LBB2_135
# %bb.131:                              # %next.756
                                        #   in Loop: Header=BB2_11 Depth=1
    l	%r0, 288(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    jne	.LBB2_133
# %bb.132:                              # %next.758
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    lg	%r3, 448(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_get_native_signature@PLT
    cgije	%r2, 0, .LBB2_237
.LBB2_133:                              # %bb.implicit_entry
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 392(%r15)                 # 8-byte Reload
    lgr	%r2, %r13
    brasl	%r14, asmx_is_identifier@PLT
    lghi	%r9, 0
    cgije	%r2, 0, .LBB2_234
# %bb.134:                              # %next.770
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r13
    brasl	%r14, strdup@PLT
    ltgr	%r13, %r2
    je	.LBB2_234
.LBB2_135:                              # %bb.match_entry
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 392(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_239
# %bb.136:                              # %next.782
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r9, %r13
    lgr	%r2, %r13
    lg	%r12, 448(%r15)                 # 8-byte Reload
    lgr	%r3, %r12
    brasl	%r14, asmx_get_native_signature@PLT
    stg	%r2, 248(%r15)                  # 8-byte Spill
    cgije	%r2, 0, .LBB2_143
# %bb.137:                              # %next.789
                                        #   in Loop: Header=BB2_11 Depth=1
    llc	%r0, 15(%r2)
    lgr	%r7, %r2
    llc	%r1, 14(%r2)
    llc	%r2, 13(%r2)
    llc	%r3, 8(%r7)
    llc	%r4, 9(%r7)
    llc	%r5, 10(%r7)
    llc	%r14, 11(%r7)
    llc	%r13, 12(%r7)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.138:                              # %next.793
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, asmx_native_word_contract@PLT
    cgije	%r2, 0, .LBB2_234
# %bb.139:                              # %next.800
                                        #   in Loop: Header=BB2_11 Depth=1
    llihh	%r0, 256
    stg	%r0, 8(%r7)
    lrvg	%r1, 8(%r12)
    lay	%r0, -1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 8(%r12)
    srl	%r0, 24
    stc	%r14, 15(%r12)
    stc	%r5, 14(%r12)
    stc	%r4, 13(%r12)
    stc	%r3, 12(%r12)
    stc	%r0, 11(%r12)
    stc	%r2, 10(%r12)
    stc	%r1, 9(%r12)
    lrvg	%r13, 0(%r7)
    lrvg	%r0, 16(%r7)
    j	.LBB2_144
.LBB2_140:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_11 Depth=1
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 192(%r15)          # 8-byte Folded Reload
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    mvghi	160(%r15), 0
    lgr	%r2, %r10
    lg	%r6, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_mips_o32@PLT
    lgr	%r7, %r2
    cgije	%r2, 3, .LBB2_185
# %bb.141:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_11 Depth=1
    mvghi	184(%r15), 1                    # 8-byte Folded Spill
    lghi	%r12, 2
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lg	%r6, 408(%r15)                  # 8-byte Reload
    cgije	%r7, 4, .LBB2_11
    j	.LBB2_158
.LBB2_142:                              # %bb.arm
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r13, %r6
    lg	%r6, 400(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_arm32@PLT
    j	.LBB2_156
.LBB2_143:                              # %bb.positional_arity
                                        #   in Loop: Header=BB2_11 Depth=1
    l	%r0, 288(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    lghi	%r0, 0
    lg	%r13, 328(%r15)                 # 8-byte Reload
    je	.LBB2_234
.LBB2_144:                              # %bb.function_header
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r6
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 152(%r12)
    srl	%r0, 24
    stc	%r14, 159(%r12)
    stc	%r5, 158(%r12)
    stc	%r4, 157(%r12)
    stc	%r3, 156(%r12)
    stc	%r0, 155(%r12)
    stc	%r2, 154(%r12)
    stc	%r1, 153(%r12)
    lgr	%r2, %r12
    brasl	%r14, asmx_reset_native_stack@PLT
    cghsi	216(%r15), 14                   # 8-byte Folded Reload
    jlh	.LBB2_146
# %bb.145:                              # %next.822
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r6, 248(%r15)                  # 8-byte Reload
    lgr	%r2, %r6
    brasl	%r14, asmx_mips_o32_pointer_mask@PLT
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgr	%r12, %r9
    j	.LBB2_148
.LBB2_146:                              # %bb.rv32_header
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r12, %r9
    lg	%r6, 248(%r15)                  # 8-byte Reload
    cijlh	%r8, 11, .LBB2_148
# %bb.147:                              # %next.827
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r6
    brasl	%r14, asmx_rv32_pointer_mask@PLT
    lg	%r6, 248(%r15)                  # 8-byte Reload
    stg	%r2, 192(%r15)                  # 8-byte Spill
.LBB2_148:                              # %bb.write_header
                                        #   in Loop: Header=BB2_11 Depth=1
    stg	%r10, 160(%r15)
    lgr	%r2, %r7
    lgr	%r3, %r12
    lgr	%r4, %r8
    stg	%r13, 328(%r15)                 # 8-byte Spill
    lgr	%r5, %r13
    brasl	%r14, asmx_native_header@PLT
    lgr	%r6, %r7
    mvghi	184(%r15), 1                    # 8-byte Folded Spill
    lgr	%r9, %r12
    lghi	%r12, 0
    stg	%r9, 264(%r15)                  # 8-byte Spill
    cije	%r2, 0, .LBB2_11
    j	.LBB2_234
.LBB2_149:                              # %next.907
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 440(%r15)                 # 8-byte Reload
    lgr	%r6, %r7
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lg	%r1, 392(%r15)                  # 8-byte Reload
    cijlh	%r8, 1, .LBB2_170
.LBB2_150:                              # %bb.x86_registers
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r9, %r6
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r8, %r5
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_x86_division@PLT
    cgijlh	%r2, 0, .LBB2_152
# %bb.151:                              # %next.959
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    la	%r6, 40(%r12)
    lgr	%r2, %r10
    lgr	%r5, %r8
    brasl	%r14, asmx_lower_x86_atomic@PLT
    cgije	%r2, 0, .LBB2_202
.LBB2_152:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r2
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lgr	%r6, %r9
    j	.LBB2_158
.LBB2_153:                              # %next.708
                                        #   in Loop: Header=BB2_11 Depth=1
    cghsi	184(%r15), 2                    # 8-byte Folded Reload
    mvghi	184(%r15), 2                    # 8-byte Folded Spill
    lg	%r9, 264(%r15)                  # 8-byte Reload
    je	.LBB2_11
    j	.LBB2_234
.LBB2_154:                              # %bb.other
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r13, %r6
    lg	%r6, 400(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_other@PLT
    j	.LBB2_156
.LBB2_155:                              # %bb.i386
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    mvc	160(8,%r15), 232(%r15)          # 8-byte Folded Reload
    lgr	%r2, %r10
    lgr	%r13, %r6
    lg	%r6, 328(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_i386@PLT
.LBB2_156:                              # %bb.status
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r6, %r13
    lg	%r8, 400(%r15)                  # 8-byte Reload
.LBB2_157:                              # %bb.status
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r2
.LBB2_158:                              # %bb.status
                                        #   in Loop: Header=BB2_11 Depth=1
    cgije	%r7, 2, .LBB2_160
# %bb.159:                              # %bb.status
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r9, 0
    lgr	%r2, %r10
    cgijlh	%r7, 0, .LBB2_70
    j	.LBB2_230
.LBB2_160:                              # %next.1217
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lg	%r12, 448(%r15)                 # 8-byte Reload
    llc	%r0, 31(%r12)
    llc	%r1, 30(%r12)
    llc	%r2, 29(%r12)
    llc	%r3, 24(%r12)
    llc	%r4, 25(%r12)
    llc	%r5, 26(%r12)
    llc	%r14, 27(%r12)
    llc	%r13, 28(%r12)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.161:                              # %next.1221
                                        #   in Loop: Header=BB2_11 Depth=1
    cli	50(%r12), 0
    lg	%r1, 248(%r15)                  # 8-byte Reload
    je	.LBB2_234
# %bb.162:                              # %next.1225
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r7, 2
    cgije	%r1, 0, .LBB2_182
# %bb.163:                              # %next.1229
                                        #   in Loop: Header=BB2_11 Depth=1
    llgc	%r0, 16(%r1)
    lgr	%r5, %r1
    llgc	%r1, 17(%r1)
    llgc	%r2, 20(%r5)
    llc	%r3, 19(%r5)
    llgc	%r4, 18(%r5)
    sllg	%r1, %r1, 8
    sllg	%r2, %r2, 32
    sll	%r3, 24
    rosbg	%r1, %r4, 0, 47, 16
    lr	%r2, %r3
    llgc	%r3, 21(%r5)
    llgc	%r4, 22(%r5)
    ogr	%r2, %r1
    lgb	%r1, 23(%r5)
    sllg	%r9, %r3, 40
    rosbg	%r9, %r4, 0, 15, 48
    ogr	%r9, %r2
    rosbg	%r9, %r1, 0, 7, 56
    ogr	%r9, %r0
    cgijlh	%r9, 6, .LBB2_165
# %bb.164:                              #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r2, lift_void_return@GOT
    j	.LBB2_183
.LBB2_165:                              # %next.1235
                                        #   in Loop: Header=BB2_11 Depth=1
    cijlh	%r8, 11, .LBB2_180
# %bb.166:                              # %next.1235
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r9, 1, .LBB2_180
# %bb.167:                              #   in Loop: Header=BB2_11 Depth=1
    lgrl	%r2, lift_rv32_return@GOT
    j	.LBB2_183
.LBB2_168:                              # %bb.sparc_registers
                                        #   in Loop: Header=BB2_11 Depth=1
    mvc	168(8,%r15), 224(%r15)          # 8-byte Folded Reload
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    mvghi	160(%r15), 0
    lgr	%r2, %r10
    lgr	%r6, %r12
    brasl	%r14, asmx_lower_sparc@PLT
    lgr	%r7, %r2
    clgijl	%r2, 3, .LBB2_196
# %bb.169:                              # %next.1204
                                        #   in Loop: Header=BB2_11 Depth=1
    la	%r9, 1(%r7)
    mvghi	184(%r15), 1                    # 8-byte Folded Spill
    clgfi	%r7, 4
    lgr	%r2, %r10
    lgr	%r12, %r9
    lghi	%r7, 1
    lg	%r6, 408(%r15)                  # 8-byte Reload
    jle	.LBB2_11
    j	.LBB2_70
.LBB2_170:                              # %next.909
                                        #   in Loop: Header=BB2_11 Depth=1
    lb	%r0, 0(%r1)
    cijlh	%r8, 2, .LBB2_186
# %bb.171:                              # %bb.arm_control
                                        #   in Loop: Header=BB2_11 Depth=1
    llcr	%r0, %r0
    cije	%r0, 98, .LBB2_188
# %bb.172:                              # %switch.early.test
                                        #   in Loop: Header=BB2_11 Depth=1
    lrvh	%r0, 0(%r1)
    llhr	%r0, %r0
    chi	%r0, 25187
    je	.LBB2_188
# %bb.173:                              # %switch.early.test
                                        #   in Loop: Header=BB2_11 Depth=1
    chi	%r0, 25204
    je	.LBB2_188
.LBB2_174:                              # %next.1018
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lg	%r2, 320(%r15)                  # 8-byte Reload
    lgr	%r9, %r5
    brasl	%r14, asmx_lower_arm_packed@PLT
    cgije	%r2, 0, .LBB2_190
# %bb.175:                              #   in Loop: Header=BB2_11 Depth=1
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lg	%r13, 264(%r15)                 # 8-byte Reload
.LBB2_176:                              # %bb.packed_operation
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 320(%r15)                  # 8-byte Reload
    lgr	%r3, %r6
    brasl	%r14, fputs@PLT
    lghi	%r12, 0
    stg	%r13, 264(%r15)                 # 8-byte Spill
    lgr	%r9, %r13
    cijlh	%r2, -1, .LBB2_11
    j	.LBB2_234
.LBB2_177:                              # %next.1075
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r12, 264(%r15)                 # 8-byte Reload
    cijlh	%r8, 3, .LBB2_193
# %bb.178:                              # %next.1079
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_rv_float@PLT
    cgije	%r2, 0, .LBB2_193
# %bb.179:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r2
    stg	%r12, 264(%r15)                 # 8-byte Spill
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_158
.LBB2_180:                              # %next.1242
                                        #   in Loop: Header=BB2_11 Depth=1
    tmll	%r0, 6
    jh	.LBB2_197
# %bb.181:                              # %next.1242
                                        #   in Loop: Header=BB2_11 Depth=1
    clgijhe	%r9, 7, .LBB2_197
.LBB2_182:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
.LBB2_183:                              # %bb.emit
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r9, 296(%r15)                  # 8-byte Reload
.LBB2_184:                              # %bb.emit
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r11, 432(%r15)                 # 8-byte Reload
    j	.LBB2_70
.LBB2_185:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
    lgr	%r9, %r7
    lghi	%r7, 1
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_70
.LBB2_186:                              # %bb.control_check
                                        #   in Loop: Header=BB2_11 Depth=1
    llcr	%r1, %r0
    ahi	%r1, -98
    clijh	%r1, 8, .LBB2_118
# %bb.187:                              # %bb.control_check
                                        #   in Loop: Header=BB2_11 Depth=1
    lhi	%r0, 1
    sll	%r0, 0(%r1)
    tmll	%r0, 259
    je	.LBB2_118
.LBB2_188:                              # %next.939
                                        #   in Loop: Header=BB2_11 Depth=1
    cli	48(%r12), 0
    jlh	.LBB2_230
# %bb.189:                              # %next.943
                                        #   in Loop: Header=BB2_11 Depth=1
    mvi	49(%r12), 1
    j	.LBB2_118
.LBB2_190:                              # %next.1029
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r9
    brasl	%r14, asmx_lower_arm_atomic@PLT
    cgijlh	%r2, 0, .LBB2_157
# %bb.191:                              # %next.1040
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r9
    brasl	%r14, asmx_lower_arm_flags@PLT
    cgijlh	%r2, 0, .LBB2_157
# %bb.192:                              # %next.1051
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lg	%r13, 440(%r15)                 # 8-byte Reload
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r9
    brasl	%r14, asmx_lower_arm_float@PLT
    lg	%r12, 264(%r15)                 # 8-byte Reload
    cgijlh	%r2, 0, .LBB2_121
.LBB2_193:                              # %bb.integer_risc
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lg	%r9, 256(%r15)                  # 8-byte Reload
    lgr	%r5, %r9
    lgr	%r6, %r8
    brasl	%r14, asmx_lower_data_address@PLT
    stg	%r12, 264(%r15)                 # 8-byte Spill
    cgijlh	%r2, 0, .LBB2_195
# %bb.194:                              # %next.1103
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lgr	%r2, %r10
    lgr	%r5, %r9
    lg	%r6, 400(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_risc_integer@PLT
    cgije	%r2, 0, .LBB2_213
.LBB2_195:                              #   in Loop: Header=BB2_11 Depth=1
    lgr	%r7, %r2
.LBB2_196:                              #   in Loop: Header=BB2_11 Depth=1
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_158
.LBB2_197:                              # %bb.typed_result
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r3, 0
    lgr	%r2, %r8
    lgr	%r4, %r9
    brasl	%r14, asmx_native_fp_register@PLT
    lgr	%r10, %r2
    cijlh	%r8, 1, .LBB2_204
# %bb.198:                              # %bb.x86_result
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 424(%r15)                 # 8-byte Reload
    lgr	%r2, %r13
    cgije	%r9, 4, .LBB2_207
# %bb.199:                              # %next.1299
                                        #   in Loop: Header=BB2_11 Depth=1
    clgfi	%r9, 6
    lghi	%r9, 2
    jh	.LBB2_201
# %bb.200:                              # %next.1299
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r9, 0
.LBB2_201:                              # %next.1299
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r2, 0
    brasl	%r14, asmx_x86_packed_name@PLT
    lg	%r13, 424(%r15)                 # 8-byte Reload
    lay	%r3, 8192(%r13)
    lgr	%r4, %r2
    lgr	%r2, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_x86_sync_low@PLT
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_207
.LBB2_202:                              # %next.972
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    lg	%r2, 320(%r15)                  # 8-byte Reload
    lgr	%r5, %r8
    brasl	%r14, asmx_lower_x86_packed@PLT
    cgije	%r2, 0, .LBB2_208
# %bb.203:                              #   in Loop: Header=BB2_11 Depth=1
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lg	%r13, 264(%r15)                 # 8-byte Reload
    lgr	%r6, %r9
    j	.LBB2_176
.LBB2_204:                              # %next.1262
                                        #   in Loop: Header=BB2_11 Depth=1
    cijlh	%r8, 2, .LBB2_210
# %bb.205:                              # %next.1262
                                        #   in Loop: Header=BB2_11 Depth=1
    clgijle	%r9, 6, .LBB2_210
# %bb.206:                              # %bb.arm_result
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r13, 424(%r15)                 # 8-byte Reload
    lay	%r3, 8192(%r13)
    lghi	%r5, 0
    lgr	%r2, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_arm_vector_low@PLT
.LBB2_207:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r4, 8192(%r13)
    lgrl	%r3, lift_typed_return@GOT
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lg	%r9, 296(%r15)                  # 8-byte Reload
    lgr	%r10, %r13
    j	.LBB2_184
.LBB2_208:                              # %next.983
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    la	%r4, 24(%r13)
    la	%r6, 40(%r12)
    lgr	%r2, %r10
    lgr	%r5, %r8
    brasl	%r14, asmx_lower_x86_float@PLT
    cgijlh	%r2, 0, .LBB2_152
# %bb.209:                              # %next.996
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r4, 24(%r1)
    lg	%r1, 448(%r15)                  # 8-byte Reload
    la	%r6, 40(%r1)
    lgr	%r2, %r10
    lg	%r5, 256(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lower_x86_full@PLT
    j	.LBB2_152
.LBB2_210:                              # %next.1267
                                        #   in Loop: Header=BB2_11 Depth=1
    cijlh	%r8, 3, .LBB2_214
# %bb.211:                              # %next.1267
                                        #   in Loop: Header=BB2_11 Depth=1
    cgijlh	%r9, 4, .LBB2_214
# %bb.212:                              # %bb.boxed_return
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 424(%r15)                  # 8-byte Reload
    lay	%r3, 8192(%r2)
    lgr	%r4, %r10
    lgr	%r10, %r2
    brasl	%r14, asmx_rv_return_float@PLT
    j	.LBB2_215
.LBB2_213:                              # %next.1116
                                        #   in Loop: Header=BB2_11 Depth=1
    lay	%r3, 8192(%r10)
    lg	%r1, 440(%r15)                  # 8-byte Reload
    la	%r4, 24(%r1)
    lgr	%r2, %r10
    lgr	%r5, %r9
    lg	%r8, 400(%r15)                  # 8-byte Reload
    lgr	%r6, %r8
    brasl	%r14, asmx_lower_risc_full@PLT
    j	.LBB2_121
.LBB2_214:                              # %next.1276
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r2, 424(%r15)                  # 8-byte Reload
    lay	%r4, 8192(%r2)
    lgrl	%r3, lift_typed_return@GOT
    lgr	%r5, %r10
    lgr	%r10, %r2
    brasl	%r14, asmx_render@PLT
.LBB2_215:                              # %bb.emit
                                        #   in Loop: Header=BB2_11 Depth=1
    lgr	%r2, %r10
    lg	%r9, 296(%r15)                  # 8-byte Reload
    lg	%r6, 408(%r15)                  # 8-byte Reload
    j	.LBB2_184
.LBB2_216:
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lgr	%r6, %r7
    j	.LBB2_234
.LBB2_217:                              # %bb.done
    lgr	%r6, %r7
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lg	%r11, 448(%r15)                 # 8-byte Reload
    llc	%r1, 176(%r11)
    llc	%r0, 177(%r11)
    llc	%r2, 183(%r11)
    llc	%r3, 178(%r11)
    llc	%r4, 179(%r11)
    or	%r0, %r1
    llc	%r1, 180(%r11)
    or	%r0, %r3
    llc	%r3, 181(%r11)
    or	%r0, %r4
    llc	%r4, 182(%r11)
    or	%r0, %r1
    llc	%r1, 190(%r11)
    or	%r0, %r3
    llc	%r3, 184(%r11)
    or	%r0, %r4
    llc	%r4, 185(%r11)
    or	%r0, %r2
    llc	%r2, 186(%r11)
    or	%r0, %r3
    llc	%r3, 187(%r11)
    or	%r0, %r4
    llc	%r4, 188(%r11)
    or	%r0, %r2
    llc	%r2, 189(%r11)
    or	%r0, %r3
    llc	%r3, 191(%r11)
    or	%r0, %r4
    or	%r0, %r2
    or	%r0, %r1
    or	%r0, %r3
    jl	.LBB2_234
# %bb.218:                              # %next.1349
    llc	%r0, 167(%r11)
    llc	%r1, 166(%r11)
    llc	%r2, 165(%r11)
    llc	%r3, 160(%r11)
    llc	%r4, 161(%r11)
    llc	%r5, 162(%r11)
    llc	%r14, 163(%r11)
    llc	%r13, 164(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.219:                              # %next.1353
    llc	%r0, 175(%r11)
    llc	%r1, 174(%r11)
    llc	%r2, 173(%r11)
    llc	%r3, 168(%r11)
    llc	%r4, 169(%r11)
    llc	%r5, 170(%r11)
    llc	%r14, 171(%r11)
    llc	%r13, 172(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.220:                              # %next.1357
    llc	%r0, 95(%r11)
    llc	%r1, 94(%r11)
    llc	%r2, 93(%r11)
    llc	%r3, 88(%r11)
    llc	%r4, 89(%r11)
    llc	%r5, 90(%r11)
    llc	%r14, 91(%r11)
    llc	%r13, 92(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.221:                              # %next.1361
    llc	%r1, 64(%r11)
    llc	%r0, 65(%r11)
    llc	%r2, 71(%r11)
    llc	%r3, 66(%r11)
    llc	%r4, 67(%r11)
    or	%r0, %r1
    llc	%r1, 68(%r11)
    or	%r0, %r3
    llc	%r3, 69(%r11)
    or	%r0, %r4
    llc	%r4, 70(%r11)
    or	%r0, %r1
    llc	%r1, 78(%r11)
    or	%r0, %r3
    llc	%r3, 72(%r11)
    or	%r0, %r4
    llc	%r4, 73(%r11)
    or	%r0, %r2
    llc	%r2, 74(%r11)
    or	%r0, %r3
    llc	%r3, 75(%r11)
    or	%r0, %r4
    llc	%r4, 76(%r11)
    or	%r0, %r2
    llc	%r2, 77(%r11)
    or	%r0, %r3
    llc	%r3, 79(%r11)
    or	%r0, %r4
    or	%r0, %r2
    or	%r0, %r1
    or	%r0, %r3
    jl	.LBB2_234
# %bb.222:                              # %next.1361
    cgijlh	%r12, 0, .LBB2_234
# %bb.223:                              # %next.1361
    cghsi	184(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB2_234
# %bb.224:                              # %next.1376
    llc	%r0, 15(%r11)
    llc	%r1, 14(%r11)
    llc	%r2, 13(%r11)
    llc	%r3, 8(%r11)
    llc	%r4, 9(%r11)
    llc	%r5, 10(%r11)
    llc	%r14, 11(%r11)
    llc	%r13, 12(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_234
# %bb.225:                              # %next.1380
    lrvg	%r1, 16(%r11)
    lg	%r2, 312(%r15)                  # 8-byte Reload
    lg	%r4, 400(%r15)                  # 8-byte Reload
    cgije	%r1, 0, .LBB2_228
.LBB2_226:                              # %next.1384
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r0, 8(%r1)
    cgije	%r0, 3, .LBB2_229
# %bb.227:                              # %next.1390
                                        #   in Loop: Header=BB2_226 Depth=1
    lrvg	%r1, 32(%r1)
    cgijlh	%r1, 0, .LBB2_226
.LBB2_228:                              # %bb.verify
    lrvg	%r3, 16(%r2)
    lrvg	%r5, 96(%r2)
    aghi	%r10, 8256
    mvc	168(8,%r15), 240(%r15)          # 8-byte Folded Reload
    mvc	160(8,%r15), 280(%r15)          # 8-byte Folded Reload
    lg	%r2, 416(%r15)                  # 8-byte Reload
    lgr	%r6, %r10
    brasl	%r14, asmx_verify_native@PLT
    cije	%r2, 0, .LBB2_240
.LBB2_229:
    lgr	%r6, %r7
    j	.LBB2_234
.LBB2_230:
    lg	%r9, 264(%r15)                  # 8-byte Reload
    j	.LBB2_234
.LBB2_231:
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lgr	%r6, %r13
    j	.LBB2_234
.LBB2_232:                              # %bb.unsaved_register
    lg	%r12, 424(%r15)                 # 8-byte Reload
    stcy	%r7, 8192(%r12)
    stcy	%r9, 8193(%r12)
    stcy	%r8, 8194(%r12)
    stcy	%r13, 8195(%r12)
    stcy	%r11, 8196(%r12)
    stcy	%r6, 8197(%r12)
    lgrl	%r3, lift_unsaved@GOT
    stcy	%r10, 8198(%r12)
    lay	%r4, 8192(%r12)
    lghi	%r5, 0
    l	%r0, 292(%r15)                  # 4-byte Reload
    stcy	%r0, 8199(%r12)
    lgr	%r2, %r12
    brasl	%r14, asmx_render@PLT
    lg	%r1, 344(%r15)                  # 8-byte Reload
    srlg	%r0, %r1, 32
    srlg	%r1, %r1, 40
    srlg	%r2, %r12, 48
    srlg	%r3, %r12, 56
    lg	%r4, 240(%r15)                  # 8-byte Reload
    stc	%r3, 159(%r4)
    stc	%r2, 158(%r4)
    stc	%r1, 157(%r4)
    stc	%r0, 156(%r4)
    lg	%r0, 360(%r15)                  # 8-byte Reload
    stc	%r0, 155(%r4)
    lg	%r0, 352(%r15)                  # 8-byte Reload
    stc	%r0, 154(%r4)
    lg	%r0, 368(%r15)                  # 8-byte Reload
    stc	%r0, 153(%r4)
    lg	%r0, 376(%r15)                  # 8-byte Reload
    stc	%r0, 152(%r4)
.LBB2_233:                              # %bb.release
    lg	%r9, 264(%r15)                  # 8-byte Reload
    lg	%r6, 408(%r15)                  # 8-byte Reload
.LBB2_234:                              # %bb.release
    lg	%r13, 448(%r15)                 # 8-byte Reload
    lgr	%r2, %r13
    brasl	%r14, asmx_clear_x86_tls@PLT
    lgr	%r2, %r13
    brasl	%r14, asmx_clear_reservation@PLT
    lgr	%r2, %r13
    brasl	%r14, asmx_clear_addresses@PLT
    lgr	%r2, %r9
    brasl	%r14, free@PLT
    lgr	%r2, %r6
    brasl	%r14, fclose@PLT
.LBB2_235:                              # %common.ret
    lghi	%r6, 0
.LBB2_236:                              # %common.ret
    lgr	%r2, %r6
    lmg	%r6, %r15, 504(%r15)
    br	%r14
.LBB2_237:
    lghi	%r9, 0
    j	.LBB2_234
.LBB2_238:
    lgr	%r9, %r2
    j	.LBB2_234
.LBB2_239:
    lgr	%r9, %r13
    j	.LBB2_234
.LBB2_240:                              # %next.1415
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r6, %r7
    lgr	%r2, %r7
    brasl	%r14, fseek@PLT
    cijlh	%r2, 0, .LBB2_234
# %bb.241:                              # %next.1422
    lgr	%r2, %r9
    brasl	%r14, free@PLT
    j	.LBB2_236
.Lfunc_end2:
    .size	asmx_lift_native, .Lfunc_end2-asmx_lift_native
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_150-.LJTI2_0
    .long	.LBB2_174-.LJTI2_0
    .long	.LBB2_120-.LJTI2_0
    .long	.LBB2_142-.LJTI2_0
    .long	.LBB2_142-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_155-.LJTI2_0
    .long	.LBB2_120-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_154-.LJTI2_0
    .long	.LBB2_140-.LJTI2_0
    .long	.LBB2_140-.LJTI2_0
    .long	.LBB2_168-.LJTI2_0
                                        # -- End function
    .type	lift_globl,@object              # @lift_globl
    .globl	lift_globl
lift_globl:
    .asciz	".globl"
    .size	lift_globl, 7

    .type	lift_global,@object             # @lift_global
    .globl	lift_global
lift_global:
    .asciz	".global"
    .size	lift_global, 8

    .type	lift_end,@object                # @lift_end
    .globl	lift_end
lift_end:
    .asciz	".Lfunc_end"
    .size	lift_end, 11

    .type	lift_section,@object            # @lift_section
    .globl	lift_section
lift_section:
    .asciz	".section"
    .size	lift_section, 9

    .type	lift_gnu_stack,@object          # @lift_gnu_stack
    .globl	lift_gnu_stack
lift_gnu_stack:
    .asciz	".note.GNU-stack"
    .size	lift_gnu_stack, 16

    .type	lift_quoted_stack,@object       # @lift_quoted_stack
    .globl	lift_quoted_stack
lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""
    .size	lift_quoted_stack, 18

    .type	lift_nop,@object                # @lift_nop
    .globl	lift_nop
lift_nop:
    .asciz	"nop"
    .size	lift_nop, 4

    .type	lift_block,@object              # @lift_block
    .globl	lift_block
lift_block:
    .asciz	"asmx_bb_#s:\n"
    .size	lift_block, 13

    .type	lift_void_return,@object        # @lift_void_return
    .globl	lift_void_return
lift_void_return:
    .asciz	"    ret\n"
    .size	lift_void_return, 9

    .type	lift_typed_return,@object       # @lift_typed_return
    .globl	lift_typed_return
lift_typed_return:
    .asciz	"    ret #s\n"
    .size	lift_typed_return, 12

    .type	lift_rv32_return,@object        # @lift_rv32_return
    .globl	lift_rv32_return
lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"
    .size	lift_rv32_return, 148

    .type	lift_sparc_return,@object       # @lift_sparc_return
    .globl	lift_sparc_return
lift_sparc_return:
    .asciz	"    ret o0\n"
    .size	lift_sparc_return, 12

    .type	lift_unsaved,@object            # @lift_unsaved
    .globl	lift_unsaved
lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"
    .size	lift_unsaved, 67

    .section	".note.GNU-stack","",@progbits
