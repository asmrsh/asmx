    .file	"<stdin>"
    .text
    .globl	asmx_native_indirect_name       # -- Begin function asmx_native_indirect_name
    .p2align	1
    .type	asmx_native_indirect_name,@function
asmx_native_indirect_name:              # @asmx_native_indirect_name
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lgr	%r1, %r3
    lr	%r0, %r4
    srl	%r0, 8
    lr	%r5, %r4
    srl	%r5, 16
    srlg	%r3, %r4, 32
    srlg	%r14, %r4, 40
    srlg	%r13, %r4, 48
    srlg	%r12, %r4, 56
    stc	%r4, 0(%r1)
    srl	%r4, 24
    stc	%r12, 7(%r1)
    stc	%r13, 6(%r1)
    stc	%r14, 5(%r1)
    stc	%r3, 4(%r1)
    lgrl	%r3, native_indirect_name@GOT
    stc	%r4, 3(%r1)
    stc	%r5, 2(%r1)
    lghi	%r5, 0
    stc	%r0, 1(%r1)
    lgr	%r4, %r1
    lmg	%r12, %r15, 96(%r15)
    jg	asmx_render@PLT
.Lfunc_end0:
    .size	asmx_native_indirect_name, .Lfunc_end0-asmx_native_indirect_name
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_indirect   # -- Begin function asmx_register_native_indirect
    .p2align	1
    .type	asmx_register_native_indirect,@function
asmx_register_native_indirect:          # @asmx_register_native_indirect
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
    aghi	%r15, -192
    .cfi_def_cfa_offset 352
    lgr	%r11, %r2
    lhi	%r8, 1
.LBB1_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r11)
    cije	%r0, 0, .LBB1_19
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB1_1 Depth=1
    cije	%r0, 61, .LBB1_10
# %bb.3:                                # %next.28
                                        #   in Loop: Header=BB1_1 Depth=1
    llc	%r0, 1(%r11)
    cije	%r0, 0, .LBB1_19
# %bb.4:                                # %next.28
                                        #   in Loop: Header=BB1_1 Depth=1
    cije	%r0, 61, .LBB1_11
# %bb.5:                                # %next.28.1
                                        #   in Loop: Header=BB1_1 Depth=1
    llc	%r0, 2(%r11)
    cije	%r0, 0, .LBB1_19
# %bb.6:                                # %next.28.1
                                        #   in Loop: Header=BB1_1 Depth=1
    cije	%r0, 61, .LBB1_12
# %bb.7:                                # %next.28.2
                                        #   in Loop: Header=BB1_1 Depth=1
    llc	%r0, 3(%r11)
    cije	%r0, 0, .LBB1_19
# %bb.8:                                # %next.28.2
                                        #   in Loop: Header=BB1_1 Depth=1
    cije	%r0, 61, .LBB1_13
# %bb.9:                                # %next.28.3
                                        #   in Loop: Header=BB1_1 Depth=1
    la	%r11, 4(%r11)
    j	.LBB1_1
.LBB1_10:                               # %bb.scan.bb.parsesplitsplit_crit_edge
    stg	%r3, 184(%r15)                  # 8-byte Spill
    lgr	%r13, %r11
    j	.LBB1_14
.LBB1_11:                               # %bb.parsesplitsplitsplit
    stg	%r3, 184(%r15)                  # 8-byte Spill
    la	%r13, 1(%r11)
    la	%r11, 1(%r11)
    j	.LBB1_14
.LBB1_12:                               # %next.28.1.bb.parsesplit_crit_edge
    stg	%r3, 184(%r15)                  # 8-byte Spill
    la	%r13, 2(%r11)
    la	%r11, 2(%r11)
    j	.LBB1_14
.LBB1_13:                               # %next.28.2.bb.parse_crit_edge
    stg	%r3, 184(%r15)                  # 8-byte Spill
    la	%r13, 3(%r11)
    la	%r11, 3(%r11)
.LBB1_14:                               # %bb.parse
    stg	%r4, 176(%r15)                  # 8-byte Spill
    lgr	%r12, %r4
    aghi	%r12, 4096
    mvi	0(%r13), 0
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    mvi	0(%r13), 61
    cgije	%r2, 0, .LBB1_19
# %bb.15:                               # %next.43
    lb	%r0, 6(%r12)
    lb	%r1, 7(%r12)
    lb	%r2, 5(%r12)
    lb	%r3, 4(%r12)
    lb	%r9, 0(%r12)
    lb	%r13, 1(%r12)
    lb	%r5, 3(%r12)
    lb	%r6, 2(%r12)
    llgcr	%r4, %r9
    rosbg	%r4, %r13, 48, 55, 8
    rosbg	%r4, %r5, 32, 39, 24
    rosbg	%r4, %r6, 40, 47, 16
    risbg	%r10, %r3, 24, 159, 32
    rosbg	%r10, %r2, 16, 23, 40
    lr	%r10, %r4
    sllg	%r7, %r1, 56
    rosbg	%r7, %r0, 8, 15, 48
    ogr	%r7, %r10
    cgijle	%r7, 0, .LBB1_19
# %bb.16:                               # %next.49
    stg	%r5, 168(%r15)                  # 8-byte Spill
    la	%r11, 1(%r11)
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    clgfi	%r2, 3999
    jh	.LBB1_19
# %bb.17:                               # %next.58
    la	%r0, 1(%r2)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 32
    srlg	%r1, %r10, 40
    srlg	%r2, %r7, 48
    srlg	%r3, %r7, 56
    lg	%r10, 176(%r15)                 # 8-byte Reload
    stcy	%r9, 4096(%r10)
    stcy	%r13, 4097(%r10)
    stcy	%r3, 4103(%r10)
    stcy	%r2, 4102(%r10)
    stcy	%r1, 4101(%r10)
    lgrl	%r3, native_indirect_name@GOT
    stcy	%r0, 4100(%r10)
    stcy	%r6, 4098(%r10)
    lghi	%r5, 0
    lg	%r0, 168(%r15)                  # 8-byte Reload
    stcy	%r0, 4099(%r10)
    lgr	%r2, %r10
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    la	%r0, 1(%r2)
    mvi	0(%r2), 61
    lgr	%r2, %r0
    lgr	%r3, %r11
    lg	%r4, 160(%r15)                  # 8-byte Reload
    brasl	%r14, memcpy@PLT
    lghi	%r3, 1
    lgr	%r2, %r10
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r12
    brasl	%r14, asmx_register_native_signature@PLT
    cijlh	%r2, 0, .LBB1_19
# %bb.18:                               # %next.88
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lrvg	%r1, 16(%r1)
    llihh	%r0, 768
    stg	%r0, 8(%r1)
    lhi	%r8, 0
.LBB1_19:                               # %common.ret
    llgfr	%r2, %r8
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_register_native_indirect, .Lfunc_end1-asmx_register_native_indirect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_find_native_external_data  # -- Begin function asmx_find_native_external_data
    .p2align	1
    .type	asmx_find_native_external_data,@function
asmx_find_native_external_data:         # @asmx_find_native_external_data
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
    lrvg	%r11, 56(%r3)
    lghi	%r13, 0
    cgije	%r11, 0, .LBB2_5
# %bb.1:                                # %next.100.preheader
    lgr	%r12, %r2
.LBB2_2:                                # %next.100
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 8(%r11)
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_4
# %bb.3:                                # %next.109
                                        #   in Loop: Header=BB2_2 Depth=1
    lrvg	%r11, 0(%r11)
    cgijlh	%r11, 0, .LBB2_2
    j	.LBB2_5
.LBB2_4:
    lgr	%r13, %r11
.LBB2_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_find_native_external_data, .Lfunc_end2-asmx_find_native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_external_data # -- Begin function asmx_register_native_external_data
    .p2align	1
    .type	asmx_register_native_external_data,@function
asmx_register_native_external_data:     # @asmx_register_native_external_data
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
    lgr	%r13, %r3
    lgr	%r12, %r2
    brasl	%r14, asmx_is_identifier@PLT
    lhi	%r11, 1
    cgije	%r2, 0, .LBB3_4
# %bb.1:                                # %next.121
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_find_native_external_data@PLT
    cgijlh	%r2, 0, .LBB3_4
# %bb.2:                                # %next.128
    lghi	%r2, 24
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB3_4
# %bb.3:                                # %next.132
    lg	%r0, 56(%r13)
    stg	%r0, 0(%r2)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 8(%r2)
    srl	%r12, 24
    stc	%r0, 9(%r2)
    stc	%r1, 10(%r2)
    stc	%r12, 11(%r2)
    stc	%r3, 12(%r2)
    stc	%r4, 13(%r2)
    stc	%r5, 14(%r2)
    stc	%r14, 15(%r2)
    mvghi	16(%r2), 0
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    lr	%r3, %r2
    srl	%r3, 24
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r12, 63(%r13)
    stc	%r14, 62(%r13)
    stc	%r5, 61(%r13)
    stc	%r4, 60(%r13)
    stc	%r3, 59(%r13)
    stc	%r1, 58(%r13)
    stc	%r2, 56(%r13)
    stc	%r0, 57(%r13)
    lhi	%r11, 0
.LBB3_4:                                # %common.ret
    llgfr	%r2, %r11
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_register_native_external_data, .Lfunc_end3-asmx_register_native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	asmx_get_native_signature       # -- Begin function asmx_get_native_signature
    .p2align	1
    .type	asmx_get_native_signature,@function
asmx_get_native_signature:              # @asmx_get_native_signature
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB4_2
# %bb.1:                                # %next.156
    lrvg	%r2, 0(%r2)
    aghi	%r2, -40
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.LBB4_2:
    lghi	%r2, 0
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_get_native_signature, .Lfunc_end4-asmx_get_native_signature
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_signature  # -- Begin function asmx_register_native_signature
    .p2align	1
    .type	asmx_register_native_signature,@function
asmx_register_native_signature:         # @asmx_register_native_signature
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
    lgr	%r13, %r4
    lghi	%r12, 0
    lhi	%r7, 1
.LBB5_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_16
# %bb.3:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 1(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.4:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_17
# %bb.5:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 2(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.6:                                # %next.176.1
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_18
# %bb.7:                                # %next.176.2
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 3(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.8:                                # %next.176.2
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_19
# %bb.9:                                # %next.176.3
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 4(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.10:                               # %next.176.3
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_20
# %bb.11:                               # %next.176.4
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 5(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.12:                               # %next.176.4
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_21
# %bb.13:                               # %next.176.5
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r0, 6(%r12,%r2)
    cije	%r0, 0, .LBB5_34
# %bb.14:                               # %next.176.5
                                        #   in Loop: Header=BB5_1 Depth=1
    cije	%r0, 61, .LBB5_22
# %bb.15:                               # %next.176.6
                                        #   in Loop: Header=BB5_1 Depth=1
    la	%r12, 7(%r12)
    cghi	%r12, 3801
    jlh	.LBB5_1
    j	.LBB5_34
.LBB5_16:                               # %bb.allocatesplitsplitsplitsplitsplitsplit
    lgr	%r9, %r5
    lgr	%r6, %r3
    lgr	%r10, %r2
    lgr	%r8, %r2
    agr	%r8, %r12
    j	.LBB5_23
.LBB5_17:                               # %next.176.bb.allocatesplitsplitsplitsplitsplit_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    la	%r0, 1(%r12)
    lgr	%r10, %r2
    la	%r8, 1(%r12,%r2)
    lgr	%r12, %r0
    j	.LBB5_23
.LBB5_18:                               # %next.176.1.bb.allocatesplitsplitsplitsplit_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    la	%r0, 2(%r12)
    lgr	%r10, %r2
    la	%r8, 2(%r12,%r2)
    lgr	%r12, %r0
    j	.LBB5_23
.LBB5_19:                               # %next.176.2.bb.allocatesplitsplitsplit_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    la	%r0, 3(%r12)
    lgr	%r10, %r2
    la	%r8, 3(%r12,%r2)
    lgr	%r12, %r0
    j	.LBB5_23
.LBB5_20:                               # %next.176.3.bb.allocatesplitsplit_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    la	%r0, 4(%r12)
    lgr	%r10, %r2
    la	%r8, 4(%r12,%r2)
    lgr	%r12, %r0
    j	.LBB5_23
.LBB5_21:                               # %next.176.4.bb.allocatesplit_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    la	%r0, 5(%r12)
    lgr	%r10, %r2
    la	%r8, 5(%r12,%r2)
    lgr	%r12, %r0
    j	.LBB5_23
.LBB5_22:                               # %next.176.5.bb.allocate_crit_edge
    lgr	%r9, %r5
    lgr	%r6, %r3
    lgr	%r10, %r2
    la	%r8, 6(%r2,%r12)
    la	%r12, 6(%r12)
.LBB5_23:                               # %bb.allocate
    la	%r3, 41(%r12)
    lghi	%r2, 1
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB5_34
# %bb.24:                               # %next.190
    lgr	%r11, %r2
    la	%r8, 1(%r8)
    lgr	%r2, %r8
    lgr	%r3, %r11
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_26
# %bb.25:                               # %next.202
    lrvg	%r0, 0(%r11)
    clgijle	%r0, 8, .LBB5_27
    j	.LBB5_33
.LBB5_26:                               # %bb.typed
    lgr	%r2, %r8
    lgr	%r3, %r11
    lgr	%r4, %r9
    brasl	%r14, asmx_parse_native_contract@PLT
    cgije	%r2, 0, .LBB5_33
.LBB5_27:                               # %bb.name
    la	%r2, 40(%r11)
    lgr	%r3, %r10
    lgr	%r4, %r12
    brasl	%r14, memcpy@PLT
    la	%r2, 40(%r11)
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB5_33
# %bb.28:                               # %next.231
    la	%r2, 40(%r11)
    lgr	%r3, %r13
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB5_30
# %bb.29:                               # %asmx_get_native_signature.exit
    lrvg	%r0, 0(%r2)
    cgijlh	%r0, 40, .LBB5_33
.LBB5_30:                               # %next.238
    la	%r2, 40(%r11)
    lgr	%r3, %r13
    brasl	%r14, asmx_symbols_insert@PLT
    cgije	%r2, 0, .LBB5_33
# %bb.31:                               # %next.245
    cije	%r6, 0, .LBB5_35
# %bb.32:                               # %bb.declaration
    llihh	%r0, 512
    stg	%r0, 8(%r11)
    l	%r0, 18(%r13)
    lh	%r1, 16(%r13)
    lh	%r2, 22(%r13)
    st	%r0, 34(%r11)
    sth	%r1, 32(%r11)
    sth	%r2, 38(%r11)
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
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r2, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    stc	%r11, 16(%r13)
    j	.LBB5_36
.LBB5_33:                               # %bb.release
    lgr	%r2, %r11
    brasl	%r14, free@PLT
.LBB5_34:                               # %common.ret
    llgfr	%r2, %r7
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB5_35:                               # %next.247
    lrvg	%r1, 8(%r13)
    la	%r0, 1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r1, 9(%r13)
.LBB5_36:                               # %common.ret
    lhi	%r7, 0
    j	.LBB5_34
.Lfunc_end5:
    .size	asmx_register_native_signature, .Lfunc_end5-asmx_register_native_signature
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_call_symbol         # -- Begin function asmx_native_call_symbol
    .p2align	1
    .type	asmx_native_call_symbol,@function
asmx_native_call_symbol:                # @asmx_native_call_symbol
# %bb.0:                                # %entry
    lgr	%r1, %r2
.LBB6_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r1)
    cije	%r0, 0, .LBB6_19
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB6_1 Depth=1
    cije	%r0, 64, .LBB6_10
# %bb.3:                                # %next.279
                                        #   in Loop: Header=BB6_1 Depth=1
    llc	%r0, 1(%r1)
    cije	%r0, 0, .LBB6_19
# %bb.4:                                # %next.279
                                        #   in Loop: Header=BB6_1 Depth=1
    cije	%r0, 64, .LBB6_11
# %bb.5:                                # %next.279.1
                                        #   in Loop: Header=BB6_1 Depth=1
    llc	%r0, 2(%r1)
    cije	%r0, 0, .LBB6_19
# %bb.6:                                # %next.279.1
                                        #   in Loop: Header=BB6_1 Depth=1
    cije	%r0, 64, .LBB6_12
# %bb.7:                                # %next.279.2
                                        #   in Loop: Header=BB6_1 Depth=1
    llc	%r0, 3(%r1)
    cije	%r0, 0, .LBB6_19
# %bb.8:                                # %next.279.2
                                        #   in Loop: Header=BB6_1 Depth=1
    cije	%r0, 64, .LBB6_13
# %bb.9:                                # %next.279.3
                                        #   in Loop: Header=BB6_1 Depth=1
    la	%r1, 4(%r1)
    j	.LBB6_1
.LBB6_10:                               # %bb.scan.bb.check_psplitsplit_crit_edge
    lgr	%r3, %r1
    j	.LBB6_14
.LBB6_11:                               # %bb.check_psplitsplitsplit
    la	%r3, 1(%r1)
    la	%r1, 1(%r1)
    j	.LBB6_14
.LBB6_12:                               # %next.279.1.bb.check_psplit_crit_edge
    la	%r3, 2(%r1)
    la	%r1, 2(%r1)
    j	.LBB6_14
.LBB6_13:                               # %next.279.2.bb.check_p_crit_edge
    la	%r3, 3(%r1)
    la	%r1, 3(%r1)
.LBB6_14:                               # %bb.check_p
    llc	%r0, 1(%r1)
    nill	%r0, 65503
    chi	%r0, 80
    lghi	%r0, 0
    jlh	.LBB6_20
# %bb.15:                               # %next.289
    llc	%r4, 2(%r1)
    nill	%r4, 65503
    cijlh	%r4, 76, .LBB6_20
# %bb.16:                               # %next.297
    llc	%r4, 3(%r1)
    nill	%r4, 65503
    cijlh	%r4, 84, .LBB6_20
# %bb.17:                               # %next.305
    cli	4(%r1), 0
    jlh	.LBB6_20
# %bb.18:                               # %next.309
    mvi	0(%r3), 0
.LBB6_19:                               # %common.ret
    lgr	%r0, %r2
.LBB6_20:                               # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end6:
    .size	asmx_native_call_symbol, .Lfunc_end6-asmx_native_call_symbol
                                        # -- End function
    .globl	asmx_get_native_call_signature  # -- Begin function asmx_get_native_call_signature
    .p2align	1
    .type	asmx_get_native_call_signature,@function
asmx_get_native_call_signature:         # @asmx_get_native_call_signature
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r1, %r2
.LBB7_1:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r1)
    cije	%r0, 0, .LBB7_19
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB7_1 Depth=1
    cije	%r0, 64, .LBB7_10
# %bb.3:                                # %next.279.i
                                        #   in Loop: Header=BB7_1 Depth=1
    llc	%r0, 1(%r1)
    cije	%r0, 0, .LBB7_19
# %bb.4:                                # %next.279.i
                                        #   in Loop: Header=BB7_1 Depth=1
    cije	%r0, 64, .LBB7_11
# %bb.5:                                # %next.279.i.1
                                        #   in Loop: Header=BB7_1 Depth=1
    llc	%r0, 2(%r1)
    cije	%r0, 0, .LBB7_19
# %bb.6:                                # %next.279.i.1
                                        #   in Loop: Header=BB7_1 Depth=1
    cije	%r0, 64, .LBB7_12
# %bb.7:                                # %next.279.i.2
                                        #   in Loop: Header=BB7_1 Depth=1
    llc	%r0, 3(%r1)
    cije	%r0, 0, .LBB7_19
# %bb.8:                                # %next.279.i.2
                                        #   in Loop: Header=BB7_1 Depth=1
    cije	%r0, 64, .LBB7_13
# %bb.9:                                # %next.279.i.3
                                        #   in Loop: Header=BB7_1 Depth=1
    la	%r1, 4(%r1)
    j	.LBB7_1
.LBB7_10:                               # %bb.scan.i.bb.check_p.isplitsplit_crit_edge
    lgr	%r4, %r1
    j	.LBB7_14
.LBB7_11:                               # %bb.check_p.isplitsplitsplit
    la	%r4, 1(%r1)
    la	%r1, 1(%r1)
    j	.LBB7_14
.LBB7_12:                               # %next.279.i.1.bb.check_p.isplit_crit_edge
    la	%r4, 2(%r1)
    la	%r1, 2(%r1)
    j	.LBB7_14
.LBB7_13:                               # %next.279.i.2.bb.check_p.i_crit_edge
    la	%r4, 3(%r1)
    la	%r1, 3(%r1)
.LBB7_14:                               # %bb.check_p.i
    llc	%r0, 1(%r1)
    nill	%r0, 65503
    lghi	%r13, 0
    cijlh	%r0, 80, .LBB7_22
# %bb.15:                               # %next.289.i
    llc	%r0, 2(%r1)
    nill	%r0, 65503
    cijlh	%r0, 76, .LBB7_22
# %bb.16:                               # %next.297.i
    llc	%r0, 3(%r1)
    nill	%r0, 65503
    cijlh	%r0, 84, .LBB7_22
# %bb.17:                               # %next.305.i
    cli	4(%r1), 0
    jlh	.LBB7_22
# %bb.18:                               # %next.309.i
    mvi	0(%r4), 0
.LBB7_19:                               # %asmx_native_call_symbol.exit
    lghi	%r13, 0
    cgije	%r2, 0, .LBB7_22
# %bb.20:                               # %next.321
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB7_22
# %bb.21:                               # %next.156.i
    lrvg	%r13, 0(%r2)
    aghi	%r13, -40
.LBB7_22:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_get_native_call_signature, .Lfunc_end7-asmx_get_native_call_signature
    .cfi_endproc
                                        # -- End function
    .type	native_indirect_name,@object    # @native_indirect_name
    .section	.rodata,"a",@progbits
    .globl	native_indirect_name
native_indirect_name:
    .asciz	"__asmx_indirect_#0"
    .size	native_indirect_name, 19

    .section	".note.GNU-stack","",@progbits
