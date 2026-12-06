    .file	"<stdin>"
    .text
    .globl	asmx_x86_sync_low               # -- Begin function asmx_x86_sync_low
    .p2align	1
    .type	asmx_x86_sync_low,@function
asmx_x86_sync_low:                      # @asmx_x86_sync_low
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    clgijh	%r5, 5, .LBB0_8
# %bb.1:                                # %entry
    lgr	%r0, %r4
    lgr	%r4, %r3
    sllg	%r1, %r5, 2
    larl	%r5, .LJTI0_0
    agf	%r5, 0(%r1,%r5)
    lgrl	%r3, sse_join_low@GOT
    br	%r5
.LBB0_2:                                # %bb.split
    lgrl	%r3, sse_split_low@GOT
    j	.LBB0_7
.LBB0_3:                                # %bb.clear_high
    lgrl	%r3, sse_clear_high@GOT
    j	.LBB0_7
.LBB0_4:                                # %bb.pack
    lgrl	%r3, sse_join_vector@GOT
    j	.LBB0_7
.LBB0_5:                                # %bb.unpack
    lgrl	%r3, sse_split_vector@GOT
    j	.LBB0_7
.LBB0_6:                                # %bb.clear_mid
    lgrl	%r3, sse_clear_mid@GOT
.LBB0_7:                                # %bb.emit
    lgr	%r5, %r0
    brasl	%r14, asmx_render@PLT
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.LBB0_8:
    lghi	%r2, 0
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_x86_sync_low, .Lfunc_end0-asmx_x86_sync_low
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_7-.LJTI0_0
    .long	.LBB0_2-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_6-.LJTI0_0
                                        # -- End function
    .text
    .globl	asmx_x86_packed_name            # -- Begin function asmx_x86_packed_name
    .p2align	1
    .type	asmx_x86_packed_name,@function
asmx_x86_packed_name:                   # @asmx_x86_packed_name
# %bb.0:                                # %entry
    lghi	%r0, 0
    clgijh	%r2, 15, .LBB1_2
# %bb.1:                                # %entry
    mghi	%r2, 6
    larl	%r1, sse_register_roots@GOT
    ag	%r2, 0(%r1)
    lgr	%r0, %r2
.LBB1_2:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end1:
    .size	asmx_x86_packed_name, .Lfunc_end1-asmx_x86_packed_name
                                        # -- End function
    .globl	asmx_x86_fp_name                # -- Begin function asmx_x86_fp_name
    .p2align	1
    .type	asmx_x86_fp_name,@function
asmx_x86_fp_name:                       # @asmx_x86_fp_name
# %bb.0:                                # %entry
    lghi	%r0, 0
    clgijhe	%r2, 16, .LBB2_2
# %bb.1:                                # %next.42
    lgrl	%r1, sse_register_names@GOT
    sllg	%r0, %r2, 1
    agr	%r3, %r0
    mghi	%r3, 12
    lay	%r0, -48(%r1,%r3)
.LBB2_2:                                # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end2:
    .size	asmx_x86_fp_name, .Lfunc_end2-asmx_x86_fp_name
                                        # -- End function
    .globl	sse_register_number             # -- Begin function sse_register_number
    .p2align	1
    .type	sse_register_number,@function
sse_register_number:                    # @sse_register_number
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lrv	%r0, 0(%r2)
    cfi	%r0, 1835890725
    jlh	.LBB3_3
# %bb.1:                                # %next.66
    lgr	%r13, %r3
    la	%r2, 4(%r2)
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_3
# %bb.2:                                # %next.75
    lrvg	%r2, 0(%r13)
    clgijle	%r2, 15, .LBB3_4
.LBB3_3:                                # %bb.invalid
    lghi	%r2, -1
.LBB3_4:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end3:
    .size	sse_register_number, .Lfunc_end3-sse_register_number
    .cfi_endproc
                                        # -- End function
    .globl	sse_lower_conversion            # -- Begin function sse_lower_conversion
    .p2align	1
    .type	sse_lower_conversion,@function
sse_lower_conversion:                   # @sse_lower_conversion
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
    llc	%r0, 11(%r6)
    lgr	%r13, %r3
    chi	%r0, 4
    ipm	%r1
    jlh	.LBB4_2
# %bb.1:
    lgrl	%r12, sse_f32@GOT
    j	.LBB4_3
.LBB4_2:                                # %entry
    lgrl	%r12, sse_f64@GOT
.LBB4_3:                                # %entry
    lgr	%r8, %r5
    aghi	%r8, -3
    sllg	%r3, %r8, 3
    lrvg	%r14, 8(%r3,%r4)
    cli	0(%r14), 44
    lghi	%r9, 0
    jlh	.LBB4_50
# %bb.4:                                # %next.118
    stg	%r12, 200(%r15)                 # 8-byte Spill
    llgc	%r14, 13(%r6)
    afi	%r1, -268435456
    lrvg	%r7, 8(%r4)
    lrvg	%r12, 16(%r4,%r3)
    risbg	%r1, %r1, 63, 191, 33
    chi	%r14, 0
    lgr	%r11, %r7
    jlh	.LBB4_6
# %bb.5:                                # %next.118
    lgr	%r11, %r12
.LBB4_6:                                # %next.118
    llgc	%r10, 12(%r6)
    llgfr	%r0, %r0
    je	.LBB4_18
# %bb.7:                                # %next.118
    cgije	%r5, 4, .LBB4_18
# %bb.8:                                # %bb.integer_memory
    cije	%r10, 0, .LBB4_50
# %bb.9:                                # %bb.operands.thread
    stg	%r0, 184(%r15)                  # 8-byte Spill
    chi	%r10, 52
    ipm	%r0
    lgrl	%r11, sse_temp@GOT
    afi	%r0, -268435456
    risbg	%r10, %r0, 63, 191, 33
    st	%r10, 164(%r15)                 # 4-byte Spill
    cijlh	%r14, 0, .LBB4_11
.LBB4_10:                               # %bb.float_register
    lgr	%r12, %r7
.LBB4_11:                               # %bb.float_register
    lrv	%r0, 0(%r12)
    cfi	%r0, 1835890725
    jlh	.LBB4_50
# %bb.12:                               # %next.66.i
    stg	%r1, 176(%r15)                  # 8-byte Spill
    stg	%r14, 208(%r15)                 # 8-byte Spill
    lgr	%r6, %r5
    stg	%r4, 192(%r15)                  # 8-byte Spill
    lgr	%r7, %r2
    la	%r2, 4(%r12)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB4_50
# %bb.13:                               # %next.75.i
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r13)
    lgb	%r3, 7(%r13)
    llgc	%r4, 6(%r13)
    lr	%r0, %r1
    rosbg	%r0, %r2, 0, 23, 40
    sllg	%r12, %r3, 56
    rosbg	%r12, %r4, 0, 15, 48
    ogr	%r12, %r0
    lg	%r3, 208(%r15)                  # 8-byte Reload
    clgijh	%r12, 15, .LBB4_50
# %bb.14:                               # %asmx_x86_fp_name.exit
    sllg	%r1, %r0, 1
    mghi	%r12, 6
    larl	%r2, sse_register_roots@GOT
    ag	%r12, 0(%r2)
    lgrl	%r2, sse_register_names@GOT
    lg	%r0, 184(%r15)                  # 8-byte Reload
    agr	%r1, %r0
    mghi	%r1, 12
    cghi	%r6, 4
    lay	%r6, -48(%r2,%r1)
    jlh	.LBB4_42
# %bb.15:                               # %bb.gather
    lgr	%r0, %r3
    og	%r0, 176(%r15)                  # 8-byte Folded Reload
    lgr	%r2, %r7
    jl	.LBB4_17
# %bb.16:                               # %next.222
    lgrl	%r3, sse_join_low@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lg	%r3, 208(%r15)                  # 8-byte Reload
.LBB4_17:                               # %bb.convert
    l	%r7, 164(%r15)                  # 4-byte Reload
    j	.LBB4_35
.LBB4_18:                               # %bb.integer_register
    stg	%r1, 176(%r15)                  # 8-byte Spill
    stg	%r14, 208(%r15)                 # 8-byte Spill
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lgr	%r6, %r5
    stg	%r4, 192(%r15)                  # 8-byte Spill
    stg	%r2, 168(%r15)                  # 8-byte Spill
    cijlh	%r10, 0, .LBB4_21
# %bb.19:                               # %next.137
    lghi	%r3, 52
    lgr	%r2, %r11
    brasl	%r14, asmx_x86_register@PLT
    lghi	%r10, 56
    cgije	%r2, 0, .LBB4_21
# %bb.20:                               # %next.137
    lghi	%r10, 52
.LBB4_21:                               # %bb.explicit
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB4_50
# %bb.22:                               # %bb.operands
    lgr	%r11, %r2
    cghi	%r10, 52
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r10, %r0, 63, 191, 33
    lgr	%r5, %r6
    lg	%r4, 192(%r15)                  # 8-byte Reload
    cgije	%r6, 4, .LBB4_31
# %bb.23:                               # %bb.operands
    lg	%r14, 208(%r15)                 # 8-byte Reload
    lg	%r2, 168(%r15)                  # 8-byte Reload
    cijlh	%r14, 0, .LBB4_30
# %bb.24:
    lgrl	%r6, sse_temp@GOT
    lghi	%r12, 0
    lr	%r7, %r10
.LBB4_25:                               # %bb.memory
    la	%r3, 8(%r4)
    lgr	%r4, %r8
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB4_50
# %bb.26:                               # %next.207
    lg	%r0, 208(%r15)                  # 8-byte Reload
    cijlh	%r0, 0, .LBB4_28
# %bb.27:                               # %next.207
    lg	%r10, 176(%r15)                 # 8-byte Reload
.LBB4_28:                               # %next.207
    cgijlh	%r10, 0, .LBB4_33
# %bb.29:
    lgr	%r10, %r0
    lgrl	%r5, sse_width64@GOT
    j	.LBB4_34
.LBB4_30:
    st	%r10, 164(%r15)                 # 4-byte Spill
    j	.LBB4_32
.LBB4_31:
    st	%r10, 164(%r15)                 # 4-byte Spill
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lg	%r14, 208(%r15)                 # 8-byte Reload
.LBB4_32:                               # %bb.float_register
    lg	%r1, 176(%r15)                  # 8-byte Reload
    cije	%r14, 0, .LBB4_10
    j	.LBB4_11
.LBB4_33:                               # %next.207
    lgr	%r10, %r0
    lgrl	%r5, sse_width32@GOT
.LBB4_34:                               # %next.207
    lgrl	%r3, sse_load@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r10
.LBB4_35:                               # %bb.convert
    cije	%r3, 0, .LBB4_40
# %bb.36:                               # %bb.to_float
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 16(%r13)
    srl	%r11, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r11, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    cije	%r7, 0, .LBB4_38
# %bb.37:                               # %next.272
    lgrl	%r3, sse_sign_input@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r0, sse_signed_input@GOT
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r11, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
.LBB4_38:                               # %bb.write_float
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r4, %r6, 32
    srlg	%r3, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stc	%r6, 8(%r13)
    srl	%r6, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r3, 13(%r13)
    lgrl	%r3, sse_integer_to_float@GOT
    stc	%r4, 12(%r13)
    stc	%r6, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lgr	%r4, %r13
    lg	%r5, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lg	%r0, 184(%r15)                  # 8-byte Reload
    lghi	%r9, 1
    cije	%r0, 4, .LBB4_50
# %bb.39:                               # %next.300
    lgrl	%r3, sse_split_low@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    j	.LBB4_50
.LBB4_40:                               # %next.232
    lg	%r0, 184(%r15)                  # 8-byte Reload
    cijlh	%r0, 4, .LBB4_43
# %bb.41:
    lgrl	%r0, sse_f32_i32_limit@GOT
    lgrl	%r1, sse_f32_i64_limit@GOT
    j	.LBB4_44
.LBB4_42:
    lgr	%r2, %r7
    lg	%r4, 192(%r15)                  # 8-byte Reload
    l	%r7, 164(%r15)                  # 4-byte Reload
    j	.LBB4_25
.LBB4_43:                               # %next.232
    lgrl	%r0, sse_f64_i32_limit@GOT
    lgrl	%r1, sse_f64_i64_limit@GOT
.LBB4_44:                               # %next.232
    chi	%r7, 0
    jlh	.LBB4_46
# %bb.45:                               # %next.232
    lgr	%r0, %r1
.LBB4_46:                               # %next.232
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r3, %r11
    srl	%r3, 16
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r12, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r6
    srl	%r1, 8
    lr	%r3, %r6
    srl	%r3, 16
    srlg	%r4, %r6, 32
    srlg	%r5, %r6, 40
    srlg	%r14, %r6, 48
    srlg	%r12, %r6, 56
    stc	%r6, 16(%r13)
    srl	%r6, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r6, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 24(%r13)
    srl	%r0, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r0, 27(%r13)
    stc	%r3, 26(%r13)
    stc	%r1, 25(%r13)
    je	.LBB4_48
# %bb.47:
    lgrl	%r3, sse_truncate_word@GOT
    j	.LBB4_49
.LBB4_48:                               # %next.232
    lgrl	%r3, sse_truncate_integer@GOT
.LBB4_49:                               # %next.232
    lg	%r5, 200(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r9, 1
.LBB4_50:                               # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 264(%r15)
    br	%r14
.Lfunc_end4:
    .size	sse_lower_conversion, .Lfunc_end4-sse_lower_conversion
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_float            # -- Begin function asmx_lower_x86_float
    .p2align	1
    .type	asmx_lower_x86_float,@function
asmx_lower_x86_float:                   # @asmx_lower_x86_float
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
    lgr	%r9, %r5
    lgr	%r10, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r0, %r5
    aghi	%r0, -6
    lghi	%r11, 0
    clgijhe	%r0, 6, .LBB5_17
.LBB5_1:                                # %next.326
    lrvg	%r8, 0(%r10)
    lgrl	%r3, sse_operations@GOT
    lghi	%r4, 20
    lgr	%r2, %r8
    brasl	%r14, asmx_x86_find@PLT
    cgijlh	%r2, 0, .LBB5_3
# %bb.2:                                # %next.337
    lgrl	%r3, sse_compare_codes@GOT
    lghi	%r4, 20
    lgr	%r2, %r8
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB5_18
.LBB5_3:                                # %bb.scalar
    llgc	%r8, 17(%r2)
    llgc	%r7, 18(%r2)
    lb	%r5, 19(%r2)
    lrvg	%r1, 8(%r10)
    cgijlh	%r9, 4, .LBB5_11
# %bb.4:                                # %bb.register_source
    lrvg	%r3, 16(%r10)
    cli	0(%r3), 44
    jlh	.LBB5_61
# %bb.5:                                # %next.434
    lrv	%r0, 0(%r1)
    cfi	%r0, 1835890725
    jlh	.LBB5_61
# %bb.6:                                # %next.66.i
    lr	%r9, %r5
    stg	%r2, 208(%r15)                  # 8-byte Spill
    la	%r2, 4(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.7:                                # %next.75.i
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r13)
    lgb	%r3, 7(%r13)
    llgc	%r4, 6(%r13)
    lr	%r0, %r1
    rosbg	%r0, %r2, 0, 23, 40
    sllg	%r5, %r3, 56
    rosbg	%r5, %r4, 0, 15, 48
    ogr	%r5, %r0
    clgijh	%r5, 15, .LBB5_61
# %bb.8:                                # %asmx_x86_fp_name.exit
    sllg	%r1, %r0, 1
    lgrl	%r2, sse_register_names@GOT
    agr	%r1, %r8
    mghi	%r1, 12
    chi	%r8, 5
    lay	%r8, -48(%r2,%r1)
    jlh	.LBB5_10
# %bb.9:                                # %next.452
    mghi	%r5, 6
    larl	%r1, sse_register_roots@GOT
    ag	%r5, 0(%r1)
    lgrl	%r3, sse_join_low@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r12, %r2
.LBB5_10:                               # %bb.register_target
    lr	%r1, %r9
    lrvg	%r10, 24(%r10)
    lhi	%r9, 1
    j	.LBB5_30
.LBB5_11:                               # %next.359
    cli	0(%r1), 37
    jlh	.LBB5_13
# %bb.12:                               # %next.365
    lrv	%r0, 0(%r1)
    cfi	%r0, 7562789
    jlh	.LBB5_20
.LBB5_13:                               # %bb.memory_source
    la	%r3, 8(%r10)
    aghi	%r9, -3
    sllg	%r1, %r9, 3
    lrvg	%r4, 0(%r1,%r3)
    cli	0(%r4), 44
    jlh	.LBB5_61
# %bb.14:                               # %next.386
    st	%r5, 164(%r15)                  # 4-byte Spill
    stg	%r7, 192(%r15)                  # 8-byte Spill
    stg	%r6, 200(%r15)                  # 8-byte Spill
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lb	%r0, 23(%r1,%r10)
    stg	%r0, 176(%r15)                  # 8-byte Spill
    lb	%r0, 22(%r1,%r10)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lb	%r0, 21(%r1,%r10)
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lgr	%r2, %r12
    lb	%r12, 20(%r1,%r10)
    lb	%r7, 19(%r1,%r10)
    lgr	%r5, %r13
    lb	%r13, 18(%r1,%r10)
    lb	%r6, 17(%r1,%r10)
    lb	%r10, 16(%r1,%r10)
    lgr	%r4, %r9
    lgr	%r9, %r5
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.15:                               # %next.404
    llgcr	%r1, %r10
    rosbg	%r1, %r6, 48, 55, 8
    rosbg	%r1, %r13, 40, 47, 16
    rosbg	%r1, %r7, 32, 39, 24
    risbg	%r0, %r12, 24, 159, 32
    lr	%r0, %r1
    lg	%r1, 168(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 16, 23, 40
    lg	%r1, 176(%r15)                  # 8-byte Reload
    sllg	%r10, %r1, 56
    lg	%r1, 184(%r15)                  # 8-byte Reload
    rosbg	%r10, %r1, 8, 15, 48
    cijlh	%r8, 4, .LBB5_28
# %bb.16:
    lgrl	%r5, sse_width32@GOT
    j	.LBB5_29
.LBB5_17:                               # %entry
    cgije	%r9, 4, .LBB5_1
    j	.LBB5_61
.LBB5_18:                               # %bb.conversion
    lgrl	%r3, sse_conversions@GOT
    lghi	%r4, 14
    lgr	%r2, %r8
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.19:                               # %next.695
    lgr	%r6, %r2
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r10
    lgr	%r5, %r9
    brasl	%r14, sse_lower_conversion@PLT
    lmg	%r6, %r15, 264(%r15)
    br	%r14
.LBB5_20:                               # %bb.store
    llcr	%r2, %r5
    cijlh	%r2, 1, .LBB5_61
# %bb.21:                               # %next.614
    llgfr	%r0, %r0
    cgfi	%r0, 1835890725
    jlh	.LBB5_61
# %bb.22:                               # %next.614
    lrvg	%r2, 16(%r10)
    lb	%r0, 0(%r2)
    llcr	%r0, %r0
    cijlh	%r0, 44, .LBB5_61
# %bb.23:                               # %next.66.i232
    la	%r2, 4(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.24:                               # %next.75.i236
    lgr	%r2, %r12
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r12, %r0, 32
    llgc	%r0, 5(%r13)
    lgb	%r4, 7(%r13)
    llgc	%r3, 6(%r13)
    lr	%r12, %r1
    rosbg	%r12, %r0, 0, 23, 40
    sllg	%r7, %r4, 56
    rosbg	%r7, %r3, 0, 15, 48
    ogr	%r7, %r12
    clgijh	%r7, 15, .LBB5_61
# %bb.25:                               # %asmx_x86_fp_name.exit280
    la	%r3, 24(%r10)
    aghi	%r9, -3
    lgr	%r4, %r9
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.26:                               # %next.651
    sllg	%r1, %r12, 1
    lgrl	%r3, sse_register_names@GOT
    agr	%r1, %r8
    mghi	%r1, 12
    lay	%r12, -48(%r3,%r1)
    cijlh	%r8, 4, .LBB5_58
# %bb.27:
    lgrl	%r5, sse_width32@GOT
    j	.LBB5_59
.LBB5_28:                               # %next.404
    lgrl	%r5, sse_width64@GOT
.LBB5_29:                               # %next.404
    lgr	%r13, %r9
    lg	%r6, 200(%r15)                  # 8-byte Reload
    lg	%r7, 192(%r15)                  # 8-byte Reload
    lgrl	%r3, sse_load@GOT
    ogr	%r10, %r0
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r12, %r2
    l	%r1, 164(%r15)                  # 4-byte Reload
    llcr	%r0, %r1
    chi	%r0, 1
    lgrl	%r8, sse_temp@GOT
    ipm	%r9
    afi	%r9, 1879048192
    srl	%r9, 31
.LBB5_30:                               # %bb.operands
    lrv	%r0, 0(%r10)
    cfi	%r0, 1835890725
    jlh	.LBB5_61
# %bb.31:                               # %next.66.i147
    st	%r1, 164(%r15)                  # 4-byte Spill
    la	%r2, 4(%r10)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_61
# %bb.32:                               # %next.75.i151
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r13)
    lgb	%r3, 7(%r13)
    llgc	%r4, 6(%r13)
    lr	%r0, %r1
    rosbg	%r0, %r2, 0, 23, 40
    sllg	%r10, %r3, 56
    rosbg	%r10, %r4, 0, 15, 48
    ogr	%r10, %r0
    clgijh	%r10, 15, .LBB5_61
# %bb.33:                               # %asmx_x86_fp_name.exit195
    stg	%r8, 200(%r15)                  # 8-byte Spill
    lgrl	%r1, sse_register_names@GOT
    sllg	%r2, %r0, 1
    agr	%r2, %r7
    mghi	%r2, 12
    lay	%r11, -48(%r1,%r2)
    mghi	%r10, 6
    larl	%r1, sse_register_roots@GOT
    ag	%r10, 0(%r1)
    l	%r3, 164(%r15)                  # 4-byte Reload
    lr	%r0, %r3
    ahi	%r0, -2
    tmll	%r0, 253
    ipm	%r0
    lg	%r1, 208(%r15)                  # 8-byte Reload
    la	%r8, 9(%r1)
    cijlh	%r7, 5, .LBB5_36
# %bb.34:                               # %asmx_x86_fp_name.exit195
    afi	%r0, -268435456
    srl	%r0, 31
    cije	%r0, 0, .LBB5_36
# %bb.35:                               # %next.496
    lgrl	%r3, sse_join_low@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    l	%r3, 164(%r15)                  # 4-byte Reload
    lgr	%r12, %r2
.LBB5_36:                               # %bb.render_scalar
    llcr	%r0, %r3
    lr	%r1, %r8
    srl	%r1, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 0(%r13)
    srl	%r8, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r8, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r1, 1(%r13)
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r2, %r11
    srl	%r2, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r1, 9(%r13)
    lg	%r11, 200(%r15)                 # 8-byte Reload
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r2, %r11
    srl	%r2, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 16(%r13)
    srl	%r11, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r11, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r1, 17(%r13)
    cijlh	%r0, 4, .LBB5_39
# %bb.37:                               # %bb.compare
    cijlh	%r7, 4, .LBB5_42
# %bb.38:
    lgrl	%r5, sse_f32@GOT
    j	.LBB5_43
.LBB5_39:                               # %next.515
    cijlh	%r0, 1, .LBB5_44
# %bb.40:                               # %bb.move
    cijlh	%r7, 4, .LBB5_46
# %bb.41:
    lgrl	%r3, sse_move_word@GOT
    j	.LBB5_47
.LBB5_42:                               # %bb.compare
    lgrl	%r5, sse_f64@GOT
.LBB5_43:                               # %bb.compare
    lgrl	%r3, sse_flag_text@GOT
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    mvi	0(%r6), 1
    j	.LBB5_60
.LBB5_44:                               # %next.519
    cijlh	%r0, 2, .LBB5_48
# %bb.45:
    lgrl	%r3, sse_binary@GOT
    j	.LBB5_49
.LBB5_46:                               # %bb.move
    lgrl	%r3, sse_move@GOT
.LBB5_47:                               # %bb.move
    lghi	%r5, 0
    j	.LBB5_52
.LBB5_48:                               # %next.519
    lgrl	%r3, sse_unary@GOT
.LBB5_49:                               # %next.519
    cijlh	%r7, 4, .LBB5_51
# %bb.50:
    lgrl	%r5, sse_f32@GOT
    j	.LBB5_52
.LBB5_51:                               # %next.519
    lgrl	%r5, sse_f64@GOT
.LBB5_52:                               # %bb.alias
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cijlh	%r7, 5, .LBB5_55
# %bb.53:                               # %bb.clear_upper
    lgrl	%r3, sse_split_low@GOT
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lghi	%r11, 1
    cijlh	%r9, 0, .LBB5_61
# %bb.54:                               # %next.591
    lgrl	%r3, sse_clear_high@GOT
    j	.LBB5_57
.LBB5_55:                               # %bb.clear_upper.thread
    lghi	%r11, 1
    cijlh	%r9, 0, .LBB5_61
# %bb.56:                               # %next.601
    lgrl	%r3, sse_clear_high@GOT
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sse_clear_mid@GOT
.LBB5_57:                               # %common.ret
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    j	.LBB5_61
.LBB5_58:                               # %next.655
    mghi	%r7, 6
    larl	%r1, sse_register_roots@GOT
    ag	%r7, 0(%r1)
    lgrl	%r3, sse_join_low@GOT
    lgr	%r4, %r13
    lgr	%r5, %r7
    brasl	%r14, asmx_render@PLT
    lgrl	%r5, sse_width64@GOT
.LBB5_59:                               # %bb.store_value
    lgr	%r4, %r13
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r11, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    stc	%r12, 8(%r4)
    srl	%r12, 24
    stc	%r13, 15(%r4)
    stc	%r14, 14(%r4)
    stc	%r3, 13(%r4)
    lgrl	%r3, sse_store@GOT
    stc	%r11, 12(%r4)
    stc	%r12, 11(%r4)
    stc	%r1, 10(%r4)
    stc	%r0, 9(%r4)
    brasl	%r14, asmx_render@PLT
.LBB5_60:                               # %common.ret
    lghi	%r11, 1
.LBB5_61:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 264(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_lower_x86_float, .Lfunc_end5-asmx_lower_x86_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_float_condition        # -- Begin function asmx_x86_float_condition
    .p2align	1
    .type	asmx_x86_float_condition,@function
asmx_x86_float_condition:               # @asmx_x86_float_condition
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r0, sse_branch_codes@GOT
    lgr	%r1, %r4
    lghi	%r4, 6
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r1
    lgr	%r3, %r0
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.1:                                # %next.721
    llc	%r1, 5(%r2)
    risbg	%r0, %r1, 53, 187, 3
                                        # kill: def $r1l killed $r1l killed $r1d
    nilf	%r1, 1
    larl	%r2, sse_branch_inputs@GOT
    ag	%r0, 0(%r2)
    stc	%r1, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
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
    lgrl	%r3, sse_condition@GOT
    stc	%r0, 11(%r13)
    stc	%r2, 10(%r13)
    lghi	%r5, 0
    stc	%r1, 9(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB6_2:
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_x86_float_condition, .Lfunc_end6-asmx_x86_float_condition
    .cfi_endproc
                                        # -- End function
    .type	sse_register_names,@object      # @sse_register_names
    .section	.rodata,"a",@progbits
    .globl	sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"
    .size	sse_register_names, 384

    .type	sse_operations,@object          # @sse_operations
    .globl	sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"
    .size	sse_operations, 281

    .type	sse_f32,@object                 # @sse_f32
    .globl	sse_f32
sse_f32:
    .asciz	".f32"
    .size	sse_f32, 5

    .type	sse_f64,@object                 # @sse_f64
    .globl	sse_f64
sse_f64:
    .asciz	".f64"
    .size	sse_f64, 5

    .type	sse_binary,@object              # @sse_binary
    .globl	sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"
    .size	sse_binary, 21

    .type	sse_unary,@object               # @sse_unary
    .globl	sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	sse_unary, 17

    .type	sse_move,@object                # @sse_move
    .globl	sse_move
sse_move:
    .asciz	"    mov #b, #c\n"
    .size	sse_move, 16

    .type	sse_move_word,@object           # @sse_move_word
    .globl	sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	sse_move_word, 18

    .type	sse_join_low,@object            # @sse_join_low
    .globl	sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"
    .size	sse_join_low, 55

    .type	sse_split_low,@object           # @sse_split_low
    .globl	sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"
    .size	sse_split_low, 52

    .type	sse_join_vector,@object         # @sse_join_vector
    .globl	sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"
    .size	sse_join_vector, 79

    .type	sse_split_vector,@object        # @sse_split_vector
    .globl	sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"
    .size	sse_split_vector, 68

    .type	sse_clear_high,@object          # @sse_clear_high
    .globl	sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	sse_clear_high, 26

    .type	sse_clear_mid,@object           # @sse_clear_mid
    .globl	sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"
    .size	sse_clear_mid, 19

    .type	sse_load,@object                # @sse_load
    .globl	sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"
    .size	sse_load, 37

    .type	sse_store,@object               # @sse_store
    .globl	sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	sse_store, 24

    .type	sse_temp,@object                # @sse_temp
    .globl	sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"
    .size	sse_temp, 17

    .type	sse_width32,@object             # @sse_width32
    .globl	sse_width32
sse_width32:
    .asciz	"32"
    .size	sse_width32, 3

    .type	sse_width64,@object             # @sse_width64
    .globl	sse_width64
sse_width64:
    .asciz	"64"
    .size	sse_width64, 3

    .type	sse_conversions,@object         # @sse_conversions
    .globl	sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"
    .size	sse_conversions, 169

    .type	sse_sign_input,@object          # @sse_sign_input
    .globl	sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"
    .size	sse_sign_input, 34

    .type	sse_signed_input,@object        # @sse_signed_input
    .globl	sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"
    .size	sse_signed_input, 18

    .type	sse_truncate_integer,@object    # @sse_truncate_integer
    .globl	sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"
    .size	sse_truncate_integer, 153

    .type	sse_truncate_word,@object       # @sse_truncate_word
    .globl	sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"
    .size	sse_truncate_word, 147

    .type	sse_f32_i32_limit,@object       # @sse_f32_i32_limit
    .globl	sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"
    .size	sse_f32_i32_limit, 11

    .type	sse_f32_i64_limit,@object       # @sse_f32_i64_limit
    .globl	sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"
    .size	sse_f32_i64_limit, 11

    .type	sse_f64_i32_limit,@object       # @sse_f64_i32_limit
    .globl	sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"
    .size	sse_f64_i32_limit, 19

    .type	sse_f64_i64_limit,@object       # @sse_f64_i64_limit
    .globl	sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"
    .size	sse_f64_i64_limit, 19

    .type	sse_integer_to_float,@object    # @sse_integer_to_float
    .globl	sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"
    .size	sse_integer_to_float, 21

    .type	sse_compare_codes,@object       # @sse_compare_codes
    .globl	sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"
    .size	sse_compare_codes, 81

    .type	sse_flag_text,@object           # @sse_flag_text
    .globl	sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"
    .size	sse_flag_text, 248

    .type	sse_branch_codes,@object        # @sse_branch_codes
    .globl	sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"
    .size	sse_branch_codes, 181

    .type	sse_branch_inputs,@object       # @sse_branch_inputs
    .globl	sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	sse_branch_inputs, 80

    .type	sse_condition,@object           # @sse_condition
    .globl	sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"
    .size	sse_condition, 28

    .type	sse_register_roots,@object      # @sse_register_roots
    .globl	sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"
    .size	sse_register_roots, 96

    .section	".note.GNU-stack","",@progbits
