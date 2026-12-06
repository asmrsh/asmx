    .file	"<stdin>"
    .text
    .globl	function_write                  # -- Begin function function_write
    .p2align	1
    .type	function_write,@function
function_write:                         # @function_write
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
    .size	function_write, .Lfunc_end0-function_write
                                        # -- End function
    .globl	asmx_begin_function             # -- Begin function asmx_begin_function
    .p2align	1
    .type	asmx_begin_function,@function
asmx_begin_function:                    # @asmx_begin_function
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
    aghi	%r15, -304
    .cfi_def_cfa_offset 464
    lgr	%r11, %r6
    lgr	%r10, %r5
    lgr	%r7, %r4
    lgr	%r9, %r2
    lrv	%r12, 0(%r2)
    llgc	%r0, 4(%r2)
    stg	%r0, 256(%r15)                  # 8-byte Spill
    llgc	%r0, 5(%r2)
    stg	%r0, 272(%r15)                  # 8-byte Spill
    llgc	%r0, 6(%r2)
    stg	%r0, 248(%r15)                  # 8-byte Spill
    lgb	%r0, 7(%r2)
    stg	%r0, 264(%r15)                  # 8-byte Spill
    lrvg	%r8, 8(%r2)
    lrvg	%r13, 16(%r2)
    lgfr	%r0, %r12
    la	%r5, 104(%r4)
    la	%r6, 120(%r4)
    lghi	%r4, 1
    stg	%r3, 192(%r15)                  # 8-byte Spill
    lgr	%r3, %r0
    lgr	%r2, %r13
    brasl	%r14, asmx_reference_function@PLT
    cije	%r2, 0, .LBB1_39
# %bb.1:                                # %next.40
    stg	%r9, 232(%r15)                  # 8-byte Spill
    lg	%r9, 464(%r15)
    lrvg	%r0, 0(%r7)
    stg	%r0, 288(%r15)                  # 8-byte Spill
    llgc	%r0, 0(%r10)
    stg	%r0, 296(%r15)                  # 8-byte Spill
    lb	%r0, 3(%r10)
    st	%r0, 228(%r15)                  # 4-byte Spill
    stg	%r7, 240(%r15)                  # 8-byte Spill
    stg	%r10, 208(%r15)                 # 8-byte Spill
    stg	%r11, 280(%r15)                 # 8-byte Spill
    cgije	%r11, 0, .LBB1_3
# %bb.2:                                # %next.48
    lgr	%r2, %r11
    brasl	%r14, asmx_target_class@PLT
    llgfr	%r0, %r2
    stg	%r0, 200(%r15)                  # 8-byte Spill
    j	.LBB1_4
.LBB1_3:
    mvghi	200(%r15), 0                    # 8-byte Folded Spill
.LBB1_4:                                # %bb.output
    clgfi	%r8, 12
    ipm	%r0
    risbg	%r0, %r0, 63, 191, 35
    l	%r1, 228(%r15)                  # 4-byte Reload
    tmll	%r1, 255
    ipm	%r7
    afi	%r7, 1879048192
    srl	%r7, 31
    nr	%r7, %r0
    lay	%r10, 8224(%r9)
    je	.LBB1_6
# %bb.5:
    lgrl	%r2, function_void@GOT
    lgrl	%r0, function_empty@GOT
    j	.LBB1_7
.LBB1_6:                                # %next.66
    lay	%r6, 8224(%r9)
    lgr	%r2, %r8
    lg	%r3, 296(%r15)                  # 8-byte Reload
    lg	%r4, 200(%r15)                  # 8-byte Reload
    lg	%r5, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_llvm_contract@PLT
    lrvg	%r0, 0(%r10)
.LBB1_7:                                # %bb.function_header_text
    cghsi	192(%r15), 0                    # 8-byte Folded Reload
    llgfr	%r1, %r7
    stg	%r1, 216(%r15)                  # 8-byte Spill
    jlh	.LBB1_9
# %bb.8:
    lgrl	%r1, function_define@GOT
    j	.LBB1_10
.LBB1_9:                                # %bb.function_header_text
    lgrl	%r1, function_declare@GOT
.LBB1_10:                               # %bb.function_header_text
    lr	%r3, %r1
    srl	%r3, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r10, %r1, 48
    srlg	%r7, %r1, 56
    stcy	%r1, 8200(%r9)
    srl	%r1, 24
    stcy	%r7, 8207(%r9)
    stcy	%r10, 8206(%r9)
    stcy	%r14, 8205(%r9)
    stcy	%r5, 8204(%r9)
    stcy	%r1, 8203(%r9)
    stcy	%r4, 8202(%r9)
    stcy	%r3, 8201(%r9)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stcy	%r0, 8208(%r9)
    srl	%r0, 24
    stcy	%r10, 8215(%r9)
    stcy	%r14, 8214(%r9)
    stcy	%r5, 8213(%r9)
    stcy	%r4, 8212(%r9)
    stcy	%r0, 8211(%r9)
    stcy	%r3, 8210(%r9)
    stcy	%r1, 8209(%r9)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8216(%r9)
    srl	%r2, 24
    stcy	%r14, 8223(%r9)
    stcy	%r5, 8222(%r9)
    stcy	%r4, 8221(%r9)
    stcy	%r3, 8220(%r9)
    lgrl	%r3, function_header@GOT
    stcy	%r2, 8219(%r9)
    stcy	%r1, 8218(%r9)
    lay	%r4, 8192(%r9)
    stcy	%r0, 8217(%r9)
    lgr	%r2, %r9
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    cghsi	216(%r15), 0                    # 8-byte Folded Reload
    je	.LBB1_12
# %bb.11:                               # %next.108
    lgr	%r13, %r2
    lgr	%r2, %r8
    brasl	%r14, asmx_llvm_type@PLT
    lhi	%r0, 0
    sthy	%r0, 8197(%r9)
    l	%r1, 228(%r15)                  # 4-byte Reload
    stcy	%r1, 8192(%r9)
    sty	%r0, 8193(%r9)
    mviy	8199(%r9), 0
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8200(%r9)
    srl	%r2, 24
    stcy	%r14, 8207(%r9)
    stcy	%r5, 8206(%r9)
    stcy	%r4, 8205(%r9)
    stcy	%r3, 8204(%r9)
    stcy	%r2, 8203(%r9)
    lgrl	%r3, function_wide_result@GOT
    stcy	%r1, 8202(%r9)
    lay	%r4, 8192(%r9)
    lghi	%r5, 0
    stcy	%r0, 8201(%r9)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
.LBB1_12:                               # %bb.finish_header
    lgr	%r2, %r9
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB1_39
# %bb.13:                               # %next.133
    lg	%r0, 256(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 32
    lg	%r1, 248(%r15)                  # 8-byte Reload
    sllg	%r10, %r1, 48
    lg	%r1, 272(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 0, 23, 40
    lg	%r1, 264(%r15)                  # 8-byte Reload
    rosbg	%r10, %r1, 0, 7, 56
    ogr	%r10, %r0
    lr	%r10, %r12
    lg	%r1, 208(%r15)                  # 8-byte Reload
    mvi	2(%r1), 0
    cgije	%r10, 0, .LBB1_27
# %bb.14:                               # %next.142.lr.ph
    lg	%r1, 232(%r15)                  # 8-byte Reload
    la	%r7, 24(%r1)
    lghi	%r8, 0
    j	.LBB1_18
.LBB1_15:                               # %bb.direct
                                        #   in Loop: Header=BB1_18 Depth=1
    lay	%r6, 8224(%r9)
    lgr	%r2, %r12
    lg	%r3, 296(%r15)                  # 8-byte Reload
    lg	%r4, 200(%r15)                  # 8-byte Reload
    lg	%r5, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_llvm_contract@PLT
    lay	%r1, 8232(%r9)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stcy	%r2, 8200(%r9)
    srl	%r2, 24
    stcy	%r12, 8207(%r9)
    stcy	%r14, 8206(%r9)
    stcy	%r5, 8205(%r9)
    stcy	%r4, 8204(%r9)
    lay	%r4, 8208(%r9)
    mvc	0(8,%r4), 0(%r1)
    stcy	%r2, 8203(%r9)
    stcy	%r3, 8202(%r9)
    stcy	%r0, 8201(%r9)
    lgrl	%r3, function_parameter@GOT
.LBB1_16:                               # %bb.parameter_text
                                        #   in Loop: Header=BB1_18 Depth=1
    lay	%r4, 8192(%r9)
    lgr	%r2, %r11
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r9
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB1_39
.LBB1_17:                               # %bb.advance
                                        #   in Loop: Header=BB1_18 Depth=1
    la	%r8, 1(%r8)
    la	%r7, 16(%r7)
    clgrjhe	%r8, %r10, .LBB1_27
.LBB1_18:                               # %next.142
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r13, 0(%r7)
    lrvg	%r12, 8(%r7)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    cijlh	%r0, 3, .LBB1_22
# %bb.19:                               # %next.155
                                        #   in Loop: Header=BB1_18 Depth=1
    clgijle	%r12, 6, .LBB1_21
# %bb.20:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB1_18 Depth=1
    lg	%r2, 288(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    lg	%r5, 208(%r15)                  # 8-byte Reload
    lg	%r6, 472(%r15)
    brasl	%r14, asmx_n64_parameter@PLT
    cije	%r2, 0, .LBB1_17
    j	.LBB1_39
.LBB1_21:                               # %next.159
                                        #   in Loop: Header=BB1_18 Depth=1
    lg	%r1, 208(%r15)                  # 8-byte Reload
    lb	%r0, 2(%r1)
    ahi	%r0, 1
    stc	%r0, 2(%r1)
.LBB1_22:                               # %bb.ordinary
                                        #   in Loop: Header=BB1_18 Depth=1
    lgr	%r1, %r8
    og	%r1, 216(%r15)                  # 8-byte Folded Reload
    je	.LBB1_24
# %bb.23:                               # %next.172
                                        #   in Loop: Header=BB1_18 Depth=1
    lay	%r4, 8192(%r9)
    lghi	%r5, 0
    lgr	%r2, %r9
    lgrl	%r3, function_comma@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    clgijhe	%r12, 13, .LBB1_25
    j	.LBB1_15
.LBB1_24:                               #   in Loop: Header=BB1_18 Depth=1
    lgr	%r11, %r9
    clgijl	%r12, 13, .LBB1_15
.LBB1_25:                               # %bb.parameter_type
                                        #   in Loop: Header=BB1_18 Depth=1
    l	%r0, 228(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB1_15
# %bb.26:                               # %next.187
                                        #   in Loop: Header=BB1_18 Depth=1
    l	%r0, 228(%r15)                  # 4-byte Reload
    lay	%r1, 8192(%r9)
    stc	%r0, 0(%r1)
    mvi	7(%r1), 0
    mvhhi	5(%r1), 0
    mvhi	1(%r1), 0
    lgrl	%r3, function_wide_parameter@GOT
    j	.LBB1_16
.LBB1_27:                               # %bb.finish_parameters
    cghsi	192(%r15), 0                    # 8-byte Folded Reload
    je	.LBB1_29
# %bb.28:                               # %bb.finish_declaration
    lgrl	%r2, function_declaration_end@GOT
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    j	.LBB1_40
.LBB1_29:                               # %next.244
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB1_39
# %bb.30:                               # %next.247
    lgr	%r11, %r2
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r2, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    lg	%r12, 240(%r15)                 # 8-byte Reload
    stc	%r11, 8(%r12)
    lr	%r14, %r11
    srl	%r14, 24
    stc	%r5, 15(%r12)
    stc	%r4, 14(%r12)
    stc	%r3, 13(%r12)
    stc	%r2, 12(%r12)
    stc	%r14, 11(%r12)
    stc	%r1, 10(%r12)
    la	%r2, 48(%r12)
    stc	%r0, 9(%r12)
    brasl	%r14, asmx_host_graph_block@PLT
    cgije	%r2, 0, .LBB1_39
# %bb.31:                               # %next.257
    srlg	%r0, %r2, 8
    srlg	%r1, %r2, 16
    srlg	%r3, %r2, 24
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r13, %r2, 56
    stc	%r2, 72(%r12)
    stc	%r13, 79(%r12)
    stc	%r14, 78(%r12)
    stc	%r5, 77(%r12)
    stc	%r4, 76(%r12)
    stc	%r3, 75(%r12)
    stc	%r1, 74(%r12)
    stc	%r0, 73(%r12)
    stc	%r2, 80(%r12)
    stc	%r13, 87(%r12)
    stc	%r14, 86(%r12)
    stc	%r5, 85(%r12)
    lgrl	%r2, function_entry@GOT
    stc	%r4, 84(%r12)
    stc	%r3, 83(%r12)
    stc	%r1, 82(%r12)
    stc	%r0, 81(%r12)
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    cije	%r2, -1, .LBB1_40
# %bb.32:                               # %next.257
    stg	%r11, 296(%r15)                 # 8-byte Spill
    cgije	%r10, 0, .LBB1_40
# %bb.33:                               # %next.276.lr.ph
    lg	%r1, 232(%r15)                  # 8-byte Reload
    la	%r11, 24(%r1)
    lghi	%r8, 0
    j	.LBB1_36
.LBB1_34:                               # %bb.save_vector
                                        #   in Loop: Header=BB1_36 Depth=1
    lg	%r0, 480(%r15)
    stg	%r0, 184(%r15)
    lg	%r0, 472(%r15)
    stg	%r0, 176(%r15)
    mvc	168(8,%r15), 208(%r15)          # 8-byte Folded Reload
    lay	%r4, 8240(%r9)
    lghi	%r6, 1
    stg	%r3, 160(%r15)
    lgr	%r2, %r7
    lgr	%r3, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_receive_vector@PLT
    cijlh	%r2, 0, .LBB1_39
.LBB1_35:                               # %bb.advance_save
                                        #   in Loop: Header=BB1_36 Depth=1
    la	%r8, 1(%r8)
    la	%r11, 16(%r11)
    lhi	%r0, 0
    clgrjhe	%r8, %r10, .LBB1_40
.LBB1_36:                               # %next.276
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r12, 0(%r11)
    lrvg	%r7, 8(%r11)
    lay	%r2, 8240(%r9)
    lay	%r4, 8192(%r9)
    lgrl	%r3, function_argument@GOT
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lg	%r3, 240(%r15)                  # 8-byte Reload
    lrvg	%r13, 16(%r3)
    la	%r0, 1(%r13)
    la	%r1, 1(%r13)
    srl	%r1, 8
    la	%r2, 1(%r13)
    srl	%r2, 16
    srlg	%r6, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 16(%r3)
    srl	%r0, 24
    stc	%r14, 23(%r3)
    stc	%r5, 22(%r3)
    stc	%r4, 21(%r3)
    stc	%r6, 20(%r3)
    stc	%r0, 19(%r3)
    stc	%r2, 18(%r3)
    stc	%r1, 17(%r3)
    clgijh	%r7, 6, .LBB1_34
# %bb.37:                               # %next.308
                                        #   in Loop: Header=BB1_36 Depth=1
    lgr	%r2, %r12
    lg	%r4, 480(%r15)
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB1_39
# %bb.38:                               # %next.317
                                        #   in Loop: Header=BB1_36 Depth=1
    lay	%r3, 8192(%r9)
    lay	%r5, 8240(%r9)
    mvghi	160(%r15), 0
    lgr	%r2, %r9
    lgr	%r4, %r7
    lgr	%r6, %r13
    brasl	%r14, asmx_render_cast@PLT
    lay	%r4, 8192(%r9)
    lgrl	%r3, function_argument_store@GOT
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r9
    lg	%r3, 296(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cijlh	%r2, -1, .LBB1_35
.LBB1_39:
    lhi	%r0, 1
.LBB1_40:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 352(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_begin_function, .Lfunc_end1-asmx_begin_function
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_vector_return         # -- Begin function asmx_emit_vector_return
    .p2align	1
    .type	asmx_emit_vector_return,@function
asmx_emit_vector_return:                # @asmx_emit_vector_return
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
    stg	%r6, 216(%r15)                  # 8-byte Spill
    lgr	%r6, %r5
    lgr	%r11, %r4
    lgr	%r0, %r2
    lg	%r10, 392(%r15)
    lb	%r2, 22(%r4)
    lb	%r4, 23(%r4)
    lb	%r1, 21(%r11)
    lb	%r5, 20(%r11)
    lb	%r14, 16(%r11)
    lb	%r8, 17(%r11)
    lb	%r12, 19(%r11)
    lb	%r13, 18(%r11)
    stg	%r14, 208(%r15)                 # 8-byte Spill
    llgcr	%r14, %r14
    rosbg	%r14, %r8, 48, 55, 8
    rosbg	%r14, %r12, 32, 39, 24
    rosbg	%r14, %r13, 40, 47, 16
    risbg	%r7, %r5, 24, 159, 32
    rosbg	%r7, %r1, 16, 23, 40
    lg	%r1, 400(%r15)
    lr	%r7, %r14
    sllg	%r9, %r4, 56
    rosbg	%r9, %r2, 8, 15, 48
    ogr	%r9, %r7
    la	%r2, 1(%r9)
    srlg	%r4, %r2, 56
    stc	%r4, 23(%r11)
    srlg	%r4, %r2, 48
    stc	%r4, 22(%r11)
    srlg	%r4, %r2, 40
    stc	%r4, 21(%r11)
    srlg	%r4, %r2, 32
    stc	%r4, 20(%r11)
    la	%r4, 1(%r9)
    srl	%r4, 8
    stc	%r2, 16(%r11)
    srl	%r2, 24
    stc	%r2, 19(%r11)
    la	%r2, 1(%r9)
    srl	%r2, 16
    stc	%r2, 18(%r11)
    stc	%r4, 17(%r11)
    stg	%r1, 168(%r15)
    stg	%r10, 160(%r15)
    lgr	%r10, %r3
    lgr	%r2, %r3
    lgr	%r3, %r0
    lgr	%r4, %r9
    lgr	%r5, %r11
    brasl	%r14, asmx_send_vector@PLT
    lhi	%r0, 1
    cijlh	%r2, 0, .LBB2_9
# %bb.1:                                # %next.410
    stg	%r13, 200(%r15)                 # 8-byte Spill
    lg	%r13, 208(%r15)                 # 8-byte Reload
    stg	%r10, 176(%r15)                 # 8-byte Spill
    lg	%r10, 384(%r15)
    lrvg	%r0, 8(%r11)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    llgc	%r11, 0(%r6)
    lb	%r0, 3(%r6)
    st	%r0, 188(%r15)                  # 4-byte Spill
    ltg	%r5, 216(%r15)                  # 8-byte Folded Reload
    je	.LBB2_3
# %bb.2:                                # %next.418
    lgr	%r2, %r5
    lgr	%r6, %r5
    brasl	%r14, asmx_target_class@PLT
    lgr	%r5, %r6
    llgfr	%r4, %r2
    j	.LBB2_4
.LBB2_3:
    lghi	%r4, 0
.LBB2_4:                                # %bb.render
    lay	%r6, 8224(%r10)
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r11
    brasl	%r14, asmx_llvm_contract@PLT
    srlg	%r0, %r7, 32
    srlg	%r1, %r7, 40
    srlg	%r3, %r9, 48
    srlg	%r4, %r9, 56
    stcy	%r4, 8199(%r10)
    stcy	%r3, 8198(%r10)
    stcy	%r1, 8197(%r10)
    stcy	%r0, 8196(%r10)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stcy	%r0, 8194(%r10)
    stcy	%r8, 8193(%r10)
    stcy	%r13, 8192(%r10)
    stcy	%r12, 8195(%r10)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8200(%r10)
    srl	%r2, 24
    stcy	%r14, 8207(%r10)
    stcy	%r5, 8206(%r10)
    stcy	%r4, 8205(%r10)
    stcy	%r3, 8204(%r10)
    stcy	%r2, 8203(%r10)
    stcy	%r1, 8202(%r10)
    stcy	%r0, 8201(%r10)
    lhi	%r0, 0
    sthy	%r0, 8213(%r10)
    l	%r1, 188(%r15)                  # 4-byte Reload
    stcy	%r1, 8208(%r10)
    lgrl	%r3, function_vector_return@GOT
    sty	%r0, 8209(%r10)
    tmll	%r1, 255
    mviy	8215(%r10), 0
    je	.LBB2_6
# %bb.5:
    lgrl	%r0, function_vector_indirect@GOT
    clghsi	176(%r15), 12                   # 8-byte Folded Reload
    jh	.LBB2_7
    j	.LBB2_8
.LBB2_6:                                # %bb.render
    lgr	%r0, %r3
    clghsi	176(%r15), 12                   # 8-byte Folded Reload
    jle	.LBB2_8
.LBB2_7:                                # %bb.render
    lgr	%r3, %r0
.LBB2_8:                                # %bb.render
    lay	%r4, 8192(%r10)
    lghi	%r5, 0
    lgr	%r2, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r10
    lg	%r3, 192(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
.LBB2_9:                                # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 272(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_emit_vector_return, .Lfunc_end2-asmx_emit_vector_return
    .cfi_endproc
                                        # -- End function
    .globl	asmx_finish_function            # -- Begin function asmx_finish_function
    .p2align	1
    .type	asmx_finish_function,@function
asmx_finish_function:                   # @asmx_finish_function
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
    lhi	%r9, 1
    cgije	%r3, 0, .LBB3_9
# %bb.1:                                # %next.479
    lgr	%r13, %r2
    llc	%r0, 103(%r2)
    llc	%r1, 102(%r2)
    llc	%r2, 101(%r2)
    llc	%r3, 96(%r13)
    llc	%r5, 97(%r13)
    llc	%r14, 98(%r13)
    llc	%r12, 99(%r13)
    llc	%r11, 100(%r13)
    or	%r5, %r3
    or	%r5, %r14
    or	%r5, %r12
    or	%r5, %r11
    or	%r5, %r2
    or	%r5, %r1
    or	%r5, %r0
    jl	.LBB3_9
# %bb.2:                                # %next.483
    lgr	%r11, %r4
    la	%r2, 48(%r13)
    la	%r12, 48(%r13)
    brasl	%r14, asmx_host_graph_validate@PLT
    cgijlh	%r2, 1, .LBB3_8
# %bb.3:                                # %next.492
    lrvg	%r10, 8(%r13)
    lgrl	%r2, function_end@GOT
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB3_9
# %bb.4:                                # %next.502
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r10
    brasl	%r14, fseek@PLT
    cijlh	%r2, 0, .LBB3_9
# %bb.5:                                # %next.509
    lrvg	%r3, 0(%r13)
    lghi	%r5, 8192
    lgr	%r2, %r10
    lgr	%r4, %r11
    brasl	%r14, asmx_host_copy_stream@PLT
    cijlh	%r2, 0, .LBB3_9
# %bb.6:                                # %next.521
    lgr	%r2, %r10
    brasl	%r14, fclose@PLT
    cijlh	%r2, 0, .LBB3_9
# %bb.7:                                # %next.526
    mvghi	8(%r13), 0
    lgr	%r2, %r13
    brasl	%r14, asmx_clear_defined@PLT
    la	%r2, 24(%r13)
    lghi	%r3, 8
    brasl	%r14, asmx_symbols_discard@PLT
    la	%r2, 88(%r13)
    lghi	%r3, 16
    brasl	%r14, asmx_symbols_discard@PLT
    lgr	%r2, %r12
    brasl	%r14, asmx_host_graph_discard@PLT
    lhi	%r9, 0
    j	.LBB3_9
.LBB3_8:                                # %bb.graph_error
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 128(%r13)
    srl	%r2, 24
    stc	%r14, 135(%r13)
    stc	%r5, 134(%r13)
    stc	%r4, 133(%r13)
    stc	%r3, 132(%r13)
    stc	%r2, 131(%r13)
    stc	%r1, 130(%r13)
    stc	%r0, 129(%r13)
.LBB3_9:                                # %common.ret
    llgfr	%r2, %r9
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_finish_function, .Lfunc_end3-asmx_finish_function
    .cfi_endproc
                                        # -- End function
    .type	function_define,@object         # @function_define
    .section	.rodata,"a",@progbits
    .globl	function_define
function_define:
    .asciz	"define"
    .size	function_define, 7

    .type	function_declare,@object        # @function_declare
    .globl	function_declare
function_declare:
    .asciz	"declare"
    .size	function_declare, 8

    .type	function_void,@object           # @function_void
    .globl	function_void
function_void:
    .asciz	"void"
    .size	function_void, 5

    .type	function_empty,@object          # @function_empty
    .globl	function_empty
function_empty:
    .space	1
    .size	function_empty, 1

    .type	function_header,@object         # @function_header
    .globl	function_header
function_header:
    .asciz	"#b #c#d @#s("
    .size	function_header, 13

    .type	function_parameter,@object      # @function_parameter
    .globl	function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"
    .size	function_parameter, 11

    .type	function_wide_parameter,@object # @function_wide_parameter
    .globl	function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"
    .size	function_wide_parameter, 19

    .type	function_wide_result,@object    # @function_wide_result
    .globl	function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"
    .size	function_wide_result, 35

    .type	function_comma,@object          # @function_comma
    .globl	function_comma
function_comma:
    .asciz	", "
    .size	function_comma, 3

    .type	function_declaration_end,@object # @function_declaration_end
    .globl	function_declaration_end
function_declaration_end:
    .asciz	")\n"
    .size	function_declaration_end, 3

    .type	function_entry,@object          # @function_entry
    .globl	function_entry
function_entry:
    .asciz	") {\nentry:\n"
    .size	function_entry, 12

    .type	function_end,@object            # @function_end
    .globl	function_end
function_end:
    .asciz	"}\n"
    .size	function_end, 3

    .type	function_argument,@object       # @function_argument
    .globl	function_argument
function_argument:
    .asciz	"%a.#s"
    .size	function_argument, 6

    .type	function_argument_store,@object # @function_argument_store
    .globl	function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	function_argument_store, 30

    .type	function_vector_return,@object  # @function_vector_return
    .globl	function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"
    .size	function_vector_return, 18

    .type	function_vector_indirect,@object # @function_vector_indirect
    .globl	function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"
    .size	function_vector_indirect, 59

    .section	".note.GNU-stack","",@progbits
