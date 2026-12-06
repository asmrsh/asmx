    .file	"<stdin>"
    .text
    .globl	asmx_clear_reservation          # -- Begin function asmx_clear_reservation
    .p2align	1
    .type	asmx_clear_reservation,@function
asmx_clear_reservation:                 # @asmx_clear_reservation
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    lrvg	%r2, 80(%r2)
    brasl	%r14, free@PLT
    mvghi	80(%r13), 0
    mvghi	88(%r13), 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_clear_reservation, .Lfunc_end0-asmx_clear_reservation
                                        # -- End function
    .globl	asmx_reservation_label          # -- Begin function asmx_reservation_label
    .p2align	1
    .type	asmx_reservation_label,@function
asmx_reservation_label:                 # @asmx_reservation_label
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    lrvg	%r2, 80(%r2)
    lgr	%r12, %r3
    brasl	%r14, free@PLT
    mvghi	80(%r13), 0
    mvghi	88(%r13), 0
    lgr	%r2, %r12
    brasl	%r14, strdup@PLT
    lr	%r0, %r2
    srlg	%r1, %r2, 32
    srlg	%r3, %r2, 40
    srlg	%r4, %r2, 48
    srlg	%r5, %r2, 56
    stc	%r2, 80(%r13)
    lr	%r14, %r2
    cghi	%r2, 0
    lr	%r12, %r2
    srl	%r12, 8
    srl	%r0, 16
    srl	%r14, 24
    stc	%r5, 87(%r13)
    stc	%r4, 86(%r13)
    stc	%r3, 85(%r13)
    stc	%r1, 84(%r13)
    stc	%r14, 83(%r13)
    stc	%r0, 82(%r13)
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r2, %r0, 63, 191, 33
    stc	%r12, 81(%r13)
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_reservation_label, .Lfunc_end1-asmx_reservation_label
                                        # -- End function
    .globl	reserve_punct                   # -- Begin function reserve_punct
    .p2align	1
    .type	reserve_punct,@function
reserve_punct:                          # @reserve_punct
# %bb.0:                                # %entry
    sllg	%r1, %r3, 3
    lrvg	%r1, 0(%r2,%r1)
    llgc	%r0, 0(%r1)
    cgr	%r4, %r0
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    br	%r14
.Lfunc_end2:
    .size	reserve_punct, .Lfunc_end2-reserve_punct
                                        # -- End function
    .globl	reserve_width                   # -- Begin function reserve_width
    .p2align	1
    .type	reserve_width,@function
reserve_width:                          # @reserve_width
# %bb.0:                                # %entry
    llc	%r1, 3(%r2)
    lghi	%r0, 3
    cije	%r1, 100, .LBB3_2
# %bb.1:                                # %entry
    lghi	%r0, 0
.LBB3_2:                                # %entry
    lghi	%r2, 2
    cibe	%r1, 119, 0(%r14)
.LBB3_3:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end3:
    .size	reserve_width, .Lfunc_end3-reserve_width
                                        # -- End function
    .globl	reserve_order                   # -- Begin function reserve_order
    .p2align	1
    .type	reserve_order,@function
reserve_order:                          # @reserve_order
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	4(%r2), 0
    je	.LBB4_3
# %bb.1:                                # %next.58
    lgrl	%r3, reservation_acquire@GOT
    la	%r13, 4(%r2)
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB4_4
.LBB4_2:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB4_3:
    lghi	%r2, 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB4_4:                                # %next.66
    lgrl	%r3, reservation_release@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 2
    jlh	.LBB4_2
# %bb.5:                                # %next.74
    lgrl	%r3, reservation_full@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, -1
    je	.LBB4_2
# %bb.6:                                # %next.74
    lghi	%r2, 3
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end4:
    .size	reserve_order, .Lfunc_end4-reserve_order
    .cfi_endproc
                                        # -- End function
    .globl	reserve_address                 # -- Begin function reserve_address
    .p2align	1
    .type	reserve_address,@function
reserve_address:                        # @reserve_address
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
    lgr	%r1, %r2
    lgr	%r0, %r3
    sgr	%r0, %r4
    aghi	%r0, -3
    lghi	%r2, 0
    clgijh	%r0, 1, .LBB5_7
# %bb.1:                                # %next.100
    sllg	%r13, %r3, 3
    lrvg	%r3, -24(%r13,%r1)
    cli	0(%r3), 40
    jlh	.LBB5_7
# %bb.2:                                # %next.111
    lrvg	%r3, -8(%r13,%r1)
    cli	0(%r3), 41
    jlh	.LBB5_7
# %bb.3:                                # %next.121
    cgije	%r0, 0, .LBB5_6
# %bb.4:                                # %next.123
    sllg	%r2, %r4, 3
    lgr	%r12, %r1
    lrvg	%r2, 0(%r1,%r2)
    lgr	%r11, %r5
    lgr	%r3, %r5
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_8
# %bb.5:                                # %next.135
    llc	%r0, 7(%r11)
    llc	%r1, 6(%r11)
    llc	%r2, 5(%r11)
    llc	%r3, 0(%r11)
    llc	%r4, 1(%r11)
    llc	%r5, 2(%r11)
    llc	%r14, 3(%r11)
    llc	%r11, 4(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r11
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    lghi	%r2, 0
    lgr	%r1, %r12
    jl	.LBB5_7
.LBB5_6:                                # %bb.known
    lrvg	%r2, -16(%r13,%r1)
    brasl	%r14, asmx_rv_register@PLT
.LBB5_7:                                # %common.ret
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB5_8:
    lghi	%r2, 0
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end5:
    .size	reserve_address, .Lfunc_end5-reserve_address
    .cfi_endproc
                                        # -- End function
    .globl	reserve_load                    # -- Begin function reserve_load
    .p2align	1
    .type	reserve_load,@function
reserve_load:                           # @reserve_load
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
    lgr	%r12, %r2
    llc	%r0, 87(%r6)
    llc	%r1, 86(%r6)
    llc	%r2, 85(%r6)
    llc	%r14, 80(%r6)
    llc	%r13, 81(%r6)
    llc	%r11, 82(%r6)
    llc	%r10, 83(%r6)
    llc	%r9, 84(%r6)
    or	%r13, %r14
    or	%r13, %r11
    or	%r13, %r10
    or	%r13, %r9
    or	%r13, %r2
    or	%r13, %r1
    or	%r13, %r0
    lghi	%r2, -1
    je	.LBB6_9
# %bb.1:                                # %entry
    clgijl	%r5, 6, .LBB6_9
# %bb.2:                                # %next.166
    lrvg	%r1, 0(%r4)
    llc	%r9, 3(%r1)
    lghi	%r0, 3
    cije	%r9, 100, .LBB6_4
# %bb.3:                                # %next.166
    lghi	%r0, 0
.LBB6_4:                                # %next.166
    lghi	%r7, 2
    cije	%r9, 119, .LBB6_6
# %bb.5:                                # %next.166
    lgr	%r7, %r0
.LBB6_6:                                # %next.166
    cgije	%r7, 0, .LBB6_9
# %bb.7:                                # %next.173
    lg	%r8, 368(%r15)
    cgijlh	%r8, 11, .LBB6_10
# %bb.8:                                # %next.173
    cijlh	%r9, 100, .LBB6_10
.LBB6_9:                                # %common.ret
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB6_10:                               # %next.182
    lgr	%r11, %r5
    lgr	%r13, %r4
    stg	%r12, 192(%r15)                 # 8-byte Spill
    stg	%r3, 200(%r15)                  # 8-byte Spill
    cli	4(%r1), 0
    je	.LBB6_14
# %bb.11:                               # %next.58.i
    lgrl	%r3, reservation_acquire@GOT
    la	%r10, 4(%r1)
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, -1
    lghi	%r12, 1
    jlh	.LBB6_15
# %bb.12:                               # %next.66.i
    lgrl	%r3, reservation_release@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_19
# %bb.13:                               # %next.74.i
    lgrl	%r3, reservation_full@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r12, 3
    lghi	%r2, -1
    jlh	.LBB6_15
    j	.LBB6_9
.LBB6_14:
    lghi	%r12, 0
.LBB6_15:                               # %next.194
    lrvg	%r3, 16(%r13)
    cli	0(%r3), 44
    jlh	.LBB6_9
# %bb.16:                               # %next.201
    lgr	%r2, %r13
    lghi	%r4, 3
    lgr	%r3, %r11
    lg	%r5, 200(%r15)                  # 8-byte Reload
    brasl	%r14, reserve_address@PLT
    cgije	%r2, 0, .LBB6_19
# %bb.17:                               # %next.211
    lgr	%r10, %r2
    lrvg	%r2, 8(%r13)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_19
# %bb.18:                               # %next.218
    cli	0(%r2), 48
    jlh	.LBB6_20
.LBB6_19:
    lghi	%r2, -1
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB6_20:                               # %next.224
    lgr	%r11, %r2
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, -1
    jlh	.LBB6_9
# %bb.21:                               # %next.231
    llihh	%r0, 256
    stg	%r0, 88(%r6)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 96(%r6)
    lr	%r14, %r10
    srl	%r14, 24
    stc	%r5, 103(%r6)
    stc	%r4, 102(%r6)
    stc	%r3, 101(%r6)
    stc	%r2, 100(%r6)
    stc	%r14, 99(%r6)
    stc	%r1, 98(%r6)
    stc	%r0, 97(%r6)
    lgr	%r1, %r11
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r1, 104(%r6)
                                        # kill: def $r1l killed $r1l killed $r1d
    srl	%r1, 24
    stc	%r14, 111(%r6)
    stc	%r5, 110(%r6)
    stc	%r4, 109(%r6)
    stc	%r3, 108(%r6)
    stc	%r1, 107(%r6)
    stc	%r2, 106(%r6)
    stc	%r0, 105(%r6)
    stc	%r7, 112(%r6)
    mvi	119(%r6), 0
    mvhhi	117(%r6), 0
    mvhi	113(%r6), 0
    stc	%r12, 120(%r6)
    mvi	127(%r6), 0
    mvhhi	125(%r6), 0
    lgrl	%r0, reservation_load@GOT
    mvhi	121(%r6), 0
    lgrl	%r4, reservation_observed@GOT
    lgrl	%r6, reservation_zero@GOT
    stg	%r0, 176(%r15)
    stg	%r12, 168(%r15)
    stg	%r7, 160(%r15)
    mvghi	184(%r15), 0
    lg	%r2, 192(%r15)                  # 8-byte Reload
    lg	%r3, 200(%r15)                  # 8-byte Reload
    lgr	%r5, %r10
    brasl	%r14, asmx_native_atomic_emit@PLT
    cgijlh	%r8, 11, .LBB6_23
# %bb.22:
    lgrl	%r3, reservation_lr32@GOT
    j	.LBB6_24
.LBB6_23:                               # %next.231
    lgrl	%r3, reservation_lr32s@GOT
.LBB6_24:                               # %next.231
    cijlh	%r9, 100, .LBB6_26
# %bb.25:
    lgrl	%r3, reservation_lr64@GOT
.LBB6_26:                               # %next.231
    lg	%r4, 200(%r15)                  # 8-byte Reload
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.Lfunc_end6:
    .size	reserve_load, .Lfunc_end6-reserve_load
    .cfi_endproc
                                        # -- End function
    .globl	reserve_store                   # -- Begin function reserve_store
    .p2align	1
    .type	reserve_store,@function
reserve_store:                          # @reserve_store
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
    lghi	%r0, -1
    clgijl	%r5, 8, .LBB7_30
# %bb.1:                                # %next.298
    lrvg	%r1, 0(%r4)
    llc	%r13, 3(%r1)
    lghi	%r14, 3
    cije	%r13, 100, .LBB7_3
# %bb.2:                                # %next.298
    lghi	%r14, 0
.LBB7_3:                                # %next.298
    lghi	%r9, 2
    cije	%r13, 119, .LBB7_5
# %bb.4:                                # %next.298
    lgr	%r9, %r14
.LBB7_5:                                # %next.298
    lrvg	%r14, 112(%r6)
    cgrjlh	%r9, %r14, .LBB7_30
# %bb.6:                                # %next.310
    cli	4(%r1), 0
    lhi	%r12, 0
    je	.LBB7_9
# %bb.7:                                # %next.58.i
    lgr	%r11, %r5
    lgr	%r10, %r4
    lgr	%r8, %r2
    lgr	%r7, %r3
    lgrl	%r3, reservation_acquire@GOT
    la	%r13, 4(%r1)
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_10
.LBB7_8:
    lghi	%r0, -1
    j	.LBB7_30
.LBB7_9:
    lghi	%r0, 0
    j	.LBB7_13
.LBB7_10:                               # %next.66.i
    lgrl	%r3, reservation_release@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r0, 2
    lgr	%r3, %r7
    lgr	%r2, %r8
    lgr	%r4, %r10
    lgr	%r5, %r11
    jlh	.LBB7_13
# %bb.11:                               # %next.74.i
    lgrl	%r3, reservation_full@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.12:
    lghi	%r0, 3
    lhi	%r12, 1
    lgr	%r3, %r7
    lgr	%r2, %r8
    lgr	%r4, %r10
    lgr	%r5, %r11
.LBB7_13:                               # %next.322
    lrvg	%r1, 120(%r6)
    ogr	%r0, %r1
    lghi	%r14, 4
    cgije	%r0, 3, .LBB7_15
# %bb.14:                               # %next.322
    lgr	%r14, %r0
.LBB7_15:                               # %next.322
    cghi	%r1, 3
    lghi	%r8, 3
    lghi	%r1, 3
    lghi	%r0, -1
    je	.LBB7_17
# %bb.16:                               # %next.322
    lgr	%r1, %r14
.LBB7_17:                               # %next.322
    cijlh	%r12, 0, .LBB7_19
# %bb.18:                               # %next.322
    lgr	%r8, %r1
.LBB7_19:                               # %next.322
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB7_30
# %bb.20:                               # %next.349
    lrvg	%r1, 32(%r4)
    cli	0(%r1), 44
    jlh	.LBB7_30
# %bb.21:                               # %next.356
    lgr	%r13, %r2
    lgr	%r2, %r4
    lghi	%r4, 5
    lgr	%r11, %r2
    lgr	%r0, %r3
    lgr	%r3, %r5
    lgr	%r7, %r0
    lgr	%r5, %r0
    brasl	%r14, reserve_address@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.22:                               # %next.366
    lgr	%r12, %r2
    lrvg	%r3, 96(%r6)
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.23:                               # %next.375
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.24:                               # %next.382
    cli	0(%r2), 48
    je	.LBB7_8
# %bb.25:                               # %next.388
    lgr	%r10, %r2
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB7_8
# %bb.26:                               # %next.395
    lrvg	%r2, 24(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.27:                               # %next.402
    lgr	%r11, %r2
    ltg	%r0, 352(%r15)
    je	.LBB7_29
# %bb.28:                               # %next.404
    lrvg	%r3, 128(%r6)
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    lghi	%r0, -1
    cgije	%r2, 0, .LBB7_30
.LBB7_29:                               # %bb.emit
    llihh	%r0, 768
    stg	%r0, 88(%r6)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 136(%r6)
    lr	%r14, %r10
    srl	%r14, 24
    stc	%r5, 143(%r6)
    stc	%r4, 142(%r6)
    stc	%r3, 141(%r6)
    stc	%r2, 140(%r6)
    stc	%r14, 139(%r6)
    stc	%r1, 138(%r6)
    lgrl	%r1, reservation_observed@GOT
    lgrl	%r2, reservation_cas@GOT
    stc	%r0, 137(%r6)
    lgrl	%r4, reservation_received@GOT
    stg	%r1, 184(%r15)
    stg	%r2, 176(%r15)
    stg	%r8, 168(%r15)
    stg	%r9, 160(%r15)
    lgr	%r2, %r13
    lgr	%r3, %r7
    lgr	%r5, %r12
    lgr	%r6, %r11
    brasl	%r14, asmx_native_atomic_emit@PLT
    lgrl	%r3, reservation_status@GOT
    lgr	%r4, %r7
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lghi	%r0, 1
.LBB7_30:                               # %common.ret
    lgr	%r2, %r0
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.Lfunc_end7:
    .size	reserve_store, .Lfunc_end7-reserve_store
    .cfi_endproc
                                        # -- End function
    .globl	reserve_gp                      # -- Begin function reserve_gp
    .p2align	1
    .type	reserve_gp,@function
reserve_gp:                             # @reserve_gp
    .cfi_startproc
# %bb.0:                                # %entry
    cghi	%r3, 2
    jglh	asmx_rv_register@PLT
.LBB8_1:                                # %bb.a64
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jhe	.LBB8_3
# %bb.2:                                # %common.ret
    lghi	%r2, 0
    br	%r14
.LBB8_3:                                # %next.475
    llgcr	%r3, %r0
    jg	asmx_arm_register@PLT
.Lfunc_end8:
    .size	reserve_gp, .Lfunc_end8-reserve_gp
    .cfi_endproc
                                        # -- End function
    .globl	reserve_prepare                 # -- Begin function reserve_prepare
    .p2align	1
    .type	reserve_prepare,@function
reserve_prepare:                        # @reserve_prepare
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
    lghi	%r12, -1
    cgijlh	%r3, 6, .LBB9_9
# %bb.1:                                # %next.494
    lgr	%r11, %r5
    lgr	%r13, %r4
    lgr	%r10, %r2
    lrvg	%r9, 0(%r2)
    lgrl	%r8, reservation_alu@GOT
.LBB9_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_4
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB9_2 Depth=1
    cli	8(%r8), 0
    la	%r8, 8(%r8)
    jlh	.LBB9_2
    j	.LBB9_9
.LBB9_4:                                # %bb.registers
    lrvg	%r2, 8(%r10)
    cgijlh	%r11, 2, .LBB9_7
# %bb.5:                                # %bb.a64.i
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB9_9
# %bb.6:                                # %next.475.i
    llgcr	%r3, %r0
    lgr	%r4, %r6
    brasl	%r14, asmx_arm_register@PLT
    cgijlh	%r2, 0, .LBB9_8
    j	.LBB9_9
.LBB9_7:                                # %next.459.i
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB9_9
.LBB9_8:                                # %next.521
    lrvg	%r3, 96(%r13)
    lgr	%r8, %r2
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_10
.LBB9_9:                                # %common.ret
    lgr	%r2, %r12
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB9_10:                               # %next.530
    lrvg	%r2, 24(%r10)
    cgijlh	%r11, 2, .LBB9_13
# %bb.11:                               # %bb.a64.i28
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB9_9
# %bb.12:                               # %next.475.i33
    llgcr	%r3, %r0
    lgr	%r4, %r6
    brasl	%r14, asmx_arm_register@PLT
    j	.LBB9_14
.LBB9_13:                               # %next.459.i25
    brasl	%r14, asmx_rv_register@PLT
.LBB9_14:                               # %reserve_gp.exit36
    cgije	%r2, 0, .LBB9_9
# %bb.15:                               # %next.541
    lrvg	%r9, 104(%r13)
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_17
.LBB9_16:                               # %bb.keep
    llihh	%r0, 512
    stg	%r0, 88(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 128(%r13)
    srl	%r8, 24
    stc	%r5, 135(%r13)
    stc	%r4, 134(%r13)
    stc	%r3, 133(%r13)
    stc	%r2, 132(%r13)
    stc	%r8, 131(%r13)
    stc	%r1, 130(%r13)
    stc	%r0, 129(%r13)
    lghi	%r12, 0
    j	.LBB9_9
.LBB9_17:                               # %next.550
    lrvg	%r2, 40(%r10)
    lgr	%r3, %r11
    lgr	%r4, %r6
    brasl	%r14, reserve_gp@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.18:                               # %next.561
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_16
    j	.LBB9_9
.Lfunc_end9:
    .size	reserve_prepare, .Lfunc_end9-reserve_prepare
    .cfi_endproc
                                        # -- End function
    .globl	reserve_retry                   # -- Begin function reserve_retry
    .p2align	1
    .type	reserve_retry,@function
reserve_retry:                          # @reserve_retry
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
    lgr	%r11, %r2
    lrvg	%r10, 0(%r2)
    lgr	%r9, %r5
    lgr	%r13, %r4
    lgr	%r8, %r3
    cgije	%r5, 2, .LBB10_2
# %bb.1:
    lgrl	%r3, reservation_bnez@GOT
    j	.LBB10_3
.LBB10_2:                               # %entry
    lgrl	%r3, reservation_cbnz@GOT
.LBB10_3:                               # %entry
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_7
# %bb.4:                                # %next.597
    lghi	%r12, -1
    cgijlh	%r8, 4, .LBB10_21
# %bb.5:                                # %next.601
    lrvg	%r2, 8(%r11)
    cgije	%r9, 2, .LBB10_16
# %bb.6:                                # %next.459.i
    brasl	%r14, asmx_rv_register@PLT
    cgijlh	%r2, 0, .LBB10_18
    j	.LBB10_21
.LBB10_7:                               # %bb.explicit
    lghi	%r12, -1
    cgije	%r9, 2, .LBB10_21
# %bb.8:                                # %bb.explicit
    cgijlh	%r8, 6, .LBB10_21
# %bb.9:                                # %next.629
    lgrl	%r3, reservation_bne@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_21
# %bb.10:                               # %next.637
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB10_21
# %bb.11:                               # %next.644
    lgr	%r10, %r2
    lrvg	%r2, 24(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB10_21
# %bb.12:                               # %next.651
    llc	%r0, 0(%r10)
    chi	%r0, 48
    ipm	%r1
    afi	%r1, -268435456
    cli	0(%r2), 48
    srl	%r1, 31
    ipm	%r3
    afi	%r3, 1879048192
    rxsbg	%r1, %r3, 63, 63, 33
    cijlh	%r1, 0, .LBB10_21
# %bb.13:                               # %next.664
    cije	%r0, 48, .LBB10_15
# %bb.14:                               # %next.664
    lgr	%r2, %r10
.LBB10_15:                              # %next.664
    lrvg	%r3, 136(%r13)
    brasl	%r14, asmx_streq@PLT
    lghi	%r1, 40
    cgijlh	%r2, 0, .LBB10_19
    j	.LBB10_21
.LBB10_16:                              # %bb.a64.i
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB10_21
# %bb.17:                               # %next.475.i
    llgcr	%r3, %r0
    lgr	%r4, %r6
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB10_21
.LBB10_18:                              # %next.612
    lrvg	%r3, 136(%r13)
    brasl	%r14, asmx_streq@PLT
    lghi	%r1, 24
    cgije	%r2, 0, .LBB10_21
.LBB10_19:                              # %bb.target
    lrvg	%r2, 0(%r1,%r11)
    lrvg	%r3, 80(%r13)
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_21
# %bb.20:                               # %next.688
    lrvg	%r2, 80(%r13)
    brasl	%r14, free@PLT
    mvghi	80(%r13), 0
    mvghi	88(%r13), 0
    lghi	%r12, 0
.LBB10_21:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end10:
    .size	reserve_retry, .Lfunc_end10-reserve_retry
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_reservation       # -- Begin function asmx_lower_rv_reservation
    .p2align	1
    .type	asmx_lower_rv_reservation,@function
asmx_lower_rv_reservation:              # @asmx_lower_rv_reservation
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lrvg	%r14, 88(%r6)
    lg	%r1, 328(%r15)
    lgr	%r0, %r3
    cgijlh	%r14, 3, .LBB11_2
# %bb.1:                                # %bb.retry
    lgr	%r2, %r4
    lgr	%r3, %r5
    lgr	%r4, %r6
    lgr	%r5, %r1
    lgr	%r6, %r0
    brasl	%r14, reserve_retry@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB11_2:                               # %next.704
    lrvg	%r13, 0(%r4)
    lb	%r3, 0(%r13)
    lb	%r11, 1(%r13)
    llgcr	%r12, %r3
    rosbg	%r12, %r11, 48, 55, 8
    cghi	%r12, 29292
    je	.LBB11_4
# %bb.3:                                # %next.704
    chi	%r12, 25459
    jlh	.LBB11_8
.LBB11_4:                               # %next.717
    cli	2(%r13), 46
    jlh	.LBB11_8
# %bb.5:                                # %next.723
    cghi	%r12, 29292
    jlh	.LBB11_13
# %bb.6:                                # %bb.load
    lghi	%r13, -1
    cgijlh	%r14, 0, .LBB11_16
# %bb.7:                                # %next.746
    stg	%r1, 160(%r15)
    lgr	%r3, %r0
    brasl	%r14, reserve_load@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB11_8:                               # %bb.other
    cgije	%r14, 1, .LBB11_12
# %bb.9:                                # %bb.other
    lghi	%r13, -1
    cgijlh	%r14, 0, .LBB11_16
# %bb.10:                               # %next.767
    llcr	%r0, %r3
    lghi	%r13, 0
    cije	%r0, 46, .LBB11_16
# %bb.11:                               # %next.773
    lrvg	%r2, 80(%r6)
    brasl	%r14, free@PLT
    mvghi	80(%r6), 0
    mvghi	88(%r6), 0
    j	.LBB11_16
.LBB11_12:                              # %bb.prepare
    lgr	%r2, %r4
    lgr	%r3, %r5
    lgr	%r4, %r6
    lgr	%r5, %r1
    lgr	%r6, %r0
    brasl	%r14, reserve_prepare@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB11_13:                              # %next.725
    cgije	%r14, 0, .LBB11_15
# %bb.14:                               # %next.727
    cghi	%r14, 2
    ipm	%r1
    afi	%r1, -268435456
    risbg	%r1, %r1, 63, 191, 33
    stg	%r1, 160(%r15)
    lgr	%r3, %r0
    brasl	%r14, reserve_store@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB11_15:
    lghi	%r13, -1
.LBB11_16:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end11:
    .size	asmx_lower_rv_reservation, .Lfunc_end11-asmx_lower_rv_reservation
    .cfi_endproc
                                        # -- End function
    .globl	reserve_arm_memory              # -- Begin function reserve_arm_memory
    .p2align	1
    .type	reserve_arm_memory,@function
reserve_arm_memory:                     # @reserve_arm_memory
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
    ltg	%r7, 376(%r15)
    lgr	%r12, %r2
    lghi	%r0, 8
    je	.LBB12_2
# %bb.1:                                # %entry
    lghi	%r0, 6
.LBB12_2:                               # %entry
    lghi	%r2, -1
    cgrjlh	%r5, %r0, .LBB12_36
# %bb.3:                                # %next.818
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB12_36
# %bb.4:                                # %next.825
    lghi	%r1, 24
    cgijlh	%r7, 0, .LBB12_6
# %bb.5:                                # %next.827
    lrvg	%r1, 32(%r4)
    cli	0(%r1), 44
    lghi	%r1, 40
    jlh	.LBB12_36
.LBB12_6:                               # %bb.shape
    lrvg	%r5, 0(%r4,%r1)
    cli	0(%r5), 91
    jlh	.LBB12_36
# %bb.7:                                # %next.844
    lrvg	%r5, 16(%r1,%r4)
    cli	0(%r5), 93
    jlh	.LBB12_36
# %bb.8:                                # %next.854
    lgr	%r8, %r4
    lrvg	%r2, 8(%r1,%r4)
    lgr	%r4, %r3
    lghi	%r3, 120
    lgr	%r13, %r4
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB12_35
# %bb.9:                                # %next.869
    lghi	%r1, 24
    cgije	%r7, 0, .LBB12_11
# %bb.10:                               # %next.869
    lghi	%r1, 8
.LBB12_11:                              # %next.869
    lrvg	%r1, 0(%r8,%r1)
    lb	%r11, 0(%r1)
    lr	%r0, %r11
    ahi	%r0, -121
    llcr	%r0, %r0
    chi	%r0, 254
    jl	.LBB12_35
# %bb.12:                               # %next.885
    lgr	%r10, %r2
    llgcr	%r3, %r11
    lgr	%r2, %r1
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB12_35
# %bb.13:                               # %next.894
    stg	%r2, 200(%r15)                  # 8-byte Spill
    lg	%r2, 368(%r15)
    llcr	%r9, %r11
    brasl	%r14, strlen@PLT
    lrvg	%r3, 0(%r8)
    lgr	%r1, %r2
    llc	%r4, 0(%r2,%r3)
    lghi	%r5, 2
    cije	%r9, 119, .LBB12_15
# %bb.14:                               # %next.894
    lghi	%r5, 3
.LBB12_15:                              # %next.894
    lgr	%r0, %r10
    lghi	%r2, -1
    cije	%r4, 0, .LBB12_21
# %bb.16:                               # %next.906
    cijlh	%r9, 119, .LBB12_36
# %bb.17:                               # %next.908
    cije	%r4, 104, .LBB12_19
# %bb.18:                               # %next.908
    cijlh	%r4, 98, .LBB12_36
.LBB12_19:                              # %next.917
    chi	%r4, 104
    ipm	%r4
    agr	%r1, %r3
    cli	1(%r1), 0
    jlh	.LBB12_36
# %bb.20:
    afi	%r4, -268435456
    risbg	%r5, %r4, 63, 191, 33
.LBB12_21:                              # %bb.apply
    lg	%r3, 384(%r15)
    lrvg	%r11, 88(%r6)
    cgije	%r7, 0, .LBB12_28
# %bb.22:                               # %next.929
    cgijlh	%r11, 0, .LBB12_36
# %bb.23:                               # %next.931
    stg	%r5, 192(%r15)                  # 8-byte Spill
    llc	%r1, 87(%r6)
    llc	%r3, 86(%r6)
    llc	%r4, 85(%r6)
    llc	%r5, 80(%r6)
    llc	%r14, 81(%r6)
    llc	%r11, 82(%r6)
    llc	%r8, 83(%r6)
    llc	%r7, 84(%r6)
    or	%r14, %r5
    or	%r14, %r11
    or	%r14, %r8
    or	%r14, %r7
    or	%r14, %r4
    or	%r14, %r3
    or	%r14, %r1
    je	.LBB12_36
# %bb.24:                               # %next.935
    lg	%r1, 200(%r15)                  # 8-byte Reload
    cli	0(%r1), 48
    je	.LBB12_36
# %bb.25:                               # %next.941
    lgr	%r3, %r0
    lgr	%r2, %r1
    lgr	%r8, %r1
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, -1
    jlh	.LBB12_36
# %bb.26:                               # %next.948
    llihh	%r0, 256
    stg	%r0, 88(%r6)
    lgr	%r5, %r10
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r1, %r5
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r5, 96(%r6)
    lr	%r11, %r5
    srl	%r11, 24
    stc	%r14, 103(%r6)
    stc	%r4, 102(%r6)
    stc	%r3, 101(%r6)
    stc	%r2, 100(%r6)
    stc	%r11, 99(%r6)
    stc	%r1, 98(%r6)
    stc	%r0, 97(%r6)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 104(%r6)
    lr	%r11, %r8
    srl	%r11, 24
    stc	%r14, 111(%r6)
    stc	%r4, 110(%r6)
    stc	%r3, 109(%r6)
    stc	%r2, 108(%r6)
    stc	%r11, 107(%r6)
    stc	%r1, 106(%r6)
    stc	%r0, 105(%r6)
    lg	%r10, 192(%r15)                 # 8-byte Reload
    stc	%r10, 112(%r6)
    mvi	119(%r6), 0
    mvhhi	117(%r6), 0
    mvhi	113(%r6), 0
    lg	%r8, 384(%r15)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 120(%r6)
    lr	%r11, %r8
    srl	%r11, 24
    stc	%r14, 127(%r6)
    stc	%r4, 126(%r6)
    stc	%r3, 125(%r6)
    stc	%r2, 124(%r6)
    stc	%r11, 123(%r6)
    stc	%r1, 122(%r6)
    lgrl	%r1, reservation_load@GOT
    stc	%r0, 121(%r6)
    lgrl	%r4, reservation_observed@GOT
    lgrl	%r6, reservation_zero@GOT
    stg	%r1, 176(%r15)
    stg	%r8, 168(%r15)
    stg	%r10, 160(%r15)
    mvghi	184(%r15), 0
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_native_atomic_emit@PLT
    cijlh	%r9, 120, .LBB12_37
# %bb.27:
    lgrl	%r3, reservation_lr64@GOT
    j	.LBB12_38
.LBB12_28:                              # %bb.store
    cgije	%r11, 0, .LBB12_36
# %bb.29:                               # %next.1001
    lrvg	%r1, 112(%r6)
    cgrjlh	%r1, %r5, .LBB12_36
# %bb.30:                               # %next.1008
    lgr	%r9, %r3
    lgr	%r7, %r5
    lrvg	%r3, 96(%r6)
    lgr	%r2, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB12_35
# %bb.31:                               # %next.1017
    lrvg	%r2, 8(%r8)
    lghi	%r3, 119
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB12_35
# %bb.32:                               # %next.1027
    cli	0(%r2), 48
    je	.LBB12_35
# %bb.33:                               # %next.1033
    lgr	%r8, %r2
    lg	%r3, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB12_35
# %bb.34:                               # %next.1040
    lgr	%r2, %r8
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB12_40
.LBB12_35:
    lghi	%r2, -1
.LBB12_36:                              # %common.ret
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB12_37:                              # %next.948
    lgrl	%r3, reservation_lr32@GOT
.LBB12_38:                              # %next.948
    lgr	%r4, %r13
    lg	%r5, 200(%r15)                  # 8-byte Reload
.LBB12_39:                              # %common.ret
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.LBB12_40:                              # %next.1047
    lg	%r3, 200(%r15)                  # 8-byte Reload
    cgijlh	%r11, 2, .LBB12_42
# %bb.41:                               # %next.1051
    lrvg	%r2, 128(%r6)
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, -1
    je	.LBB12_36
.LBB12_42:                              # %bb.exchange
    lrvg	%r1, 120(%r6)
    ogr	%r1, %r9
    lghi	%r0, 4
    cgije	%r1, 3, .LBB12_44
# %bb.43:                               # %bb.exchange
    lgr	%r0, %r1
.LBB12_44:                              # %bb.exchange
    llihh	%r1, 768
    stg	%r1, 88(%r6)
    lr	%r1, %r8
    srl	%r1, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 136(%r6)
    lr	%r11, %r8
    srl	%r11, 24
    stc	%r14, 143(%r6)
    stc	%r5, 142(%r6)
    stc	%r4, 141(%r6)
    stc	%r3, 140(%r6)
    stc	%r11, 139(%r6)
    stc	%r2, 138(%r6)
    lgrl	%r2, reservation_observed@GOT
    lgrl	%r3, reservation_cas@GOT
    stc	%r1, 137(%r6)
    lgrl	%r4, reservation_received@GOT
    stg	%r2, 184(%r15)
    stg	%r3, 176(%r15)
    stg	%r0, 168(%r15)
    stg	%r7, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r5, %r10
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_atomic_emit@PLT
    lgrl	%r3, reservation_status@GOT
    lgr	%r4, %r13
    lgr	%r5, %r8
    j	.LBB12_39
.Lfunc_end12:
    .size	reserve_arm_memory, .Lfunc_end12-reserve_arm_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_reservation      # -- Begin function asmx_lower_arm_reservation
    .p2align	1
    .type	asmx_lower_arm_reservation,@function
asmx_lower_arm_reservation:             # @asmx_lower_arm_reservation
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
    lrvg	%r7, 88(%r6)
    lgr	%r12, %r5
    lgr	%r13, %r3
    cgijlh	%r7, 3, .LBB13_2
# %bb.1:                                # %bb.retry
    lghi	%r5, 2
    lgr	%r2, %r4
    lgr	%r3, %r12
    lgr	%r4, %r6
    lgr	%r6, %r13
    brasl	%r14, reserve_retry@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB13_2:                               # %next.1120
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lgr	%r8, %r4
    lrvg	%r9, 0(%r4)
    lgrl	%r10, reservation_a64_ldxr@GOT
    lghi	%r4, 4
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB13_11
# %bb.3:                                # %next.1131
    lgrl	%r10, reservation_a64_ldaxr@GOT
    lghi	%r4, 5
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB13_12
# %bb.4:                                # %next.1140
    lgrl	%r10, reservation_a64_stxr@GOT
    lghi	%r4, 4
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, strncmp@PLT
    lghi	%r11, 0
    cije	%r2, 0, .LBB13_13
# %bb.5:                                # %next.1149
    lgrl	%r10, reservation_a64_stlxr@GOT
    lghi	%r4, 5
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB13_14
# %bb.6:                                # %next.1158
    cgije	%r7, 1, .LBB13_16
# %bb.7:                                # %next.1158
    lghi	%r2, -1
    cgijlh	%r7, 0, .LBB13_10
# %bb.8:                                # %next.1164
    cli	0(%r9), 46
    lghi	%r2, 0
    je	.LBB13_10
# %bb.9:                                # %next.1170
    lgr	%r2, %r6
    brasl	%r14, asmx_clear_reservation@PLT
    lghi	%r2, 0
.LBB13_10:                              # %common.ret
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB13_11:
    lghi	%r0, 0
    lghi	%r11, 1
    j	.LBB13_15
.LBB13_12:
    lghi	%r11, 1
    lghi	%r0, 1
    j	.LBB13_15
.LBB13_13:
    lghi	%r0, 0
    j	.LBB13_15
.LBB13_14:
    lghi	%r0, 2
.LBB13_15:                              # %bb.emit
    lgr	%r4, %r8
    stg	%r0, 176(%r15)
    stg	%r11, 168(%r15)
    stg	%r10, 160(%r15)
    lg	%r2, 184(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r5, %r12
    brasl	%r14, reserve_arm_memory@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB13_16:                              # %bb.alu
    lgr	%r2, %r8
    lghi	%r5, 2
    lgr	%r3, %r12
    lgr	%r4, %r6
    lgr	%r6, %r13
    brasl	%r14, reserve_prepare@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.Lfunc_end13:
    .size	asmx_lower_arm_reservation, .Lfunc_end13-asmx_lower_arm_reservation
    .cfi_endproc
                                        # -- End function
    .type	reservation_alu,@object         # @reservation_alu
    .section	.rodata,"a",@progbits
    .globl	reservation_alu
reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"
    .size	reservation_alu, 73

    .type	reservation_acquire,@object     # @reservation_acquire
    .globl	reservation_acquire
reservation_acquire:
    .asciz	".aq"
    .size	reservation_acquire, 4

    .type	reservation_release,@object     # @reservation_release
    .globl	reservation_release
reservation_release:
    .asciz	".rl"
    .size	reservation_release, 4

    .type	reservation_full,@object        # @reservation_full
    .globl	reservation_full
reservation_full:
    .asciz	".aqrl"
    .size	reservation_full, 6

    .type	reservation_bnez,@object        # @reservation_bnez
    .globl	reservation_bnez
reservation_bnez:
    .asciz	"bnez"
    .size	reservation_bnez, 5

    .type	reservation_bne,@object         # @reservation_bne
    .globl	reservation_bne
reservation_bne:
    .asciz	"bne"
    .size	reservation_bne, 4

    .type	reservation_cbnz,@object        # @reservation_cbnz
    .globl	reservation_cbnz
reservation_cbnz:
    .asciz	"cbnz"
    .size	reservation_cbnz, 5

    .type	reservation_a64_ldxr,@object    # @reservation_a64_ldxr
    .globl	reservation_a64_ldxr
reservation_a64_ldxr:
    .asciz	"ldxr"
    .size	reservation_a64_ldxr, 5

    .type	reservation_a64_ldaxr,@object   # @reservation_a64_ldaxr
    .globl	reservation_a64_ldaxr
reservation_a64_ldaxr:
    .asciz	"ldaxr"
    .size	reservation_a64_ldaxr, 6

    .type	reservation_a64_stxr,@object    # @reservation_a64_stxr
    .globl	reservation_a64_stxr
reservation_a64_stxr:
    .asciz	"stxr"
    .size	reservation_a64_stxr, 5

    .type	reservation_a64_stlxr,@object   # @reservation_a64_stlxr
    .globl	reservation_a64_stlxr
reservation_a64_stlxr:
    .asciz	"stlxr"
    .size	reservation_a64_stlxr, 6

    .type	reservation_load,@object        # @reservation_load
    .globl	reservation_load
reservation_load:
    .asciz	"load"
    .size	reservation_load, 5

    .type	reservation_cas,@object         # @reservation_cas
    .globl	reservation_cas
reservation_cas:
    .asciz	"cas"
    .size	reservation_cas, 4

    .type	reservation_zero,@object        # @reservation_zero
    .globl	reservation_zero
reservation_zero:
    .asciz	"0"
    .size	reservation_zero, 2

    .type	reservation_observed,@object    # @reservation_observed
    .globl	reservation_observed
reservation_observed:
    .asciz	"__asmx_lr_value"
    .size	reservation_observed, 16

    .type	reservation_received,@object    # @reservation_received
    .globl	reservation_received
reservation_received:
    .asciz	"__asmx_sc_value"
    .size	reservation_received, 16

    .type	reservation_lr64,@object        # @reservation_lr64
    .globl	reservation_lr64
reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"
    .size	reservation_lr64, 29

    .type	reservation_lr32,@object        # @reservation_lr32
    .globl	reservation_lr32
reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"
    .size	reservation_lr32, 31

    .type	reservation_lr32s,@object       # @reservation_lr32s
    .globl	reservation_lr32s
reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"
    .size	reservation_lr32s, 32

    .type	reservation_status,@object      # @reservation_status
    .globl	reservation_status
reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"
    .size	reservation_status, 45

    .section	".note.GNU-stack","",@progbits
