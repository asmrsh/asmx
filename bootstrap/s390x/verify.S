    .file	"<stdin>"
    .text
    .globl	append_host_pointer             # -- Begin function append_host_pointer
    .p2align	1
    .type	append_host_pointer,@function
append_host_pointer:                    # @append_host_pointer
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    lgr	%r14, %r4
    clgijh	%r4, 1, .LBB0_2
# %bb.1:                                # %entry
    lghi	%r14, 1
.LBB0_2:                                # %entry
    risbg	%r0, %r14, 62, 191, 0
    lghi	%r1, 0
    clgijl	%r4, 4, .LBB0_14
# %bb.3:                                # %entry.new
    nill	%r14, 65532
    lgr	%r13, %r4
    aghi	%r13, -1
    j	.LBB0_5
.LBB0_4:                                # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lr	%r12, %r3
    srl	%r12, 24
    stc	%r12, 0(%r2,%r11)
    srlg	%r3, %r3, 32
    la	%r1, 4(%r1)
    lay	%r13, -4(%r13)
    cgrje	%r1, %r14, .LBB0_13
.LBB0_5:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r12, %r1
    xihf	%r12, 4294967295
    lgr	%r10, %r12
    xilf	%r10, 4294967294
    agr	%r10, %r4
    lgr	%r11, %r12
    xilf	%r11, 4294967293
    agr	%r11, %r4
    xilf	%r12, 4294967292
    agr	%r12, %r4
    cghi	%r5, 0
    lgr	%r9, %r1
    je	.LBB0_7
# %bb.6:                                # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lgr	%r9, %r13
.LBB0_7:                                # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    stc	%r3, 0(%r2,%r9)
    la	%r9, 1(%r1)
    je	.LBB0_9
# %bb.8:                                # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lgr	%r9, %r10
.LBB0_9:                                # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lr	%r10, %r3
    srl	%r10, 8
    stc	%r10, 0(%r2,%r9)
    la	%r10, 2(%r1)
    je	.LBB0_11
# %bb.10:                               # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lgr	%r10, %r11
.LBB0_11:                               # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lr	%r11, %r3
    srl	%r11, 16
    stc	%r11, 0(%r2,%r10)
    la	%r11, 3(%r1)
    je	.LBB0_4
# %bb.12:                               # %bb.next
                                        #   in Loop: Header=BB0_5 Depth=1
    lgr	%r11, %r12
    j	.LBB0_4
.LBB0_13:                               # %next.25.unr-lcssa
    cgije	%r0, 0, .LBB0_18
.LBB0_14:                               # %bb.next.epil.preheader
    lcgr	%r14, %r1
    aghi	%r14, -1
    agr	%r14, %r4
    j	.LBB0_16
.LBB0_15:                               # %bb.next.epil
                                        #   in Loop: Header=BB0_16 Depth=1
    stc	%r3, 0(%r2,%r13)
    srlg	%r3, %r3, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r14, -1(%r14)
    je	.LBB0_18
.LBB0_16:                               # %bb.next.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r13, %r1
    cgije	%r5, 0, .LBB0_15
# %bb.17:                               # %bb.next.epil
                                        #   in Loop: Header=BB0_16 Depth=1
    lgr	%r13, %r14
    j	.LBB0_15
.LBB0_18:                               # %next.25
    agr	%r4, %r2
    lgr	%r2, %r4
    lmg	%r9, %r15, 72(%r15)
    br	%r14
.Lfunc_end0:
    .size	append_host_pointer, .Lfunc_end0-append_host_pointer
                                        # -- End function
    .globl	asmx_verify_native              # -- Begin function asmx_verify_native
    .p2align	1
    .type	asmx_verify_native,@function
asmx_verify_native:                     # @asmx_verify_native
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
    aghi	%r15, -208
    .cfi_def_cfa_offset 368
    lgr	%r13, %r4
    lgr	%r10, %r3
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r8, %r5
    lgr	%r9, %r2
    brasl	%r14, fseek@PLT
    lhi	%r12, 1
    cijlh	%r2, 0, .LBB1_251
# %bb.1:                                # %next.44
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB1_251
# %bb.2:                                # %next.47
    lgr	%r11, %r2
    stg	%r13, 200(%r15)                 # 8-byte Spill
    lgrl	%r2, verify_null@GOT
    lgrl	%r3, verify_write@GOT
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB1_249
# %bb.3:                                # %next.56
    stg	%r2, 168(%r15)                  # 8-byte Spill
    stg	%r9, 176(%r15)                  # 8-byte Spill
    stg	%r10, 192(%r15)                 # 8-byte Spill
    stg	%r11, 184(%r15)                 # 8-byte Spill
    lg	%r13, 368(%r15)
    lghi	%r2, 1
    brasl	%r14, htonl@PLT
    lgr	%r7, %r2
    lgr	%r9, %r13
    clgijh	%r13, 1, .LBB1_5
# %bb.4:                                # %next.56
    lghi	%r9, 1
.LBB1_5:                                # %next.56
    risbg	%r0, %r9, 62, 191, 0
    clgijhe	%r13, 4, .LBB1_7
# %bb.6:
    lghi	%r1, 0
    lg	%r2, 192(%r15)                  # 8-byte Reload
    j	.LBB1_18
.LBB1_7:                                # %next.56.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r1, 0
    lg	%r2, 192(%r15)                  # 8-byte Reload
    j	.LBB1_9
.LBB1_8:                                # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    lr	%r14, %r2
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r2, %r2, 32
    la	%r1, 4(%r1)
    lay	%r4, -4(%r4)
    cgrje	%r1, %r3, .LBB1_17
.LBB1_9:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r1
    xihf	%r5, 4294967295
    lgr	%r11, %r5
    xilf	%r11, 4294967294
    agr	%r11, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r12, %r4
    je	.LBB1_11
# %bb.10:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    lgr	%r12, %r1
.LBB1_11:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    stc	%r2, 0(%r6,%r12)
    je	.LBB1_13
# %bb.12:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    la	%r11, 1(%r1)
.LBB1_13:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    lr	%r12, %r2
    srl	%r12, 8
    stc	%r12, 0(%r6,%r11)
    je	.LBB1_15
# %bb.14:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    la	%r14, 2(%r1)
.LBB1_15:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    lr	%r12, %r2
    srl	%r12, 16
    stc	%r12, 0(%r6,%r14)
    je	.LBB1_8
# %bb.16:                               # %bb.next.i
                                        #   in Loop: Header=BB1_9 Depth=1
    la	%r5, 3(%r1)
    j	.LBB1_8
.LBB1_17:                               # %append_host_pointer.exit.unr-lcssa
    cgije	%r0, 0, .LBB1_22
.LBB1_18:                               # %bb.next.i.epil.preheader
    lcgr	%r3, %r1
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_20
.LBB1_19:                               # %bb.next.i.epil
                                        #   in Loop: Header=BB1_20 Depth=1
    stc	%r2, 0(%r6,%r4)
    srlg	%r2, %r2, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_22
.LBB1_20:                               # %bb.next.i.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_19
# %bb.21:                               # %bb.next.i.epil
                                        #   in Loop: Header=BB1_20 Depth=1
    lgr	%r4, %r1
    j	.LBB1_19
.LBB1_22:                               # %append_host_pointer.exit
    lgr	%r11, %r13
    agr	%r11, %r6
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_no_config@GOT
    clgijhe	%r13, 4, .LBB1_24
# %bb.23:
    lghi	%r2, 0
    j	.LBB1_35
.LBB1_24:                               # %append_host_pointer.exit.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r10, %r13
    aghi	%r10, -1
    lghi	%r2, 0
    j	.LBB1_26
.LBB1_25:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    lr	%r4, %r1
    srl	%r4, 24
    stc	%r4, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r10, -4(%r10)
    cgrje	%r2, %r3, .LBB1_34
.LBB1_26:                               # %bb.next.i72
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r4, %r10
    je	.LBB1_28
# %bb.27:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    lgr	%r4, %r2
.LBB1_28:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    stc	%r1, 0(%r11,%r4)
    je	.LBB1_30
# %bb.29:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    la	%r12, 1(%r2)
.LBB1_30:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    lr	%r4, %r1
    srl	%r4, 8
    stc	%r4, 0(%r11,%r12)
    je	.LBB1_32
# %bb.31:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    la	%r14, 2(%r2)
.LBB1_32:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    lr	%r4, %r1
    srl	%r4, 16
    stc	%r4, 0(%r11,%r14)
    je	.LBB1_25
# %bb.33:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_26 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_25
.LBB1_34:                               # %append_host_pointer.exit85.unr-lcssa
    cgije	%r0, 0, .LBB1_39
.LBB1_35:                               # %bb.next.i72.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_37
.LBB1_36:                               # %bb.next.i72.epil
                                        #   in Loop: Header=BB1_37 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_39
.LBB1_37:                               # %bb.next.i72.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_36
# %bb.38:                               # %bb.next.i72.epil
                                        #   in Loop: Header=BB1_37 Depth=1
    lgr	%r4, %r2
    j	.LBB1_36
.LBB1_39:                               # %append_host_pointer.exit85
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_target@GOT
    clgijhe	%r13, 4, .LBB1_41
# %bb.40:
    lghi	%r2, 0
    j	.LBB1_52
.LBB1_41:                               # %append_host_pointer.exit85.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_43
.LBB1_42:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_51
.LBB1_43:                               # %bb.next.i88
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_45
# %bb.44:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    lgr	%r10, %r2
.LBB1_45:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_47
# %bb.46:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    la	%r12, 1(%r2)
.LBB1_47:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_49
# %bb.48:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    la	%r14, 2(%r2)
.LBB1_49:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_42
# %bb.50:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_43 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_42
.LBB1_51:                               # %append_host_pointer.exit101.unr-lcssa
    cgije	%r0, 0, .LBB1_56
.LBB1_52:                               # %bb.next.i88.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_54
.LBB1_53:                               # %bb.next.i88.epil
                                        #   in Loop: Header=BB1_54 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_56
.LBB1_54:                               # %bb.next.i88.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_53
# %bb.55:                               # %bb.next.i88.epil
                                        #   in Loop: Header=BB1_54 Depth=1
    lgr	%r4, %r2
    j	.LBB1_53
.LBB1_56:                               # %append_host_pointer.exit101
    agr	%r11, %r13
    lg	%r2, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_triple@PLT
    risbg	%r0, %r9, 62, 191, 0
    clgijhe	%r13, 4, .LBB1_58
# %bb.57:
    lghi	%r1, 0
    j	.LBB1_69
.LBB1_58:                               # %append_host_pointer.exit101.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r1, 0
    j	.LBB1_60
.LBB1_59:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    lr	%r14, %r2
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r2, %r2, 32
    la	%r1, 4(%r1)
    lay	%r4, -4(%r4)
    cgrje	%r1, %r3, .LBB1_68
.LBB1_60:                               # %bb.next.i104
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r1
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_62
# %bb.61:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    lgr	%r10, %r1
.LBB1_62:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    stc	%r2, 0(%r11,%r10)
    je	.LBB1_64
# %bb.63:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    la	%r12, 1(%r1)
.LBB1_64:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    lr	%r10, %r2
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_66
# %bb.65:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    la	%r14, 2(%r1)
.LBB1_66:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    lr	%r12, %r2
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_59
# %bb.67:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_60 Depth=1
    la	%r5, 3(%r1)
    j	.LBB1_59
.LBB1_68:                               # %append_host_pointer.exit117.unr-lcssa
    cgije	%r0, 0, .LBB1_73
.LBB1_69:                               # %bb.next.i104.epil.preheader
    lcgr	%r3, %r1
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_71
.LBB1_70:                               # %bb.next.i104.epil
                                        #   in Loop: Header=BB1_71 Depth=1
    stc	%r2, 0(%r11,%r4)
    srlg	%r2, %r2, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_73
.LBB1_71:                               # %bb.next.i104.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_70
# %bb.72:                               # %bb.next.i104.epil
                                        #   in Loop: Header=BB1_71 Depth=1
    lgr	%r4, %r1
    j	.LBB1_70
.LBB1_73:                               # %append_host_pointer.exit117
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_object@GOT
    clgijhe	%r13, 4, .LBB1_75
# %bb.74:
    lghi	%r2, 0
    j	.LBB1_86
.LBB1_75:                               # %append_host_pointer.exit117.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_77
.LBB1_76:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_85
.LBB1_77:                               # %bb.next.i120
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_79
# %bb.78:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    lgr	%r10, %r2
.LBB1_79:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_81
# %bb.80:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    la	%r12, 1(%r2)
.LBB1_81:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_83
# %bb.82:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    la	%r14, 2(%r2)
.LBB1_83:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_76
# %bb.84:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_77 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_76
.LBB1_85:                               # %append_host_pointer.exit133.unr-lcssa
    cgije	%r0, 0, .LBB1_90
.LBB1_86:                               # %bb.next.i120.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_88
.LBB1_87:                               # %bb.next.i120.epil
                                        #   in Loop: Header=BB1_88 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_90
.LBB1_88:                               # %bb.next.i120.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_87
# %bb.89:                               # %bb.next.i120.epil
                                        #   in Loop: Header=BB1_88 Depth=1
    lgr	%r4, %r2
    j	.LBB1_87
.LBB1_90:                               # %append_host_pointer.exit133
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_language@GOT
    clgijhe	%r13, 4, .LBB1_92
# %bb.91:
    lghi	%r2, 0
    j	.LBB1_103
.LBB1_92:                               # %append_host_pointer.exit133.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_94
.LBB1_93:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_102
.LBB1_94:                               # %bb.next.i136
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_96
# %bb.95:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    lgr	%r10, %r2
.LBB1_96:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_98
# %bb.97:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    la	%r12, 1(%r2)
.LBB1_98:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_100
# %bb.99:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    la	%r14, 2(%r2)
.LBB1_100:                              # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_93
# %bb.101:                              # %bb.next.i136
                                        #   in Loop: Header=BB1_94 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_93
.LBB1_102:                              # %append_host_pointer.exit149.unr-lcssa
    cgije	%r0, 0, .LBB1_107
.LBB1_103:                              # %bb.next.i136.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_105
.LBB1_104:                              # %bb.next.i136.epil
                                        #   in Loop: Header=BB1_105 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_107
.LBB1_105:                              # %bb.next.i136.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_104
# %bb.106:                              # %bb.next.i136.epil
                                        #   in Loop: Header=BB1_105 Depth=1
    lgr	%r4, %r2
    j	.LBB1_104
.LBB1_107:                              # %append_host_pointer.exit149
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_assembler@GOT
    clgijhe	%r13, 4, .LBB1_109
# %bb.108:
    lghi	%r2, 0
    j	.LBB1_120
.LBB1_109:                              # %append_host_pointer.exit149.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_111
.LBB1_110:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_119
.LBB1_111:                              # %bb.next.i152
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_113
# %bb.112:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    lgr	%r10, %r2
.LBB1_113:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_115
# %bb.114:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    la	%r12, 1(%r2)
.LBB1_115:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_117
# %bb.116:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    la	%r14, 2(%r2)
.LBB1_117:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_110
# %bb.118:                              # %bb.next.i152
                                        #   in Loop: Header=BB1_111 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_110
.LBB1_119:                              # %append_host_pointer.exit165.unr-lcssa
    cgije	%r0, 0, .LBB1_124
.LBB1_120:                              # %bb.next.i152.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_122
.LBB1_121:                              # %bb.next.i152.epil
                                        #   in Loop: Header=BB1_122 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_124
.LBB1_122:                              # %bb.next.i152.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_121
# %bb.123:                              # %bb.next.i152.epil
                                        #   in Loop: Header=BB1_122 Depth=1
    lgr	%r4, %r2
    j	.LBB1_121
.LBB1_124:                              # %append_host_pointer.exit165
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_warnings@GOT
    clgijhe	%r13, 4, .LBB1_126
# %bb.125:
    lghi	%r2, 0
    j	.LBB1_137
.LBB1_126:                              # %append_host_pointer.exit165.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_128
.LBB1_127:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_136
.LBB1_128:                              # %bb.next.i168
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_130
# %bb.129:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    lgr	%r10, %r2
.LBB1_130:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_132
# %bb.131:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    la	%r12, 1(%r2)
.LBB1_132:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_134
# %bb.133:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    la	%r14, 2(%r2)
.LBB1_134:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_127
# %bb.135:                              # %bb.next.i168
                                        #   in Loop: Header=BB1_128 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_127
.LBB1_136:                              # %append_host_pointer.exit181.unr-lcssa
    cgije	%r0, 0, .LBB1_141
.LBB1_137:                              # %bb.next.i168.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_139
.LBB1_138:                              # %bb.next.i168.epil
                                        #   in Loop: Header=BB1_139 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_141
.LBB1_139:                              # %bb.next.i168.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_138
# %bb.140:                              # %bb.next.i168.epil
                                        #   in Loop: Header=BB1_139 Depth=1
    lgr	%r4, %r2
    j	.LBB1_138
.LBB1_141:                              # %append_host_pointer.exit181
    agr	%r11, %r13
    lg	%r1, 200(%r15)                  # 8-byte Reload
    cgijlh	%r1, 5, .LBB1_143
# %bb.142:
    lgrl	%r0, verify_thumb@GOT
    j	.LBB1_145
.LBB1_143:                              # %next.145
    risbg	%r0, %r1, 0, 190, 0
    cgijlh	%r0, 6, .LBB1_252
# %bb.144:
    lgrl	%r0, verify_power@GOT
.LBB1_145:                              # %bb.next.i184.preheader
    risbg	%r1, %r9, 62, 191, 0
    lghi	%r2, 0
    clgijl	%r13, 4, .LBB1_157
# %bb.146:                              # %bb.next.i184.preheader.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    j	.LBB1_148
.LBB1_147:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    lr	%r14, %r0
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r0, %r0, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_156
.LBB1_148:                              # %bb.next.i184
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_150
# %bb.149:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    lgr	%r10, %r2
.LBB1_150:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    stc	%r0, 0(%r11,%r10)
    je	.LBB1_152
# %bb.151:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    la	%r12, 1(%r2)
.LBB1_152:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    lr	%r10, %r0
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_154
# %bb.153:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    la	%r14, 2(%r2)
.LBB1_154:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    lr	%r12, %r0
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_147
# %bb.155:                              # %bb.next.i184
                                        #   in Loop: Header=BB1_148 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_147
.LBB1_156:                              # %append_host_pointer.exit197.unr-lcssa
    cgije	%r1, 0, .LBB1_161
.LBB1_157:                              # %bb.next.i184.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_159
.LBB1_158:                              # %bb.next.i184.epil
                                        #   in Loop: Header=BB1_159 Depth=1
    stc	%r0, 0(%r11,%r4)
    srlg	%r0, %r0, 8
    la	%r2, 1(%r2)
    aghi	%r1, -1
    lay	%r3, -1(%r3)
    je	.LBB1_161
.LBB1_159:                              # %bb.next.i184.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_158
# %bb.160:                              # %bb.next.i184.epil
                                        #   in Loop: Header=BB1_159 Depth=1
    lgr	%r4, %r2
    j	.LBB1_158
.LBB1_161:                              # %append_host_pointer.exit197
    agr	%r11, %r13
.LBB1_162:                              # %bb.cpu
    cgije	%r8, 0, .LBB1_181
# %bb.163:                              # %bb.next.i200.preheader
    risbg	%r0, %r9, 62, 191, 0
    clgijhe	%r13, 4, .LBB1_165
# %bb.164:
    lghi	%r1, 0
    j	.LBB1_176
.LBB1_165:                              # %bb.next.i200.preheader.new
    risbg	%r2, %r9, 0, 189, 0
    lgr	%r3, %r13
    aghi	%r3, -1
    lghi	%r1, 0
    j	.LBB1_167
.LBB1_166:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    lr	%r5, %r8
    srl	%r5, 24
    stc	%r5, 0(%r11,%r4)
    srlg	%r8, %r8, 32
    la	%r1, 4(%r1)
    lay	%r3, -4(%r3)
    cgrje	%r1, %r2, .LBB1_175
.LBB1_167:                              # %bb.next.i200
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r1
    xihf	%r4, 4294967295
    lgr	%r14, %r4
    xilf	%r14, 4294967294
    agr	%r14, %r13
    lgr	%r5, %r4
    xilf	%r5, 4294967293
    agr	%r5, %r13
    xilf	%r4, 4294967292
    agr	%r4, %r13
    chi	%r7, 1
    lgr	%r12, %r3
    je	.LBB1_169
# %bb.168:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    lgr	%r12, %r1
.LBB1_169:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    stc	%r8, 0(%r11,%r12)
    je	.LBB1_171
# %bb.170:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    la	%r14, 1(%r1)
.LBB1_171:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    lr	%r12, %r8
    srl	%r12, 8
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_173
# %bb.172:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    la	%r5, 2(%r1)
.LBB1_173:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    lr	%r14, %r8
    srl	%r14, 16
    stc	%r14, 0(%r11,%r5)
    je	.LBB1_166
# %bb.174:                              # %bb.next.i200
                                        #   in Loop: Header=BB1_167 Depth=1
    la	%r4, 3(%r1)
    j	.LBB1_166
.LBB1_175:                              # %append_host_pointer.exit213.unr-lcssa
    cgije	%r0, 0, .LBB1_180
.LBB1_176:                              # %bb.next.i200.epil.preheader
    lcgr	%r2, %r1
    aghi	%r2, -1
    agr	%r2, %r13
    j	.LBB1_178
.LBB1_177:                              # %bb.next.i200.epil
                                        #   in Loop: Header=BB1_178 Depth=1
    stc	%r8, 0(%r11,%r3)
    srlg	%r8, %r8, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r2, -1(%r2)
    je	.LBB1_180
.LBB1_178:                              # %bb.next.i200.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r2
    cije	%r7, 1, .LBB1_177
# %bb.179:                              # %bb.next.i200.epil
                                        #   in Loop: Header=BB1_178 Depth=1
    lgr	%r3, %r1
    j	.LBB1_177
.LBB1_180:                              # %append_host_pointer.exit213
    agr	%r11, %r13
.LBB1_181:                              # %bb.files
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_output@GOT
    clgijhe	%r13, 4, .LBB1_183
# %bb.182:
    lghi	%r2, 0
    j	.LBB1_194
.LBB1_183:                              # %bb.files.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_185
.LBB1_184:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_193
.LBB1_185:                              # %bb.next.i216
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_187
# %bb.186:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    lgr	%r10, %r2
.LBB1_187:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_189
# %bb.188:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    la	%r12, 1(%r2)
.LBB1_189:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_191
# %bb.190:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    la	%r14, 2(%r2)
.LBB1_191:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_184
# %bb.192:                              # %bb.next.i216
                                        #   in Loop: Header=BB1_185 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_184
.LBB1_193:                              # %append_host_pointer.exit229.unr-lcssa
    cgije	%r0, 0, .LBB1_198
.LBB1_194:                              # %bb.next.i216.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_196
.LBB1_195:                              # %bb.next.i216.epil
                                        #   in Loop: Header=BB1_196 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_198
.LBB1_196:                              # %bb.next.i216.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_195
# %bb.197:                              # %bb.next.i216.epil
                                        #   in Loop: Header=BB1_196 Depth=1
    lgr	%r4, %r2
    j	.LBB1_195
.LBB1_198:                              # %append_host_pointer.exit229
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_stdio@GOT
    clgijhe	%r13, 4, .LBB1_200
# %bb.199:
    lghi	%r2, 0
    j	.LBB1_211
.LBB1_200:                              # %append_host_pointer.exit229.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_202
.LBB1_201:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_210
.LBB1_202:                              # %bb.next.i232
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_204
# %bb.203:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    lgr	%r10, %r2
.LBB1_204:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_206
# %bb.205:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    la	%r12, 1(%r2)
.LBB1_206:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_208
# %bb.207:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    la	%r14, 2(%r2)
.LBB1_208:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_201
# %bb.209:                              # %bb.next.i232
                                        #   in Loop: Header=BB1_202 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_201
.LBB1_210:                              # %append_host_pointer.exit245.unr-lcssa
    cgije	%r0, 0, .LBB1_215
.LBB1_211:                              # %bb.next.i232.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_213
.LBB1_212:                              # %bb.next.i232.epil
                                        #   in Loop: Header=BB1_213 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_215
.LBB1_213:                              # %bb.next.i232.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_212
# %bb.214:                              # %bb.next.i232.epil
                                        #   in Loop: Header=BB1_213 Depth=1
    lgr	%r4, %r2
    j	.LBB1_212
.LBB1_215:                              # %append_host_pointer.exit245
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_stdio@GOT
    clgijhe	%r13, 4, .LBB1_217
# %bb.216:
    lghi	%r2, 0
    j	.LBB1_228
.LBB1_217:                              # %append_host_pointer.exit245.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r13
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB1_219
.LBB1_218:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB1_227
.LBB1_219:                              # %bb.next.i248
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r13
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r13
    xilf	%r5, 4294967292
    agr	%r5, %r13
    chi	%r7, 1
    lgr	%r10, %r4
    je	.LBB1_221
# %bb.220:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    lgr	%r10, %r2
.LBB1_221:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    stc	%r1, 0(%r11,%r10)
    je	.LBB1_223
# %bb.222:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    la	%r12, 1(%r2)
.LBB1_223:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    lr	%r10, %r1
    srl	%r10, 8
    stc	%r10, 0(%r11,%r12)
    je	.LBB1_225
# %bb.224:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    la	%r14, 2(%r2)
.LBB1_225:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    lr	%r12, %r1
    srl	%r12, 16
    stc	%r12, 0(%r11,%r14)
    je	.LBB1_218
# %bb.226:                              # %bb.next.i248
                                        #   in Loop: Header=BB1_219 Depth=1
    la	%r5, 3(%r2)
    j	.LBB1_218
.LBB1_227:                              # %append_host_pointer.exit261.unr-lcssa
    cgije	%r0, 0, .LBB1_232
.LBB1_228:                              # %bb.next.i248.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r13
    j	.LBB1_230
.LBB1_229:                              # %bb.next.i248.epil
                                        #   in Loop: Header=BB1_230 Depth=1
    stc	%r1, 0(%r11,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB1_232
.LBB1_230:                              # %bb.next.i248.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r7, 1, .LBB1_229
# %bb.231:                              # %bb.next.i248.epil
                                        #   in Loop: Header=BB1_230 Depth=1
    lgr	%r4, %r2
    j	.LBB1_229
.LBB1_232:                              # %append_host_pointer.exit261
    agr	%r11, %r13
    risbg	%r0, %r9, 62, 191, 0
    lghi	%r1, 0
    clgijl	%r13, 4, .LBB1_244
# %bb.233:                              # %append_host_pointer.exit261.new
    nill	%r9, 65532
    lgr	%r2, %r13
    aghi	%r2, -1
    lhi	%r3, 0
    j	.LBB1_235
.LBB1_234:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    stc	%r3, 0(%r4,%r11)
    la	%r1, 4(%r1)
    lay	%r2, -4(%r2)
    cgrje	%r1, %r9, .LBB1_243
.LBB1_235:                              # %bb.next.i264
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r1
    xihf	%r4, 4294967295
    lgr	%r14, %r4
    xilf	%r14, 4294967294
    agr	%r14, %r13
    lgr	%r5, %r4
    xilf	%r5, 4294967293
    agr	%r5, %r13
    xilf	%r4, 4294967292
    agr	%r4, %r13
    chi	%r7, 1
    lgr	%r12, %r2
    jlh	.LBB1_239
# %bb.236:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    stc	%r3, 0(%r12,%r11)
    jlh	.LBB1_240
.LBB1_237:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    stc	%r3, 0(%r14,%r11)
    jlh	.LBB1_241
.LBB1_238:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    stc	%r3, 0(%r5,%r11)
    je	.LBB1_234
    j	.LBB1_242
.LBB1_239:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    lgr	%r12, %r1
    stc	%r3, 0(%r12,%r11)
    je	.LBB1_237
.LBB1_240:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    la	%r14, 1(%r1)
    stc	%r3, 0(%r14,%r11)
    je	.LBB1_238
.LBB1_241:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    la	%r5, 2(%r1)
    stc	%r3, 0(%r5,%r11)
    je	.LBB1_234
.LBB1_242:                              # %bb.next.i264
                                        #   in Loop: Header=BB1_235 Depth=1
    la	%r4, 3(%r1)
    j	.LBB1_234
.LBB1_243:                              # %append_host_pointer.exit277.unr-lcssa
    cgije	%r0, 0, .LBB1_248
.LBB1_244:                              # %bb.next.i264.epil.preheader
    lcgr	%r2, %r1
    aghi	%r2, -1
    agr	%r2, %r13
    lhi	%r3, 0
    j	.LBB1_246
.LBB1_245:                              # %bb.next.i264.epil
                                        #   in Loop: Header=BB1_246 Depth=1
    stc	%r3, 0(%r4,%r11)
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r2, -1(%r2)
    je	.LBB1_248
.LBB1_246:                              # %bb.next.i264.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r2
    cije	%r7, 1, .LBB1_245
# %bb.247:                              # %bb.next.i264.epil
                                        #   in Loop: Header=BB1_246 Depth=1
    lgr	%r4, %r1
    j	.LBB1_245
.LBB1_248:                              # %append_host_pointer.exit277
    la	%r0, 128(%r6)
    stg	%r0, 160(%r15)
    lg	%r2, 192(%r15)                  # 8-byte Reload
    lgr	%r3, %r6
    lg	%r4, 176(%r15)                  # 8-byte Reload
    lg	%r11, 184(%r15)                 # 8-byte Reload
    lgr	%r5, %r11
    lgr	%r13, %r6
    lg	%r6, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_host_process@PLT
    lgr	%r10, %r2
    lgr	%r2, %r6
    brasl	%r14, fclose@PLT
    lhi	%r12, 1
    cgije	%r10, 0, .LBB1_250
.LBB1_249:                              # %bb.close_failed
    lgr	%r2, %r11
    brasl	%r14, fclose@PLT
    j	.LBB1_251
.LBB1_250:                              # %next.242
    lg	%r6, 376(%r15)
    la	%r4, 136(%r13)
    la	%r5, 208(%r13)
    lgr	%r2, %r11
    lg	%r3, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_host_validate_object@PLT
    lgr	%r13, %r2
    lgr	%r2, %r11
    brasl	%r14, fclose@PLT
    lgr	%r12, %r2
    ogr	%r12, %r13
.LBB1_251:                              # %common.ret
    lgfr	%r2, %r12
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB1_252:                              # %next.151
    risbg	%r0, %r1, 0, 189, 0
    cgijlh	%r0, 12, .LBB1_162
# %bb.253:                              # %bb.mips_abi
    clgijhe	%r1, 14, .LBB1_255
# %bb.254:
    lgrl	%r0, verify_mips@GOT
    j	.LBB1_145
.LBB1_255:                              # %bb.mips_abi
    lgrl	%r0, verify_mips_o32@GOT
    j	.LBB1_145
.Lfunc_end1:
    .size	asmx_verify_native, .Lfunc_end1-asmx_verify_native
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_codegen               # -- Begin function asmx_host_codegen
    .p2align	1
    .type	asmx_host_codegen,@function
asmx_host_codegen:                      # @asmx_host_codegen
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
    aghi	%r15, -384
    .cfi_def_cfa_offset 544
    lb	%r0, 15(%r3)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lb	%r0, 14(%r3)
    stg	%r0, 368(%r15)                  # 8-byte Spill
    lb	%r0, 13(%r3)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lb	%r0, 12(%r3)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    lb	%r0, 11(%r3)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lb	%r0, 10(%r3)
    stg	%r0, 176(%r15)                  # 8-byte Spill
    lb	%r0, 9(%r3)
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lb	%r0, 8(%r3)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lrvg	%r7, 16(%r3)
    lb	%r0, 55(%r3)
    stg	%r0, 336(%r15)                  # 8-byte Spill
    lb	%r0, 54(%r3)
    stg	%r0, 344(%r15)                  # 8-byte Spill
    lb	%r0, 53(%r3)
    stg	%r0, 328(%r15)                  # 8-byte Spill
    lb	%r0, 52(%r3)
    stg	%r0, 320(%r15)                  # 8-byte Spill
    lb	%r0, 51(%r3)
    stg	%r0, 312(%r15)                  # 8-byte Spill
    lb	%r0, 50(%r3)
    stg	%r0, 304(%r15)                  # 8-byte Spill
    lb	%r0, 49(%r3)
    stg	%r0, 296(%r15)                  # 8-byte Spill
    lb	%r0, 48(%r3)
    stg	%r0, 288(%r15)                  # 8-byte Spill
    lb	%r0, 63(%r3)
    stg	%r0, 272(%r15)                  # 8-byte Spill
    lb	%r0, 62(%r3)
    stg	%r0, 264(%r15)                  # 8-byte Spill
    lb	%r0, 61(%r3)
    stg	%r0, 256(%r15)                  # 8-byte Spill
    lb	%r0, 60(%r3)
    stg	%r0, 248(%r15)                  # 8-byte Spill
    lb	%r0, 59(%r3)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    lb	%r0, 58(%r3)
    stg	%r0, 232(%r15)                  # 8-byte Spill
    lb	%r0, 57(%r3)
    stg	%r0, 224(%r15)                  # 8-byte Spill
    stg	%r3, 280(%r15)                  # 8-byte Spill
    lb	%r0, 56(%r3)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    stg	%r2, 352(%r15)                  # 8-byte Spill
    lghi	%r2, 1
    lgr	%r8, %r6
    lgr	%r11, %r5
    lgr	%r9, %r4
    brasl	%r14, htonl@PLT
    lgr	%r10, %r2
    lgr	%r0, %r6
    clgijh	%r6, 1, .LBB2_2
# %bb.1:                                # %entry
    lghi	%r0, 1
.LBB2_2:                                # %entry
    stg	%r0, 376(%r15)                  # 8-byte Spill
    risbg	%r0, %r0, 62, 191, 0
    lghi	%r1, 0
    lgr	%r2, %r7
    clgijl	%r8, 4, .LBB2_14
# %bb.3:                                # %entry.new
    lg	%r1, 376(%r15)                  # 8-byte Reload
    risbg	%r3, %r1, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r1, 0
    lgr	%r2, %r7
    j	.LBB2_5
.LBB2_4:                                # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    lr	%r14, %r2
    srl	%r14, 24
    stc	%r14, 0(%r11,%r5)
    srlg	%r2, %r2, 32
    la	%r1, 4(%r1)
    lay	%r4, -4(%r4)
    cgrje	%r1, %r3, .LBB2_13
.LBB2_5:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r1
    xihf	%r5, 4294967295
    lgr	%r6, %r5
    xilf	%r6, 4294967294
    agr	%r6, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r12, %r4
    je	.LBB2_7
# %bb.6:                                # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    lgr	%r12, %r1
.LBB2_7:                                # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    stc	%r2, 0(%r11,%r12)
    je	.LBB2_9
# %bb.8:                                # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    la	%r6, 1(%r1)
.LBB2_9:                                # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    lr	%r13, %r2
    srl	%r13, 8
    stc	%r13, 0(%r11,%r6)
    je	.LBB2_11
# %bb.10:                               # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    la	%r14, 2(%r1)
.LBB2_11:                               # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    lr	%r13, %r2
    srl	%r13, 16
    stc	%r13, 0(%r11,%r14)
    je	.LBB2_4
# %bb.12:                               # %bb.next.i
                                        #   in Loop: Header=BB2_5 Depth=1
    la	%r5, 3(%r1)
    j	.LBB2_4
.LBB2_13:                               # %append_host_pointer.exit.unr-lcssa
    cgije	%r0, 0, .LBB2_18
.LBB2_14:                               # %bb.next.i.epil.preheader
    lcgr	%r3, %r1
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_16
.LBB2_15:                               # %bb.next.i.epil
                                        #   in Loop: Header=BB2_16 Depth=1
    stc	%r2, 0(%r11,%r4)
    srlg	%r2, %r2, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_18
.LBB2_16:                               # %bb.next.i.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_15
# %bb.17:                               # %bb.next.i.epil
                                        #   in Loop: Header=BB2_16 Depth=1
    lgr	%r4, %r1
    j	.LBB2_15
.LBB2_18:                               # %append_host_pointer.exit
    lgr	%r6, %r8
    agr	%r6, %r11
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    stg	%r7, 360(%r15)                  # 8-byte Spill
    lgrl	%r1, verify_no_config@GOT
    clgijhe	%r8, 4, .LBB2_20
# %bb.19:
    lghi	%r2, 0
    j	.LBB2_31
.LBB2_20:                               # %append_host_pointer.exit.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_22
.LBB2_21:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_30
.LBB2_22:                               # %bb.next.i111
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r7, %r4
    je	.LBB2_24
# %bb.23:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    lgr	%r7, %r2
.LBB2_24:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    stc	%r1, 0(%r6,%r7)
    je	.LBB2_26
# %bb.25:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    la	%r12, 1(%r2)
.LBB2_26:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_28
# %bb.27:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    la	%r14, 2(%r2)
.LBB2_28:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_21
# %bb.29:                               # %bb.next.i111
                                        #   in Loop: Header=BB2_22 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_21
.LBB2_30:                               # %append_host_pointer.exit124.unr-lcssa
    lg	%r7, 360(%r15)                  # 8-byte Reload
    cgije	%r0, 0, .LBB2_35
.LBB2_31:                               # %bb.next.i111.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_33
.LBB2_32:                               # %bb.next.i111.epil
                                        #   in Loop: Header=BB2_33 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_35
.LBB2_33:                               # %bb.next.i111.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_32
# %bb.34:                               # %bb.next.i111.epil
                                        #   in Loop: Header=BB2_33 Depth=1
    lgr	%r4, %r2
    j	.LBB2_32
.LBB2_35:                               # %append_host_pointer.exit124
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_target@GOT
    clgijhe	%r8, 4, .LBB2_37
# %bb.36:
    lghi	%r2, 0
    j	.LBB2_48
.LBB2_37:                               # %append_host_pointer.exit124.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_39
.LBB2_38:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_47
.LBB2_39:                               # %bb.next.i127
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r7, %r4
    je	.LBB2_41
# %bb.40:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    lgr	%r7, %r2
.LBB2_41:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    stc	%r1, 0(%r6,%r7)
    je	.LBB2_43
# %bb.42:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    la	%r12, 1(%r2)
.LBB2_43:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_45
# %bb.44:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    la	%r14, 2(%r2)
.LBB2_45:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_38
# %bb.46:                               # %bb.next.i127
                                        #   in Loop: Header=BB2_39 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_38
.LBB2_47:                               # %append_host_pointer.exit140.unr-lcssa
    lg	%r7, 360(%r15)                  # 8-byte Reload
    cgije	%r0, 0, .LBB2_52
.LBB2_48:                               # %bb.next.i127.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_50
.LBB2_49:                               # %bb.next.i127.epil
                                        #   in Loop: Header=BB2_50 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_52
.LBB2_50:                               # %bb.next.i127.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_49
# %bb.51:                               # %bb.next.i127.epil
                                        #   in Loop: Header=BB2_50 Depth=1
    lgr	%r4, %r2
    j	.LBB2_49
.LBB2_52:                               # %append_host_pointer.exit140
    llgc	%r0, 167(%r15)                  # 8-byte Folded Reload
    lg	%r1, 168(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 48, 55, 8
    lg	%r1, 176(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 40, 47, 16
    lg	%r1, 184(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 32, 39, 24
    lg	%r1, 192(%r15)                  # 8-byte Reload
    risbg	%r1, %r1, 24, 159, 32
    lr	%r1, %r0
    lg	%r0, 200(%r15)                  # 8-byte Reload
    rosbg	%r1, %r0, 16, 23, 40
    lg	%r0, 208(%r15)                  # 8-byte Reload
    sllg	%r2, %r0, 56
    lg	%r0, 368(%r15)                  # 8-byte Reload
    rosbg	%r2, %r0, 8, 15, 48
    ogr	%r2, %r1
    agr	%r6, %r8
    lg	%r0, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r0, 62, 191, 0
    lghi	%r1, 0
    stg	%r2, 368(%r15)                  # 8-byte Spill
    clgijl	%r8, 4, .LBB2_64
# %bb.53:                               # %append_host_pointer.exit140.new
    lg	%r1, 376(%r15)                  # 8-byte Reload
    risbg	%r3, %r1, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r1, 0
    lg	%r2, 368(%r15)                  # 8-byte Reload
    j	.LBB2_55
.LBB2_54:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    lr	%r14, %r2
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r2, %r2, 32
    la	%r1, 4(%r1)
    lay	%r4, -4(%r4)
    cgrje	%r1, %r3, .LBB2_63
.LBB2_55:                               # %bb.next.i143
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r1
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r7, %r4
    je	.LBB2_57
# %bb.56:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    lgr	%r7, %r1
.LBB2_57:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    stc	%r2, 0(%r6,%r7)
    je	.LBB2_59
# %bb.58:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    la	%r12, 1(%r1)
.LBB2_59:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    lr	%r13, %r2
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_61
# %bb.60:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    la	%r14, 2(%r1)
.LBB2_61:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    lr	%r13, %r2
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_54
# %bb.62:                               # %bb.next.i143
                                        #   in Loop: Header=BB2_55 Depth=1
    la	%r5, 3(%r1)
    j	.LBB2_54
.LBB2_63:                               # %append_host_pointer.exit156.unr-lcssa
    lg	%r7, 360(%r15)                  # 8-byte Reload
    cgije	%r0, 0, .LBB2_68
.LBB2_64:                               # %bb.next.i143.epil.preheader
    lcgr	%r3, %r1
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_66
.LBB2_65:                               # %bb.next.i143.epil
                                        #   in Loop: Header=BB2_66 Depth=1
    stc	%r2, 0(%r6,%r4)
    srlg	%r2, %r2, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_68
.LBB2_66:                               # %bb.next.i143.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_65
# %bb.67:                               # %bb.next.i143.epil
                                        #   in Loop: Header=BB2_66 Depth=1
    lgr	%r4, %r1
    j	.LBB2_65
.LBB2_68:                               # %append_host_pointer.exit156
    llgc	%r0, 223(%r15)                  # 8-byte Folded Reload
    lg	%r1, 224(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 48, 55, 8
    lg	%r1, 232(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 40, 47, 16
    lg	%r1, 240(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 32, 39, 24
    lg	%r1, 248(%r15)                  # 8-byte Reload
    risbg	%r1, %r1, 24, 159, 32
    lr	%r1, %r0
    lg	%r0, 256(%r15)                  # 8-byte Reload
    rosbg	%r1, %r0, 16, 23, 40
    lgrl	%r3, output_object_mode@GOT
    lg	%r0, 272(%r15)                  # 8-byte Reload
    sllg	%r12, %r0, 56
    lg	%r0, 264(%r15)                  # 8-byte Reload
    rosbg	%r12, %r0, 8, 15, 48
    ogr	%r12, %r1
    agr	%r6, %r8
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_71
# %bb.69:                               # %bb.next.i191.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_object@GOT
    clgijhe	%r8, 4, .LBB2_73
# %bb.70:
    lghi	%r2, 0
    j	.LBB2_84
.LBB2_71:                               # %bb.next.i159.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_assembly@GOT
    clgijhe	%r8, 4, .LBB2_88
# %bb.72:
    lghi	%r2, 0
    j	.LBB2_99
.LBB2_73:                               # %bb.next.i191.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_75
.LBB2_74:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_83
.LBB2_75:                               # %bb.next.i191
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_77
# %bb.76:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    lgr	%r13, %r2
.LBB2_77:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_79
# %bb.78:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    la	%r12, 1(%r2)
.LBB2_79:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_81
# %bb.80:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    la	%r14, 2(%r2)
.LBB2_81:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_74
# %bb.82:                               # %bb.next.i191
                                        #   in Loop: Header=BB2_75 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_74
.LBB2_83:                               # %append_host_pointer.exit204.unr-lcssa
    cgije	%r0, 0, .LBB2_121
.LBB2_84:                               # %bb.next.i191.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_86
.LBB2_85:                               # %bb.next.i191.epil
                                        #   in Loop: Header=BB2_86 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_121
.LBB2_86:                               # %bb.next.i191.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_85
# %bb.87:                               # %bb.next.i191.epil
                                        #   in Loop: Header=BB2_86 Depth=1
    lgr	%r4, %r2
    j	.LBB2_85
.LBB2_88:                               # %bb.next.i159.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r13, %r8
    aghi	%r13, -1
    lghi	%r2, 0
    j	.LBB2_90
.LBB2_89:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    lr	%r4, %r1
    srl	%r4, 24
    stc	%r4, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r13, -4(%r13)
    cgrje	%r2, %r3, .LBB2_98
.LBB2_90:                               # %bb.next.i159
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r7, %r5
    xilf	%r7, 4294967294
    agr	%r7, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r4, %r13
    je	.LBB2_92
# %bb.91:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    lgr	%r4, %r2
.LBB2_92:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    stc	%r1, 0(%r6,%r4)
    je	.LBB2_94
# %bb.93:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    la	%r7, 1(%r2)
.LBB2_94:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    lr	%r4, %r1
    srl	%r4, 8
    stc	%r4, 0(%r6,%r7)
    je	.LBB2_96
# %bb.95:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    la	%r14, 2(%r2)
.LBB2_96:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    lr	%r4, %r1
    srl	%r4, 16
    stc	%r4, 0(%r6,%r14)
    je	.LBB2_89
# %bb.97:                               # %bb.next.i159
                                        #   in Loop: Header=BB2_90 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_89
.LBB2_98:                               # %append_host_pointer.exit172.unr-lcssa
    lg	%r7, 360(%r15)                  # 8-byte Reload
    cgije	%r0, 0, .LBB2_103
.LBB2_99:                               # %bb.next.i159.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_101
.LBB2_100:                              # %bb.next.i159.epil
                                        #   in Loop: Header=BB2_101 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_103
.LBB2_101:                              # %bb.next.i159.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_100
# %bb.102:                              # %bb.next.i159.epil
                                        #   in Loop: Header=BB2_101 Depth=1
    lgr	%r4, %r2
    j	.LBB2_100
.LBB2_103:                              # %append_host_pointer.exit172
    lgrl	%r3, output_ir_mode@GOT
    agr	%r6, %r8
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_122
# %bb.104:                              # %bb.next.i175.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_llvm@GOT
    clgijhe	%r8, 4, .LBB2_106
# %bb.105:
    lghi	%r2, 0
    j	.LBB2_117
.LBB2_106:                              # %bb.next.i175.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_108
.LBB2_107:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_116
.LBB2_108:                              # %bb.next.i175
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_110
# %bb.109:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    lgr	%r13, %r2
.LBB2_110:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_112
# %bb.111:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    la	%r12, 1(%r2)
.LBB2_112:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_114
# %bb.113:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    la	%r14, 2(%r2)
.LBB2_114:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_107
# %bb.115:                              # %bb.next.i175
                                        #   in Loop: Header=BB2_108 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_107
.LBB2_116:                              # %append_host_pointer.exit188.unr-lcssa
    cgije	%r0, 0, .LBB2_121
.LBB2_117:                              # %bb.next.i175.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_119
.LBB2_118:                              # %bb.next.i175.epil
                                        #   in Loop: Header=BB2_119 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_121
.LBB2_119:                              # %bb.next.i175.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_118
# %bb.120:                              # %bb.next.i175.epil
                                        #   in Loop: Header=BB2_119 Depth=1
    lgr	%r4, %r2
    j	.LBB2_118
.LBB2_121:                              # %append_host_pointer.exit204
    agr	%r6, %r8
.LBB2_122:                              # %bb.flags
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_language@GOT
    clgijhe	%r8, 4, .LBB2_124
# %bb.123:
    lghi	%r2, 0
    j	.LBB2_135
.LBB2_124:                              # %bb.flags.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_126
.LBB2_125:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_134
.LBB2_126:                              # %bb.next.i207
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_128
# %bb.127:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    lgr	%r13, %r2
.LBB2_128:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_130
# %bb.129:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    la	%r12, 1(%r2)
.LBB2_130:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_132
# %bb.131:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    la	%r14, 2(%r2)
.LBB2_132:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_125
# %bb.133:                              # %bb.next.i207
                                        #   in Loop: Header=BB2_126 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_125
.LBB2_134:                              # %append_host_pointer.exit220.unr-lcssa
    cgije	%r0, 0, .LBB2_139
.LBB2_135:                              # %bb.next.i207.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_137
.LBB2_136:                              # %bb.next.i207.epil
                                        #   in Loop: Header=BB2_137 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_139
.LBB2_137:                              # %bb.next.i207.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_136
# %bb.138:                              # %bb.next.i207.epil
                                        #   in Loop: Header=BB2_137 Depth=1
    lgr	%r4, %r2
    j	.LBB2_136
.LBB2_139:                              # %append_host_pointer.exit220
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_ir_mode@GOT
    clgijhe	%r8, 4, .LBB2_141
# %bb.140:
    lghi	%r2, 0
    j	.LBB2_152
.LBB2_141:                              # %append_host_pointer.exit220.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_143
.LBB2_142:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_151
.LBB2_143:                              # %bb.next.i223
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_145
# %bb.144:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    lgr	%r13, %r2
.LBB2_145:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_147
# %bb.146:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    la	%r12, 1(%r2)
.LBB2_147:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_149
# %bb.148:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    la	%r14, 2(%r2)
.LBB2_149:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_142
# %bb.150:                              # %bb.next.i223
                                        #   in Loop: Header=BB2_143 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_142
.LBB2_151:                              # %append_host_pointer.exit236.unr-lcssa
    cgije	%r0, 0, .LBB2_156
.LBB2_152:                              # %bb.next.i223.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_154
.LBB2_153:                              # %bb.next.i223.epil
                                        #   in Loop: Header=BB2_154 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_156
.LBB2_154:                              # %bb.next.i223.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_153
# %bb.155:                              # %bb.next.i223.epil
                                        #   in Loop: Header=BB2_154 Depth=1
    lgr	%r4, %r2
    j	.LBB2_153
.LBB2_156:                              # %append_host_pointer.exit236
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_optimization@GOT
    clgijhe	%r8, 4, .LBB2_158
# %bb.157:
    lghi	%r2, 0
    j	.LBB2_169
.LBB2_158:                              # %append_host_pointer.exit236.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_160
.LBB2_159:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_168
.LBB2_160:                              # %bb.next.i239
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_162
# %bb.161:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    lgr	%r13, %r2
.LBB2_162:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_164
# %bb.163:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    la	%r12, 1(%r2)
.LBB2_164:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_166
# %bb.165:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    la	%r14, 2(%r2)
.LBB2_166:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_159
# %bb.167:                              # %bb.next.i239
                                        #   in Loop: Header=BB2_160 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_159
.LBB2_168:                              # %append_host_pointer.exit252.unr-lcssa
    cgije	%r0, 0, .LBB2_173
.LBB2_169:                              # %bb.next.i239.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_171
.LBB2_170:                              # %bb.next.i239.epil
                                        #   in Loop: Header=BB2_171 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_173
.LBB2_171:                              # %bb.next.i239.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_170
# %bb.172:                              # %bb.next.i239.epil
                                        #   in Loop: Header=BB2_171 Depth=1
    lgr	%r4, %r2
    j	.LBB2_170
.LBB2_173:                              # %append_host_pointer.exit252
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_warning@GOT
    clgijhe	%r8, 4, .LBB2_175
# %bb.174:
    lghi	%r2, 0
    j	.LBB2_186
.LBB2_175:                              # %append_host_pointer.exit252.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_177
.LBB2_176:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_185
.LBB2_177:                              # %bb.next.i255
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_179
# %bb.178:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    lgr	%r13, %r2
.LBB2_179:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_181
# %bb.180:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    la	%r12, 1(%r2)
.LBB2_181:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_183
# %bb.182:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    la	%r14, 2(%r2)
.LBB2_183:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_176
# %bb.184:                              # %bb.next.i255
                                        #   in Loop: Header=BB2_177 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_176
.LBB2_185:                              # %append_host_pointer.exit268.unr-lcssa
    cgije	%r0, 0, .LBB2_190
.LBB2_186:                              # %bb.next.i255.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_188
.LBB2_187:                              # %bb.next.i255.epil
                                        #   in Loop: Header=BB2_188 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_190
.LBB2_188:                              # %bb.next.i255.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_187
# %bb.189:                              # %bb.next.i255.epil
                                        #   in Loop: Header=BB2_188 Depth=1
    lgr	%r4, %r2
    j	.LBB2_187
.LBB2_190:                              # %append_host_pointer.exit268
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_significance@GOT
    clgijhe	%r8, 4, .LBB2_192
# %bb.191:
    lghi	%r2, 0
    j	.LBB2_203
.LBB2_192:                              # %append_host_pointer.exit268.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_194
.LBB2_193:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_202
.LBB2_194:                              # %bb.next.i271
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_196
# %bb.195:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    lgr	%r13, %r2
.LBB2_196:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_198
# %bb.197:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    la	%r12, 1(%r2)
.LBB2_198:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_200
# %bb.199:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    la	%r14, 2(%r2)
.LBB2_200:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_193
# %bb.201:                              # %bb.next.i271
                                        #   in Loop: Header=BB2_194 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_193
.LBB2_202:                              # %append_host_pointer.exit284.unr-lcssa
    cgije	%r0, 0, .LBB2_207
.LBB2_203:                              # %bb.next.i271.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_205
.LBB2_204:                              # %bb.next.i271.epil
                                        #   in Loop: Header=BB2_205 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_207
.LBB2_205:                              # %bb.next.i271.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_204
# %bb.206:                              # %bb.next.i271.epil
                                        #   in Loop: Header=BB2_205 Depth=1
    lgr	%r4, %r2
    j	.LBB2_204
.LBB2_207:                              # %append_host_pointer.exit284
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_identification@GOT
    clgijhe	%r8, 4, .LBB2_209
# %bb.208:
    lghi	%r2, 0
    j	.LBB2_220
.LBB2_209:                              # %append_host_pointer.exit284.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_211
.LBB2_210:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_219
.LBB2_211:                              # %bb.next.i287
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_213
# %bb.212:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    lgr	%r13, %r2
.LBB2_213:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_215
# %bb.214:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    la	%r12, 1(%r2)
.LBB2_215:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_217
# %bb.216:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    la	%r14, 2(%r2)
.LBB2_217:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_210
# %bb.218:                              # %bb.next.i287
                                        #   in Loop: Header=BB2_211 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_210
.LBB2_219:                              # %append_host_pointer.exit300.unr-lcssa
    cgije	%r0, 0, .LBB2_224
.LBB2_220:                              # %bb.next.i287.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_222
.LBB2_221:                              # %bb.next.i287.epil
                                        #   in Loop: Header=BB2_222 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_224
.LBB2_222:                              # %bb.next.i287.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_221
# %bb.223:                              # %bb.next.i287.epil
                                        #   in Loop: Header=BB2_222 Depth=1
    lgr	%r4, %r2
    j	.LBB2_221
.LBB2_224:                              # %append_host_pointer.exit300
    agr	%r6, %r8
    lg	%r1, 280(%r15)                  # 8-byte Reload
    cli	105(%r1), 0
    je	.LBB2_246
# %bb.225:                              # %next.434
    lgrl	%r3, output_aarch64@GOT
    lghi	%r4, 7
    lg	%r13, 368(%r15)                 # 8-byte Reload
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB2_228
# %bb.226:                              # %next.443
    lgrl	%r3, output_arm64@GOT
    lghi	%r4, 5
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB2_228
# %bb.227:
    lgr	%r2, %r13
    j	.LBB2_247
.LBB2_228:                              # %bb.next.i303.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_atomic_inline@GOT
    clgijhe	%r8, 4, .LBB2_230
# %bb.229:
    lghi	%r2, 0
    j	.LBB2_241
.LBB2_230:                              # %bb.next.i303.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_232
.LBB2_231:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_240
.LBB2_232:                              # %bb.next.i303
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_234
# %bb.233:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    lgr	%r13, %r2
.LBB2_234:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_236
# %bb.235:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    la	%r12, 1(%r2)
.LBB2_236:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_238
# %bb.237:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    la	%r14, 2(%r2)
.LBB2_238:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_231
# %bb.239:                              # %bb.next.i303
                                        #   in Loop: Header=BB2_232 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_231
.LBB2_240:                              # %append_host_pointer.exit316.unr-lcssa
    cgije	%r0, 0, .LBB2_245
.LBB2_241:                              # %bb.next.i303.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_243
.LBB2_242:                              # %bb.next.i303.epil
                                        #   in Loop: Header=BB2_243 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_245
.LBB2_243:                              # %bb.next.i303.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_242
# %bb.244:                              # %bb.next.i303.epil
                                        #   in Loop: Header=BB2_243 Depth=1
    lgr	%r4, %r2
    j	.LBB2_242
.LBB2_245:                              # %append_host_pointer.exit316
    agr	%r6, %r8
.LBB2_246:                              # %bb.target_class
    lg	%r2, 368(%r15)                  # 8-byte Reload
.LBB2_247:                              # %bb.target_class
    brasl	%r14, asmx_target_class@PLT
    cije	%r2, 1, .LBB2_254
# %bb.248:                              # %bb.target_class
    cije	%r2, 2, .LBB2_252
# %bb.249:                              # %bb.target_class
    cijlh	%r2, 3, .LBB2_353
# %bb.250:                              # %bb.next.i399.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_thumb@GOT
    clgijhe	%r8, 4, .LBB2_337
# %bb.251:
    lghi	%r2, 0
    j	.LBB2_348
.LBB2_252:                              # %bb.next.i335.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_mips@GOT
    clgijhe	%r8, 4, .LBB2_256
# %bb.253:
    lghi	%r2, 0
    j	.LBB2_267
.LBB2_254:                              # %bb.next.i319.preheader
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, verify_power@GOT
    clgijhe	%r8, 4, .LBB2_322
# %bb.255:
    lghi	%r2, 0
    j	.LBB2_333
.LBB2_256:                              # %bb.next.i335.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_258
.LBB2_257:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_266
.LBB2_258:                              # %bb.next.i335
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_260
# %bb.259:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    lgr	%r13, %r2
.LBB2_260:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_262
# %bb.261:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    la	%r12, 1(%r2)
.LBB2_262:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_264
# %bb.263:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    la	%r14, 2(%r2)
.LBB2_264:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_257
# %bb.265:                              # %bb.next.i335
                                        #   in Loop: Header=BB2_258 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_257
.LBB2_266:                              # %append_host_pointer.exit348.unr-lcssa
    cgije	%r0, 0, .LBB2_271
.LBB2_267:                              # %bb.next.i335.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_269
.LBB2_268:                              # %bb.next.i335.epil
                                        #   in Loop: Header=BB2_269 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_271
.LBB2_269:                              # %bb.next.i335.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_268
# %bb.270:                              # %bb.next.i335.epil
                                        #   in Loop: Header=BB2_269 Depth=1
    lgr	%r4, %r2
    j	.LBB2_268
.LBB2_271:                              # %append_host_pointer.exit348
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_mips_calls@GOT
    clgijhe	%r8, 4, .LBB2_273
# %bb.272:
    lghi	%r2, 0
    j	.LBB2_284
.LBB2_273:                              # %append_host_pointer.exit348.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_275
.LBB2_274:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_283
.LBB2_275:                              # %bb.next.i351
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_277
# %bb.276:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    lgr	%r13, %r2
.LBB2_277:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_279
# %bb.278:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    la	%r12, 1(%r2)
.LBB2_279:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_281
# %bb.280:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    la	%r14, 2(%r2)
.LBB2_281:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_274
# %bb.282:                              # %bb.next.i351
                                        #   in Loop: Header=BB2_275 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_274
.LBB2_283:                              # %append_host_pointer.exit364.unr-lcssa
    cgije	%r0, 0, .LBB2_288
.LBB2_284:                              # %bb.next.i351.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_286
.LBB2_285:                              # %bb.next.i351.epil
                                        #   in Loop: Header=BB2_286 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_288
.LBB2_286:                              # %bb.next.i351.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_285
# %bb.287:                              # %bb.next.i351.epil
                                        #   in Loop: Header=BB2_286 Depth=1
    lgr	%r4, %r2
    j	.LBB2_285
.LBB2_288:                              # %append_host_pointer.exit364
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_mips_pic@GOT
    clgijhe	%r8, 4, .LBB2_290
# %bb.289:
    lghi	%r2, 0
    j	.LBB2_301
.LBB2_290:                              # %append_host_pointer.exit364.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_292
.LBB2_291:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_300
.LBB2_292:                              # %bb.next.i367
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_294
# %bb.293:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    lgr	%r13, %r2
.LBB2_294:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_296
# %bb.295:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    la	%r12, 1(%r2)
.LBB2_296:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_298
# %bb.297:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    la	%r14, 2(%r2)
.LBB2_298:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_291
# %bb.299:                              # %bb.next.i367
                                        #   in Loop: Header=BB2_292 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_291
.LBB2_300:                              # %append_host_pointer.exit380.unr-lcssa
    cgije	%r0, 0, .LBB2_305
.LBB2_301:                              # %bb.next.i367.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_303
.LBB2_302:                              # %bb.next.i367.epil
                                        #   in Loop: Header=BB2_303 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_305
.LBB2_303:                              # %bb.next.i367.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_302
# %bb.304:                              # %bb.next.i367.epil
                                        #   in Loop: Header=BB2_303 Depth=1
    lgr	%r4, %r2
    j	.LBB2_302
.LBB2_305:                              # %append_host_pointer.exit380
    agr	%r6, %r8
    lg	%r2, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r2, 62, 191, 0
    lgrl	%r1, output_mips_data@GOT
    clgijhe	%r8, 4, .LBB2_307
# %bb.306:
    lghi	%r2, 0
    j	.LBB2_318
.LBB2_307:                              # %append_host_pointer.exit380.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_309
.LBB2_308:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_317
.LBB2_309:                              # %bb.next.i383
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_311
# %bb.310:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    lgr	%r13, %r2
.LBB2_311:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_313
# %bb.312:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    la	%r12, 1(%r2)
.LBB2_313:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_315
# %bb.314:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    la	%r14, 2(%r2)
.LBB2_315:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_308
# %bb.316:                              # %bb.next.i383
                                        #   in Loop: Header=BB2_309 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_308
.LBB2_317:                              # %append_host_pointer.exit396.unr-lcssa
    cgije	%r0, 0, .LBB2_352
.LBB2_318:                              # %bb.next.i383.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_320
.LBB2_319:                              # %bb.next.i383.epil
                                        #   in Loop: Header=BB2_320 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_352
.LBB2_320:                              # %bb.next.i383.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_319
# %bb.321:                              # %bb.next.i383.epil
                                        #   in Loop: Header=BB2_320 Depth=1
    lgr	%r4, %r2
    j	.LBB2_319
.LBB2_322:                              # %bb.next.i319.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_324
.LBB2_323:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_332
.LBB2_324:                              # %bb.next.i319
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_326
# %bb.325:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    lgr	%r13, %r2
.LBB2_326:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_328
# %bb.327:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    la	%r12, 1(%r2)
.LBB2_328:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_330
# %bb.329:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    la	%r14, 2(%r2)
.LBB2_330:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_323
# %bb.331:                              # %bb.next.i319
                                        #   in Loop: Header=BB2_324 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_323
.LBB2_332:                              # %append_host_pointer.exit332.unr-lcssa
    cgije	%r0, 0, .LBB2_352
.LBB2_333:                              # %bb.next.i319.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_335
.LBB2_334:                              # %bb.next.i319.epil
                                        #   in Loop: Header=BB2_335 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_352
.LBB2_335:                              # %bb.next.i319.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_334
# %bb.336:                              # %bb.next.i319.epil
                                        #   in Loop: Header=BB2_335 Depth=1
    lgr	%r4, %r2
    j	.LBB2_334
.LBB2_337:                              # %bb.next.i399.preheader.new
    risbg	%r3, %r2, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_339
.LBB2_338:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_347
.LBB2_339:                              # %bb.next.i399
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_341
# %bb.340:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    lgr	%r13, %r2
.LBB2_341:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_343
# %bb.342:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    la	%r12, 1(%r2)
.LBB2_343:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_345
# %bb.344:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    la	%r14, 2(%r2)
.LBB2_345:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_338
# %bb.346:                              # %bb.next.i399
                                        #   in Loop: Header=BB2_339 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_338
.LBB2_347:                              # %append_host_pointer.exit412.unr-lcssa
    cgije	%r0, 0, .LBB2_352
.LBB2_348:                              # %bb.next.i399.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_350
.LBB2_349:                              # %bb.next.i399.epil
                                        #   in Loop: Header=BB2_350 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_352
.LBB2_350:                              # %bb.next.i399.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_349
# %bb.351:                              # %bb.next.i399.epil
                                        #   in Loop: Header=BB2_350 Depth=1
    lgr	%r4, %r2
    j	.LBB2_349
.LBB2_352:                              # %append_host_pointer.exit412
    agr	%r6, %r8
.LBB2_353:                              # %bb.cpu
    cgije	%r9, 0, .LBB2_372
# %bb.354:                              # %bb.next.i415.preheader
    lg	%r1, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r1, 62, 191, 0
    clgijhe	%r8, 4, .LBB2_356
# %bb.355:
    lghi	%r1, 0
    j	.LBB2_367
.LBB2_356:                              # %bb.next.i415.preheader.new
    risbg	%r2, %r1, 0, 189, 0
    lgr	%r3, %r8
    aghi	%r3, -1
    lghi	%r1, 0
    j	.LBB2_358
.LBB2_357:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    lr	%r5, %r9
    srl	%r5, 24
    stc	%r5, 0(%r6,%r4)
    srlg	%r9, %r9, 32
    la	%r1, 4(%r1)
    lay	%r3, -4(%r3)
    cgrje	%r1, %r2, .LBB2_366
.LBB2_358:                              # %bb.next.i415
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r1
    xihf	%r4, 4294967295
    lgr	%r14, %r4
    xilf	%r14, 4294967294
    agr	%r14, %r8
    lgr	%r5, %r4
    xilf	%r5, 4294967293
    agr	%r5, %r8
    xilf	%r4, 4294967292
    agr	%r4, %r8
    chi	%r10, 1
    lgr	%r13, %r3
    je	.LBB2_360
# %bb.359:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    lgr	%r13, %r1
.LBB2_360:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    stc	%r9, 0(%r6,%r13)
    je	.LBB2_362
# %bb.361:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    la	%r14, 1(%r1)
.LBB2_362:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    lr	%r13, %r9
    srl	%r13, 8
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_364
# %bb.363:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    la	%r5, 2(%r1)
.LBB2_364:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    lr	%r14, %r9
    srl	%r14, 16
    stc	%r14, 0(%r6,%r5)
    je	.LBB2_357
# %bb.365:                              # %bb.next.i415
                                        #   in Loop: Header=BB2_358 Depth=1
    la	%r4, 3(%r1)
    j	.LBB2_357
.LBB2_366:                              # %append_host_pointer.exit428.unr-lcssa
    cgije	%r0, 0, .LBB2_371
.LBB2_367:                              # %bb.next.i415.epil.preheader
    lcgr	%r2, %r1
    aghi	%r2, -1
    agr	%r2, %r8
    j	.LBB2_369
.LBB2_368:                              # %bb.next.i415.epil
                                        #   in Loop: Header=BB2_369 Depth=1
    stc	%r9, 0(%r6,%r3)
    srlg	%r9, %r9, 8
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r2, -1(%r2)
    je	.LBB2_371
.LBB2_369:                              # %bb.next.i415.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r2
    cije	%r10, 1, .LBB2_368
# %bb.370:                              # %bb.next.i415.epil
                                        #   in Loop: Header=BB2_369 Depth=1
    lgr	%r3, %r1
    j	.LBB2_368
.LBB2_371:                              # %append_host_pointer.exit428
    agr	%r6, %r8
.LBB2_372:                              # %bb.paths
    lg	%r9, 376(%r15)                  # 8-byte Reload
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_stdio@GOT
    clgijhe	%r8, 4, .LBB2_374
# %bb.373:
    lghi	%r2, 0
    j	.LBB2_385
.LBB2_374:                              # %bb.paths.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_376
.LBB2_375:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_384
.LBB2_376:                              # %bb.next.i431
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_378
# %bb.377:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    lgr	%r13, %r2
.LBB2_378:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_380
# %bb.379:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    la	%r12, 1(%r2)
.LBB2_380:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_382
# %bb.381:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    la	%r14, 2(%r2)
.LBB2_382:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_375
# %bb.383:                              # %bb.next.i431
                                        #   in Loop: Header=BB2_376 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_375
.LBB2_384:                              # %append_host_pointer.exit444.unr-lcssa
    cgije	%r0, 0, .LBB2_389
.LBB2_385:                              # %bb.next.i431.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_387
.LBB2_386:                              # %bb.next.i431.epil
                                        #   in Loop: Header=BB2_387 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_389
.LBB2_387:                              # %bb.next.i431.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_386
# %bb.388:                              # %bb.next.i431.epil
                                        #   in Loop: Header=BB2_387 Depth=1
    lgr	%r4, %r2
    j	.LBB2_386
.LBB2_389:                              # %append_host_pointer.exit444
    agr	%r6, %r8
    risbg	%r0, %r9, 62, 191, 0
    lgrl	%r1, verify_output@GOT
    clgijhe	%r8, 4, .LBB2_391
# %bb.390:
    lghi	%r2, 0
    j	.LBB2_402
.LBB2_391:                              # %append_host_pointer.exit444.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    lghi	%r2, 0
    j	.LBB2_393
.LBB2_392:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    lr	%r14, %r1
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r1, %r1, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_401
.LBB2_393:                              # %bb.next.i447
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_395
# %bb.394:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    lgr	%r13, %r2
.LBB2_395:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    stc	%r1, 0(%r6,%r13)
    je	.LBB2_397
# %bb.396:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    la	%r12, 1(%r2)
.LBB2_397:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    lr	%r13, %r1
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_399
# %bb.398:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    la	%r14, 2(%r2)
.LBB2_399:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    lr	%r13, %r1
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_392
# %bb.400:                              # %bb.next.i447
                                        #   in Loop: Header=BB2_393 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_392
.LBB2_401:                              # %append_host_pointer.exit460.unr-lcssa
    cgije	%r0, 0, .LBB2_406
.LBB2_402:                              # %bb.next.i447.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_404
.LBB2_403:                              # %bb.next.i447.epil
                                        #   in Loop: Header=BB2_404 Depth=1
    stc	%r1, 0(%r6,%r4)
    srlg	%r1, %r1, 8
    la	%r2, 1(%r2)
    aghi	%r0, -1
    lay	%r3, -1(%r3)
    je	.LBB2_406
.LBB2_404:                              # %bb.next.i447.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_403
# %bb.405:                              # %bb.next.i447.epil
                                        #   in Loop: Header=BB2_404 Depth=1
    lgr	%r4, %r2
    j	.LBB2_403
.LBB2_406:                              # %append_host_pointer.exit460
    llgc	%r0, 295(%r15)                  # 8-byte Folded Reload
    lg	%r1, 296(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 48, 55, 8
    lg	%r1, 304(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 40, 47, 16
    lg	%r1, 312(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 32, 39, 24
    lg	%r1, 320(%r15)                  # 8-byte Reload
    risbg	%r1, %r1, 24, 159, 32
    lr	%r1, %r0
    lg	%r0, 328(%r15)                  # 8-byte Reload
    rosbg	%r1, %r0, 16, 23, 40
    lg	%r0, 336(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 56
    lg	%r2, 344(%r15)                  # 8-byte Reload
    rosbg	%r0, %r2, 8, 15, 48
    ogr	%r0, %r1
    jl	.LBB2_408
# %bb.407:
    lgrl	%r0, verify_stdio@GOT
.LBB2_408:                              # %append_host_pointer.exit460
    agr	%r6, %r8
    risbg	%r1, %r9, 62, 191, 0
    lghi	%r2, 0
    clgijl	%r8, 4, .LBB2_420
# %bb.409:                              # %append_host_pointer.exit460.new
    risbg	%r3, %r9, 0, 189, 0
    lgr	%r4, %r8
    aghi	%r4, -1
    j	.LBB2_411
.LBB2_410:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    lr	%r14, %r0
    srl	%r14, 24
    stc	%r14, 0(%r6,%r5)
    srlg	%r0, %r0, 32
    la	%r2, 4(%r2)
    lay	%r4, -4(%r4)
    cgrje	%r2, %r3, .LBB2_419
.LBB2_411:                              # %bb.next.i463
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    xihf	%r5, 4294967295
    lgr	%r12, %r5
    xilf	%r12, 4294967294
    agr	%r12, %r8
    lgr	%r14, %r5
    xilf	%r14, 4294967293
    agr	%r14, %r8
    xilf	%r5, 4294967292
    agr	%r5, %r8
    chi	%r10, 1
    lgr	%r13, %r4
    je	.LBB2_413
# %bb.412:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    lgr	%r13, %r2
.LBB2_413:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    stc	%r0, 0(%r6,%r13)
    je	.LBB2_415
# %bb.414:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    la	%r12, 1(%r2)
.LBB2_415:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    lr	%r13, %r0
    srl	%r13, 8
    stc	%r13, 0(%r6,%r12)
    je	.LBB2_417
# %bb.416:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    la	%r14, 2(%r2)
.LBB2_417:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    lr	%r13, %r0
    srl	%r13, 16
    stc	%r13, 0(%r6,%r14)
    je	.LBB2_410
# %bb.418:                              # %bb.next.i463
                                        #   in Loop: Header=BB2_411 Depth=1
    la	%r5, 3(%r2)
    j	.LBB2_410
.LBB2_419:                              # %append_host_pointer.exit476.unr-lcssa
    cgije	%r1, 0, .LBB2_424
.LBB2_420:                              # %bb.next.i463.epil.preheader
    lcgr	%r3, %r2
    aghi	%r3, -1
    agr	%r3, %r8
    j	.LBB2_422
.LBB2_421:                              # %bb.next.i463.epil
                                        #   in Loop: Header=BB2_422 Depth=1
    stc	%r0, 0(%r6,%r4)
    srlg	%r0, %r0, 8
    la	%r2, 1(%r2)
    aghi	%r1, -1
    lay	%r3, -1(%r3)
    je	.LBB2_424
.LBB2_422:                              # %bb.next.i463.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r3
    cije	%r10, 1, .LBB2_421
# %bb.423:                              # %bb.next.i463.epil
                                        #   in Loop: Header=BB2_422 Depth=1
    lgr	%r4, %r2
    j	.LBB2_421
.LBB2_424:                              # %append_host_pointer.exit476
    agr	%r6, %r8
    risbg	%r0, %r9, 62, 191, 0
    lghi	%r1, 0
    clgijl	%r8, 4, .LBB2_436
# %bb.425:                              # %append_host_pointer.exit476.new
    nill	%r9, 65532
    lgr	%r2, %r8
    aghi	%r2, -1
    lhi	%r3, 0
    j	.LBB2_427
.LBB2_426:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    stc	%r3, 0(%r4,%r6)
    la	%r1, 4(%r1)
    lay	%r2, -4(%r2)
    cgrje	%r1, %r9, .LBB2_435
.LBB2_427:                              # %bb.next.i479
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r1
    xihf	%r4, 4294967295
    lgr	%r14, %r4
    xilf	%r14, 4294967294
    agr	%r14, %r8
    lgr	%r5, %r4
    xilf	%r5, 4294967293
    agr	%r5, %r8
    xilf	%r4, 4294967292
    agr	%r4, %r8
    chi	%r10, 1
    lgr	%r13, %r2
    jlh	.LBB2_431
# %bb.428:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    stc	%r3, 0(%r13,%r6)
    jlh	.LBB2_432
.LBB2_429:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    stc	%r3, 0(%r14,%r6)
    jlh	.LBB2_433
.LBB2_430:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    stc	%r3, 0(%r5,%r6)
    je	.LBB2_426
    j	.LBB2_434
.LBB2_431:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    lgr	%r13, %r1
    stc	%r3, 0(%r13,%r6)
    je	.LBB2_429
.LBB2_432:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    la	%r14, 1(%r1)
    stc	%r3, 0(%r14,%r6)
    je	.LBB2_430
.LBB2_433:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    la	%r5, 2(%r1)
    stc	%r3, 0(%r5,%r6)
    je	.LBB2_426
.LBB2_434:                              # %bb.next.i479
                                        #   in Loop: Header=BB2_427 Depth=1
    la	%r4, 3(%r1)
    j	.LBB2_426
.LBB2_435:                              # %append_host_pointer.exit492.unr-lcssa
    cgije	%r0, 0, .LBB2_440
.LBB2_436:                              # %bb.next.i479.epil.preheader
    lcgr	%r2, %r1
    aghi	%r2, -1
    agr	%r2, %r8
    lhi	%r3, 0
    j	.LBB2_438
.LBB2_437:                              # %bb.next.i479.epil
                                        #   in Loop: Header=BB2_438 Depth=1
    stc	%r3, 0(%r4,%r6)
    la	%r1, 1(%r1)
    aghi	%r0, -1
    lay	%r2, -1(%r2)
    je	.LBB2_440
.LBB2_438:                              # %bb.next.i479.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r2
    cije	%r10, 1, .LBB2_437
# %bb.439:                              # %bb.next.i479.epil
                                        #   in Loop: Header=BB2_438 Depth=1
    lgr	%r4, %r1
    j	.LBB2_437
.LBB2_440:                              # %append_host_pointer.exit492
    la	%r5, 256(%r11)
    lgr	%r2, %r7
    lgr	%r3, %r11
    lg	%r4, 352(%r15)                  # 8-byte Reload
    lmg	%r6, %r15, 432(%r15)
    jg	asmx_host_replace@PLT
.Lfunc_end2:
    .size	asmx_host_codegen, .Lfunc_end2-asmx_host_codegen
    .cfi_endproc
                                        # -- End function
    .type	verify_no_config,@object        # @verify_no_config
    .section	.rodata,"a",@progbits
    .globl	verify_no_config
verify_no_config:
    .asciz	"--no-default-config"
    .size	verify_no_config, 20

    .type	verify_target,@object           # @verify_target
    .globl	verify_target
verify_target:
    .asciz	"-target"
    .size	verify_target, 8

    .type	verify_object,@object           # @verify_object
    .globl	verify_object
verify_object:
    .asciz	"-c"
    .size	verify_object, 3

    .type	verify_language,@object         # @verify_language
    .globl	verify_language
verify_language:
    .asciz	"-x"
    .size	verify_language, 3

    .type	verify_assembler,@object        # @verify_assembler
    .globl	verify_assembler
verify_assembler:
    .asciz	"assembler"
    .size	verify_assembler, 10

    .type	verify_warnings,@object         # @verify_warnings
    .globl	verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"
    .size	verify_warnings, 24

    .type	verify_thumb,@object            # @verify_thumb
    .globl	verify_thumb
verify_thumb:
    .asciz	"-mthumb"
    .size	verify_thumb, 8

    .type	verify_power,@object            # @verify_power
    .globl	verify_power
verify_power:
    .asciz	"-mabi=elfv2"
    .size	verify_power, 12

    .type	verify_mips,@object             # @verify_mips
    .globl	verify_mips
verify_mips:
    .asciz	"-mabi=64"
    .size	verify_mips, 9

    .type	verify_mips_o32,@object         # @verify_mips_o32
    .globl	verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"
    .size	verify_mips_o32, 9

    .type	verify_output,@object           # @verify_output
    .globl	verify_output
verify_output:
    .asciz	"-o"
    .size	verify_output, 3

    .type	verify_stdio,@object            # @verify_stdio
    .globl	verify_stdio
verify_stdio:
    .asciz	"-"
    .size	verify_stdio, 2

    .type	verify_null,@object             # @verify_null
    .globl	verify_null
verify_null:
    .asciz	"/dev/null"
    .size	verify_null, 10

    .type	verify_write,@object            # @verify_write
    .globl	verify_write
verify_write:
    .asciz	"wb"
    .size	verify_write, 3

    .type	output_assembly,@object         # @output_assembly
    .globl	output_assembly
output_assembly:
    .asciz	"-S"
    .size	output_assembly, 3

    .type	output_llvm,@object             # @output_llvm
    .globl	output_llvm
output_llvm:
    .asciz	"-emit-llvm"
    .size	output_llvm, 11

    .type	output_object_mode,@object      # @output_object_mode
    .globl	output_object_mode
output_object_mode:
    .asciz	"obj"
    .size	output_object_mode, 4

    .type	output_ir_mode,@object          # @output_ir_mode
    .globl	output_ir_mode
output_ir_mode:
    .asciz	"ir"
    .size	output_ir_mode, 3

    .type	output_optimization,@object     # @output_optimization
    .globl	output_optimization
output_optimization:
    .asciz	"-O2"
    .size	output_optimization, 4

    .type	output_warning,@object          # @output_warning
    .globl	output_warning
output_warning:
    .asciz	"-Wno-override-module"
    .size	output_warning, 21

    .type	output_significance,@object     # @output_significance
    .globl	output_significance
output_significance:
    .asciz	"-fno-addrsig"
    .size	output_significance, 13

    .type	output_identification,@object   # @output_identification
    .globl	output_identification
output_identification:
    .asciz	"-fno-ident"
    .size	output_identification, 11

    .type	output_mips_calls,@object       # @output_mips_calls
    .globl	output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"
    .size	output_mips_calls, 14

    .type	output_mips_pic,@object         # @output_mips_pic
    .globl	output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"
    .size	output_mips_pic, 9

    .type	output_mips_data,@object        # @output_mips_data
    .globl	output_mips_data
output_mips_data:
    .asciz	"-G0"
    .size	output_mips_data, 4

    .type	output_atomic_inline,@object    # @output_atomic_inline
    .globl	output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"
    .size	output_atomic_inline, 21

    .type	output_aarch64,@object          # @output_aarch64
    .globl	output_aarch64
output_aarch64:
    .asciz	"aarch64"
    .size	output_aarch64, 8

    .type	output_arm64,@object            # @output_arm64
    .globl	output_arm64
output_arm64:
    .asciz	"arm64"
    .size	output_arm64, 6

    .section	".note.GNU-stack","",@progbits
