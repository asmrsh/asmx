    .file	"<stdin>"
    .text
    .globl	asmx_compile_ir                 # -- Begin function asmx_compile_ir
    .p2align	1
    .type	asmx_compile_ir,@function
asmx_compile_ir:                        # @asmx_compile_ir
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
    aghi	%r15, -400
    .cfi_def_cfa_offset 560
    stg	%r6, 392(%r15)                  # 8-byte Spill
    stg	%r5, 384(%r15)                  # 8-byte Spill
    stg	%r2, 376(%r15)                  # 8-byte Spill
    lrvg	%r12, 0(%r4)
    lrvg	%r9, 8(%r4)
    lrvg	%r1, 16(%r4)
    stg	%r1, 368(%r15)                  # 8-byte Spill
    lrvg	%r0, 24(%r4)
    stg	%r0, 352(%r15)                  # 8-byte Spill
    lrvg	%r0, 32(%r4)
    stg	%r0, 344(%r15)                  # 8-byte Spill
    lrvg	%r0, 40(%r4)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    lrvg	%r0, 48(%r4)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lrvg	%r0, 56(%r4)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lrvg	%r1, 64(%r4)
    stg	%r1, 248(%r15)                  # 8-byte Spill
    lrvg	%r1, 72(%r4)
    stg	%r1, 232(%r15)                  # 8-byte Spill
    la	%r1, 80(%r4)
    stg	%r1, 264(%r15)                  # 8-byte Spill
    lb	%r0, 72(%r3)
    st	%r0, 276(%r15)                  # 4-byte Spill
    lrvg	%r0, 8(%r3)
    stg	%r0, 224(%r15)                  # 8-byte Spill
    llgc	%r0, 74(%r3)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    lgrl	%r1, compiler_move@GOT
    lrvg	%r0, 0(%r12)
    stg	%r0, 360(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 8
    stg	%r0, 328(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 16
    stg	%r0, 320(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 24
    stg	%r0, 312(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 32
    stg	%r0, 304(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 40
    stg	%r0, 296(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 48
    stg	%r0, 288(%r15)                  # 8-byte Spill
    lgrl	%r0, compiler_after_exit@GOT
    stg	%r0, 336(%r15)                  # 8-byte Spill
    srlg	%r0, %r1, 56
    stg	%r0, 280(%r15)                  # 8-byte Spill
    mvghi	256(%r15), 0                    # 8-byte Folded Spill
    lghi	%r13, 0
.LBB0_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r4, 0
    lg	%r2, 376(%r15)                  # 8-byte Reload
    lgr	%r3, %r9
    lg	%r5, 384(%r15)                  # 8-byte Reload
    lg	%r6, 392(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_host_tokenize@PLT
    cgije	%r2, -1, .LBB0_68
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB0_1 Depth=1
    cgije	%r2, 0, .LBB0_58
# %bb.3:                                # %next.56
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r8, 24(%r9)
    lrvg	%r11, 792(%r9)
    lgr	%r2, %r8
    brasl	%r14, asmx_directive_kind@PLT
    lgr	%r10, %r2
    cgije	%r13, 0, .LBB0_10
# %bb.4:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    cgije	%r10, 1, .LBB0_9
# %bb.5:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    lghi	%r0, 0
    cgije	%r10, 2, .LBB0_64
# %bb.6:                                # %bb.statement
                                        #   in Loop: Header=BB0_1 Depth=1
    cgijlh	%r11, 2, .LBB0_18
# %bb.7:                                # %next.158
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 58
    jlh	.LBB0_18
.LBB0_8:                                # %bb.control
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 264(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_control@PLT
    j	.LBB0_57
.LBB0_9:                                # %next.73
                                        #   in Loop: Header=BB0_1 Depth=1
    lg	%r1, 264(%r15)                  # 8-byte Reload
    llgc	%r3, 0(%r1)
    lgr	%r2, %r12
    lg	%r4, 344(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_finish_function@PLT
    cijlh	%r2, 0, .LBB0_61
.LBB0_10:                               # %bb.read_directive
                                        #   in Loop: Header=BB0_1 Depth=1
    clgijl	%r11, 4, .LBB0_68
# %bb.11:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    lgr	%r0, %r10
    aghi	%r0, -1
    clgijh	%r0, 4, .LBB0_68
# %bb.12:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI0_1
    agf	%r2, 0(%r1,%r2)
    lghi	%r8, 0
    lgrl	%r7, compiler_constant@GOT
    br	%r2
.LBB0_13:                               # %bb.declaration
                                        #   in Loop: Header=BB0_1 Depth=1
    lghi	%r8, 1
    lghi	%r10, 0
.LBB0_14:                               # %bb.function
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    lgr	%r3, %r11
    lg	%r4, 368(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_signature@PLT
    cgije	%r2, 0, .LBB0_68
# %bb.15:                               # %next.98
                                        #   in Loop: Header=BB0_1 Depth=1
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 208(%r15)          # 8-byte Folded Reload
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lg	%r2, 368(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r4, %r12
    lg	%r5, 352(%r15)                  # 8-byte Reload
    lg	%r6, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_begin_function@PLT
    cijlh	%r2, 0, .LBB0_68
# %bb.16:                               # %next.117
                                        #   in Loop: Header=BB0_1 Depth=1
    lg	%r1, 368(%r15)                  # 8-byte Reload
    lrvg	%r0, 8(%r1)
    stg	%r0, 256(%r15)                  # 8-byte Spill
    lhi	%r0, 0
    lgr	%r13, %r10
.LBB0_17:                               # %bb.next_line.backedge.sink.split
                                        #   in Loop: Header=BB0_1 Depth=1
    lg	%r1, 264(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r1)
    j	.LBB0_1
.LBB0_18:                               # %bb.dispatch
                                        #   in Loop: Header=BB0_1 Depth=1
    lg	%r1, 264(%r15)                  # 8-byte Reload
    llc	%r1, 0(%r1)
    cijlh	%r1, 0, .LBB0_63
# %bb.19:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    lgr	%r2, %r8
    brasl	%r14, asmx_statement_kind@PLT
    lay	%r0, -1(%r2)
    clgijh	%r0, 13, .LBB0_50
# %bb.20:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    sllg	%r1, %r0, 2
    larl	%r3, .LJTI0_0
    agf	%r3, 0(%r1,%r3)
    br	%r3
.LBB0_21:                               # %bb.call
                                        #   in Loop: Header=BB0_1 Depth=1
    cghi	%r2, 5
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r4, %r0, 63, 191, 33
    mvc	184(8,%r15), 224(%r15)          # 8-byte Folded Reload
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 208(%r15)          # 8-byte Folded Reload
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r5, %r12
    lg	%r6, 352(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_call@PLT
    lghi	%r13, 1
    cije	%r2, 0, .LBB0_1
    j	.LBB0_74
.LBB0_22:                               # %bb.reserve
                                        #   in Loop: Header=BB0_1 Depth=1
    lghi	%r8, 1
.LBB0_23:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    lgrl	%r7, compiler_global@GOT
.LBB0_24:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r2, 32(%r9)
    la	%r5, 104(%r12)
    la	%r6, 120(%r12)
    lghi	%r3, -1
    lghi	%r4, 1
    brasl	%r14, asmx_reference_function@PLT
    cije	%r2, 0, .LBB0_68
# %bb.25:                               # %next.139
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r5, 24(%r9)
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lg	%r2, 360(%r15)                  # 8-byte Reload
    lgr	%r3, %r7
    lgr	%r4, %r8
    lgr	%r6, %r11
    brasl	%r14, asmx_emit_data@PLT
    cije	%r2, 0, .LBB0_1
    j	.LBB0_68
.LBB0_26:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    jne	.LBB0_28
# %bb.27:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    cgije	%r2, 12, .LBB0_68
.LBB0_28:                               # %next.381
                                        #   in Loop: Header=BB0_1 Depth=1
    cghi	%r2, 12
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    la	%r2, 24(%r9)
    stg	%r0, 160(%r15)
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_address@PLT
    j	.LBB0_57
.LBB0_29:                               # %bb.indirect
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.30:                               # %next.349
                                        #   in Loop: Header=BB0_1 Depth=1
    cghi	%r2, 11
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r4, %r0, 63, 191, 33
    mvc	184(8,%r15), 224(%r15)          # 8-byte Folded Reload
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 208(%r15)          # 8-byte Folded Reload
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r5, %r12
    lg	%r6, 352(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_indirect_call@PLT
    j	.LBB0_57
.LBB0_31:                               # %bb.fence
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.32:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_fence@PLT
    j	.LBB0_57
.LBB0_33:                               # %bb.trap_if
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.34:                               # %next.474
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_trap_if@PLT
    j	.LBB0_57
.LBB0_35:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    mvc	192(8,%r15), 240(%r15)          # 8-byte Folded Reload
    mvc	184(8,%r15), 248(%r15)          # 8-byte Folded Reload
    mvc	176(8,%r15), 224(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 208(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 352(%r15)                  # 8-byte Reload
    lg	%r6, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_os@PLT
    lghi	%r13, 1
    cije	%r2, 0, .LBB0_1
# %bb.36:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    lhi	%r0, 2
    cije	%r2, 2, .LBB0_17
    j	.LBB0_68
.LBB0_37:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.38:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    cgije	%r11, 2, .LBB0_49
    j	.LBB0_68
.LBB0_39:                               # %bb.return
                                        #   in Loop: Header=BB0_1 Depth=1
    lg	%r4, 256(%r15)                  # 8-byte Reload
    lg	%r1, 264(%r15)                  # 8-byte Reload
    mvi	0(%r1), 1
    clgijle	%r4, 6, .LBB0_56
# %bb.40:                               # %bb.vector_return
                                        #   in Loop: Header=BB0_1 Depth=1
    cgijlh	%r11, 2, .LBB0_68
# %bb.41:                               # %next.255
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r2, 32(%r9)
    mvc	176(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	168(8,%r15), 208(%r15)          # 8-byte Folded Reload
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lg	%r3, 256(%r15)                  # 8-byte Reload
    lgr	%r4, %r12
    lg	%r5, 352(%r15)                  # 8-byte Reload
    lg	%r6, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_vector_return@PLT
    j	.LBB0_57
.LBB0_42:                               # %bb.atomic
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.43:                               # %next.446
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_atomic@PLT
    j	.LBB0_57
.LBB0_44:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    l	%r0, 276(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    je	.LBB0_68
# %bb.45:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    cgijlh	%r11, 4, .LBB0_68
# %bb.46:                               # %next.419
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r1, 40(%r9)
    cli	0(%r1), 44
    jlh	.LBB0_68
# %bb.47:                               # %next.427
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r2, 48(%r9)
    la	%r3, 32(%r12)
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB0_49
# %bb.48:                               # %next.440
                                        #   in Loop: Header=BB0_1 Depth=1
    lgrl	%r0, compiler_move@GOT
    la	%r1, 24(%r9)
    stc	%r0, 0(%r1)
    lg	%r0, 328(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r1)
    lg	%r0, 320(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r1)
    lg	%r0, 312(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r1)
    lg	%r0, 304(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r1)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r1)
    lg	%r0, 288(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r1)
    lg	%r0, 280(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r1)
    j	.LBB0_55
.LBB0_49:                               # %next.402
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r2, 32(%r9)
    lgr	%r3, %r12
    lg	%r4, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_kill_register@PLT
    lghi	%r13, 1
    cgijlh	%r2, 0, .LBB0_1
    j	.LBB0_68
.LBB0_50:                               # %bb.scalar
                                        #   in Loop: Header=BB0_1 Depth=1
    clgijl	%r11, 4, .LBB0_68
# %bb.51:                               # %next.182
                                        #   in Loop: Header=BB0_1 Depth=1
    lrvg	%r1, 40(%r9)
    cli	0(%r1), 44
    jlh	.LBB0_68
# %bb.52:                               # %next.190
                                        #   in Loop: Header=BB0_1 Depth=1
    lghi	%r3, 46
    lgr	%r2, %r8
    brasl	%r14, strchr@PLT
    cgije	%r2, 0, .LBB0_55
# %bb.53:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 232(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_float@PLT
    lghi	%r13, 1
    cije	%r2, 0, .LBB0_1
# %bb.54:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    cijlh	%r2, 2, .LBB0_68
.LBB0_55:                               # %bb.integer
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 224(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 216(%r15)                  # 8-byte Reload
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_scalar@PLT
    j	.LBB0_57
.LBB0_56:                               # %next.236
                                        #   in Loop: Header=BB0_1 Depth=1
    la	%r2, 24(%r9)
    mvc	160(8,%r15), 200(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r11
    lgr	%r5, %r12
    lg	%r6, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_scalar_return@PLT
.LBB0_57:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    lghi	%r13, 1
    cije	%r2, 0, .LBB0_1
    j	.LBB0_68
.LBB0_58:                               # %bb.eof
    cgije	%r13, 0, .LBB0_68
# %bb.59:                               # %next.489
    la	%r13, 120(%r12)
    llc	%r0, 7(%r13)
    llc	%r1, 6(%r13)
    llc	%r2, 5(%r13)
    llc	%r3, 0(%r13)
    llc	%r4, 1(%r13)
    llc	%r5, 2(%r13)
    llc	%r14, 3(%r13)
    llc	%r13, 4(%r13)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB0_68
# %bb.60:                               # %next.493
    lg	%r1, 264(%r15)                  # 8-byte Reload
    llgc	%r3, 0(%r1)
    lgr	%r2, %r12
    lg	%r4, 344(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_finish_function@PLT
    cije	%r2, 0, .LBB0_69
.LBB0_61:                               # %bb.graph_error
    lrvg	%r0, 128(%r12)
    cgije	%r0, 0, .LBB0_68
# %bb.62:
    lgrl	%r1, compiler_undefined@GOT
    j	.LBB0_65
.LBB0_63:                               # %bb.dispatch
    cije	%r1, 2, .LBB0_66
    j	.LBB0_68
.LBB0_64:
    lgrl	%r1, compiler_late_declare@GOT
.LBB0_65:                               # %bb.diagnostic
    stg	%r1, 336(%r15)                  # 8-byte Spill
.LBB0_66:                               # %bb.diagnostic
    l	%r1, 276(%r15)                  # 4-byte Reload
    tmll	%r1, 255
    jne	.LBB0_68
# %bb.67:                               # %next.561
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    lg	%r13, 248(%r15)                 # 8-byte Reload
    stc	%r0, 104(%r13)
    srl	%r0, 24
    stc	%r14, 111(%r13)
    stc	%r5, 110(%r13)
    stc	%r4, 109(%r13)
    stc	%r3, 108(%r13)
    stc	%r0, 107(%r13)
    stc	%r2, 106(%r13)
    stc	%r1, 105(%r13)
    lg	%r14, 336(%r15)                 # 8-byte Reload
    lr	%r0, %r14
    srl	%r0, 8
    lr	%r1, %r14
    srl	%r1, 16
    srlg	%r2, %r14, 32
    srlg	%r3, %r14, 40
    srlg	%r4, %r14, 48
    srlg	%r5, %r14, 56
    stc	%r14, 112(%r13)
    srl	%r14, 24
    stc	%r5, 119(%r13)
    stc	%r4, 118(%r13)
    stc	%r3, 117(%r13)
    stc	%r2, 116(%r13)
    stc	%r14, 115(%r13)
    stc	%r1, 114(%r13)
    stc	%r0, 113(%r13)
.LBB0_68:                               # %common.ret
    lghi	%r2, 1
    lmg	%r6, %r15, 448(%r15)
    br	%r14
.LBB0_69:                               # %next.504
    lg	%r1, 232(%r15)                  # 8-byte Reload
    lrvg	%r3, 0(%r1)
    lg	%r2, 360(%r15)                  # 8-byte Reload
    lg	%r4, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_declare_float@PLT
    cijlh	%r2, 0, .LBB0_68
# %bb.70:                               # %next.515
    lrvg	%r3, 160(%r12)
    lg	%r2, 360(%r15)                  # 8-byte Reload
    lg	%r4, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_declare_atomics@PLT
    cijlh	%r2, 0, .LBB0_68
# %bb.71:                               # %next.526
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
    je	.LBB0_73
# %bb.72:                               # %next.530
    lgrl	%r2, compiler_trap@GOT
    lg	%r3, 360(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB0_68
.LBB0_73:                               # %bb.declare_os
    lgr	%r2, %r12
    lg	%r3, 248(%r15)                  # 8-byte Reload
    lg	%r4, 216(%r15)                  # 8-byte Reload
    lmg	%r6, %r15, 448(%r15)
    jg	asmx_declare_os@PLT
.LBB0_74:                               # %bb.call
    cijlh	%r2, 2, .LBB0_68
# %bb.75:                               # %bb.call_error
    lrvg	%r0, 128(%r12)
    lgrl	%r1, compiler_bad_call@GOT
    j	.LBB0_65
.Lfunc_end0:
    .size	asmx_compile_ir, .Lfunc_end0-asmx_compile_ir
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_39-.LJTI0_0
    .long	.LBB0_8-.LJTI0_0
    .long	.LBB0_35-.LJTI0_0
    .long	.LBB0_21-.LJTI0_0
    .long	.LBB0_21-.LJTI0_0
    .long	.LBB0_26-.LJTI0_0
    .long	.LBB0_37-.LJTI0_0
    .long	.LBB0_42-.LJTI0_0
    .long	.LBB0_31-.LJTI0_0
    .long	.LBB0_29-.LJTI0_0
    .long	.LBB0_29-.LJTI0_0
    .long	.LBB0_26-.LJTI0_0
    .long	.LBB0_33-.LJTI0_0
    .long	.LBB0_44-.LJTI0_0
.LJTI0_1:
    .long	.LBB0_14-.LJTI0_1
    .long	.LBB0_13-.LJTI0_1
    .long	.LBB0_24-.LJTI0_1
    .long	.LBB0_23-.LJTI0_1
    .long	.LBB0_22-.LJTI0_1
                                        # -- End function
    .text
    .globl	asmx_compile_source             # -- Begin function asmx_compile_source
    .p2align	1
    .type	asmx_compile_source,@function
asmx_compile_source:                    # @asmx_compile_source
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
    stg	%r6, 176(%r15)                  # 8-byte Spill
    lgr	%r6, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    lrvg	%r8, 0(%r4)
    lrvg	%r0, 8(%r4)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    lrvg	%r0, 16(%r4)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lrvg	%r0, 24(%r4)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lrvg	%r0, 40(%r4)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    lrvg	%r9, 48(%r4)
    lrvg	%r0, 88(%r4)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r3, 56
    stc	%r2, 143(%r8)
    srlg	%r2, %r3, 48
    stc	%r2, 142(%r8)
    srlg	%r2, %r3, 40
    stc	%r2, 141(%r8)
    srlg	%r2, %r3, 32
    stc	%r11, 136(%r8)
    stc	%r2, 140(%r8)
    lr	%r2, %r11
    srl	%r2, 24
    stc	%r2, 139(%r8)
    stc	%r1, 138(%r8)
    stc	%r0, 137(%r8)
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r2, %r5, 56
    stc	%r2, 151(%r8)
    srlg	%r2, %r5, 48
    stc	%r2, 150(%r8)
    srlg	%r2, %r5, 40
    stc	%r2, 149(%r8)
    srlg	%r2, %r5, 32
    stc	%r6, 144(%r8)
    stc	%r2, 148(%r8)
    lr	%r2, %r6
    srl	%r2, 24
    stc	%r2, 147(%r8)
    stc	%r1, 146(%r8)
    stc	%r0, 145(%r8)
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB1_3
# %bb.1:                                # %next.597
    lgr	%r7, %r2
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r2, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    stc	%r7, 0(%r8)
    lr	%r14, %r7
    srl	%r14, 24
    stc	%r5, 7(%r8)
    stc	%r4, 6(%r8)
    stc	%r3, 5(%r8)
    stc	%r2, 4(%r8)
    stc	%r14, 3(%r8)
    stc	%r1, 2(%r8)
    stc	%r0, 1(%r8)
    cli	72(%r11), 0
    lg	%r0, 384(%r15)
    lgr	%r13, %r0
    je	.LBB1_4
# %bb.2:                                # %bb.lift
    stg	%r0, 160(%r15)
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r6
    lgr	%r5, %r12
    lg	%r6, 176(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_lift_native@PLT
    j	.LBB1_5
.LBB1_3:                                # %bb.close_input
    lgr	%r2, %r10
    j	.LBB1_10
.LBB1_4:                                # %next.604
    stg	%r0, 160(%r15)
    lgr	%r2, %r10
    lg	%r3, 216(%r15)                  # 8-byte Reload
    lgr	%r4, %r9
    lg	%r5, 192(%r15)                  # 8-byte Reload
    lg	%r6, 176(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_host_vector_source@PLT
.LBB1_5:                                # %bb.prepared
    lgr	%r9, %r2
    lgr	%r2, %r10
    brasl	%r14, fclose@PLT
    cgije	%r9, 0, .LBB1_11
# %bb.6:                                # %next.635
    stg	%r13, 168(%r15)
    la	%r5, 112(%r8)
    mvc	160(8,%r15), 176(%r15)          # 8-byte Folded Reload
    lgr	%r2, %r9
    lg	%r3, 216(%r15)                  # 8-byte Reload
    lg	%r4, 200(%r15)                  # 8-byte Reload
    lg	%r6, 208(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_collect_contracts@PLT
    cijlh	%r2, 0, .LBB1_9
# %bb.7:                                # %next.654
    lgr	%r2, %r11
    lgr	%r3, %r6
    lg	%r4, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_configure_vectors@PLT
    cijlh	%r2, 0, .LBB1_9
# %bb.8:                                # %next.663
    lgr	%r2, %r9
    lgr	%r3, %r11
    lgr	%r4, %r12
    lg	%r5, 176(%r15)                  # 8-byte Reload
    lgr	%r6, %r13
    brasl	%r14, asmx_compile_ir@PLT
    cije	%r2, 0, .LBB1_14
.LBB1_9:                                # %next.688
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    mvghi	0(%r8), 0
    lgr	%r2, %r9
.LBB1_10:                               # %common.ret
    brasl	%r14, fclose@PLT
    j	.LBB1_12
.LBB1_11:                               # %bb.invalid.critedge
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    mvghi	0(%r8), 0
.LBB1_12:                               # %common.ret
    lghi	%r7, 0
.LBB1_13:                               # %common.ret
    lgr	%r2, %r7
    lmg	%r6, %r15, 272(%r15)
    br	%r14
.LBB1_14:                               # %next.676
    lgr	%r2, %r9
    brasl	%r14, fclose@PLT
    j	.LBB1_13
.Lfunc_end1:
    .size	asmx_compile_source, .Lfunc_end1-asmx_compile_source
    .cfi_endproc
                                        # -- End function
    .type	compiler_constant,@object       # @compiler_constant
    .section	.rodata,"a",@progbits
    .globl	compiler_constant
compiler_constant:
    .asciz	"constant"
    .size	compiler_constant, 9

    .type	compiler_global,@object         # @compiler_global
    .globl	compiler_global
compiler_global:
    .asciz	"global"
    .size	compiler_global, 7

    .type	compiler_after_exit,@object     # @compiler_after_exit
    .globl	compiler_after_exit
compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"
    .size	compiler_after_exit, 33

    .type	compiler_late_declare,@object   # @compiler_late_declare
    .globl	compiler_late_declare
compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"
    .size	compiler_late_declare, 38

    .type	compiler_bad_call,@object       # @compiler_bad_call
    .globl	compiler_bad_call
compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"
    .size	compiler_bad_call, 26

    .type	compiler_undefined,@object      # @compiler_undefined
    .globl	compiler_undefined
compiler_undefined:
    .asciz	"asmx: undefined register #s\n"
    .size	compiler_undefined, 29

    .type	compiler_trap,@object           # @compiler_trap
    .globl	compiler_trap
compiler_trap:
    .asciz	"declare void @llvm.trap()\n"
    .size	compiler_trap, 27

    .type	compiler_move,@object           # @compiler_move
    .globl	compiler_move
compiler_move:
    .asciz	"mov"
    .size	compiler_move, 4

    .section	".note.GNU-stack","",@progbits
