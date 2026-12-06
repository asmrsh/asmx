    .file	"<stdin>"
    .text
    .globl	asmx_choose_os_pack             # -- Begin function asmx_choose_os_pack
    .p2align	1
    .type	asmx_choose_os_pack,@function
asmx_choose_os_pack:                    # @asmx_choose_os_pack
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
    lgr	%r13, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    lghi	%r3, 0
    lghi	%r4, 4
    lghi	%r9, 0
    lgr	%r2, %r11
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB0_5
# %bb.1:                                # %next.12.preheader
    lgr	%r3, %r2
.LBB0_2:                                # %next.12
                                        # =>This Inner Loop Header: Depth=1
    agr	%r3, %r13
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_4
# %bb.3:                                # %next.22
                                        #   in Loop: Header=BB0_2 Depth=1
    la	%r11, 8(%r11)
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    ltgr	%r3, %r2
    jlh	.LBB0_2
    j	.LBB0_5
.LBB0_4:                                # %bb.found
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r9, %r2
    agr	%r9, %r13
.LBB0_5:                                # %common.ret
    lgr	%r2, %r9
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_choose_os_pack, .Lfunc_end0-asmx_choose_os_pack
    .cfi_endproc
                                        # -- End function
    .globl	codegen_os_literal              # -- Begin function codegen_os_literal
    .p2align	1
    .type	codegen_os_literal,@function
codegen_os_literal:                     # @codegen_os_literal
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
    lgrl	%r11, os_codegen_literals@GOT
    lgr	%r13, %r3
    mghi	%r13, 36
    lay	%r3, -36(%r13,%r11)
    lgr	%r12, %r2
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    jlh	.LBB1_3
# %bb.1:                                # %next.54
    lay	%r3, -24(%r13,%r11)
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 2
    jlh	.LBB1_3
# %bb.2:                                # %next.54.1
    lay	%r3, -12(%r13,%r11)
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 4
    je	.LBB1_4
.LBB1_3:                                # %bb.found
    larl	%r1, os_codegen_digits@GOT
    ag	%r2, 0(%r1)
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB1_4:
    lghi	%r2, 0
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	codegen_os_literal, .Lfunc_end1-codegen_os_literal
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_os                    # -- Begin function asmx_emit_os
    .p2align	1
    .type	asmx_emit_os,@function
asmx_emit_os:                           # @asmx_emit_os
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
    aghi	%r15, -272
    .cfi_def_cfa_offset 432
    lg	%r1, 456(%r15)
    stg	%r6, 200(%r15)                  # 8-byte Spill
    stg	%r5, 208(%r15)                  # 8-byte Spill
    stg	%r4, 232(%r15)                  # 8-byte Spill
    stg	%r3, 216(%r15)                  # 8-byte Spill
    lgr	%r10, %r2
    llgc	%r13, 40(%r1)
    lrvg	%r6, 24(%r1)
    lb	%r8, 6(%r2)
    lb	%r9, 7(%r2)
    lb	%r7, 5(%r2)
    lb	%r11, 4(%r2)
    lb	%r0, 2(%r2)
    stg	%r0, 256(%r15)                  # 8-byte Spill
    lb	%r0, 3(%r2)
    stg	%r0, 264(%r15)                  # 8-byte Spill
    lb	%r0, 1(%r2)
    stg	%r0, 248(%r15)                  # 8-byte Spill
    lb	%r0, 0(%r2)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    lghi	%r3, 0
    lghi	%r4, 4
    lghi	%r12, 0
    lgr	%r2, %r6
    lgr	%r5, %r13
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB2_7
# %bb.1:                                # %next.97.preheader
    lgr	%r3, %r2
    llgc	%r0, 247(%r15)                  # 8-byte Folded Reload
    lg	%r1, 248(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 48, 55, 8
    lg	%r1, 264(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 32, 39, 24
    lg	%r1, 256(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 40, 47, 16
    risbg	%r11, %r11, 24, 159, 32
    rosbg	%r11, %r7, 16, 23, 40
    lr	%r11, %r0
    sllg	%r9, %r9, 56
    rosbg	%r9, %r8, 8, 15, 48
    ogr	%r9, %r11
    lgr	%r7, %r6
    lghi	%r8, 0
.LBB2_2:                                # %next.97
                                        # =>This Inner Loop Header: Depth=1
    agr	%r3, %r6
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_4
# %bb.3:                                # %next.107
                                        #   in Loop: Header=BB2_2 Depth=1
    la	%r7, 16(%r7)
    lghi	%r3, 0
    lghi	%r4, 4
    la	%r8, 1(%r8)
    lgr	%r2, %r7
    lgr	%r5, %r13
    brasl	%r14, asmx_elf_word@PLT
    ltgr	%r3, %r2
    la	%r12, 12(%r12)
    jlh	.LBB2_2
    j	.LBB2_7
.LBB2_4:                                # %bb.found
    stg	%r11, 224(%r15)                 # 8-byte Spill
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r13
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r11, %r2
    agr	%r11, %r6
    lg	%r1, 232(%r15)                  # 8-byte Reload
    la	%r3, 112(%r1)
    lgr	%r2, %r11
    brasl	%r14, asmx_find_contract@PLT
    lgrl	%r6, os_codegen_conflict@GOT
    cgijlh	%r2, 0, .LBB2_6
# %bb.5:                                # %next.130
    lg	%r1, 232(%r15)                  # 8-byte Reload
    la	%r3, 104(%r1)
    lgr	%r2, %r11
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB2_9
.LBB2_6:                                # %bb.diagnostic
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r2, %r6, 32
    srlg	%r3, %r6, 40
    srlg	%r4, %r6, 48
    srlg	%r5, %r6, 56
    lg	%r14, 456(%r15)
    stc	%r6, 112(%r14)
    srl	%r6, 24
    stc	%r5, 119(%r14)
    stc	%r4, 118(%r14)
    stc	%r3, 117(%r14)
    stc	%r2, 116(%r14)
    stc	%r6, 115(%r14)
    stc	%r1, 114(%r14)
    stc	%r0, 113(%r14)
    lg	%r1, 224(%r15)                  # 8-byte Reload
    srlg	%r0, %r1, 32
    srlg	%r1, %r1, 40
    srlg	%r2, %r9, 48
    srlg	%r3, %r9, 56
    lg	%r4, 240(%r15)                  # 8-byte Reload
    stc	%r4, 120(%r14)
    lg	%r4, 248(%r15)                  # 8-byte Reload
    stc	%r4, 121(%r14)
    stc	%r3, 127(%r14)
    stc	%r2, 126(%r14)
    stc	%r1, 125(%r14)
    stc	%r0, 124(%r14)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stc	%r0, 122(%r14)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stc	%r0, 123(%r14)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 104(%r14)
    srl	%r11, 24
    stc	%r5, 111(%r14)
    stc	%r4, 110(%r14)
    stc	%r3, 109(%r14)
    stc	%r2, 108(%r14)
    stc	%r11, 107(%r14)
    stc	%r1, 106(%r14)
    stc	%r0, 105(%r14)
.LBB2_7:                                # %bb.invalid
    lhi	%r0, 1
.LBB2_8:                                # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 320(%r15)
    br	%r14
.LBB2_9:                                # %next.139
    ltg	%r0, 448(%r15)
    je	.LBB2_13
# %bb.10:                               # %next.139
    ltg	%r0, 464(%r15)
    jlh	.LBB2_13
# %bb.11:                               # %next.143
    lg	%r1, 456(%r15)
    lrvg	%r2, 8(%r1)
    cgije	%r2, 0, .LBB2_24
# %bb.12:                               # %next.147
    lghi	%r4, 4
    lgr	%r3, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB2_26
.LBB2_13:                               # %bb.contract
    lg	%r13, 456(%r15)
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    llgc	%r2, 5(%r13)
    sllg	%r0, %r0, 32
    lr	%r0, %r1
    rosbg	%r0, %r2, 0, 23, 40
    llgc	%r1, 6(%r13)
    lgb	%r2, 7(%r13)
    lghi	%r3, 1
    sllg	%r3, %r3, 0(%r8)
    rosbg	%r3, %r1, 0, 15, 48
    srlg	%r1, %r3, 48
    rosbg	%r3, %r2, 0, 7, 56
    ogr	%r0, %r3
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r3, %r3, 56
    stc	%r1, 6(%r13)
    stc	%r3, 7(%r13)
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r2, 1(%r13)
    llc	%r1, 11(%r7)
    la	%r3, 48(%r13)
    lb	%r0, 8(%r7)
    stc	%r1, 48(%r13)
    mvi	55(%r13), 0
    mvhhi	53(%r13), 0
    mvhi	49(%r13), 0
    stc	%r0, 56(%r13)
    mvghi	57(%r13), 1
    mvghi	65(%r13), 1
    mvghi	73(%r13), 1
    mvghi	81(%r13), 1
    mvi	95(%r13), 0
    mvhhi	93(%r13), 0
    mvhi	89(%r13), 0
    cijlh	%r1, 6, .LBB2_17
# %bb.14:                               # %bb.exit_call
    cghsi	216(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB2_7
# %bb.15:                               # %bb.emit.thread
    lgrl	%r0, os_codegen_comma@GOT
    srlg	%r1, %r0, 56
    lg	%r4, 456(%r15)
    stc	%r1, 103(%r4)
    srlg	%r1, %r0, 48
    stc	%r1, 102(%r4)
    srlg	%r1, %r0, 40
    stc	%r1, 101(%r4)
    srlg	%r1, %r0, 32
    stc	%r1, 100(%r4)
    lr	%r1, %r0
    lr	%r2, %r0
    stc	%r0, 96(%r4)
    srl	%r0, 24
    stc	%r0, 99(%r4)
    srl	%r1, 8
    srl	%r2, 16
    stc	%r2, 98(%r4)
    stc	%r1, 97(%r4)
    l	%r0, 10(%r10)
    lh	%r1, 14(%r10)
    lh	%r2, 8(%r10)
    st	%r0, 106(%r4)
    sth	%r1, 110(%r4)
    sth	%r2, 104(%r4)
    lg	%r0, 448(%r15)
    stg	%r0, 192(%r15)
    lg	%r0, 440(%r15)
    stg	%r0, 184(%r15)
    lg	%r0, 432(%r15)
    stg	%r0, 176(%r15)
    la	%r2, 96(%r4)
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    lghi	%r5, 0
    mvc	160(8,%r15), 208(%r15)          # 8-byte Folded Reload
    lgr	%r4, %r11
    lg	%r6, 232(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_bound_call@PLT
    cijlh	%r2, 0, .LBB2_7
# %bb.16:                               # %next.297
    lg	%r1, 232(%r15)                  # 8-byte Reload
    lrvg	%r3, 8(%r1)
    lgrl	%r2, os_codegen_unreachable@GOT
    brasl	%r14, fputs@PLT
    lhi	%r0, 2
    cijlh	%r2, -1, .LBB2_8
    j	.LBB2_7
.LBB2_17:                               # %next.214
    risbg	%r1, %r0, 55, 190, 1
    la	%r0, 2(%r1)
    cg	%r0, 216(%r15)                  # 8-byte Folded Reload
    jlh	.LBB2_7
# %bb.18:                               # %next.223
    llc	%r0, 9(%r7)
    lrvg	%r5, 8(%r10)
    cije	%r0, 0, .LBB2_22
# %bb.19:                               # %next.231
    llgc	%r1, 10(%r7)
    sllg	%r13, %r1, 4
    lrvg	%r2, 24(%r13,%r10)
    cli	0(%r2), 64
    jlh	.LBB2_22
# %bb.20:                               # %next.246
    lgr	%r12, %r5
    llgfr	%r0, %r0
    lgr	%r9, %r11
    lgr	%r11, %r3
    lgr	%r3, %r0
    brasl	%r14, codegen_os_literal@PLT
    cgije	%r2, 0, .LBB2_7
# %bb.21:                               # %next.253
    lgr	%r3, %r11
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r11, %r2, 56
    stc	%r2, 24(%r13,%r10)
    srl	%r2, 24
    stc	%r11, 31(%r13,%r10)
    lgr	%r11, %r9
    stc	%r14, 30(%r13,%r10)
    stc	%r5, 29(%r13,%r10)
    stc	%r4, 28(%r13,%r10)
    stc	%r2, 27(%r13,%r10)
    stc	%r1, 26(%r13,%r10)
    stc	%r0, 25(%r13,%r10)
    lgr	%r5, %r12
.LBB2_22:                               # %bb.emit
    la	%r2, 16(%r10)
    lg	%r0, 448(%r15)
    stg	%r0, 192(%r15)
    lg	%r0, 440(%r15)
    stg	%r0, 184(%r15)
    lg	%r0, 432(%r15)
    stg	%r0, 176(%r15)
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    mvc	160(8,%r15), 208(%r15)          # 8-byte Folded Reload
    lgr	%r4, %r11
    lg	%r6, 232(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_emit_bound_call@PLT
    cijlh	%r2, 0, .LBB2_7
# %bb.23:
    lhi	%r0, 0
    j	.LBB2_8
.LBB2_24:
    lgrl	%r6, os_codegen_missing@GOT
.LBB2_25:                               # %bb.diagnostic
    lg	%r11, 448(%r15)
    j	.LBB2_6
.LBB2_26:                               # %next.159
    lghi	%r0, 1
    sllg	%r0, %r0, 0(%r8)
    lgrl	%r6, os_codegen_unavailable@GOT
    risbg	%r0, %r0, 38, 178, 0
    je	.LBB2_25
# %bb.27:                               # %next.165
    lgr	%r1, %r8
    aghi	%r1, -16
    lghi	%r0, -3
    clgrjl	%r1, %r0, .LBB2_13
# %bb.28:                               # %next.171
    lgrl	%r3, os_codegen_wasm@GOT
    lghi	%r4, 4
    lg	%r2, 448(%r15)
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB2_13
    j	.LBB2_25
.Lfunc_end2:
    .size	asmx_emit_os, .Lfunc_end2-asmx_emit_os
    .cfi_endproc
                                        # -- End function
    .globl	emit_os_declaration             # -- Begin function emit_os_declaration
    .p2align	1
    .type	emit_os_declaration,@function
emit_os_declaration:                    # @emit_os_declaration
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
    lgr	%r13, %r5
    lgr	%r11, %r4
    lgr	%r12, %r3
    lgr	%r10, %r2
    lgr	%r2, %r3
    brasl	%r14, asmx_llvm_type@PLT
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8200(%r6)
    srl	%r2, 24
    stcy	%r14, 8207(%r6)
    stcy	%r5, 8206(%r6)
    stcy	%r4, 8205(%r6)
    stcy	%r3, 8204(%r6)
    lgrl	%r3, os_codegen_declare@GOT
    stcy	%r2, 8203(%r6)
    stcy	%r1, 8202(%r6)
    lay	%r4, 8192(%r6)
    stcy	%r0, 8201(%r6)
    lgr	%r2, %r6
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    cgije	%r11, 0, .LBB3_4
# %bb.1:                                # %bb.parameter_type.peel
    lgrl	%r3, os_codegen_i64@GOT
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    aghi	%r11, -1
    je	.LBB3_4
# %bb.2:                                # %bb.parameter_type.preheader
    lgrl	%r10, os_codegen_separator@GOT
    lgrl	%r9, os_codegen_i64@GOT
.LBB3_3:                                # %bb.parameter_type
                                        # =>This Inner Loop Header: Depth=1
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    lgr	%r3, %r10
    brasl	%r14, asmx_render@PLT
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    lgr	%r3, %r9
    brasl	%r14, asmx_render@PLT
    brctg	%r11, .LBB3_3
.LBB3_4:                                # %bb.close
    cgijlh	%r12, 6, .LBB3_6
# %bb.5:
    lgrl	%r3, os_codegen_exit@GOT
    j	.LBB3_7
.LBB3_6:                                # %bb.close
    lgrl	%r3, os_codegen_close@GOT
.LBB3_7:                                # %bb.close
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r6
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end3:
    .size	emit_os_declaration, .Lfunc_end3-emit_os_declaration
    .cfi_endproc
                                        # -- End function
    .globl	asmx_declare_os                 # -- Begin function asmx_declare_os
    .p2align	1
    .type	asmx_declare_os,@function
asmx_declare_os:                        # @asmx_declare_os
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
    aghi	%r15, -216
    .cfi_def_cfa_offset 376
    lrvg	%r10, 0(%r3)
    cgije	%r10, 0, .LBB4_18
# %bb.1:                                # %next.422.lr.ph
    lgr	%r6, %r4
    lrvg	%r11, 8(%r3)
    lrvg	%r7, 24(%r3)
    lrvg	%r0, 32(%r3)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    stg	%r3, 200(%r15)                  # 8-byte Spill
    llgc	%r12, 40(%r3)
    lrvg	%r0, 0(%r2)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    la	%r0, 104(%r2)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    lghi	%r8, 0
    lgr	%r9, %r7
    stg	%r4, 176(%r15)                  # 8-byte Spill
    stg	%r11, 168(%r15)                 # 8-byte Spill
    stg	%r7, 160(%r15)                  # 8-byte Spill
    j	.LBB4_4
.LBB4_2:                                # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r9
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    llgc	%r4, 8(%r9)
    llgc	%r3, 11(%r9)
    agr	%r2, %r7
    lg	%r5, 184(%r15)                  # 8-byte Reload
    brasl	%r14, emit_os_declaration@PLT
    cijlh	%r2, 0, .LBB4_20
.LBB4_3:                                # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    la	%r9, 16(%r9)
    srlg	%r10, %r10, 1
    la	%r8, 1(%r8)
    cgije	%r10, 0, .LBB4_18
.LBB4_4:                                # %next.422
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_11 Depth 2
    tmll	%r10, 1
    je	.LBB4_3
# %bb.5:                                # %next.426
                                        #   in Loop: Header=BB4_4 Depth=1
    cgije	%r11, 0, .LBB4_2
# %bb.6:                                # %next.428
                                        #   in Loop: Header=BB4_4 Depth=1
    lgr	%r13, %r8
    mghi	%r13, 12
    agr	%r13, %r11
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB4_2
# %bb.7:                                # %next.442
                                        #   in Loop: Header=BB4_4 Depth=1
    lgr	%r6, %r2
    lghi	%r3, 8
    lghi	%r4, 4
    lgr	%r2, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB4_15
# %bb.8:                                # %next.451
                                        #   in Loop: Header=BB4_4 Depth=1
    lgr	%r7, %r2
    ag	%r7, 208(%r15)                  # 8-byte Folded Reload
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB4_15
# %bb.9:                                # %next.463.preheader
                                        #   in Loop: Header=BB4_4 Depth=1
    lgr	%r11, %r2
    j	.LBB4_11
.LBB4_10:                               # %bb.next_dependency
                                        #   in Loop: Header=BB4_11 Depth=2
    la	%r7, 8(%r7)
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    ltgr	%r11, %r2
    je	.LBB4_15
.LBB4_11:                               # %next.463
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    ag	%r11, 208(%r15)                 # 8-byte Folded Reload
    lgr	%r2, %r11
    lg	%r3, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_symbols_find@PLT
    cgijlh	%r2, 0, .LBB4_19
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB4_11 Depth=2
    lg	%r1, 200(%r15)                  # 8-byte Reload
    la	%r3, 16(%r1)
    lgr	%r2, %r11
    brasl	%r14, asmx_symbols_find@PLT
    cgijlh	%r2, 0, .LBB4_10
# %bb.13:                               # %next.480
                                        #   in Loop: Header=BB4_11 Depth=2
    lg	%r1, 200(%r15)                  # 8-byte Reload
    la	%r3, 16(%r1)
    lgr	%r2, %r11
    brasl	%r14, asmx_symbols_insert@PLT
    lhi	%r11, 1
    cgije	%r2, 0, .LBB4_21
# %bb.14:                               # %next.487
                                        #   in Loop: Header=BB4_11 Depth=2
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    ag	%r2, 208(%r15)                  # 8-byte Folded Reload
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cijlh	%r2, -1, .LBB4_10
    j	.LBB4_21
.LBB4_15:                               # %bb.globals
                                        #   in Loop: Header=BB4_4 Depth=1
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    lg	%r13, 208(%r15)                 # 8-byte Reload
    lg	%r11, 184(%r15)                 # 8-byte Reload
    cgije	%r2, 0, .LBB4_17
# %bb.16:                               # %next.517
                                        #   in Loop: Header=BB4_4 Depth=1
    agr	%r2, %r13
    lgr	%r3, %r11
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB4_20
.LBB4_17:                               # %bb.definition
                                        #   in Loop: Header=BB4_4 Depth=1
    agr	%r6, %r13
    lgr	%r2, %r6
    lgr	%r3, %r11
    brasl	%r14, fputs@PLT
    lg	%r6, 176(%r15)                  # 8-byte Reload
    lg	%r11, 168(%r15)                 # 8-byte Reload
    lg	%r7, 160(%r15)                  # 8-byte Reload
    cijlh	%r2, -1, .LBB4_3
    j	.LBB4_20
.LBB4_18:
    lhi	%r11, 0
    j	.LBB4_21
.LBB4_19:                               # %bb.diagnostic
    lgrl	%r0, os_codegen_import_conflict@GOT
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    lg	%r13, 200(%r15)                 # 8-byte Reload
    stc	%r0, 112(%r13)
    srl	%r0, 24
    stc	%r14, 119(%r13)
    stc	%r5, 118(%r13)
    stc	%r4, 117(%r13)
    stc	%r3, 116(%r13)
    stc	%r0, 115(%r13)
    stc	%r2, 114(%r13)
    stc	%r1, 113(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 104(%r13)
    srl	%r11, 24
    stc	%r5, 111(%r13)
    stc	%r4, 110(%r13)
    stc	%r3, 109(%r13)
    stc	%r2, 108(%r13)
    stc	%r11, 107(%r13)
    stc	%r1, 106(%r13)
    stc	%r0, 105(%r13)
.LBB4_20:
    lhi	%r11, 1
.LBB4_21:                               # %common.ret
    llgfr	%r2, %r11
    lmg	%r6, %r15, 264(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_declare_os, .Lfunc_end4-asmx_declare_os
    .cfi_endproc
                                        # -- End function
    .type	os_codegen_literals,@object     # @os_codegen_literals
    .section	.rodata,"a",@progbits
    .globl	os_codegen_literals
os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"
    .size	os_codegen_literals, 108

    .type	os_codegen_digits,@object       # @os_codegen_digits
    .globl	os_codegen_digits
os_codegen_digits:
    .asciz	"0\0001\0002"
    .size	os_codegen_digits, 6

    .type	os_codegen_comma,@object        # @os_codegen_comma
    .globl	os_codegen_comma
os_codegen_comma:
    .asciz	","
    .size	os_codegen_comma, 2

    .type	os_codegen_separator,@object    # @os_codegen_separator
    .globl	os_codegen_separator
os_codegen_separator:
    .asciz	", "
    .size	os_codegen_separator, 3

    .type	os_codegen_wasm,@object         # @os_codegen_wasm
    .globl	os_codegen_wasm
os_codegen_wasm:
    .asciz	"wasm"
    .size	os_codegen_wasm, 5

    .type	os_codegen_unreachable,@object  # @os_codegen_unreachable
    .globl	os_codegen_unreachable
os_codegen_unreachable:
    .asciz	"  unreachable\n"
    .size	os_codegen_unreachable, 15

    .type	os_codegen_declare,@object      # @os_codegen_declare
    .globl	os_codegen_declare
os_codegen_declare:
    .asciz	"declare #b @#s("
    .size	os_codegen_declare, 16

    .type	os_codegen_i64,@object          # @os_codegen_i64
    .globl	os_codegen_i64
os_codegen_i64:
    .asciz	"i64"
    .size	os_codegen_i64, 4

    .type	os_codegen_close,@object        # @os_codegen_close
    .globl	os_codegen_close
os_codegen_close:
    .asciz	")\n"
    .size	os_codegen_close, 3

    .type	os_codegen_exit,@object         # @os_codegen_exit
    .globl	os_codegen_exit
os_codegen_exit:
    .asciz	") noreturn\n"
    .size	os_codegen_exit, 12

    .type	os_codegen_missing,@object      # @os_codegen_missing
    .globl	os_codegen_missing
os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"
    .size	os_codegen_missing, 35

    .type	os_codegen_unavailable,@object  # @os_codegen_unavailable
    .globl	os_codegen_unavailable
os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"
    .size	os_codegen_unavailable, 31

    .type	os_codegen_conflict,@object     # @os_codegen_conflict
    .globl	os_codegen_conflict
os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"
    .size	os_codegen_conflict, 45

    .type	os_codegen_import_conflict,@object # @os_codegen_import_conflict
    .globl	os_codegen_import_conflict
os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"
    .size	os_codegen_import_conflict, 35

    .section	".note.GNU-stack","",@progbits
