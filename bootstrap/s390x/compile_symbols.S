    .file	"<stdin>"
    .text
    .globl	asmx_find_contract              # -- Begin function asmx_find_contract
    .p2align	1
    .type	asmx_find_contract,@function
asmx_find_contract:                     # @asmx_find_contract
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB0_2
# %bb.1:                                # %next.8
    lrvg	%r1, 0(%r2)
    lrvg	%r2, -8(%r1)
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.LBB0_2:
    lghi	%r2, 0
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_find_contract, .Lfunc_end0-asmx_find_contract
    .cfi_endproc
                                        # -- End function
    .globl	compiler_note_type              # -- Begin function compiler_note_type
    .p2align	1
    .type	compiler_note_type,@function
compiler_note_type:                     # @compiler_note_type
# %bb.0:                                # %entry
    clgijl	%r2, 7, .LBB1_3
# %bb.1:                                # %next.23
    mvi	0(%r3), 1
    clgibl	%r2, 13, 0(%r14)
.LBB1_2:                                # %next.29
    mvi	1(%r3), 1
.LBB1_3:                                # %bb.done
    br	%r14
.Lfunc_end1:
    .size	compiler_note_type, .Lfunc_end1-compiler_note_type
                                        # -- End function
    .globl	compiler_remember_contract      # -- Begin function compiler_remember_contract
    .p2align	1
    .type	compiler_remember_contract,@function
compiler_remember_contract:             # @compiler_remember_contract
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
    lgr	%r10, %r2
    lrvg	%r9, 16(%r2)
    lgr	%r11, %r4
    lgr	%r12, %r3
    lgr	%r2, %r9
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB2_2
# %bb.1:                                # %asmx_find_contract.exit
    lrvg	%r1, 0(%r2)
    llc	%r0, -3(%r1)
    llc	%r2, -4(%r1)
    llc	%r3, -5(%r1)
    llc	%r4, -2(%r1)
    llc	%r5, -1(%r1)
    llc	%r14, -8(%r1)
    llc	%r13, -7(%r1)
    llc	%r1, -6(%r1)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r13
    or	%r5, %r1
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    lhi	%r0, 1
    jl	.LBB2_14
.LBB2_2:                                # %next.43
    stg	%r12, 192(%r15)                 # 8-byte Spill
    lb	%r0, 6(%r10)
    lb	%r1, 7(%r10)
    lb	%r2, 5(%r10)
    lb	%r3, 4(%r10)
    lb	%r4, 0(%r10)
    lb	%r12, 1(%r10)
    lb	%r13, 3(%r10)
    lb	%r5, 2(%r10)
    stg	%r4, 168(%r15)                  # 8-byte Spill
    llgcr	%r4, %r4
    rosbg	%r4, %r12, 48, 55, 8
    rosbg	%r4, %r13, 32, 39, 24
    stg	%r5, 176(%r15)                  # 8-byte Spill
    rosbg	%r4, %r5, 40, 47, 16
    risbg	%r6, %r3, 24, 159, 32
    rosbg	%r6, %r2, 16, 23, 40
    lr	%r6, %r4
    sllg	%r8, %r1, 56
    rosbg	%r8, %r0, 8, 15, 48
    ogr	%r8, %r6
    sllg	%r7, %r8, 3
    stg	%r9, 184(%r15)                  # 8-byte Spill
    lgr	%r2, %r9
    brasl	%r14, strlen@PLT
    lgr	%r9, %r2
    la	%r2, 25(%r2,%r7)
    brasl	%r14, malloc@PLT
    lhi	%r0, 1
    cgije	%r2, 0, .LBB2_14
# %bb.3:                                # %next.62
    lb	%r1, 12(%r10)
    lb	%r3, 13(%r10)
    lrv	%r0, 8(%r10)
    risbg	%r4, %r1, 24, 159, 32
    llgc	%r5, 14(%r10)
    lgb	%r14, 15(%r10)
    rosbg	%r4, %r3, 16, 23, 40
    stg	%r13, 160(%r15)                 # 8-byte Spill
    l	%r13, 8(%r10)
    lr	%r4, %r0
    sllg	%r0, %r5, 48
    rosbg	%r0, %r14, 0, 7, 56
    ogr	%r0, %r4
    stc	%r3, 5(%r2)
    stc	%r1, 4(%r2)
    st	%r13, 0(%r2)
    stc	%r14, 7(%r2)
    stc	%r5, 6(%r2)
    srlg	%r1, %r6, 32
    srlg	%r3, %r6, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r12, 9(%r2)
    lg	%r14, 168(%r15)                 # 8-byte Reload
    stc	%r14, 8(%r2)
    stc	%r5, 15(%r2)
    stc	%r4, 14(%r2)
    stc	%r3, 13(%r2)
    stc	%r1, 12(%r2)
    lg	%r1, 176(%r15)                  # 8-byte Reload
    stc	%r1, 10(%r2)
    lg	%r1, 160(%r15)                  # 8-byte Reload
    stc	%r1, 11(%r2)
    clgijl	%r0, 7, .LBB2_6
# %bb.4:                                # %next.23.i
    mvi	0(%r11), 1
    clgijl	%r0, 13, .LBB2_6
# %bb.5:                                # %next.29.i
    mvi	1(%r11), 1
.LBB2_6:                                # %compiler_note_type.exit
    la	%r4, 1(%r9)
    la	%r1, 24(%r7)
    cgije	%r8, 0, .LBB2_12
# %bb.7:                                # %next.79.lr.ph
    la	%r3, 32(%r10)
    la	%r5, 16(%r2)
    lghi	%r14, 0
    j	.LBB2_9
.LBB2_8:                                # %compiler_note_type.exit36
                                        #   in Loop: Header=BB2_9 Depth=1
    la	%r14, 1(%r14)
    la	%r5, 8(%r5)
    la	%r3, 16(%r3)
    clgrjhe	%r14, %r8, .LBB2_12
.LBB2_9:                                # %next.79
                                        # =>This Inner Loop Header: Depth=1
    lb	%r13, 4(%r3)
    lb	%r12, 5(%r3)
    lrv	%r0, 0(%r3)
    risbg	%r10, %r13, 24, 159, 32
    llgc	%r9, 6(%r3)
    lgb	%r7, 7(%r3)
    rosbg	%r10, %r12, 16, 23, 40
    l	%r6, 0(%r3)
    lr	%r10, %r0
    sllg	%r0, %r9, 48
    rosbg	%r0, %r7, 0, 7, 56
    ogr	%r0, %r10
    stc	%r12, 5(%r5)
    stc	%r13, 4(%r5)
    st	%r6, 0(%r5)
    stc	%r7, 7(%r5)
    stc	%r9, 6(%r5)
    clgijl	%r0, 7, .LBB2_8
# %bb.10:                               # %next.23.i30
                                        #   in Loop: Header=BB2_9 Depth=1
    mvi	0(%r11), 1
    clgijl	%r0, 13, .LBB2_8
# %bb.11:                               # %next.29.i33
                                        #   in Loop: Header=BB2_9 Depth=1
    mvi	1(%r11), 1
    j	.LBB2_8
.LBB2_12:                               # %bb.insert
    la	%r10, 0(%r2,%r1)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r13, %r2, 48
    srlg	%r12, %r2, 56
    stcy	%r2, -8(%r2,%r1)
    lr	%r11, %r2
    srl	%r11, 24
    stcy	%r12, -1(%r2,%r1)
    stcy	%r13, -2(%r2,%r1)
    stcy	%r14, -3(%r2,%r1)
    stcy	%r5, -4(%r2,%r1)
    stcy	%r11, -5(%r2,%r1)
    stcy	%r3, -6(%r2,%r1)
    lgr	%r11, %r2
    stcy	%r0, -7(%r2,%r1)
    lgr	%r2, %r10
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, memcpy@PLT
    lgr	%r2, %r10
    lg	%r3, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_symbols_insert@PLT
    lhi	%r0, 0
    cgijlh	%r2, 0, .LBB2_14
# %bb.13:                               # %next.122
    lgr	%r2, %r11
    brasl	%r14, free@PLT
    lhi	%r0, 1
.LBB2_14:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	compiler_remember_contract, .Lfunc_end2-compiler_remember_contract
    .cfi_endproc
                                        # -- End function
    .globl	asmx_collect_contracts          # -- Begin function asmx_collect_contracts
    .p2align	1
    .type	asmx_collect_contracts,@function
asmx_collect_contracts:                 # @asmx_collect_contracts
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
    lgr	%r10, %r6
    lgr	%r9, %r5
    lgr	%r8, %r4
    lgr	%r7, %r3
    lgr	%r12, %r2
    la	%r13, 24(%r3)
    lghi	%r11, -2
.LBB3_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r4, 0
    lgr	%r2, %r12
    lgr	%r3, %r7
    lg	%r5, 320(%r15)
    lg	%r6, 328(%r15)
    brasl	%r14, asmx_host_tokenize@PLT
    cgije	%r2, -1, .LBB3_6
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB3_1 Depth=1
    cgije	%r2, 0, .LBB3_7
# %bb.3:                                # %next.151
                                        #   in Loop: Header=BB3_1 Depth=1
    lrvg	%r2, 0(%r13)
    brasl	%r14, asmx_directive_kind@PLT
    lay	%r0, -3(%r2)
    clgrjl	%r0, %r11, .LBB3_1
# %bb.4:                                # %bb.parse
                                        #   in Loop: Header=BB3_1 Depth=1
    lrvg	%r3, 792(%r7)
    la	%r2, 24(%r7)
    lgr	%r4, %r8
    brasl	%r14, asmx_signature@PLT
    cgije	%r2, 0, .LBB3_6
# %bb.5:                                # %next.173
                                        #   in Loop: Header=BB3_1 Depth=1
    lgr	%r2, %r8
    lgr	%r3, %r9
    lgr	%r4, %r10
    brasl	%r14, compiler_remember_contract@PLT
    cije	%r2, 0, .LBB3_1
.LBB3_6:                                # %common.ret
    lghi	%r2, 1
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB3_7:                                # %bb.rewind
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r12
    lmg	%r6, %r15, 208(%r15)
    jg	fseek@PLT
.Lfunc_end3:
    .size	asmx_collect_contracts, .Lfunc_end3-asmx_collect_contracts
    .cfi_endproc
                                        # -- End function
    .globl	asmx_reference_label            # -- Begin function asmx_reference_label
    .p2align	1
    .type	asmx_reference_label,@function
asmx_reference_label:                   # @asmx_reference_label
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
    lgr	%r13, %r5
    lgr	%r9, %r4
    lgr	%r10, %r3
    lgr	%r8, %r2
    brasl	%r14, asmx_is_identifier@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB4_11
# %bb.1:                                # %next.200
    lgr	%r2, %r8
    lgr	%r3, %r9
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB4_6
# %bb.2:                                # %bb.found
    lrvg	%r1, 0(%r2)
    lrvg	%r12, -8(%r1)
    cije	%r10, 0, .LBB4_10
# %bb.3:                                # %next.263
    llc	%r0, -9(%r1)
    llc	%r2, -10(%r1)
    llc	%r3, -11(%r1)
    llc	%r4, -16(%r1)
    llc	%r5, -15(%r1)
    llc	%r14, -14(%r1)
    llc	%r10, -13(%r1)
    llc	%r9, -12(%r1)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r10
    or	%r5, %r9
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    jl	.LBB4_11
# %bb.4:                                # %next.267
    llihh	%r0, 256
    stg	%r0, -16(%r1)
    lghi	%r0, -1
.LBB4_5:                                # %bb.success.sink.split
    lrvg	%r1, 0(%r13)
    agr	%r1, %r0
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    srlg	%r3, %r1, 32
    srlg	%r4, %r1, 40
    srlg	%r5, %r1, 48
    srlg	%r14, %r1, 56
    stc	%r1, 0(%r13)
    srl	%r1, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r1, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r0, 1(%r13)
    j	.LBB4_10
.LBB4_6:                                # %next.207
    lgr	%r2, %r6
    brasl	%r14, asmx_host_graph_block@PLT
    cgije	%r2, 0, .LBB4_11
# %bb.7:                                # %next.212
    lgr	%r12, %r2
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    lgr	%r6, %r2
    la	%r2, 17(%r2)
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB4_11
# %bb.8:                                # %next.224
    lgr	%r7, %r2
    la	%r4, 1(%r6)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    lr	%r2, %r10
    srl	%r2, 24
    stc	%r10, 0(%r7)
    stc	%r2, 3(%r7)
    stc	%r1, 2(%r7)
    stc	%r0, 1(%r7)
    mvhi	4(%r7), 0
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 8(%r7)
    lr	%r6, %r12
    srl	%r6, 24
    stc	%r14, 15(%r7)
    stc	%r5, 14(%r7)
    stc	%r3, 13(%r7)
    stc	%r2, 12(%r7)
    stc	%r6, 11(%r7)
    stc	%r1, 10(%r7)
    la	%r2, 16(%r7)
    stc	%r0, 9(%r7)
    lgr	%r3, %r8
    brasl	%r14, memcpy@PLT
    la	%r2, 16(%r7)
    lgr	%r3, %r9
    brasl	%r14, asmx_symbols_insert@PLT
    cgije	%r2, 0, .LBB4_12
# %bb.9:                                # %next.246
    cije	%r10, 0, .LBB4_13
.LBB4_10:                               # %bb.success
    lgr	%r11, %r12
.LBB4_11:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB4_12:                               # %bb.release
    lgr	%r2, %r7
    brasl	%r14, free@PLT
    j	.LBB4_11
.LBB4_13:
    lghi	%r0, 1
    j	.LBB4_5
.Lfunc_end4:
    .size	asmx_reference_label, .Lfunc_end4-asmx_reference_label
    .cfi_endproc
                                        # -- End function
    .globl	asmx_reference_function         # -- Begin function asmx_reference_function
    .p2align	1
    .type	asmx_reference_function,@function
asmx_reference_function:                # @asmx_reference_function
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
    lgr	%r10, %r3
    clfi	%r10, 4294967293
    lgr	%r12, %r5
    lgr	%r13, %r4
    lgr	%r11, %r2
    jle	.LBB5_2
# %bb.1:                                # %bb.data_symbol
    brasl	%r14, asmx_is_data_name@PLT
    j	.LBB5_3
.LBB5_2:                                # %next.290
    brasl	%r14, asmx_is_identifier@PLT
.LBB5_3:                                # %bb.lookup
    lhi	%r7, 0
    cgije	%r2, 0, .LBB5_15
# %bb.4:                                # %next.298
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB5_10
# %bb.5:                                # %bb.found
    lrvg	%r1, 0(%r2)
    lrv	%r0, -8(%r1)
    llgfr	%r2, %r10
    clgfr	%r2, %r0
    jlh	.LBB5_15
# %bb.6:                                # %next.359
    cije	%r13, 0, .LBB5_9
# %bb.7:                                # %next.361
    llc	%r0, -4(%r1)
    llc	%r2, -3(%r1)
    llc	%r3, -2(%r1)
    llc	%r4, -1(%r1)
    or	%r2, %r0
    or	%r2, %r3
    or	%r2, %r4
    jl	.LBB5_15
# %bb.8:                                # %next.365
    llilh	%r0, 256
    sty	%r0, -4(%r1)
    lrvg	%r1, 0(%r6)
    lay	%r0, -1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r6)
    srl	%r0, 24
    stc	%r14, 7(%r6)
    stc	%r5, 6(%r6)
    stc	%r4, 5(%r6)
    stc	%r3, 4(%r6)
    stc	%r0, 3(%r6)
    stc	%r2, 2(%r6)
    stc	%r1, 1(%r6)
.LBB5_9:                                # %common.ret
    lhi	%r7, 1
    j	.LBB5_15
.LBB5_10:                               # %next.305
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    la	%r2, 9(%r2)
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB5_15
# %bb.11:                               # %next.317
    lgr	%r9, %r2
    la	%r4, 1(%r8)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    stc	%r10, 0(%r2)
    srl	%r10, 24
    stc	%r10, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    lr	%r2, %r13
    srl	%r2, 24
    stc	%r13, 4(%r9)
    stc	%r2, 7(%r9)
    stc	%r1, 6(%r9)
    la	%r2, 8(%r9)
    stc	%r0, 5(%r9)
    lgr	%r3, %r11
    brasl	%r14, memcpy@PLT
    la	%r2, 8(%r9)
    lgr	%r3, %r12
    brasl	%r14, asmx_symbols_insert@PLT
    cgije	%r2, 0, .LBB5_14
# %bb.12:                               # %next.339
    lhi	%r7, 1
    cijlh	%r13, 0, .LBB5_15
# %bb.13:                               # %next.341
    lrvg	%r1, 0(%r6)
    la	%r0, 1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r6)
    srl	%r0, 24
    stc	%r14, 7(%r6)
    stc	%r5, 6(%r6)
    stc	%r4, 5(%r6)
    stc	%r3, 4(%r6)
    stc	%r0, 3(%r6)
    stc	%r2, 2(%r6)
    stc	%r1, 1(%r6)
    j	.LBB5_15
.LBB5_14:                               # %bb.release
    lgr	%r2, %r9
    brasl	%r14, free@PLT
.LBB5_15:                               # %common.ret
    llgfr	%r2, %r7
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_reference_function, .Lfunc_end5-asmx_reference_function
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
