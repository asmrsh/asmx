    .file	"<stdin>"
    .text
    .globl	asmx_clear_x86_tls              # -- Begin function asmx_clear_x86_tls
    .p2align	1
    .type	asmx_clear_x86_tls,@function
asmx_clear_x86_tls:                     # @asmx_clear_x86_tls
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    lrvg	%r2, 176(%r2)
    cgije	%r2, 0, .LBB0_2
# %bb.1:                                # %next.4
    brasl	%r14, free@PLT
.LBB0_2:                                # %bb.cleared
    mvghi	176(%r13), 0
    mvghi	184(%r13), 0
    mvghi	192(%r13), 0
    mvghi	200(%r13), 0
    mvghi	208(%r13), 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_clear_x86_tls, .Lfunc_end0-asmx_clear_x86_tls
                                        # -- End function
    .globl	ie_address                      # -- Begin function ie_address
    .p2align	1
    .type	ie_address,@function
ie_address:                             # @ie_address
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
    clgijl	%r4, 5, .LBB1_10
# %bb.1:                                # %next.25
    lgr	%r10, %r4
    lgr	%r12, %r5
    lgr	%r11, %r3
    lgr	%r13, %r2
    lrvg	%r2, 0(%r2,%r3)
    lgrl	%r3, ie_fs@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_10
# %bb.2:                                # %next.36
    lrvg	%r1, 8(%r11,%r13)
    cli	0(%r1), 58
    jlh	.LBB1_10
# %bb.3:                                # %next.47
    lrvg	%r2, 16(%r13,%r11)
    cli	0(%r2), 40
    la	%r9, 16(%r11)
    jlh	.LBB1_7
.LBB1_4:                                # %bb.open_paren
    lrvg	%r2, 8(%r9,%r13)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgrjlh	%r2, %r12, .LBB1_10
# %bb.5:                                # %next.94
    lrvg	%r1, 16(%r13,%r9)
    cli	0(%r1), 41
    la	%r2, 16(%r9)
    jlh	.LBB1_10
# %bb.6:                                # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB1_7:                                # %next.58
    cgije	%r10, 5, .LBB1_10
# %bb.8:                                # %next.62
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_10
# %bb.9:                                # %next.69
    lrvg	%r1, 24(%r13,%r11)
    cli	0(%r1), 40
    la	%r9, 24(%r11)
    je	.LBB1_4
.LBB1_10:                               # %bb.no
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end1:
    .size	ie_address, .Lfunc_end1-ie_address
    .cfi_endproc
                                        # -- End function
    .globl	ie_register                     # -- Begin function ie_register
    .p2align	1
    .type	ie_register,@function
ie_register:                            # @ie_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lghi	%r3, 56
    lgr	%r13, %r2
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB2_3
# %bb.1:                                # %next.115
    lghi	%r3, 52
    lgr	%r2, %r13
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB2_3
# %bb.2:                                # %next.121
    lghi	%r3, 50
    lgr	%r2, %r13
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB2_4
.LBB2_3:                                # %bb.done
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB2_4:                                # %next.127
    lghi	%r3, 49
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_x86_register@PLT
.Lfunc_end2:
    .size	ie_register, .Lfunc_end2-ie_register
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_preserves_basis         # -- Begin function x86_tls_preserves_basis
    .p2align	1
    .type	x86_tls_preserves_basis,@function
x86_tls_preserves_basis:                # @x86_tls_preserves_basis
# %bb.0:                                # %entry
    llh	%r0, 0(%r2)
    llc	%r1, 2(%r2)
    lrvr	%r2, %r0
    srl	%r2, 16
    lr	%r0, %r2
    xilf	%r0, 28525
    lr	%r3, %r1
    xilf	%r3, 118
    or	%r3, %r0
    chi	%r3, 0
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    lr	%r3, %r2
    xilf	%r3, 25697
    lr	%r4, %r1
    xilf	%r4, 100
    or	%r4, %r3
    chi	%r4, 0
    ipm	%r3
    afi	%r3, -268435456
    xilf	%r2, 25964
    xilf	%r1, 97
    or	%r1, %r2
    chi	%r1, 0
    ipm	%r1
    afi	%r1, -268435456
    rosbg	%r0, %r3, 63, 63, 33
    rosbg	%r0, %r1, 63, 63, 33
    llgfr	%r2, %r0
    br	%r14
.Lfunc_end3:
    .size	x86_tls_preserves_basis, .Lfunc_end3-x86_tls_preserves_basis
                                        # -- End function
    .globl	x86_add_thread_pointer          # -- Begin function x86_add_thread_pointer
    .p2align	1
    .type	x86_add_thread_pointer,@function
x86_add_thread_pointer:                 # @x86_add_thread_pointer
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
    lghi	%r13, 0
    cgijlh	%r5, 6, .LBB4_8
# %bb.1:                                # %next.176
    lgr	%r10, %r4
    lgr	%r11, %r2
    lgr	%r12, %r3
    lrvg	%r2, 0(%r4)
    lgrl	%r3, ie_add@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_8
# %bb.2:                                # %next.186
    lrvg	%r2, 8(%r10)
    lgrl	%r3, ie_fs@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_8
# %bb.3:                                # %next.196
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 58
    jlh	.LBB4_8
# %bb.4:                                # %next.204
    lrvg	%r2, 24(%r10)
    lgrl	%r3, ie_zero@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_8
# %bb.5:                                # %next.214
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB4_8
# %bb.6:                                # %next.222
    lrvg	%r2, 40(%r10)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgrjlh	%r2, %r6, .LBB4_8
# %bb.7:                                # %next.233
    lgrl	%r3, ie_materialize@GOT
    lgr	%r2, %r11
    lgr	%r4, %r12
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    lghi	%r13, 1
.LBB4_8:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end4:
    .size	x86_add_thread_pointer, .Lfunc_end4-x86_add_thread_pointer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_initial      # -- Begin function asmx_lower_x86_tls_initial
    .p2align	1
    .type	asmx_lower_x86_tls_initial,@function
asmx_lower_x86_tls_initial:             # @asmx_lower_x86_tls_initial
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
    lgr	%r13, %r6
    lgr	%r10, %r4
    lrvg	%r12, 0(%r4)
    lrvg	%r8, 192(%r6)
    lgr	%r7, %r5
    lgr	%r6, %r3
    lgr	%r11, %r2
    cgijlh	%r5, 7, .LBB5_11
# %bb.1:                                # %next.258
    lgrl	%r3, ie_mov@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_11
# %bb.2:                                # %next.266
    lrvg	%r9, 8(%r10)
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_initial_symbol@PLT
    cgije	%r2, 0, .LBB5_11
# %bb.3:                                # %next.273
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 40
    lghi	%r12, -1
    jlh	.LBB5_20
# %bb.4:                                # %next.281
    lrvg	%r2, 24(%r10)
    lgrl	%r3, gd_rip@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_20
# %bb.5:                                # %next.291
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 41
    jlh	.LBB5_20
# %bb.6:                                # %next.299
    lrvg	%r1, 40(%r10)
    cli	0(%r1), 44
    jlh	.LBB5_20
# %bb.7:                                # %next.307
    lrvg	%r2, 48(%r10)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB5_20
# %bb.8:                                # %next.315
    lgr	%r10, %r2
    lgrl	%r3, ie_rsp@GOT
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_20
# %bb.9:                                # %next.323
    lgrl	%r5, ie_initial@GOT
    lgr	%r2, %r11
    lgr	%r3, %r6
    lgr	%r4, %r9
    brasl	%r14, asmx_x86_initial_tls@PLT
    cgije	%r2, 0, .LBB5_20
# %bb.10:                               # %next.335
    lgrl	%r3, ie_kill@GOT
    lgr	%r4, %r6
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 192(%r13)
    srl	%r10, 24
    stc	%r5, 199(%r13)
    stc	%r4, 198(%r13)
    stc	%r3, 197(%r13)
    stc	%r2, 196(%r13)
    stc	%r10, 195(%r13)
    stc	%r1, 194(%r13)
    stc	%r0, 193(%r13)
    j	.LBB5_14
.LBB5_11:                               # %bb.boundary
    stg	%r12, 184(%r15)                 # 8-byte Spill
    lghi	%r12, 0
    cgije	%r8, 0, .LBB5_20
# %bb.12:                               # %next.351
    lgr	%r2, %r11
    lgr	%r3, %r6
    lgr	%r4, %r10
    lgr	%r5, %r7
    lgr	%r11, %r6
    lgr	%r6, %r8
    brasl	%r14, x86_add_thread_pointer@PLT
    cgije	%r2, 0, .LBB5_15
# %bb.13:                               # %bb.release
    mvghi	192(%r13), 0
    mvghi	40(%r13), 0
.LBB5_14:                               # %common.ret
    lghi	%r12, 1
    j	.LBB5_20
.LBB5_15:                               # %next.364
    stg	%r11, 176(%r15)                 # 8-byte Spill
    lg	%r1, 184(%r15)                  # 8-byte Reload
    llc	%r0, 0(%r1)
    cije	%r0, 46, .LBB5_19
# %bb.16:                               # %next.364
    cije	%r0, 106, .LBB5_19
# %bb.17:                               # %next.375
    lgrl	%r3, gd_call@GOT
    lg	%r2, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_19
# %bb.18:                               # %next.383
    lgrl	%r3, gd_callq@GOT
    lg	%r2, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_21
.LBB5_19:                               # %bb.clear
    mvghi	192(%r13), 0
.LBB5_20:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB5_21:                               # %next.391
    cgijlh	%r7, 2, .LBB5_23
# %bb.22:                               # %next.395
    lrvg	%r1, 8(%r10)
    cli	0(%r1), 58
    je	.LBB5_19
    j	.LBB5_24
.LBB5_23:                               # %bb.scan
    clgijl	%r7, 2, .LBB5_19
.LBB5_24:                               # %next.408.outer.preheader
    lghi	%r1, 1
    lhi	%r0, 1
.LBB5_25:                               # %next.408.outer
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_27 Depth 2
    st	%r0, 164(%r15)                  # 4-byte Spill
    sllg	%r11, %r1, 3
    lgr	%r9, %r7
    sgr	%r9, %r1
    lg	%r6, 176(%r15)                  # 8-byte Reload
    j	.LBB5_27
.LBB5_26:                               # %bb.advance
                                        #   in Loop: Header=BB5_27 Depth=2
    la	%r1, 1(%r1)
    aghi	%r9, -1
    la	%r11, 8(%r11)
    clgrjhe	%r1, %r7, .LBB5_35
.LBB5_27:                               # %next.408
                                        #   Parent Loop BB5_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    stg	%r1, 168(%r15)                  # 8-byte Spill
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r9
    lgr	%r5, %r8
    brasl	%r14, ie_address@PLT
    cgijlh	%r2, 0, .LBB5_34
# %bb.28:                               # %bb.other
                                        #   in Loop: Header=BB5_27 Depth=2
    lrvg	%r6, 0(%r11,%r10)
    lghi	%r3, 56
    lgr	%r2, %r6
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB5_32
# %bb.29:                               # %next.115.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lghi	%r3, 52
    lgr	%r2, %r6
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB5_32
# %bb.30:                               # %next.121.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lghi	%r3, 50
    lgr	%r2, %r6
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB5_32
# %bb.31:                               # %next.127.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lghi	%r3, 49
    lgr	%r2, %r6
    brasl	%r14, asmx_x86_register@PLT
.LBB5_32:                               # %ie_register.exit
                                        #   in Loop: Header=BB5_27 Depth=2
    lg	%r6, 176(%r15)                  # 8-byte Reload
    lg	%r1, 168(%r15)                  # 8-byte Reload
    cgrjlh	%r2, %r8, .LBB5_26
# %bb.33:                               # %next.443
                                        #   in Loop: Header=BB5_27 Depth=2
    mvghi	192(%r13), 0
    j	.LBB5_26
.LBB5_34:                               # %bb.advance.thread
                                        #   in Loop: Header=BB5_25 Depth=1
    lgr	%r9, %r2
    lgr	%r2, %r10
    lgr	%r3, %r11
    brasl	%r14, asmx_x86_mark_initial_tls@PLT
    srlg	%r1, %r9, 3
    la	%r1, 1(%r1)
    lhi	%r0, 0
    clgrjl	%r1, %r7, .LBB5_25
    j	.LBB5_36
.LBB5_35:                               # %bb.continuation
    l	%r0, 164(%r15)                  # 4-byte Reload
    tmll	%r0, 1
    jne	.LBB5_19
.LBB5_36:                               # %next.449
    lg	%r2, 184(%r15)                  # 8-byte Reload
    brasl	%r14, x86_tls_preserves_basis@PLT
    cgijlh	%r2, 0, .LBB5_20
    j	.LBB5_19
.Lfunc_end5:
    .size	asmx_lower_x86_tls_initial, .Lfunc_end5-asmx_lower_x86_tls_initial
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_local_name              # -- Begin function x86_tls_local_name
    .p2align	1
    .type	x86_tls_local_name,@function
x86_tls_local_name:                     # @x86_tls_local_name
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r12, %r3
    lgr	%r13, %r2
    brasl	%r14, asmx_is_data_name@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB6_5
# %bb.1:                                # %next.470
    lrvg	%r12, 56(%r12)
    cgije	%r12, 0, .LBB6_4
.LBB6_2:                                # %next.474
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r3, 8(%r12)
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_6
# %bb.3:                                # %next.483
                                        #   in Loop: Header=BB6_2 Depth=1
    lrvg	%r12, 0(%r12)
    cgijlh	%r12, 0, .LBB6_2
.LBB6_4:
    lghi	%r2, 1
.LBB6_5:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB6_6:
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end6:
    .size	x86_tls_local_name, .Lfunc_end6-x86_tls_local_name
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_module       # -- Begin function asmx_lower_x86_tls_module
    .p2align	1
    .type	asmx_lower_x86_tls_module,@function
asmx_lower_x86_tls_module:              # @asmx_lower_x86_tls_module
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
    llc	%r0, 200(%r6)
    llc	%r1, 201(%r6)
    llc	%r2, 206(%r6)
    llc	%r14, 202(%r6)
    llc	%r13, 203(%r6)
    or	%r1, %r0
    llc	%r0, 204(%r6)
    or	%r1, %r14
    llc	%r14, 205(%r6)
    or	%r1, %r13
    stg	%r6, 192(%r15)                  # 8-byte Spill
    llc	%r13, 207(%r6)
    or	%r1, %r0
    or	%r1, %r14
    or	%r1, %r2
    or	%r1, %r13
    je	.LBB7_24
# %bb.1:                                # %next.496
    lgr	%r13, %r5
    lgr	%r10, %r4
    lgr	%r12, %r3
    lgrl	%r2, ld_rax@GOT
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    stg	%r2, 208(%r15)                  # 8-byte Spill
    clgijl	%r13, 2, .LBB7_23
# %bb.2:                                # %next.506.lr.ph.lr.ph
    lhi	%r1, 1
    lhi	%r0, 0
    lghi	%r2, 1
    stg	%r10, 216(%r15)                 # 8-byte Spill
    stg	%r13, 200(%r15)                 # 8-byte Spill
    stg	%r12, 176(%r15)                 # 8-byte Spill
.LBB7_3:                                # %next.506.lr.ph
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
    st	%r1, 160(%r15)                  # 4-byte Spill
    stg	%r0, 184(%r15)                  # 8-byte Spill
    sllg	%r10, %r2, 3
    lghi	%r0, -24
    sgr	%r0, %r10
    lghi	%r1, -16
    sgr	%r1, %r10
    lgr	%r12, %r10
    xihf	%r12, 4294967295
    xilf	%r12, 4294967288
    j	.LBB7_5
.LBB7_4:                                # %bb.advance
                                        #   in Loop: Header=BB7_5 Depth=2
    la	%r2, 1(%r2)
    aghi	%r0, -8
    lg	%r1, 232(%r15)                  # 8-byte Reload
    aghi	%r1, -8
    aghi	%r12, -8
    la	%r10, 8(%r10)
    clgrjhe	%r2, %r13, .LBB7_19
.LBB7_5:                                # %next.506
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    stg	%r1, 232(%r15)                  # 8-byte Spill
    stg	%r0, 224(%r15)                  # 8-byte Spill
    stg	%r2, 240(%r15)                  # 8-byte Spill
    lg	%r4, 216(%r15)                  # 8-byte Reload
    lb	%r0, 6(%r10,%r4)
    lb	%r1, 7(%r10,%r4)
    lb	%r2, 5(%r10,%r4)
    lb	%r3, 4(%r10,%r4)
    lb	%r13, 0(%r10,%r4)
    lb	%r7, 1(%r10,%r4)
    lb	%r8, 3(%r10,%r4)
    lb	%r11, 2(%r10,%r4)
    llgcr	%r4, %r13
    rosbg	%r4, %r7, 48, 55, 8
    rosbg	%r4, %r8, 32, 39, 24
    rosbg	%r4, %r11, 40, 47, 16
    risbg	%r6, %r3, 24, 159, 32
    rosbg	%r6, %r2, 16, 23, 40
    lr	%r6, %r4
    sllg	%r9, %r1, 56
    rosbg	%r9, %r0, 8, 15, 48
    ogr	%r9, %r6
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_module_symbol@PLT
    cgijlh	%r2, 0, .LBB7_13
# %bb.6:                                # %bb.other
                                        #   in Loop: Header=BB7_5 Depth=2
    lghi	%r3, 56
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.7:                                #   in Loop: Header=BB7_5 Depth=2
    lg	%r13, 200(%r15)                 # 8-byte Reload
    j	.LBB7_11
.LBB7_8:                                # %next.115.i
                                        #   in Loop: Header=BB7_5 Depth=2
    lghi	%r3, 52
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_register@PLT
    lg	%r13, 200(%r15)                 # 8-byte Reload
    cgijlh	%r2, 0, .LBB7_11
# %bb.9:                                # %next.121.i
                                        #   in Loop: Header=BB7_5 Depth=2
    lghi	%r3, 50
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB7_11
# %bb.10:                               # %next.127.i
                                        #   in Loop: Header=BB7_5 Depth=2
    lghi	%r3, 49
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_register@PLT
.LBB7_11:                               # %ie_register.exit
                                        #   in Loop: Header=BB7_5 Depth=2
    cg	%r2, 208(%r15)                  # 8-byte Folded Reload
    lg	%r2, 240(%r15)                  # 8-byte Reload
    lg	%r0, 224(%r15)                  # 8-byte Reload
    jlh	.LBB7_4
# %bb.12:                               # %next.585
                                        #   in Loop: Header=BB7_5 Depth=2
    lg	%r1, 192(%r15)                  # 8-byte Reload
    mvghi	200(%r1), 0
    j	.LBB7_4
.LBB7_13:                               # %next.516
                                        #   in Loop: Header=BB7_3 Depth=1
    stg	%r11, 168(%r15)                 # 8-byte Spill
    stg	%r8, 160(%r15)                  # 8-byte Spill
    lgr	%r1, %r2
    lg	%r0, 200(%r15)                  # 8-byte Reload
    sg	%r0, 240(%r15)                  # 8-byte Folded Reload
    clgfi	%r0, 4
    ipm	%r0
    lg	%r2, 184(%r15)                  # 8-byte Reload
    rosbg	%r2, %r0, 63, 63, 36
    tmll	%r2, 1
    lghi	%r2, -1
    jne	.LBB7_25
# %bb.14:                               # %next.525
                                        #   in Loop: Header=BB7_3 Depth=1
    lg	%r10, 216(%r15)                 # 8-byte Reload
    lgr	%r3, %r10
    sgr	%r3, %r12
    lrvg	%r3, 0(%r3)
    cli	0(%r3), 40
    jlh	.LBB7_25
# %bb.15:                               # %next.536
                                        #   in Loop: Header=BB7_3 Depth=1
    lgr	%r12, %r1
    lgr	%r1, %r10
    sg	%r1, 232(%r15)                  # 8-byte Folded Reload
    lrvg	%r2, 0(%r1)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cg	%r2, 208(%r15)                  # 8-byte Folded Reload
    jlh	.LBB7_26
# %bb.16:                               # %next.550
                                        #   in Loop: Header=BB7_3 Depth=1
    lgr	%r1, %r10
    sg	%r1, 224(%r15)                  # 8-byte Folded Reload
    lrvg	%r1, 0(%r1)
    cli	0(%r1), 41
    jlh	.LBB7_26
# %bb.17:                               # %next.561
                                        #   in Loop: Header=BB7_3 Depth=1
    mvi	0(%r12), 0
    lgr	%r2, %r9
    lg	%r3, 192(%r15)                  # 8-byte Reload
    brasl	%r14, x86_tls_local_name@PLT
    cghi	%r2, 0
    mvi	0(%r12), 64
    lghi	%r2, -1
    je	.LBB7_25
# %bb.18:                               # %next.572
                                        #   in Loop: Header=BB7_3 Depth=1
    srlg	%r0, %r6, 32
    srlg	%r1, %r6, 40
    srlg	%r2, %r9, 48
    srlg	%r3, %r9, 56
    lg	%r12, 176(%r15)                 # 8-byte Reload
    stc	%r13, 32(%r12)
    stc	%r7, 33(%r12)
    stc	%r3, 39(%r12)
    stc	%r2, 38(%r12)
    stc	%r1, 37(%r12)
    stc	%r0, 36(%r12)
    lg	%r0, 168(%r15)                  # 8-byte Reload
    stc	%r0, 34(%r12)
    lg	%r0, 160(%r15)                  # 8-byte Reload
    stc	%r0, 35(%r12)
    lg	%r2, 240(%r15)                  # 8-byte Reload
    la	%r2, 4(%r2)
    lhi	%r1, 0
    lg	%r13, 200(%r15)                 # 8-byte Reload
    lhi	%r0, 1
    clgrjl	%r2, %r13, .LBB7_3
    j	.LBB7_20
.LBB7_19:                               # %bb.completed
    l	%r0, 160(%r15)                  # 4-byte Reload
    tmll	%r0, 1
    lg	%r10, 216(%r15)                 # 8-byte Reload
    jne	.LBB7_23
.LBB7_20:                               # %next.591
    lrvg	%r1, 0(%r10)
    llh	%r0, 0(%r1)
    llc	%r2, 2(%r1)
    lrvr	%r3, %r0
    srl	%r3, 16
    lr	%r0, %r3
    xilf	%r0, 28525
    lr	%r1, %r2
    xilf	%r1, 118
    or	%r1, %r0
    chi	%r1, 0
    ipm	%r0
    lr	%r1, %r3
    xilf	%r1, 25697
    lr	%r4, %r2
    xilf	%r4, 100
    or	%r4, %r1
    chi	%r4, 0
    ipm	%r1
    xilf	%r3, 25964
    xilf	%r2, 97
    or	%r2, %r3
    je	.LBB7_24
# %bb.21:                               # %next.591
    afi	%r0, 1879048192
    srl	%r0, 31
    cije	%r0, 0, .LBB7_24
# %bb.22:                               # %next.591
    afi	%r1, 1879048192
    srl	%r1, 31
    cije	%r1, 0, .LBB7_24
.LBB7_23:                               # %bb.clear
    lg	%r1, 192(%r15)                  # 8-byte Reload
    mvghi	200(%r1), 0
.LBB7_24:                               # %common.ret
    lghi	%r2, 0
.LBB7_25:                               # %common.ret
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.LBB7_26:
    lghi	%r2, -1
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_lower_x86_tls_module, .Lfunc_end7-asmx_lower_x86_tls_module
    .cfi_endproc
                                        # -- End function
    .globl	x86_resolve_tls_descriptor      # -- Begin function x86_resolve_tls_descriptor
    .p2align	1
    .type	x86_resolve_tls_descriptor,@function
x86_resolve_tls_descriptor:             # @x86_resolve_tls_descriptor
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
    lgr	%r12, %r2
    lghi	%r2, -1
    cgijlh	%r5, 5, .LBB8_23
# %bb.1:                                # %next.612
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 40
    jlh	.LBB8_23
# %bb.2:                                # %next.620
    lgr	%r13, %r3
    lgr	%r11, %r4
    lrvg	%r2, 24(%r4)
    lgrl	%r3, ld_rax@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_24
# %bb.3:                                # %next.630
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 41
    lghi	%r2, -1
    jlh	.LBB8_23
# %bb.4:                                # %next.638
    lrvg	%r1, 8(%r11)
    cli	0(%r1), 42
    jlh	.LBB8_23
# %bb.5:                                # %next.646
    lg	%r11, 320(%r15)
    la	%r10, 1(%r1)
    la	%r9, 4(%r1)
.LBB8_6:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, -3(%r9)
    cije	%r0, 0, .LBB8_23
# %bb.7:                                # %bb.scan
                                        #   in Loop: Header=BB8_6 Depth=1
    cije	%r0, 64, .LBB8_15
# %bb.8:                                # %next.657
                                        #   in Loop: Header=BB8_6 Depth=1
    llc	%r0, -2(%r9)
    cije	%r0, 0, .LBB8_23
# %bb.9:                                # %next.657
                                        #   in Loop: Header=BB8_6 Depth=1
    cije	%r0, 64, .LBB8_16
# %bb.10:                               # %next.657.1
                                        #   in Loop: Header=BB8_6 Depth=1
    llc	%r0, -1(%r9)
    cije	%r0, 0, .LBB8_23
# %bb.11:                               # %next.657.1
                                        #   in Loop: Header=BB8_6 Depth=1
    cije	%r0, 64, .LBB8_17
# %bb.12:                               # %next.657.2
                                        #   in Loop: Header=BB8_6 Depth=1
    llc	%r0, 0(%r9)
    cije	%r0, 0, .LBB8_23
# %bb.13:                               # %next.657.2
                                        #   in Loop: Header=BB8_6 Depth=1
    cije	%r0, 64, .LBB8_18
# %bb.14:                               # %next.657.3
                                        #   in Loop: Header=BB8_6 Depth=1
    la	%r9, 4(%r9)
    j	.LBB8_6
.LBB8_15:                               # %bb.scan.bb.relocationsplitsplit_crit_edge
    lay	%r8, -3(%r9)
    aghi	%r9, -3
    j	.LBB8_19
.LBB8_16:                               # %bb.relocationsplitsplitsplit
    lay	%r8, -2(%r9)
    aghi	%r9, -2
    j	.LBB8_19
.LBB8_17:                               # %next.657.1.bb.relocationsplit_crit_edge
    lay	%r8, -1(%r9)
    aghi	%r9, -1
    j	.LBB8_19
.LBB8_18:                               # %next.657.2.bb.relocation_crit_edge
    lgr	%r8, %r9
.LBB8_19:                               # %bb.relocation
    lgrl	%r3, descriptor_call@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_21
# %bb.20:                               # %next.667
    lgrl	%r3, descriptor_lower_call@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_24
.LBB8_21:                               # %bb.descriptor
    mvi	0(%r8), 0
    lgr	%r2, %r10
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    mvi	0(%r8), 64
    lghi	%r2, -1
    je	.LBB8_23
# %bb.22:                               # %next.686
    lgrl	%r3, descriptor_load@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r6
    brasl	%r14, asmx_clear_x86_tls@PLT
    lgrl	%r2, ld_rax@GOT
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 192(%r6)
    srl	%r2, 24
    stc	%r14, 199(%r6)
    stc	%r5, 198(%r6)
    stc	%r4, 197(%r6)
    stc	%r3, 196(%r6)
    stc	%r2, 195(%r6)
    stc	%r1, 194(%r6)
    stc	%r0, 193(%r6)
    mvghi	40(%r6), 0
    lghi	%r2, 1
.LBB8_23:                               # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB8_24:
    lghi	%r2, -1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end8:
    .size	x86_resolve_tls_descriptor, .Lfunc_end8-x86_resolve_tls_descriptor
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_dynamic      # -- Begin function asmx_lower_x86_tls_dynamic
    .p2align	1
    .type	asmx_lower_x86_tls_dynamic,@function
asmx_lower_x86_tls_dynamic:             # @asmx_lower_x86_tls_dynamic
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r12, %r4
    lrvg	%r11, 176(%r6)
    lrvg	%r8, 0(%r4)
    lgrl	%r0, gd_data16@GOT
    lrvg	%r7, 184(%r6)
    lgr	%r9, %r5
    lgr	%r10, %r3
    lgr	%r13, %r2
    lgr	%r2, %r8
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_4
# %bb.1:                                # %bb.data_prefix
    lghi	%r0, 1
    cgije	%r11, 0, .LBB9_3
# %bb.2:                                # %bb.data_prefix
    lghi	%r0, 2
.LBB9_3:                                # %bb.data_prefix
    clgrjl	%r7, %r0, .LBB9_7
    j	.LBB9_9
.LBB9_4:                                # %next.729
    lgrl	%r3, gd_rex64@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_13
# %bb.5:                                # %bb.rex_prefix
    cgije	%r11, 0, .LBB9_9
# %bb.6:                                # %bb.rex_prefix
    clgijh	%r7, 2, .LBB9_9
.LBB9_7:                                # %bb.rex_prefix
    cgijlh	%r9, 1, .LBB9_9
# %bb.8:                                # %next.916
    lrvg	%r0, 208(%r6)
    cgijlh	%r0, 2, .LBB9_10
.LBB9_9:                                # %bb.invalid
    lghi	%r2, -1
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB9_10:                               # %next.922
    la	%r0, 1(%r7)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 184(%r6)
    srl	%r0, 24
    stc	%r14, 191(%r6)
    stc	%r5, 190(%r6)
    stc	%r4, 189(%r6)
    stc	%r3, 188(%r6)
    stc	%r0, 187(%r6)
    stc	%r2, 186(%r6)
    stc	%r1, 185(%r6)
.LBB9_11:                               # %common.ret
    mvi	0(%r13), 0
.LBB9_12:                               # %common.ret
    lghi	%r2, 1
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB9_13:                               # %next.737
    cgije	%r11, 0, .LBB9_20
# %bb.14:                               # %bb.resolver
    lgrl	%r3, gd_callq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_16
# %bb.15:                               # %next.938
    lgrl	%r3, gd_call@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
.LBB9_16:                               # %bb.resolver_target
    llc	%r0, 24(%r6)
    nilf	%r0, 15
    cijlh	%r0, 8, .LBB9_9
# %bb.17:                               # %next.954
    cli	49(%r6), 0
    jlh	.LBB9_9
# %bb.18:                               # %next.958
    lrvg	%r0, 208(%r6)
    cgijlh	%r0, 2, .LBB9_32
# %bb.19:                               # %bb.descriptor_resolver
    stg	%r11, 160(%r15)
    lgr	%r2, %r13
    lgr	%r3, %r10
    lgr	%r4, %r12
    lgr	%r5, %r9
    brasl	%r14, x86_resolve_tls_descriptor@PLT
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB9_20:                               # %next.739
    lgrl	%r3, gd_lea@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_59
# %bb.21:                               # %next.739
    cgijlh	%r9, 7, .LBB9_59
# %bb.22:                               # %next.751
    lrvg	%r11, 8(%r12)
    lgr	%r10, %r11
.LBB9_23:                               # %bb.relocation
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r10)
    cije	%r0, 0, .LBB9_59
# %bb.24:                               # %bb.relocation
                                        #   in Loop: Header=BB9_23 Depth=1
    cije	%r0, 64, .LBB9_38
# %bb.25:                               # %next.762
                                        #   in Loop: Header=BB9_23 Depth=1
    llc	%r0, 1(%r10)
    cije	%r0, 0, .LBB9_59
# %bb.26:                               # %next.762
                                        #   in Loop: Header=BB9_23 Depth=1
    cije	%r0, 64, .LBB9_39
# %bb.27:                               # %next.762.1
                                        #   in Loop: Header=BB9_23 Depth=1
    llc	%r0, 2(%r10)
    cije	%r0, 0, .LBB9_59
# %bb.28:                               # %next.762.1
                                        #   in Loop: Header=BB9_23 Depth=1
    cije	%r0, 64, .LBB9_40
# %bb.29:                               # %next.762.2
                                        #   in Loop: Header=BB9_23 Depth=1
    llc	%r0, 3(%r10)
    cije	%r0, 0, .LBB9_59
# %bb.30:                               # %next.762.2
                                        #   in Loop: Header=BB9_23 Depth=1
    cije	%r0, 64, .LBB9_41
# %bb.31:                               # %next.762.3
                                        #   in Loop: Header=BB9_23 Depth=1
    la	%r10, 4(%r10)
    j	.LBB9_23
.LBB9_32:                               # %next.964
    lrvg	%r2, 8(%r12)
    cgije	%r9, 2, .LBB9_50
# %bb.33:                               # %next.964
    cgijlh	%r9, 5, .LBB9_9
# %bb.34:                               # %next.974
    lgrl	%r3, gd_got@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.35:                               # %next.982
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 40
    jlh	.LBB9_9
# %bb.36:                               # %next.990
    lrvg	%r2, 24(%r12)
    lgrl	%r3, gd_rip@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.37:                               # %next.1000
    lrvg	%r1, 32(%r12)
    cli	0(%r1), 41
    jlh	.LBB9_9
    j	.LBB9_52
.LBB9_38:                               # %bb.relocation.bb.modelsplitsplit_crit_edge
    lgr	%r9, %r10
    j	.LBB9_42
.LBB9_39:                               # %bb.modelsplitsplitsplit
    la	%r9, 1(%r10)
    la	%r10, 1(%r10)
    j	.LBB9_42
.LBB9_40:                               # %next.762.1.bb.modelsplit_crit_edge
    la	%r9, 2(%r10)
    la	%r10, 2(%r10)
    j	.LBB9_42
.LBB9_41:                               # %next.762.2.bb.model_crit_edge
    la	%r9, 3(%r10)
    la	%r10, 3(%r10)
.LBB9_42:                               # %bb.model
    lgrl	%r3, gd_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 0
    cgijlh	%r2, 0, .LBB9_44
# %bb.43:                               # %next.772
    lgrl	%r3, gd_lower_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_54
.LBB9_44:                               # %bb.validate
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 40
    jlh	.LBB9_9
# %bb.45:                               # %next.822
    lrvg	%r2, 24(%r12)
    lgrl	%r3, gd_rip@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.46:                               # %next.832
    lrvg	%r1, 32(%r12)
    cli	0(%r1), 41
    jlh	.LBB9_9
# %bb.47:                               # %next.840
    lrvg	%r1, 40(%r12)
    cli	0(%r1), 44
    jlh	.LBB9_9
# %bb.48:                               # %next.848
    lrvg	%r2, 48(%r12)
    cgijlh	%r8, 2, .LBB9_63
# %bb.49:
    lgrl	%r3, ld_rax@GOT
    j	.LBB9_64
.LBB9_50:                               # %bb.classic
    brasl	%r14, asmx_native_call_symbol@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.51:                               # %next.1013
    lgrl	%r3, gd_resolver@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
.LBB9_52:                               # %bb.lower
    lb	%r12, 212(%r6)
    lb	%r9, 213(%r6)
    lrv	%r0, 208(%r6)
    risbg	%r1, %r12, 24, 159, 32
    llgc	%r8, 214(%r6)
    lgb	%r7, 215(%r6)
    rosbg	%r1, %r9, 16, 23, 40
    mvc	172(4,%r15), 208(%r6)           # 4-byte Folded Spill
    lr	%r1, %r0
    sllg	%r0, %r8, 48
    rosbg	%r0, %r7, 0, 7, 56
    ogr	%r0, %r1
    jl	.LBB9_61
# %bb.53:
    lgrl	%r3, gd_load@GOT
    j	.LBB9_62
.LBB9_54:                               # %next.780
    lgrl	%r3, ld_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 1
    cgijlh	%r2, 0, .LBB9_58
# %bb.55:                               # %next.788
    lgrl	%r3, ld_lower_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_58
# %bb.56:                               # %next.796
    lgrl	%r3, descriptor_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 2
    cgijlh	%r2, 0, .LBB9_58
# %bb.57:                               # %next.804
    lgrl	%r3, descriptor_lower_relocation@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_59
.LBB9_58:                               # %bb.unprefixed
    cgijlh	%r7, 0, .LBB9_9
    j	.LBB9_44
.LBB9_59:                               # %bb.outside
    cgijlh	%r7, 0, .LBB9_9
# %bb.60:
    lghi	%r2, 0
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB9_61:                               # %bb.lower
    lgrl	%r3, ld_module@GOT
.LBB9_62:                               # %bb.lower
    lgr	%r2, %r13
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r10
    brasl	%r14, asmx_emit_x86_call_clobbers@PLT
    lgr	%r2, %r6
    brasl	%r14, asmx_clear_x86_tls@PLT
    stc	%r7, 207(%r6)
    stc	%r8, 206(%r6)
    stc	%r9, 205(%r6)
    stc	%r12, 204(%r6)
    mvc	200(4,%r6), 172(%r15)           # 4-byte Folded Reload
    mvghi	40(%r6), 0
    j	.LBB9_12
.LBB9_63:                               # %next.848
    lgrl	%r3, gd_rdi@GOT
.LBB9_64:                               # %next.848
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.65:                               # %next.865
    mvi	0(%r9), 0
    lgr	%r2, %r11
    cgijlh	%r8, 1, .LBB9_67
# %bb.66:                               # %bb.local_symbol
    lgr	%r3, %r6
    brasl	%r14, x86_tls_local_name@PLT
    j	.LBB9_68
.LBB9_67:                               # %next.871
    brasl	%r14, asmx_is_data_name@PLT
.LBB9_68:                               # %bb.descriptor
    cgije	%r2, 0, .LBB9_9
# %bb.69:                               # %next.881
    lgr	%r2, %r11
    brasl	%r14, strdup@PLT
    mvi	0(%r9), 64
    cgije	%r2, 0, .LBB9_9
# %bb.70:                               # %next.888
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 176(%r6)
    srl	%r2, 24
    stc	%r14, 183(%r6)
    stc	%r5, 182(%r6)
    stc	%r4, 181(%r6)
    stc	%r3, 180(%r6)
    stc	%r2, 179(%r6)
    stc	%r1, 178(%r6)
    stc	%r0, 177(%r6)
    mvghi	184(%r6), 0
    stc	%r8, 208(%r6)
    mvi	215(%r6), 0
    mvhhi	213(%r6), 0
    mvhi	209(%r6), 0
    j	.LBB9_11
.Lfunc_end9:
    .size	asmx_lower_x86_tls_dynamic, .Lfunc_end9-asmx_lower_x86_tls_dynamic
    .cfi_endproc
                                        # -- End function
    .type	gd_lea,@object                  # @gd_lea
    .section	.rodata,"a",@progbits
    .globl	gd_lea
gd_lea:
    .asciz	"leaq"
    .size	gd_lea, 5

    .type	gd_data16,@object               # @gd_data16
    .globl	gd_data16
gd_data16:
    .asciz	"data16"
    .size	gd_data16, 7

    .type	gd_rex64,@object                # @gd_rex64
    .globl	gd_rex64
gd_rex64:
    .asciz	"rex64"
    .size	gd_rex64, 6

    .type	gd_relocation,@object           # @gd_relocation
    .globl	gd_relocation
gd_relocation:
    .asciz	"@TLSGD"
    .size	gd_relocation, 7

    .type	gd_lower_relocation,@object     # @gd_lower_relocation
    .globl	gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"
    .size	gd_lower_relocation, 7

    .type	ld_relocation,@object           # @ld_relocation
    .globl	ld_relocation
ld_relocation:
    .asciz	"@TLSLD"
    .size	ld_relocation, 7

    .type	ld_lower_relocation,@object     # @ld_lower_relocation
    .globl	ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"
    .size	ld_lower_relocation, 7

    .type	ld_rax,@object                  # @ld_rax
    .globl	ld_rax
ld_rax:
    .asciz	"%rax"
    .size	ld_rax, 5

    .type	ld_module,@object               # @ld_module
    .globl	ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"
    .size	ld_module, 65

    .type	gd_rip,@object                  # @gd_rip
    .globl	gd_rip
gd_rip:
    .asciz	"%rip"
    .size	gd_rip, 5

    .type	gd_rdi,@object                  # @gd_rdi
    .globl	gd_rdi
gd_rdi:
    .asciz	"%rdi"
    .size	gd_rdi, 5

    .type	gd_call,@object                 # @gd_call
    .globl	gd_call
gd_call:
    .asciz	"call"
    .size	gd_call, 5

    .type	gd_callq,@object                # @gd_callq
    .globl	gd_callq
gd_callq:
    .asciz	"callq"
    .size	gd_callq, 6

    .type	gd_resolver,@object             # @gd_resolver
    .globl	gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"
    .size	gd_resolver, 15

    .type	gd_got,@object                  # @gd_got
    .globl	gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"
    .size	gd_got, 25

    .type	gd_load,@object                 # @gd_load
    .globl	gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"
    .size	gd_load, 28

    .type	descriptor_relocation,@object   # @descriptor_relocation
    .globl	descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"
    .size	descriptor_relocation, 9

    .type	descriptor_lower_relocation,@object # @descriptor_lower_relocation
    .globl	descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"
    .size	descriptor_lower_relocation, 9

    .type	descriptor_call,@object         # @descriptor_call
    .globl	descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"
    .size	descriptor_call, 9

    .type	descriptor_lower_call,@object   # @descriptor_lower_call
    .globl	descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"
    .size	descriptor_lower_call, 9

    .type	descriptor_load,@object         # @descriptor_load
    .globl	descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"
    .size	descriptor_load, 66

    .type	ie_mov,@object                  # @ie_mov
    .globl	ie_mov
ie_mov:
    .asciz	"movq"
    .size	ie_mov, 5

    .type	ie_add,@object                  # @ie_add
    .globl	ie_add
ie_add:
    .asciz	"addq"
    .size	ie_add, 5

    .type	ie_zero,@object                 # @ie_zero
    .globl	ie_zero
ie_zero:
    .asciz	"0"
    .size	ie_zero, 2

    .type	ie_fs,@object                   # @ie_fs
    .globl	ie_fs
ie_fs:
    .asciz	"%fs"
    .size	ie_fs, 4

    .type	ie_rsp,@object                  # @ie_rsp
    .globl	ie_rsp
ie_rsp:
    .asciz	"rsp"
    .size	ie_rsp, 4

    .type	ie_initial,@object              # @ie_initial
    .globl	ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"
    .size	ie_initial, 23

    .type	ie_kill,@object                 # @ie_kill
    .globl	ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	ie_kill, 19

    .type	ie_materialize,@object          # @ie_materialize
    .globl	ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"
    .size	ie_materialize, 36

    .section	".note.GNU-stack","",@progbits
