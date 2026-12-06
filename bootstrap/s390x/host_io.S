    .file	"<stdin>"
    .text
    .globl	asmx_prefix_option              # -- Begin function asmx_prefix_option
    .p2align	1
    .type	asmx_prefix_option,@function
asmx_prefix_option:                     # @asmx_prefix_option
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
    lgr	%r12, %r3
    lgr	%r13, %r2
    lgr	%r2, %r3
    brasl	%r14, strlen@PLT
    lgr	%r11, %r2
    lgr	%r2, %r13
    brasl	%r14, strlen@PLT
    la	%r10, 1(%r2)
    lgr	%r2, %r10
    algr	%r2, %r11
    lghi	%r9, 0
    jnle	.LBB0_3
# %bb.1:                                # %next.17
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB0_3
# %bb.2:                                # %next.22
    lgr	%r9, %r2
    lgr	%r3, %r12
    lgr	%r4, %r11
    brasl	%r14, memcpy@PLT
    la	%r2, 0(%r11,%r9)
    lgr	%r3, %r13
    lgr	%r4, %r10
    brasl	%r14, memcpy@PLT
.LBB0_3:                                # %common.ret
    lgr	%r2, %r9
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_prefix_option, .Lfunc_end0-asmx_prefix_option
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_arch_flag             # -- Begin function asmx_host_arch_flag
    .p2align	1
    .type	asmx_host_arch_flag,@function
asmx_host_arch_flag:                    # @asmx_host_arch_flag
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
    lgr	%r13, %r2
    cijlh	%r3, 0, .LBB1_2
# %bb.1:
    lgrl	%r12, host_march_prefix@GOT
    j	.LBB1_3
.LBB1_2:                                # %entry
    lgrl	%r12, host_mcpu_prefix@GOT
.LBB1_3:                                # %entry
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    lgr	%r11, %r2
    lgr	%r2, %r13
    brasl	%r14, strlen@PLT
    la	%r10, 1(%r2)
    lgr	%r2, %r10
    algr	%r2, %r11
    lghi	%r9, 0
    jnle	.LBB1_6
# %bb.4:                                # %next.17.i
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB1_6
# %bb.5:                                # %next.22.i
    lgr	%r9, %r2
    lgr	%r3, %r12
    lgr	%r4, %r11
    brasl	%r14, memcpy@PLT
    la	%r2, 0(%r11,%r9)
    lgr	%r3, %r13
    lgr	%r4, %r10
    brasl	%r14, memcpy@PLT
.LBB1_6:                                # %asmx_prefix_option.exit
    lgr	%r2, %r9
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_host_arch_flag, .Lfunc_end1-asmx_host_arch_flag
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_stat_paths            # -- Begin function asmx_host_stat_paths
    .p2align	1
    .type	asmx_host_stat_paths,@function
asmx_host_stat_paths:                   # @asmx_host_stat_paths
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r10, %r5
    lgr	%r13, %r4
    lgr	%r9, %r3
    lgr	%r3, %r4
    brasl	%r14, stat@PLT
    lhi	%r6, -1
    cijlh	%r2, 0, .LBB2_4
# %bb.1:                                # %next.68
    llgc	%r8, 0(%r10)
    llgc	%r7, 1(%r10)
    llgc	%r12, 2(%r10)
    llgc	%r11, 4(%r10)
    llgc	%r10, 3(%r10)
    lgr	%r2, %r13
    lgr	%r3, %r8
    lgr	%r4, %r7
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    stg	%r2, 168(%r15)                  # 8-byte Spill
    lgr	%r2, %r13
    lgr	%r3, %r12
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lgr	%r2, %r9
    lgr	%r3, %r13
    brasl	%r14, stat@PLT
    lhi	%r6, 0
    cijlh	%r2, 0, .LBB2_4
# %bb.2:                                # %next.103
    lgr	%r9, %r12
    lg	%r12, 160(%r15)                 # 8-byte Reload
    lgr	%r2, %r13
    lgr	%r3, %r8
    lgr	%r4, %r7
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    cg	%r2, 168(%r15)                  # 8-byte Folded Reload
    jlh	.LBB2_4
# %bb.3:                                # %next.117
    lgr	%r2, %r13
    lgr	%r3, %r9
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    cgr	%r12, %r2
    ipm	%r6
    afi	%r6, -268435456
    srl	%r6, 31
.LBB2_4:                                # %common.ret
    lgfr	%r2, %r6
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_host_stat_paths, .Lfunc_end2-asmx_host_stat_paths
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_copy_stream           # -- Begin function asmx_host_copy_stream
    .p2align	1
    .type	asmx_host_copy_stream,@function
asmx_host_copy_stream:                  # @asmx_host_copy_stream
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
    lgr	%r12, %r4
    lgr	%r10, %r3
    lgr	%r11, %r2
.LBB3_1:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r3, 1
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r11
    brasl	%r14, fread@PLT
    cgije	%r2, 0, .LBB3_4
# %bb.2:                                # %next.147
                                        #   in Loop: Header=BB3_1 Depth=1
    lgr	%r9, %r2
    lghi	%r3, 1
    lgr	%r2, %r12
    lgr	%r4, %r9
    lgr	%r5, %r10
    brasl	%r14, fwrite@PLT
    cgrje	%r2, %r9, .LBB3_1
# %bb.3:                                # %common.ret
    lghi	%r2, 1
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB3_4:                                # %bb.finished
    lgr	%r2, %r11
    lmg	%r9, %r15, 232(%r15)
    jg	ferror@PLT
.Lfunc_end3:
    .size	asmx_host_copy_stream, .Lfunc_end3-asmx_host_copy_stream
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_snapshot              # -- Begin function asmx_host_snapshot
    .p2align	1
    .type	asmx_host_snapshot,@function
asmx_host_snapshot:                     # @asmx_host_snapshot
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
    lgr	%r11, %r4
    lgr	%r9, %r3
    lgr	%r10, %r2
    brasl	%r14, tmpfile@PLT
    lghi	%r13, 0
    cgije	%r2, 0, .LBB4_7
# %bb.1:                                # %next.172
    lgr	%r12, %r2
.LBB4_2:                                # %bb.read.i
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r3, 1
    lgr	%r2, %r9
    lgr	%r4, %r11
    lgr	%r5, %r10
    brasl	%r14, fread@PLT
    cgije	%r2, 0, .LBB4_4
# %bb.3:                                # %next.147.i
                                        #   in Loop: Header=BB4_2 Depth=1
    lgr	%r8, %r2
    lghi	%r3, 1
    lgr	%r2, %r9
    lgr	%r4, %r8
    lgr	%r5, %r12
    brasl	%r14, fwrite@PLT
    cgrje	%r2, %r8, .LBB4_2
    j	.LBB4_6
.LBB4_4:                                # %asmx_host_copy_stream.exit
    lgr	%r2, %r10
    brasl	%r14, ferror@PLT
    cijlh	%r2, 0, .LBB4_6
# %bb.5:                                # %next.183
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r12
    brasl	%r14, fseek@PLT
    cije	%r2, 0, .LBB4_8
.LBB4_6:                                # %bb.close_output
    lgr	%r2, %r12
    brasl	%r14, fclose@PLT
.LBB4_7:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB4_8:
    lgr	%r13, %r12
    j	.LBB4_7
.Lfunc_end4:
    .size	asmx_host_snapshot, .Lfunc_end4-asmx_host_snapshot
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_validate_object       # -- Begin function asmx_host_validate_object
    .p2align	1
    .type	asmx_host_validate_object,@function
asmx_host_validate_object:              # @asmx_host_validate_object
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
    lgr	%r10, %r3
    lghi	%r3, 0
    lghi	%r4, 2
    lgr	%r12, %r6
    lgr	%r6, %r5
    lgr	%r7, %r2
    brasl	%r14, fseek@PLT
    lhi	%r11, 1
    cijlh	%r2, 0, .LBB5_8
# %bb.1:                                # %next.208
    lgr	%r2, %r7
    brasl	%r14, ftell@PLT
    cgijl	%r2, 64, .LBB5_8
# %bb.2:                                # %next.215
    lgr	%r9, %r2
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r7
    brasl	%r14, fseek@PLT
    cijlh	%r2, 0, .LBB5_8
# %bb.3:                                # %next.222
    lgr	%r2, %r9
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB5_8
# %bb.4:                                # %next.227
    lgr	%r8, %r2
    lghi	%r3, 1
    lgr	%r4, %r9
    lgr	%r5, %r7
    brasl	%r14, fread@PLT
    lhi	%r11, 1
    cgrjlh	%r2, %r9, .LBB5_7
# %bb.5:                                # %next.240
    lgr	%r2, %r8
    lgr	%r3, %r9
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_validate_native_elf@PLT
    cgije	%r2, 0, .LBB5_7
# %bb.6:                                # %next.253
    lgr	%r2, %r8
    lgr	%r3, %r9
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_emit_native_elf_data@PLT
    lgr	%r11, %r2
.LBB5_7:                                # %bb.release
    lgr	%r2, %r8
    brasl	%r14, free@PLT
.LBB5_8:                                # %common.ret
    lgfr	%r2, %r11
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_host_validate_object, .Lfunc_end5-asmx_host_validate_object
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_tokenize              # -- Begin function asmx_host_tokenize
    .p2align	1
    .type	asmx_host_tokenize,@function
asmx_host_tokenize:                     # @asmx_host_tokenize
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
    lgr	%r12, %r6
    lgr	%r11, %r5
    lgr	%r6, %r4
    lgr	%r13, %r3
    lgr	%r10, %r2
    llilf	%r7, 4294967295
    cgije	%r5, 4, .LBB6_2
# %bb.1:                                # %entry
    lghi	%r7, -1
.LBB6_2:                                # %entry
    la	%r8, 992(%r13)
.LBB6_3:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    la	%r3, 8(%r13)
    lgr	%r2, %r13
    lgr	%r4, %r10
    brasl	%r14, getline@PLT
    cgrje	%r7, %r2, .LBB6_12
# %bb.4:                                # %next.296
                                        #   in Loop: Header=BB6_3 Depth=1
    lgr	%r9, %r2
    lrvg	%r1, 9184(%r13)
    la	%r0, 1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 9184(%r13)
    srl	%r0, 24
    stcy	%r14, 9191(%r13)
    stcy	%r5, 9190(%r13)
    stcy	%r4, 9189(%r13)
    stcy	%r3, 9188(%r13)
    stcy	%r0, 9187(%r13)
    stcy	%r2, 9186(%r13)
    stcy	%r1, 9185(%r13)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 16(%r13)
    lr	%r14, %r9
    srl	%r14, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r14, 19(%r13)
    stc	%r1, 18(%r13)
    lghi	%r3, 0
    stc	%r0, 17(%r13)
    lgr	%r2, %r13
    lgr	%r4, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    la	%r4, 992(%r13)
    la	%r5, 800(%r13)
    lgr	%r3, %r9
    brasl	%r14, asmx_scan_mode@PLT
    cgije	%r2, 0, .LBB6_3
# %bb.5:                                # %next.296
    cgije	%r2, -1, .LBB6_13
# %bb.6:                                # %next.331
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 792(%r13)
    lr	%r12, %r2
    srl	%r12, 24
    stc	%r14, 799(%r13)
    stc	%r5, 798(%r13)
    stc	%r4, 797(%r13)
    stc	%r3, 796(%r13)
    stc	%r12, 795(%r13)
    stc	%r1, 794(%r13)
    stc	%r0, 793(%r13)
    lghi	%r1, 0
    cgije	%r2, 1, .LBB6_10
# %bb.7:                                # %next.331.new
    risbg	%r0, %r2, 0, 190, 0
    la	%r3, 802(%r13)
    la	%r4, 32(%r13)
.LBB6_8:                                # %bb.resolve
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r5, -1(%r3)
    llgc	%r14, -2(%r3)
    sllg	%r5, %r5, 8
    la	%r14, 0(%r14,%r8)
    agr	%r5, %r14
    lr	%r12, %r5
    lr	%r11, %r5
    srlg	%r10, %r5, 32
    srlg	%r9, %r5, 40
    srlg	%r7, %r5, 48
    srlg	%r6, %r5, 56
                                        # kill: def $r5l killed $r5l killed $r5d
    srl	%r5, 8
    srl	%r12, 16
    srl	%r11, 24
    stcy	%r14, -8(%r4)
    stcy	%r6, -1(%r4)
    stcy	%r7, -2(%r4)
    stcy	%r9, -3(%r4)
    stcy	%r10, -4(%r4)
    stcy	%r11, -5(%r4)
    stcy	%r12, -6(%r4)
    stcy	%r5, -7(%r4)
    llgc	%r5, 1(%r3)
    llgc	%r14, 0(%r3)
    sllg	%r5, %r5, 8
    la	%r14, 0(%r14,%r8)
    agr	%r5, %r14
    lr	%r12, %r5
    lr	%r11, %r5
    srlg	%r10, %r5, 32
    srlg	%r9, %r5, 40
    srlg	%r7, %r5, 48
    srlg	%r6, %r5, 56
                                        # kill: def $r5l killed $r5l killed $r5d
    srl	%r5, 8
    srl	%r12, 16
    srl	%r11, 24
    stc	%r14, 0(%r4)
    stc	%r6, 7(%r4)
    stc	%r7, 6(%r4)
    stc	%r9, 5(%r4)
    stc	%r10, 4(%r4)
    stc	%r11, 3(%r4)
    stc	%r12, 2(%r4)
    stc	%r5, 1(%r4)
    la	%r1, 2(%r1)
    la	%r3, 4(%r3)
    la	%r4, 16(%r4)
    cgrjlh	%r0, %r1, .LBB6_8
# %bb.9:                                # %common.ret.loopexit.unr-lcssa
    tmll	%r2, 1
    lghi	%r2, 1
    je	.LBB6_11
.LBB6_10:                               # %bb.resolve.epil.preheader
    sllg	%r2, %r1, 1
    llgc	%r0, 801(%r2,%r13)
    llgc	%r2, 800(%r2,%r13)
    sllg	%r0, %r0, 8
    agr	%r8, %r2
    agr	%r0, %r8
    lr	%r2, %r0
    lr	%r3, %r0
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
                                        # kill: def $r0l killed $r0l killed $r0d
    sllg	%r1, %r1, 3
    srl	%r0, 8
    srl	%r2, 16
    srl	%r3, 24
    stc	%r8, 24(%r1,%r13)
    stc	%r12, 31(%r1,%r13)
    stc	%r14, 30(%r1,%r13)
    stc	%r5, 29(%r1,%r13)
    stc	%r4, 28(%r1,%r13)
    stc	%r3, 27(%r1,%r13)
    stc	%r2, 26(%r1,%r13)
    stc	%r0, 25(%r1,%r13)
    lghi	%r2, 1
.LBB6_11:                               # %common.ret
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB6_12:                               # %bb.eof
    lgr	%r2, %r10
    brasl	%r14, ferror@PLT
    cije	%r2, 0, .LBB6_14
.LBB6_13:                               # %bb.error
    lghi	%r2, -1
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB6_14:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_host_tokenize, .Lfunc_end6-asmx_host_tokenize
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_vector_source         # -- Begin function asmx_host_vector_source
    .p2align	1
    .type	asmx_host_vector_source,@function
asmx_host_vector_source:                # @asmx_host_vector_source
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
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    lgr	%r12, %r6
    lgr	%r11, %r5
    stg	%r4, 168(%r15)                  # 8-byte Spill
    lgr	%r9, %r3
    stg	%r2, 176(%r15)                  # 8-byte Spill
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB7_15
# %bb.1:                                # %next.374
    lgr	%r13, %r2
    stg	%r11, 160(%r15)                 # 8-byte Spill
    lg	%r6, 344(%r15)
    lgrl	%r7, reserved_vector_name@GOT
.LBB7_2:                                # %bb.next_line
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_7 Depth 2
    lghi	%r4, 0
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r9
    lgr	%r5, %r12
    brasl	%r14, asmx_host_tokenize@PLT
    cgije	%r2, -1, .LBB7_14
# %bb.3:                                # %bb.next_line
                                        #   in Loop: Header=BB7_2 Depth=1
    cgije	%r2, 0, .LBB7_13
# %bb.4:                                # %next.393
                                        #   in Loop: Header=BB7_2 Depth=1
    lrvg	%r10, 792(%r9)
    lgr	%r11, %r10
    clgijh	%r10, 1, .LBB7_6
# %bb.5:                                # %next.393
                                        #   in Loop: Header=BB7_2 Depth=1
    lghi	%r11, 1
.LBB7_6:                                # %next.393
                                        #   in Loop: Header=BB7_2 Depth=1
    la	%r8, 24(%r9)
.LBB7_7:                                # %bb.scan_names
                                        #   Parent Loop BB7_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r2, 0(%r8)
    lghi	%r4, 7
    lgr	%r3, %r7
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB7_14
# %bb.8:                                # %next.408
                                        #   in Loop: Header=BB7_7 Depth=2
    la	%r8, 8(%r8)
    brctg	%r11, .LBB7_7
# %bb.9:                                # %next.415
                                        #   in Loop: Header=BB7_2 Depth=1
    la	%r1, 24(%r9)
    lrvg	%r1, 0(%r1)
    cli	0(%r1), 118
    jlh	.LBB7_12
# %bb.10:                               # %next.423
                                        #   in Loop: Header=BB7_2 Depth=1
    la	%r4, 24(%r9)
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lg	%r3, 160(%r15)                  # 8-byte Reload
    lgr	%r5, %r10
    brasl	%r14, asmx_vector_expand@PLT
    cgije	%r2, 0, .LBB7_12
# %bb.11:                               # %next.434
                                        #   in Loop: Header=BB7_2 Depth=1
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    cijlh	%r2, -1, .LBB7_2
    j	.LBB7_14
.LBB7_12:                               # %bb.copy
                                        #   in Loop: Header=BB7_2 Depth=1
    lghi	%r3, 0
    lgr	%r2, %r9
    lgr	%r4, %r12
    lgr	%r5, %r6
    brasl	%r14, asmx_elf_word@PLT
    lrvg	%r11, 16(%r9)
    lghi	%r3, 1
    lgr	%r4, %r11
    lgr	%r5, %r13
    brasl	%r14, fwrite@PLT
    cgrje	%r11, %r2, .LBB7_2
    j	.LBB7_14
.LBB7_13:                               # %bb.finish
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r13
    brasl	%r14, fseek@PLT
    cije	%r2, 0, .LBB7_16
.LBB7_14:                               # %bb.close_output
    lgr	%r2, %r13
    brasl	%r14, fclose@PLT
.LBB7_15:                               # %common.ret
    lghi	%r13, 0
.LBB7_16:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_host_vector_source, .Lfunc_end7-asmx_host_vector_source
    .cfi_endproc
                                        # -- End function
    .type	reserved_vector_name,@object    # @reserved_vector_name
    .section	.rodata,"a",@progbits
    .globl	reserved_vector_name
reserved_vector_name:
    .asciz	"__asmx_"
    .size	reserved_vector_name, 8

    .type	host_march_prefix,@object       # @host_march_prefix
    .globl	host_march_prefix
host_march_prefix:
    .asciz	"-march="
    .size	host_march_prefix, 8

    .type	host_mcpu_prefix,@object        # @host_mcpu_prefix
    .globl	host_mcpu_prefix
host_mcpu_prefix:
    .asciz	"-mcpu="
    .size	host_mcpu_prefix, 7

    .section	".note.GNU-stack","",@progbits
