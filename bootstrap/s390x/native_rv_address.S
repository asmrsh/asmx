    .file	"<stdin>"
    .text
    .globl	rv_address_delimiter            # -- Begin function rv_address_delimiter
    .p2align	1
    .type	rv_address_delimiter,@function
rv_address_delimiter:                   # @rv_address_delimiter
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
    .size	rv_address_delimiter, .Lfunc_end0-rv_address_delimiter
                                        # -- End function
    .globl	asmx_address_register           # -- Begin function asmx_address_register
    .p2align	1
    .type	asmx_address_register,@function
asmx_address_register:                  # @asmx_address_register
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
    lgr	%r12, %r3
    la	%r11, 64(%r2)
.LBB1_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r13, %r11
    lrvg	%r11, 0(%r11)
    cgije	%r11, 0, .LBB1_3
# %bb.2:                                # %next.22
                                        #   in Loop: Header=BB1_1 Depth=1
    lrvg	%r3, 8(%r11)
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_1
    j	.LBB1_4
.LBB1_3:
    lghi	%r13, 0
.LBB1_4:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_address_register, .Lfunc_end1-asmx_address_register
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_discard              # -- Begin function rv_address_discard
    .p2align	1
    .type	rv_address_discard,@function
rv_address_discard:                     # @rv_address_discard
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    lrvg	%r2, 16(%r2)
    lrvg	%r12, 24(%r13)
    brasl	%r14, free@PLT
    lgr	%r2, %r12
    brasl	%r14, free@PLT
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    jg	free@PLT
.Lfunc_end2:
    .size	rv_address_discard, .Lfunc_end2-rv_address_discard
                                        # -- End function
    .globl	asmx_discard_address            # -- Begin function asmx_discard_address
    .p2align	1
    .type	asmx_discard_address,@function
asmx_discard_address:                   # @asmx_discard_address
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    aghi	%r15, -160
    lrvg	%r13, 0(%r2)
    lg	%r0, 0(%r13)
    stg	%r0, 0(%r2)
    lrvg	%r2, 16(%r13)
    lrvg	%r12, 24(%r13)
    brasl	%r14, free@PLT
    lgr	%r2, %r12
    brasl	%r14, free@PLT
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    jg	free@PLT
.Lfunc_end3:
    .size	asmx_discard_address, .Lfunc_end3-asmx_discard_address
                                        # -- End function
    .globl	asmx_remember_address           # -- Begin function asmx_remember_address
    .p2align	1
    .type	asmx_remember_address,@function
asmx_remember_address:                  # @asmx_remember_address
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
    lgr	%r12, %r5
    lgr	%r11, %r4
    lgr	%r10, %r3
    lgr	%r13, %r2
    la	%r9, 64(%r2)
.LBB4_1:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r9, 0(%r9)
    cgije	%r9, 0, .LBB4_4
# %bb.2:                                # %next.22.i
                                        #   in Loop: Header=BB4_1 Depth=1
    lrvg	%r3, 8(%r9)
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_1
.LBB4_3:
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB4_4:                                # %next.67
    lgr	%r2, %r11
    brasl	%r14, strdup@PLT
    ltgr	%r11, %r2
    lghi	%r2, 0
    je	.LBB4_7
# %bb.5:                                # %next.72
    lghi	%r2, 40
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB4_8
# %bb.6:                                # %next.76
    lg	%r1, 64(%r13)
    lg	%r0, 72(%r13)
    stg	%r1, 0(%r2)
    lr	%r1, %r10
    srl	%r1, 8
    lr	%r3, %r10
    srl	%r3, 16
    srlg	%r4, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r9, %r10, 56
    stc	%r10, 8(%r2)
    srl	%r10, 24
    stc	%r9, 15(%r2)
    stc	%r14, 14(%r2)
    stc	%r5, 13(%r2)
    stc	%r4, 12(%r2)
    stc	%r10, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r1, 9(%r2)
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r3, %r11
    srl	%r3, 16
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r10, %r11, 56
    stc	%r11, 16(%r2)
    srl	%r11, 24
    stc	%r10, 23(%r2)
    stc	%r14, 22(%r2)
    stc	%r5, 21(%r2)
    stc	%r4, 20(%r2)
    stc	%r11, 19(%r2)
    stc	%r3, 18(%r2)
    stc	%r1, 17(%r2)
    stg	%r0, 24(%r2)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 32(%r2)
    srl	%r12, 24
    stc	%r14, 39(%r2)
    stc	%r5, 38(%r2)
    stc	%r4, 37(%r2)
    stc	%r3, 36(%r2)
    stc	%r12, 35(%r2)
    stc	%r1, 34(%r2)
    stc	%r0, 33(%r2)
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
    stc	%r12, 71(%r13)
    stc	%r14, 70(%r13)
    stc	%r5, 69(%r13)
    stc	%r4, 68(%r13)
    stc	%r3, 67(%r13)
    stc	%r1, 66(%r13)
    stc	%r2, 64(%r13)
    stc	%r0, 65(%r13)
    mvghi	72(%r13), 0
    lghi	%r2, 1
.LBB4_7:                                # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB4_8:                                # %bb.release
    lgr	%r2, %r11
    brasl	%r14, free@PLT
    j	.LBB4_3
.Lfunc_end4:
    .size	asmx_remember_address, .Lfunc_end4-asmx_remember_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_addresses            # -- Begin function asmx_clear_addresses
    .p2align	1
    .type	asmx_clear_addresses,@function
asmx_clear_addresses:                   # @asmx_clear_addresses
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    aghi	%r15, -160
    lgr	%r12, %r2
    lrvg	%r2, 72(%r2)
    brasl	%r14, free@PLT
    mvghi	72(%r12), 0
    lrvg	%r13, 64(%r12)
    mvghi	64(%r12), 0
    cgije	%r13, 0, .LBB5_2
.LBB5_1:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r11, 0(%r13)
    lrvg	%r2, 16(%r13)
    lrvg	%r12, 24(%r13)
    brasl	%r14, free@PLT
    lgr	%r2, %r12
    brasl	%r14, free@PLT
    lgr	%r2, %r13
    brasl	%r14, free@PLT
    ltgr	%r13, %r11
    jlh	.LBB5_1
.LBB5_2:                                # %bb.done
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_clear_addresses, .Lfunc_end5-asmx_clear_addresses
                                        # -- End function
    .globl	rv_address_high                 # -- Begin function rv_address_high
    .p2align	1
    .type	rv_address_high,@function
rv_address_high:                        # @rv_address_high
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
    lgr	%r12, %r2
    lghi	%r2, -1
    cgijlh	%r5, 7, .LBB6_14
# %bb.1:                                # %next.132
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB6_14
# %bb.2:                                # %next.139
    lrvg	%r1, 32(%r4)
    cli	0(%r1), 40
    jlh	.LBB6_14
# %bb.3:                                # %next.146
    lrvg	%r1, 48(%r4)
    cli	0(%r1), 41
    jlh	.LBB6_14
# %bb.4:                                # %next.153
    lgr	%r13, %r3
    ltg	%r0, 320(%r15)
    lgr	%r9, %r4
    lrvg	%r10, 24(%r4)
    je	.LBB6_7
# %bb.5:                                # %bb.absolute_high
    lgrl	%r3, rv_address_hi@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 3
    cgijlh	%r2, 0, .LBB6_9
# %bb.6:                                # %next.181
    lgrl	%r3, rv_address_tprel_hi@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 5
    cgijlh	%r2, 0, .LBB6_9
    j	.LBB6_15
.LBB6_7:                                # %next.157
    lgrl	%r3, rv_address_got_hi@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 1
    cgijlh	%r2, 0, .LBB6_9
# %bb.8:                                # %next.165
    lgrl	%r3, rv_address_pcrel_hi@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 2
    cgije	%r2, 0, .LBB6_15
.LBB6_9:                                # %bb.operand
    lrvg	%r2, 8(%r9)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_15
# %bb.10:                               # %next.196
    lgr	%r10, %r2
    cli	0(%r2), 48
    je	.LBB6_15
# %bb.11:                               # %next.202
    lrvg	%r9, 40(%r9)
    lgr	%r2, %r9
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB6_15
# %bb.12:                               # %next.209
    lgr	%r2, %r6
    lgr	%r3, %r10
    lgr	%r4, %r9
    lgr	%r5, %r11
    brasl	%r14, asmx_remember_address@PLT
    cghi	%r2, 0
    lghi	%r2, -1
    je	.LBB6_14
# %bb.13:                               # %next.220
    lgrl	%r3, rv_address_kill@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
.LBB6_14:                               # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB6_15:
    lghi	%r2, -1
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end6:
    .size	rv_address_high, .Lfunc_end6-rv_address_high
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_tls_add              # -- Begin function rv_address_tls_add
    .p2align	1
    .type	rv_address_tls_add,@function
rv_address_tls_add:                     # @rv_address_tls_add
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
    lgr	%r10, %r4
    lrvg	%r0, 0(%r4)
    lgrl	%r1, rv_address_add@GOT
    lgr	%r11, %r5
    lgr	%r12, %r3
    lgr	%r13, %r2
    lgr	%r2, %r0
    lgr	%r3, %r1
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, -1
    je	.LBB7_23
# %bb.1:                                # %next.246
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB7_23
# %bb.2:                                # %next.253
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB7_23
# %bb.3:                                # %next.260
    lrvg	%r1, 48(%r10)
    cli	0(%r1), 44
    jlh	.LBB7_23
# %bb.4:                                # %next.267
    lrvg	%r1, 64(%r10)
    cli	0(%r1), 40
    jlh	.LBB7_23
# %bb.5:                                # %next.274
    lrvg	%r1, 80(%r10)
    cli	0(%r1), 41
    jlh	.LBB7_23
# %bb.6:                                # %next.281
    lrvg	%r2, 56(%r10)
    lgrl	%r3, rv_address_tprel_add@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_19
# %bb.7:                                # %next.291
    lrvg	%r9, 40(%r10)
    lgrl	%r3, rv_address_tp@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB7_9
# %bb.8:                                # %next.301
    lgrl	%r3, rv_address_x4@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_19
.LBB7_9:                                # %bb.high_register
    lrvg	%r2, 24(%r10)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB7_19
# %bb.10:                               # %next.316
    lgr	%r9, %r2
    la	%r8, 64(%r11)
.LBB7_11:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r7, %r8
    lrvg	%r8, 0(%r8)
    cgije	%r8, 0, .LBB7_19
# %bb.12:                               # %next.22.i
                                        #   in Loop: Header=BB7_11 Depth=1
    lrvg	%r3, 8(%r8)
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_11
# %bb.13:                               # %next.323
    lrvg	%r7, 0(%r7)
    lrvg	%r0, 32(%r7)
    cgijlh	%r0, 5, .LBB7_19
# %bb.14:                               # %next.331
    lrvg	%r8, 16(%r7)
    lrvg	%r2, 72(%r10)
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_19
# %bb.15:                               # %next.342
    lrvg	%r2, 8(%r10)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB7_19
# %bb.16:                               # %next.349
    lgr	%r10, %r2
    cli	0(%r2), 48
    lghi	%r2, -1
    je	.LBB7_23
# %bb.17:                               # %next.355
    cgrjlh	%r10, %r9, .LBB7_20
# %bb.18:                               # %bb.joined
    llihh	%r0, 1536
    stg	%r0, 32(%r7)
    mvi	0(%r13), 0
    j	.LBB7_22
.LBB7_19:
    lghi	%r2, -1
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB7_20:                               # %next.360
    lghi	%r5, 6
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r8
    brasl	%r14, asmx_remember_address@PLT
    ltgr	%r0, %r2
    lghi	%r2, -1
    je	.LBB7_23
# %bb.21:                               # %next.370
    lgr	%r2, %r11
    lgr	%r3, %r9
    brasl	%r14, asmx_address_register@PLT
    brasl	%r14, asmx_discard_address@PLT
    lgrl	%r3, rv_address_kill@GOT
    lgr	%r2, %r13
    lgr	%r4, %r12
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
.LBB7_22:                               # %common.ret
    lghi	%r2, 1
.LBB7_23:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end7:
    .size	rv_address_tls_add, .Lfunc_end7-rv_address_tls_add
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_low                  # -- Begin function rv_address_low
    .p2align	1
    .type	rv_address_low,@function
rv_address_low:                         # @rv_address_low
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
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lgr	%r10, %r4
    lrvg	%r11, 0(%r4)
    lgrl	%r0, rv_address_addi@GOT
    lgr	%r9, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r11
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_15
# %bb.1:                                # %bb.add_shape
    lghi	%r0, -1
    cgijlh	%r9, 9, .LBB8_52
# %bb.2:                                # %next.464
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB8_52
# %bb.3:                                # %next.471
    lrvg	%r1, 24(%r10)
    lhi	%r9, 0
    lghi	%r11, 0
    lghi	%r7, 40
    lgr	%r4, %r2
.LBB8_4:                                # %bb.apply
    lrvg	%r3, 16(%r10)
    cli	0(%r3), 44
    lghi	%r0, -1
    jlh	.LBB8_52
# %bb.5:                                # %next.480
    lrvg	%r3, 8(%r7,%r10)
    cli	0(%r3), 40
    jlh	.LBB8_52
# %bb.6:                                # %next.490
    lrvg	%r3, 24(%r7,%r10)
    cli	0(%r3), 41
    jlh	.LBB8_52
# %bb.7:                                # %next.500
    stg	%r4, 192(%r15)                  # 8-byte Spill
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lgr	%r2, %r1
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB8_19
# %bb.8:                                # %next.505
    lgr	%r8, %r2
    stg	%r9, 176(%r15)                  # 8-byte Spill
    stg	%r11, 168(%r15)                 # 8-byte Spill
    la	%r9, 64(%r6)
.LBB8_9:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r11, %r9
    lrvg	%r9, 0(%r9)
    cgije	%r9, 0, .LBB8_19
# %bb.10:                               # %next.22.i
                                        #   in Loop: Header=BB8_9 Depth=1
    lrvg	%r3, 8(%r9)
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_9
# %bb.11:                               # %next.512
    lrvg	%r1, 0(%r11)
    lrvg	%r8, 32(%r1)
    cghi	%r8, 1
    ipm	%r0
    cgije	%r8, 5, .LBB8_19
# %bb.12:                               # %next.512
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lg	%r0, 192(%r15)                  # 8-byte Reload
    ngr	%r0, %r2
    lghi	%r0, -1
    jl	.LBB8_52
# %bb.13:                               # %next.540
    cgijlh	%r8, 3, .LBB8_26
# %bb.14:
    lgrl	%r3, rv_address_lo@GOT
    j	.LBB8_27
.LBB8_15:                               # %next.409
    lghi	%r0, -1
    cgijlh	%r9, 10, .LBB8_52
# %bb.16:                               # %next.418.preheader
    lgr	%r8, %r2
    lgrl	%r9, rv_address_access@GOT
.LBB8_17:                               # %next.418
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_20
# %bb.18:                               # %next.425
                                        #   in Loop: Header=BB8_17 Depth=1
    cli	8(%r9), 0
    la	%r9, 8(%r9)
    jlh	.LBB8_17
.LBB8_19:
    lghi	%r0, -1
    j	.LBB8_52
.LBB8_20:                               # %bb.load_shape
    llgc	%r3, 6(%r9)
    tmll	%r3, 8
    jne	.LBB8_22
# %bb.21:
    lgrl	%r11, rv_address_widths@GOT
    j	.LBB8_23
.LBB8_22:                               # %bb.load_shape
    lgrl	%r11, rv_address_store_widths@GOT
.LBB8_23:                               # %bb.load_shape
    lgr	%r2, %r8
    lghi	%r0, -1
    lrvg	%r1, 56(%r10)
    cli	0(%r1), 40
    jlh	.LBB8_52
# %bb.24:                               # %next.451
    lrvg	%r1, 72(%r10)
    cli	0(%r1), 41
    jlh	.LBB8_52
# %bb.25:                               # %next.458
    risbg	%r0, %r3, 59, 189, 2
    agr	%r11, %r0
    lrvg	%r1, 64(%r10)
    chi	%r3, 0
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r4, %r0, 63, 191, 33
    risbg	%r9, %r3, 63, 191, 61
    lghi	%r7, 24
    j	.LBB8_4
.LBB8_26:                               # %next.540
    lgrl	%r3, rv_address_pcrel_lo@GOT
.LBB8_27:                               # %next.540
    stg	%r2, 160(%r15)                  # 8-byte Spill
    cgijlh	%r8, 6, .LBB8_29
# %bb.28:
    lgrl	%r3, rv_address_tprel_lo@GOT
.LBB8_29:                               # %next.540
    lrvg	%r9, 16(%r1)
    lrvg	%r2, 0(%r10,%r7)
    lrvg	%r0, 24(%r1)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_19
# %bb.30:                               # %next.563
    lgr	%r0, %r9
    cgije	%r8, 6, .LBB8_32
# %bb.31:                               # %next.563
    lg	%r0, 192(%r15)                  # 8-byte Reload
.LBB8_32:                               # %next.563
    lrvg	%r2, 16(%r7,%r10)
    lgr	%r7, %r9
    cgije	%r8, 3, .LBB8_34
# %bb.33:                               # %next.563
    lgr	%r9, %r0
.LBB8_34:                               # %next.563
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    lg	%r9, 176(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB8_19
# %bb.35:                               # %next.582
    lrvg	%r2, 8(%r10)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB8_19
# %bb.36:                               # %next.589
    lgr	%r10, %r2
    cli	0(%r2), 48
    ipm	%r0
    afi	%r0, 1879048192
    lgr	%r1, %r9
    rosbg	%r1, %r0, 63, 63, 33
    tmll	%r1, 1
    je	.LBB8_19
# %bb.37:                               # %next.600
    lgr	%r2, %r6
    lgr	%r3, %r10
    brasl	%r14, asmx_address_register@PLT
    cgr	%r2, %r11
    ipm	%r3
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lghi	%r0, -1
    cgije	%r2, 0, .LBB8_39
# %bb.38:                               # %next.600
    afi	%r3, 1879048192
    lgr	%r2, %r9
    rosbg	%r2, %r3, 63, 63, 33
    cijlh	%r2, 0, .LBB8_52
.LBB8_39:                               # %next.623
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 8(%r13)
    srl	%r10, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r10, 11(%r13)
    stc	%r2, 10(%r13)
    og	%r1, 160(%r15)                  # 8-byte Folded Reload
    stc	%r0, 9(%r13)
    je	.LBB8_42
# %bb.40:                               # %bb.output_address
    cgijlh	%r8, 6, .LBB8_44
# %bb.41:
    lgrl	%r3, rv_address_tls_value@GOT
    j	.LBB8_45
.LBB8_42:                               # %next.631
    cgijlh	%r8, 6, .LBB8_46
# %bb.43:
    lgrl	%r3, rv_address_tls_memory@GOT
    j	.LBB8_47
.LBB8_44:                               # %bb.output_address
    lgrl	%r3, rv_address_value@GOT
.LBB8_45:                               # %bb.output_address
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r7
    j	.LBB8_51
.LBB8_46:                               # %next.631
    lgrl	%r3, rv_address_memory@GOT
.LBB8_47:                               # %next.631
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r7
    brasl	%r14, asmx_render@PLT
    lg	%r0, 176(%r15)                  # 8-byte Reload
    cije	%r0, 0, .LBB8_49
# %bb.48:
    lgrl	%r3, rv_address_write@GOT
    j	.LBB8_50
.LBB8_49:                               # %next.631
    lgrl	%r3, rv_address_read@GOT
.LBB8_50:                               # %next.631
    lgr	%r4, %r13
    lg	%r5, 168(%r15)                  # 8-byte Reload
.LBB8_51:                               # %bb.release
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    brasl	%r14, asmx_discard_address@PLT
    lghi	%r0, 1
.LBB8_52:                               # %common.ret
    lgr	%r2, %r0
    lmg	%r7, %r15, 256(%r15)
    br	%r14
.Lfunc_end8:
    .size	rv_address_low, .Lfunc_end8-rv_address_low
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_safe_alu             # -- Begin function rv_address_safe_alu
    .p2align	1
    .type	rv_address_safe_alu,@function
rv_address_safe_alu:                    # @rv_address_safe_alu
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
    lghi	%r13, -1
    clgijl	%r3, 4, .LBB9_9
# %bb.1:                                # %next.687
    lgr	%r12, %r2
    lgr	%r9, %r4
    lrvg	%r11, 0(%r2)
    lgrl	%r10, rv_address_safe@GOT
.LBB9_2:                                # %next.694
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_4
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB9_2 Depth=1
    cli	8(%r10), 0
    la	%r10, 8(%r10)
    jlh	.LBB9_2
    j	.LBB9_9
.LBB9_4:                                # %bb.destination
    lrvg	%r2, 8(%r12)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.5:                                # %next.710
    lgr	%r12, %r2
    la	%r11, 64(%r9)
.LBB9_6:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r11, 0(%r11)
    cgije	%r11, 0, .LBB9_8
# %bb.7:                                # %next.22.i
                                        #   in Loop: Header=BB9_6 Depth=1
    lrvg	%r3, 8(%r11)
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_6
    j	.LBB9_9
.LBB9_8:
    lghi	%r13, 0
.LBB9_9:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end9:
    .size	rv_address_safe_alu, .Lfunc_end9-rv_address_safe_alu
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_address           # -- Begin function asmx_lower_rv_address
    .p2align	1
    .type	asmx_lower_rv_address,@function
asmx_lower_rv_address:                  # @asmx_lower_rv_address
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lgr	%r13, %r4
    lrvg	%r9, 0(%r4)
    llc	%r0, 72(%r6)
    llc	%r1, 73(%r6)
    llc	%r4, 78(%r6)
    llc	%r14, 74(%r6)
    llc	%r12, 75(%r6)
    or	%r1, %r0
    llc	%r0, 76(%r6)
    or	%r1, %r14
    llc	%r14, 77(%r6)
    or	%r1, %r12
    llc	%r12, 79(%r6)
    or	%r1, %r0
    or	%r1, %r14
    or	%r1, %r4
    or	%r1, %r12
    lgr	%r10, %r5
    lgr	%r11, %r3
    lgr	%r12, %r2
    je	.LBB10_4
# %bb.1:                                # %bb.relative_high
    lgrl	%r3, rv_address_auipc@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_10
# %bb.2:                                # %next.769
    mvghi	160(%r15), 0
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r10
.LBB10_3:                               # %next.769
    brasl	%r14, rv_address_high@PLT
    lmg	%r9, %r15, 240(%r15)
    br	%r14
.LBB10_4:                               # %next.730
    cgije	%r10, 7, .LBB10_11
# %bb.5:                                # %next.730
    cgijlh	%r10, 2, .LBB10_13
# %bb.6:                                # %next.734
    lgrl	%r3, rv_address_anchor@GOT
    lghi	%r4, 10
    lgr	%r2, %r9
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB10_13
# %bb.7:                                # %next.743
    lrvg	%r1, 8(%r13)
    cli	0(%r1), 58
    jlh	.LBB10_13
# %bb.8:                                # %next.750
    lgr	%r2, %r9
    brasl	%r14, strdup@PLT
    cgije	%r2, 0, .LBB10_10
# %bb.9:                                # %next.755
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 72(%r6)
    srl	%r2, 24
    stc	%r14, 79(%r6)
    stc	%r5, 78(%r6)
    stc	%r4, 77(%r6)
    stc	%r3, 76(%r6)
    stc	%r2, 75(%r6)
    stc	%r1, 74(%r6)
    stc	%r0, 73(%r6)
    mvi	0(%r12), 0
    lghi	%r2, 1
    lmg	%r9, %r15, 240(%r15)
    br	%r14
.LBB10_10:
    lghi	%r2, -1
    lmg	%r9, %r15, 240(%r15)
    br	%r14
.LBB10_11:                              # %next.787
    lgrl	%r3, rv_address_lui@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_13
# %bb.12:                               # %next.795
    lghi	%r5, 7
    mvghi	160(%r15), 1
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r13
    j	.LBB10_3
.LBB10_13:                              # %bb.maybe_low
    llc	%r0, 71(%r6)
    llc	%r1, 70(%r6)
    llc	%r2, 69(%r6)
    llc	%r3, 64(%r6)
    llc	%r4, 65(%r6)
    llc	%r5, 66(%r6)
    llc	%r14, 67(%r6)
    llc	%r9, 68(%r6)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r9
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    je	.LBB10_16
# %bb.14:                               # %next.813
    cgijlh	%r10, 11, .LBB10_17
# %bb.15:                               # %bb.join_tls
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r6
    lmg	%r9, %r15, 240(%r15)
    jg	rv_address_tls_add@PLT
.LBB10_16:
    lghi	%r2, 0
    lmg	%r9, %r15, 240(%r15)
    br	%r14
.LBB10_17:                              # %next.817
    lgr	%r0, %r10
    aghi	%r0, -9
    clgijhe	%r0, 2, .LBB10_19
# %bb.18:                               # %bb.apply_low
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, rv_address_low@PLT
    lmg	%r9, %r15, 240(%r15)
    br	%r14
.LBB10_19:                              # %next.826
    lgr	%r2, %r13
    lgr	%r3, %r10
    lgr	%r4, %r6
    lmg	%r9, %r15, 240(%r15)
    jg	rv_address_safe_alu@PLT
.Lfunc_end10:
    .size	asmx_lower_rv_address, .Lfunc_end10-asmx_lower_rv_address
    .cfi_endproc
                                        # -- End function
    .type	rv_address_anchor,@object       # @rv_address_anchor
    .section	.rodata,"a",@progbits
    .globl	rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"
    .size	rv_address_anchor, 11

    .type	rv_address_auipc,@object        # @rv_address_auipc
    .globl	rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"
    .size	rv_address_auipc, 6

    .type	rv_address_lui,@object          # @rv_address_lui
    .globl	rv_address_lui
rv_address_lui:
    .asciz	"lui"
    .size	rv_address_lui, 4

    .type	rv_address_add,@object          # @rv_address_add
    .globl	rv_address_add
rv_address_add:
    .asciz	"add"
    .size	rv_address_add, 4

    .type	rv_address_addi,@object         # @rv_address_addi
    .globl	rv_address_addi
rv_address_addi:
    .asciz	"addi"
    .size	rv_address_addi, 5

    .type	rv_address_got_hi,@object       # @rv_address_got_hi
    .globl	rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"
    .size	rv_address_got_hi, 14

    .type	rv_address_pcrel_hi,@object     # @rv_address_pcrel_hi
    .globl	rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"
    .size	rv_address_pcrel_hi, 10

    .type	rv_address_pcrel_lo,@object     # @rv_address_pcrel_lo
    .globl	rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"
    .size	rv_address_pcrel_lo, 10

    .type	rv_address_hi,@object           # @rv_address_hi
    .globl	rv_address_hi
rv_address_hi:
    .asciz	"%hi"
    .size	rv_address_hi, 4

    .type	rv_address_lo,@object           # @rv_address_lo
    .globl	rv_address_lo
rv_address_lo:
    .asciz	"%lo"
    .size	rv_address_lo, 4

    .type	rv_address_tprel_hi,@object     # @rv_address_tprel_hi
    .globl	rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"
    .size	rv_address_tprel_hi, 10

    .type	rv_address_tprel_add,@object    # @rv_address_tprel_add
    .globl	rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"
    .size	rv_address_tprel_add, 11

    .type	rv_address_tprel_lo,@object     # @rv_address_tprel_lo
    .globl	rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"
    .size	rv_address_tprel_lo, 10

    .type	rv_address_tp,@object           # @rv_address_tp
    .globl	rv_address_tp
rv_address_tp:
    .asciz	"tp"
    .size	rv_address_tp, 3

    .type	rv_address_x4,@object           # @rv_address_x4
    .globl	rv_address_x4
rv_address_x4:
    .asciz	"x4"
    .size	rv_address_x4, 3

    .type	rv_address_access,@object       # @rv_address_access
    .globl	rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"
    .size	rv_address_access, 89

    .type	rv_address_safe,@object         # @rv_address_safe
    .globl	rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"
    .size	rv_address_safe, 153

    .type	rv_address_widths,@object       # @rv_address_widths
    .globl	rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"
    .size	rv_address_widths, 28

    .type	rv_address_store_widths,@object # @rv_address_store_widths
    .globl	rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"
    .size	rv_address_store_widths, 16

    .type	rv_address_value,@object        # @rv_address_value
    .globl	rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"
    .size	rv_address_value, 17

    .type	rv_address_memory,@object       # @rv_address_memory
    .globl	rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_memory, 30

    .type	rv_address_tls_value,@object    # @rv_address_tls_value
    .globl	rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	rv_address_tls_value, 27

    .type	rv_address_tls_memory,@object   # @rv_address_tls_memory
    .globl	rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_tls_memory, 40

    .type	rv_address_read,@object         # @rv_address_read
    .globl	rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"
    .size	rv_address_read, 35

    .type	rv_address_write,@object        # @rv_address_write
    .globl	rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"
    .size	rv_address_write, 36

    .type	rv_address_kill,@object         # @rv_address_kill
    .globl	rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	rv_address_kill, 19

    .section	".note.GNU-stack","",@progbits
