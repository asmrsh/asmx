    .file	"<stdin>"
    .text
    .globl	sparc_fp_name                   # -- Begin function sparc_fp_name
    .p2align	1
    .type	sparc_fp_name,@function
sparc_fp_name:                          # @sparc_fp_name
# %bb.0:                                # %entry
    sllg	%r2, %r2, 2
    larl	%r1, sparc_float_registers@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end0:
    .size	sparc_fp_name, .Lfunc_end0-sparc_fp_name
                                        # -- End function
    .globl	asmx_sparc_fp_argument          # -- Begin function asmx_sparc_fp_argument
    .p2align	1
    .type	asmx_sparc_fp_argument,@function
asmx_sparc_fp_argument:                 # @asmx_sparc_fp_argument
# %bb.0:                                # %entry
    cgijlh	%r3, 4, .LBB1_2
# %bb.1:
    lgrl	%r1, sparc_float_registers@GOT
    sllg	%r2, %r2, 3
    la	%r2, 4(%r2,%r1)
    br	%r14
.LBB1_2:                                # %entry
    mghi	%r2, 11
    larl	%r1, sparc_float_arguments@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end1:
    .size	asmx_sparc_fp_argument, .Lfunc_end1-asmx_sparc_fp_argument
                                        # -- End function
    .globl	asmx_sparc_fp_call_name         # -- Begin function asmx_sparc_fp_call_name
    .p2align	1
    .type	asmx_sparc_fp_call_name,@function
asmx_sparc_fp_call_name:                # @asmx_sparc_fp_call_name
# %bb.0:                                # %entry
    mghi	%r2, 12
    larl	%r1, sparc_float_call_arguments@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end2:
    .size	asmx_sparc_fp_call_name, .Lfunc_end2-asmx_sparc_fp_call_name
                                        # -- End function
    .globl	asmx_sparc_fp_call_argument     # -- Begin function asmx_sparc_fp_call_argument
    .p2align	1
    .type	asmx_sparc_fp_call_argument,@function
asmx_sparc_fp_call_argument:            # @asmx_sparc_fp_call_argument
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
    lgr	%r0, %r4
    mghi	%r0, 12
    larl	%r1, sparc_float_call_arguments@GOT
    ag	%r0, 0(%r1)
    lgr	%r1, %r3
    cgijlh	%r5, 4, .LBB3_2
# %bb.1:
    lgrl	%r3, sparc_read_single@GOT
    lghi	%r5, 4
    j	.LBB3_3
.LBB3_2:                                # %entry
    lgrl	%r3, sparc_read_double@GOT
    lghi	%r5, 0
.LBB3_3:                                # %entry
    lgrl	%r14, sparc_float_registers@GOT
    rosbg	%r5, %r4, 0, 60, 3
    la	%r13, 0(%r14,%r5)
    la	%r4, 4(%r14,%r5)
    lr	%r5, %r13
    srl	%r5, 8
    lr	%r14, %r13
    srl	%r14, 16
    srlg	%r12, %r13, 32
    srlg	%r11, %r13, 40
    srlg	%r10, %r13, 48
    srlg	%r9, %r13, 56
    stc	%r13, 8(%r1)
    srl	%r13, 24
    stc	%r5, 9(%r1)
    stc	%r14, 10(%r1)
    stc	%r13, 11(%r1)
    stc	%r12, 12(%r1)
    stc	%r11, 13(%r1)
    stc	%r10, 14(%r1)
    stc	%r9, 15(%r1)
    lr	%r5, %r4
    srl	%r5, 8
    lr	%r14, %r4
    srl	%r14, 16
    srlg	%r13, %r4, 32
    srlg	%r12, %r4, 40
    srlg	%r11, %r4, 48
    srlg	%r10, %r4, 56
    stc	%r4, 16(%r1)
    srl	%r4, 24
    stc	%r5, 17(%r1)
    stc	%r14, 18(%r1)
    stc	%r4, 19(%r1)
    stc	%r13, 20(%r1)
    stc	%r12, 21(%r1)
    stc	%r11, 22(%r1)
    stc	%r10, 23(%r1)
    lgr	%r4, %r1
    lgr	%r5, %r0
    lmg	%r9, %r15, 72(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	asmx_sparc_fp_call_argument, .Lfunc_end3-asmx_sparc_fp_call_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_fp_register          # -- Begin function asmx_sparc_fp_register
    .p2align	1
    .type	asmx_sparc_fp_register,@function
asmx_sparc_fp_register:                 # @asmx_sparc_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    llh	%r0, 0(%r2)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB4_6
# %bb.1:                                # %next.78
    lgr	%r12, %r4
    lgr	%r13, %r3
    la	%r2, 2(%r2)
    lgr	%r3, %r4
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB4_6
# %bb.2:                                # %next.87
    llgc	%r1, 1(%r12)
    llgc	%r0, 0(%r12)
    llgc	%r2, 2(%r12)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r12)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r12)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r12)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r12)
    lgb	%r5, 7(%r12)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r2, %r4, 48
    rosbg	%r2, %r5, 0, 7, 56
    ogr	%r2, %r3
    cgijlh	%r13, 32, .LBB4_5
# %bb.3:                                # %bb.single
    clgijhe	%r2, 32, .LBB4_6
.LBB4_4:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB4_5:                                # %next.93
    clgfi	%r2, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    cgije	%r0, 0, .LBB4_4
.LBB4_6:                                # %bb.invalid
    lghi	%r2, -1
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_sparc_fp_register, .Lfunc_end4-asmx_sparc_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fp_pair                   # -- Begin function sparc_fp_pair
    .p2align	1
    .type	sparc_fp_pair,@function
sparc_fp_pair:                          # @sparc_fp_pair
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    lgrl	%r1, sparc_float_registers@GOT
    sllg	%r3, %r3, 2
    la	%r4, 0(%r1,%r3)
    la	%r0, 4(%r1,%r3)
    lr	%r1, %r4
    srl	%r1, 8
    lr	%r3, %r4
    srl	%r3, 16
    srlg	%r5, %r4, 32
    srlg	%r14, %r4, 40
    srlg	%r13, %r4, 48
    srlg	%r12, %r4, 56
    stc	%r4, 8(%r2)
    srl	%r4, 24
    stc	%r12, 15(%r2)
    stc	%r13, 14(%r2)
    stc	%r14, 13(%r2)
    stc	%r5, 12(%r2)
    stc	%r4, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r1, 9(%r2)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    stc	%r0, 16(%r2)
    srl	%r0, 24
    stc	%r13, 23(%r2)
    stc	%r14, 22(%r2)
    stc	%r5, 21(%r2)
    stc	%r4, 20(%r2)
    stc	%r0, 19(%r2)
    stc	%r3, 18(%r2)
    stc	%r1, 17(%r2)
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end5:
    .size	sparc_fp_pair, .Lfunc_end5-sparc_fp_pair
                                        # -- End function
    .globl	asmx_sparc_float_read           # -- Begin function asmx_sparc_float_read
    .p2align	1
    .type	asmx_sparc_float_read,@function
asmx_sparc_float_read:                  # @asmx_sparc_float_read
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lgrl	%r14, sparc_float_registers@GOT
    lgr	%r1, %r3
    sllg	%r3, %r4, 2
    la	%r4, 0(%r14,%r3)
    la	%r0, 4(%r14,%r3)
    lr	%r3, %r4
    srl	%r3, 8
    lr	%r14, %r4
    srl	%r14, 16
    srlg	%r13, %r4, 32
    srlg	%r12, %r4, 40
    srlg	%r11, %r4, 48
    srlg	%r10, %r4, 56
    stc	%r4, 8(%r1)
    srl	%r4, 24
    stc	%r10, 15(%r1)
    stc	%r11, 14(%r1)
    stc	%r12, 13(%r1)
    stc	%r13, 12(%r1)
    stc	%r4, 11(%r1)
    stc	%r14, 10(%r1)
    stc	%r3, 9(%r1)
    lr	%r3, %r0
    srl	%r3, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r14, %r0, 32
    srlg	%r13, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r1)
    srl	%r0, 24
    stc	%r11, 23(%r1)
    stc	%r12, 22(%r1)
    stc	%r13, 21(%r1)
    stc	%r14, 20(%r1)
    stc	%r0, 19(%r1)
    stc	%r4, 18(%r1)
    stc	%r3, 17(%r1)
    cgijlh	%r5, 32, .LBB6_2
# %bb.1:
    lgrl	%r3, sparc_read_single@GOT
    j	.LBB6_3
.LBB6_2:                                # %entry
    lgrl	%r3, sparc_read_double@GOT
.LBB6_3:                                # %entry
    lgr	%r4, %r1
    lgr	%r5, %r6
    lmg	%r10, %r15, 80(%r15)
    jg	asmx_render@PLT
.Lfunc_end6:
    .size	asmx_sparc_float_read, .Lfunc_end6-asmx_sparc_float_read
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_write          # -- Begin function asmx_sparc_float_write
    .p2align	1
    .type	asmx_sparc_float_write,@function
asmx_sparc_float_write:                 # @asmx_sparc_float_write
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lgrl	%r14, sparc_float_registers@GOT
    lgr	%r1, %r3
    sllg	%r3, %r4, 2
    la	%r4, 0(%r14,%r3)
    la	%r0, 4(%r14,%r3)
    lr	%r3, %r4
    srl	%r3, 8
    lr	%r14, %r4
    srl	%r14, 16
    srlg	%r13, %r4, 32
    srlg	%r12, %r4, 40
    srlg	%r11, %r4, 48
    srlg	%r10, %r4, 56
    stc	%r4, 8(%r1)
    srl	%r4, 24
    stc	%r10, 15(%r1)
    stc	%r11, 14(%r1)
    stc	%r12, 13(%r1)
    stc	%r13, 12(%r1)
    stc	%r4, 11(%r1)
    stc	%r14, 10(%r1)
    stc	%r3, 9(%r1)
    lr	%r3, %r0
    srl	%r3, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r14, %r0, 32
    srlg	%r13, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r1)
    srl	%r0, 24
    stc	%r11, 23(%r1)
    stc	%r12, 22(%r1)
    stc	%r13, 21(%r1)
    stc	%r14, 20(%r1)
    stc	%r0, 19(%r1)
    stc	%r4, 18(%r1)
    stc	%r3, 17(%r1)
    cgijlh	%r5, 32, .LBB7_2
# %bb.1:
    lgrl	%r3, sparc_write_single@GOT
    j	.LBB7_3
.LBB7_2:                                # %entry
    lgrl	%r3, sparc_write_double@GOT
.LBB7_3:                                # %entry
    lgr	%r4, %r1
    lgr	%r5, %r6
    lmg	%r10, %r15, 80(%r15)
    jg	asmx_render@PLT
.Lfunc_end7:
    .size	asmx_sparc_float_write, .Lfunc_end7-asmx_sparc_float_write
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_return         # -- Begin function asmx_sparc_float_return
    .p2align	1
    .type	asmx_sparc_float_return,@function
asmx_sparc_float_return:                # @asmx_sparc_float_return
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
    lgrl	%r1, sparc_float_registers@GOT
    lgr	%r13, %r3
    lr	%r3, %r1
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r12, %r1, 48
    srlg	%r11, %r1, 56
    stc	%r1, 8(%r13)
    lr	%r10, %r1
    la	%r0, 4(%r1)
                                        # kill: def $r1l killed $r1l killed $r1d
    srl	%r1, 8
    srl	%r3, 16
    srl	%r10, 24
    stc	%r11, 15(%r13)
    stc	%r12, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r10, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r11, 23(%r13)
    stc	%r12, 22(%r13)
    stc	%r14, 21(%r13)
    stc	%r5, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    cgijlh	%r4, 4, .LBB8_2
# %bb.1:
    lgrl	%r3, sparc_read_single@GOT
    j	.LBB8_3
.LBB8_2:                                # %entry
    lgrl	%r3, sparc_read_double@GOT
.LBB8_3:                                # %entry
    lgrl	%r12, sparc_fp_result@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sparc_fp_return@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    lmg	%r10, %r15, 240(%r15)
    jg	asmx_render@PLT
.Lfunc_end8:
    .size	asmx_sparc_float_return, .Lfunc_end8-asmx_sparc_float_return
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_clobbers       # -- Begin function asmx_sparc_float_clobbers
    .p2align	1
    .type	asmx_sparc_float_clobbers,@function
asmx_sparc_float_clobbers:              # @asmx_sparc_float_clobbers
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
    lgrl	%r12, sparc_float_registers@GOT
    lgrl	%r11, sparc_fp_kill@GOT
    lgr	%r13, %r3
    lghi	%r10, 64
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    la	%r12, 4(%r12)
    brctg	%r10, .LBB9_1
# %bb.2:                                # %next.234
    lgrl	%r3, sparc_fcc_clobbers@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r10, %r15, 240(%r15)
    jg	asmx_render@PLT
.Lfunc_end9:
    .size	asmx_sparc_float_clobbers, .Lfunc_end9-asmx_sparc_float_clobbers
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fcc                       # -- Begin function sparc_fcc
    .p2align	1
    .type	sparc_fcc,@function
sparc_fcc:                              # @sparc_fcc
# %bb.0:                                # %entry
    lgr	%r1, %r2
    lrv	%r0, 0(%r2)
    cfi	%r0, 1667458597
    lghi	%r2, 0
    jlh	.LBB10_3
# %bb.1:                                # %next.252
    llh	%r0, 4(%r1)
    lrvr	%r0, %r0
    risbg	%r0, %r0, 48, 191, 48
    aghi	%r0, -48
    clgibhe	%r0, 4, 0(%r14)
.LBB10_2:                               # %next.260
    mghi	%r0, 5
    larl	%r1, sparc_fcc_names@GOT
    ag	%r0, 0(%r1)
    lgr	%r2, %r0
.LBB10_3:                               # %common.ret
    br	%r14
.Lfunc_end10:
    .size	sparc_fcc, .Lfunc_end10-sparc_fcc
                                        # -- End function
    .globl	sparc_fp_convert                # -- Begin function sparc_fp_convert
    .p2align	1
    .type	sparc_fp_convert,@function
sparc_fp_convert:                       # @sparc_fp_convert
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
    lghi	%r12, 0
    cgijlh	%r5, 4, .LBB11_24
# %bb.1:                                # %next.278
    lgr	%r11, %r4
    lgr	%r13, %r3
    lgr	%r7, %r2
    lgrl	%r3, sparc_fp_conversions@GOT
    lghi	%r4, 21
    lgr	%r2, %r6
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB11_24
# %bb.2:                                # %next.287
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB11_24
# %bb.3:                                # %next.301
    lrvg	%r1, 8(%r11)
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB11_24
# %bb.4:                                # %next.78.i
    lb	%r8, 18(%r2)
    lb	%r10, 19(%r2)
    stg	%r2, 168(%r15)                  # 8-byte Spill
    lb	%r9, 20(%r2)
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB11_24
# %bb.5:                                # %next.87.i
    st	%r9, 164(%r15)                  # 4-byte Spill
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r9, %r4, 48
    rosbg	%r9, %r5, 0, 7, 56
    ogr	%r9, %r3
    llcr	%r8, %r8
    cijlh	%r8, 32, .LBB11_7
# %bb.6:                                # %bb.single.i
    clgijle	%r9, 31, .LBB11_9
    j	.LBB11_24
.LBB11_7:                               # %next.93.i
    clgfi	%r9, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    cgijlh	%r0, 0, .LBB11_24
# %bb.8:                                # %next.93.i
    cgije	%r9, -1, .LBB11_24
.LBB11_9:                               # %next.314
    lrvg	%r1, 24(%r11)
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB11_24
# %bb.10:                               # %next.78.i41
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB11_24
# %bb.11:                               # %next.87.i45
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r11, %r4, 48
    rosbg	%r11, %r5, 0, 7, 56
    ogr	%r11, %r3
    llcr	%r3, %r10
    cijlh	%r3, 32, .LBB11_13
# %bb.12:                               # %bb.single.i82
    lgr	%r2, %r7
    clgijle	%r11, 31, .LBB11_15
    j	.LBB11_24
.LBB11_13:                              # %next.93.i76
    clgfi	%r11, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    cgijlh	%r0, 0, .LBB11_24
# %bb.14:                               # %next.93.i76
    lgr	%r2, %r7
    cgije	%r11, -1, .LBB11_24
.LBB11_15:                              # %next.327
    st	%r3, 160(%r15)                  # 4-byte Spill
    lgrl	%r7, sparc_float_registers@GOT
    sllg	%r1, %r9, 2
    la	%r3, 0(%r7,%r1)
    la	%r0, 4(%r7,%r1)
    lr	%r1, %r3
    srl	%r1, 8
    lr	%r4, %r3
    srl	%r4, 16
    srlg	%r5, %r3, 32
    srlg	%r14, %r3, 40
    srlg	%r12, %r3, 48
    srlg	%r10, %r3, 56
    stc	%r3, 8(%r13)
    srl	%r3, 24
    stc	%r10, 15(%r13)
    stc	%r12, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r3, 11(%r13)
    stc	%r4, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    cijlh	%r8, 32, .LBB11_17
# %bb.16:
    lgrl	%r3, sparc_read_single@GOT
    j	.LBB11_18
.LBB11_17:                              # %next.327
    lgrl	%r3, sparc_read_double@GOT
.LBB11_18:                              # %next.327
    l	%r10, 164(%r15)                 # 4-byte Reload
    lgrl	%r12, sparc_fp_left@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    llh	%r0, 0(%r6)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26982
    jlh	.LBB11_20
# %bb.19:                               # %next.345
    lgrl	%r3, sparc_fp_signed_word@GOT
    lgrl	%r5, sparc_fp_left@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB11_20:                              # %bb.conversion
    lg	%r1, 168(%r15)                  # 8-byte Reload
    la	%r0, 8(%r1)
    stc	%r10, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r10, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 16(%r13)
    srl	%r12, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    lgrl	%r3, sparc_fp_unary@GOT
    stc	%r12, 19(%r13)
    stc	%r1, 18(%r13)
    lghi	%r5, 0
    stc	%r0, 17(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    sllg	%r1, %r11, 2
    la	%r3, 0(%r7,%r1)
    la	%r0, 4(%r7,%r1)
    lr	%r1, %r3
    lr	%r4, %r3
    srlg	%r5, %r3, 32
    srlg	%r14, %r3, 40
    srlg	%r12, %r3, 48
    srlg	%r11, %r3, 56
    stc	%r3, 8(%r13)
                                        # kill: def $r3l killed $r3l killed $r3d
    srl	%r3, 8
    srl	%r1, 16
    srl	%r4, 24
    stc	%r11, 15(%r13)
    stc	%r12, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r4, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r3, 9(%r13)
    lr	%r1, %r0
    lr	%r3, %r0
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    chsi	160(%r15), 32                   # 4-byte Folded Reload
    stc	%r0, 17(%r13)
    jlh	.LBB11_22
# %bb.21:
    lgrl	%r3, sparc_write_single@GOT
    j	.LBB11_23
.LBB11_22:                              # %bb.conversion
    lgrl	%r3, sparc_write_double@GOT
.LBB11_23:                              # %bb.conversion
    lgrl	%r5, sparc_fp_result@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r12, 1
.LBB11_24:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.Lfunc_end11:
    .size	sparc_fp_convert, .Lfunc_end11-sparc_fp_convert
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fp_compare                # -- Begin function sparc_fp_compare
    .p2align	1
    .type	sparc_fp_compare,@function
sparc_fp_compare:                       # @sparc_fp_compare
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
    lgrl	%r0, sparc_fp_compares@GOT
    lgr	%r10, %r4
    lghi	%r4, 9
    lgr	%r12, %r5
    lgr	%r13, %r3
    lgr	%r11, %r2
    lgr	%r2, %r6
    lgr	%r3, %r0
    brasl	%r14, asmx_x86_find@PLT
    ltgr	%r1, %r2
    lghi	%r2, 0
    je	.LBB12_12
# %bb.1:                                # %next.403
    cgije	%r12, 4, .LBB12_7
# %bb.2:                                # %next.403
    cgijlh	%r12, 6, .LBB12_12
# %bb.3:                                # %next.412
    lrvg	%r3, 8(%r10)
    lrv	%r0, 0(%r3)
    cfi	%r0, 1667458597
    jlh	.LBB12_12
# %bb.4:                                # %next.252.i
    llh	%r0, 4(%r3)
    lrvr	%r0, %r0
    risbg	%r12, %r0, 48, 191, 48
    aghi	%r12, -48
    clgijh	%r12, 3, .LBB12_12
# %bb.5:                                # %sparc_fcc.exit
    mghi	%r12, 5
    larl	%r3, sparc_fcc_names@GOT
    alg	%r12, 0(%r3)
    jhe	.LBB12_12
# %bb.6:                                # %next.419
    lrvg	%r3, 16(%r10)
    cli	0(%r3), 44
    la	%r10, 16(%r10)
    je	.LBB12_8
    j	.LBB12_12
.LBB12_7:
    lgrl	%r12, sparc_fcc_names@GOT
.LBB12_8:                               # %bb.operands
    lrvg	%r3, 8(%r10)
    llh	%r0, 0(%r3)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB12_12
# %bb.9:                                # %next.78.i
    lb	%r9, 8(%r1)
    la	%r2, 2(%r3)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB12_21
# %bb.10:                               # %next.87.i
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r8, %r4, 48
    rosbg	%r8, %r5, 0, 7, 56
    ogr	%r8, %r3
    tmll	%r9, 255
    je	.LBB12_13
# %bb.11:                               # %bb.single.i
    lghi	%r2, 0
    clgijle	%r8, 31, .LBB12_15
.LBB12_12:                              # %common.ret
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB12_13:                              # %next.93.i
    clgfi	%r8, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    lghi	%r2, 0
    cgijlh	%r0, 0, .LBB12_12
# %bb.14:                               # %next.93.i
    cgije	%r8, -1, .LBB12_12
.LBB12_15:                              # %next.446
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB12_12
# %bb.16:                               # %next.454
    lrvg	%r1, 24(%r10)
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB12_12
# %bb.17:                               # %next.78.i43
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB12_21
# %bb.18:                               # %next.87.i47
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r7, %r4, 48
    rosbg	%r7, %r5, 0, 7, 56
    ogr	%r7, %r3
    tmll	%r9, 255
    lghi	%r2, 0
    je	.LBB12_22
# %bb.19:                               # %bb.single.i84
    clgijhe	%r7, 32, .LBB12_12
# %bb.20:
    lgrl	%r10, sparc_read_single@GOT
    lhi	%r9, 32
    j	.LBB12_25
.LBB12_21:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB12_22:                              # %next.93.i78
    clgfi	%r7, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    cgijlh	%r0, 0, .LBB12_12
# %bb.23:                               # %next.93.i78
    cgije	%r7, -1, .LBB12_12
# %bb.24:
    lgrl	%r10, sparc_read_double@GOT
    lhi	%r9, 64
.LBB12_25:                              # %next.467
    lgrl	%r6, sparc_float_registers@GOT
    sllg	%r1, %r8, 2
    la	%r2, 0(%r6,%r1)
    la	%r0, 4(%r6,%r1)
    lr	%r1, %r2
    srl	%r1, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r8, %r2, 56
    stc	%r2, 8(%r13)
    srl	%r2, 24
    stc	%r8, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r2, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    lgrl	%r5, sparc_fp_left@GOT
    stc	%r3, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r1, 17(%r13)
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    sllg	%r1, %r7, 2
    la	%r3, 0(%r6,%r1)
    la	%r0, 4(%r6,%r1)
    lr	%r1, %r3
    lr	%r4, %r3
    srlg	%r5, %r3, 32
    srlg	%r14, %r3, 40
    srlg	%r11, %r3, 48
    srlg	%r8, %r3, 56
    stc	%r3, 8(%r13)
                                        # kill: def $r3l killed $r3l killed $r3d
    srl	%r3, 8
    srl	%r1, 16
    srl	%r4, 24
    stc	%r8, 15(%r13)
    stc	%r11, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r4, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r3, 9(%r13)
    lr	%r1, %r0
    lr	%r3, %r0
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r13)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r11, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    lgrl	%r5, sparc_fp_right@GOT
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sparc_fp_predicates@GOT
    stc	%r9, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end12:
    .size	sparc_fp_compare, .Lfunc_end12-sparc_fp_compare
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_branch         # -- Begin function asmx_sparc_float_branch
    .p2align	1
    .type	asmx_sparc_float_branch,@function
asmx_sparc_float_branch:                # @asmx_sparc_float_branch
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
    lgr	%r9, %r4
    lrvg	%r0, 0(%r4)
    lgrl	%r1, sparc_fp_branches@GOT
    lghi	%r4, 9
    lgr	%r10, %r5
    lgr	%r12, %r3
    lgr	%r11, %r2
    lgr	%r2, %r0
    lgr	%r3, %r1
    brasl	%r14, asmx_x86_find@PLT
    lghi	%r13, 0
    cgije	%r2, 0, .LBB13_20
# %bb.1:                                # %next.522
    cgijlh	%r10, 6, .LBB13_6
# %bb.2:                                # %next.526
    lrvg	%r1, 8(%r9)
    cli	0(%r1), 44
    jlh	.LBB13_20
# %bb.3:                                # %next.534
    lgr	%r7, %r2
    lrvg	%r8, 16(%r9)
    lgrl	%r3, sparc_fp_taken@GOT
    la	%r9, 16(%r9)
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r10, 4
    cgije	%r2, 0, .LBB13_5
# %bb.4:
    lgr	%r2, %r7
    j	.LBB13_6
.LBB13_5:                               # %next.544
    lgrl	%r3, sparc_fp_not_taken@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lgr	%r2, %r7
    je	.LBB13_20
.LBB13_6:                               # %bb.plain
    lrvg	%r1, 8(%r9)
    cgije	%r10, 2, .LBB13_13
# %bb.7:                                # %bb.plain
    cgijlh	%r10, 4, .LBB13_20
# %bb.8:                                # %next.567
    lrv	%r0, 0(%r1)
    cfi	%r0, 1667458597
    jlh	.LBB13_20
# %bb.9:                                # %next.252.i
    llh	%r0, 4(%r1)
    lrvr	%r0, %r0
    risbg	%r10, %r0, 48, 191, 48
    aghi	%r10, -48
    clgijh	%r10, 3, .LBB13_20
# %bb.10:                               # %sparc_fcc.exit
    mghi	%r10, 5
    larl	%r1, sparc_fcc_names@GOT
    alg	%r10, 0(%r1)
    jhe	.LBB13_20
# %bb.11:                               # %next.572
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB13_20
# %bb.12:                               # %next.580
    lgr	%r8, %r2
    lrvg	%r1, 24(%r9)
    j	.LBB13_14
.LBB13_13:
    lgr	%r8, %r2
    lgrl	%r10, sparc_fcc_names@GOT
.LBB13_14:                              # %bb.condition
    lgr	%r2, %r1
    brasl	%r14, asmx_native_label@PLT
    cgije	%r2, 0, .LBB13_20
# %bb.15:                               # %next.587
    llc	%r0, 8(%r8)
    mvi	0(%r11), 0
    mvi	0(%r6), 0
    lghi	%r13, 5
    cije	%r0, 0, .LBB13_20
# %bb.16:                               # %next.587
    lgr	%r9, %r2
    cijlh	%r0, 15, .LBB13_18
# %bb.17:
    lgrl	%r3, sparc_fp_jump@GOT
    j	.LBB13_19
.LBB13_18:                              # %next.599
    lgrl	%r3, sparc_fp_mask@GOT
    stc	%r0, 0(%r12)
    mvi	7(%r12), 0
    mvhhi	5(%r12), 0
    mvhi	1(%r12), 0
    lgr	%r2, %r11
    lgr	%r4, %r12
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sparc_fp_branch@GOT
.LBB13_19:                              # %bb.transfer
    lgr	%r2, %r6
    lgr	%r4, %r12
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
.LBB13_20:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end13:
    .size	asmx_sparc_float_branch, .Lfunc_end13-asmx_sparc_float_branch
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_sparc_float          # -- Begin function asmx_lower_sparc_float
    .p2align	1
    .type	asmx_lower_sparc_float,@function
asmx_lower_sparc_float:                 # @asmx_lower_sparc_float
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
    lgr	%r11, %r4
    lrvg	%r6, 0(%r4)
    lgrl	%r0, sparc_float_operations@GOT
    lghi	%r4, 17
    lgr	%r10, %r5
    lgr	%r13, %r3
    lgr	%r9, %r2
    lgr	%r2, %r6
    lgr	%r3, %r0
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB14_12
# %bb.1:                                # %next.640
    llc	%r8, 16(%r2)
    tmll	%r8, 1
    lghi	%r12, 32
    jne	.LBB14_3
# %bb.2:                                # %next.640
    lghi	%r12, 64
.LBB14_3:                               # %next.640
    lghi	%r0, 4
    cijh	%r8, 1, .LBB14_5
# %bb.4:                                # %next.640
    lghi	%r0, 6
.LBB14_5:                               # %next.640
    cgr	%r10, %r0
    lghi	%r0, 0
    jlh	.LBB14_13
# %bb.6:                                # %next.655
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB14_13
# %bb.7:                                # %next.663
    lrvg	%r1, 8(%r11)
    llh	%r3, 0(%r1)
    lrvr	%r3, %r3
    srl	%r3, 16
    chi	%r3, 26149
    jlh	.LBB14_13
# %bb.8:                                # %next.78.i
    lgr	%r7, %r2
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB14_27
# %bb.9:                                # %next.87.i
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r1, %r4, 48
    rosbg	%r1, %r5, 0, 7, 56
    ogr	%r1, %r3
    tmll	%r8, 1
    je	.LBB14_15
# %bb.10:                               # %bb.single.i
    lghi	%r0, 0
    clgijh	%r1, 31, .LBB14_13
# %bb.11:
    lgrl	%r3, sparc_read_single@GOT
    j	.LBB14_18
.LBB14_12:                              # %bb.compare
    lgr	%r2, %r9
    lgr	%r3, %r13
    lgr	%r4, %r11
    lgr	%r5, %r10
    brasl	%r14, sparc_fp_compare@PLT
    lghi	%r0, 1
    cgije	%r2, 0, .LBB14_14
.LBB14_13:                              # %common.ret
    lgr	%r2, %r0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB14_14:                              # %next.796
    lgr	%r2, %r9
    lgr	%r3, %r13
    lgr	%r4, %r11
    lgr	%r5, %r10
    brasl	%r14, sparc_fp_convert@PLT
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB14_15:                              # %next.93.i
    clgfi	%r1, 63
    ipm	%r2
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r2, 63, 63, 35
    cghi	%r0, 0
    lghi	%r0, 0
    jlh	.LBB14_13
# %bb.16:                               # %next.93.i
    cgije	%r1, -1, .LBB14_13
# %bb.17:
    lgrl	%r3, sparc_read_double@GOT
.LBB14_18:                              # %next.676
    lgrl	%r4, sparc_float_registers@GOT
    sllg	%r1, %r1, 2
    la	%r2, 0(%r4,%r1)
    la	%r0, 4(%r4,%r1)
    lr	%r1, %r2
    srl	%r1, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r10, %r2, 48
    srlg	%r6, %r2, 56
    stc	%r2, 8(%r13)
    srl	%r2, 24
    stc	%r6, 15(%r13)
    stc	%r10, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r2, 11(%r13)
    stc	%r4, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r10, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    lgrl	%r10, sparc_fp_left@GOT
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r1, 17(%r13)
    lgr	%r2, %r9
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lrvg	%r1, 24(%r11)
    cijle	%r8, 1, .LBB14_23
.LBB14_19:                              # %bb.result
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB14_27
# %bb.20:                               # %next.78.i123
    lgr	%r9, %r2
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB14_27
# %bb.21:                               # %next.87.i127
    llgc	%r0, 1(%r13)
    llgc	%r1, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r0, %r0, 8
    llgc	%r3, 3(%r13)
    ogr	%r0, %r1
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r0
    llgc	%r0, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r0, 0, 23, 40
    lr	%r3, %r2
    sllg	%r11, %r4, 48
    rosbg	%r11, %r5, 0, 7, 56
    ogr	%r11, %r3
    tmll	%r8, 1
    lghi	%r0, 0
    je	.LBB14_28
# %bb.22:                               # %bb.single.i164
    lgr	%r2, %r9
    clgijle	%r11, 31, .LBB14_30
    j	.LBB14_13
.LBB14_23:                              # %next.692
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 26149
    jlh	.LBB14_27
# %bb.24:                               # %next.78.i68
    lgr	%r9, %r2
    la	%r2, 2(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB14_27
# %bb.25:                               # %next.87.i72
    llgc	%r1, 1(%r13)
    llgc	%r0, 0(%r13)
    llgc	%r2, 2(%r13)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r13)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r13)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r13)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r13)
    lgb	%r5, 7(%r13)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r4, %r4, 48
    rosbg	%r4, %r5, 0, 7, 56
    ogr	%r4, %r3
    tmll	%r8, 1
    je	.LBB14_33
# %bb.26:                               # %bb.single.i109
    lghi	%r0, 0
    lgr	%r2, %r9
    clgijle	%r4, 31, .LBB14_35
    j	.LBB14_13
.LBB14_27:
    lghi	%r0, 0
    j	.LBB14_13
.LBB14_28:                              # %next.93.i158
    clgfi	%r11, 63
    ipm	%r2
    risbg	%r1, %r1, 63, 191, 0
    rosbg	%r1, %r2, 63, 63, 35
    cgijlh	%r1, 0, .LBB14_13
# %bb.29:                               # %next.93.i158
    lgr	%r2, %r9
    cgije	%r11, -1, .LBB14_13
.LBB14_30:                              # %next.736
    cijh	%r8, 3, .LBB14_39
# %bb.31:                               # %next.741
    cijle	%r8, 1, .LBB14_37
# %bb.32:
    lgrl	%r3, sparc_fp_unary@GOT
    j	.LBB14_38
.LBB14_33:                              # %next.93.i103
    clgfi	%r4, 63
    ipm	%r1
    risbg	%r0, %r0, 63, 191, 0
    rosbg	%r0, %r1, 63, 63, 35
    cghi	%r0, 0
    lghi	%r0, 0
    jlh	.LBB14_13
# %bb.34:                               # %next.93.i103
    lgr	%r2, %r9
    cgije	%r4, -1, .LBB14_13
.LBB14_35:                              # %next.703
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 44
    jlh	.LBB14_13
# %bb.36:                               # %next.711
    lgrl	%r6, sparc_fp_right@GOT
    lgr	%r3, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_sparc_float_read@PLT
    lrvg	%r1, 40(%r11)
    j	.LBB14_19
.LBB14_37:                              # %next.741
    lgrl	%r3, sparc_fp_binary@GOT
.LBB14_38:                              # %next.741
    la	%r0, 8(%r7)
    stc	%r12, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r10, 15(%r13)
    stc	%r12, 14(%r13)
    stc	%r14, 13(%r13)
    lgrl	%r14, sparc_fp_left@GOT
    stc	%r5, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r4, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r0, %r14
    srl	%r0, 8
    lr	%r1, %r14
    srl	%r1, 16
    srlg	%r4, %r14, 32
    srlg	%r5, %r14, 40
    srlg	%r12, %r14, 48
    srlg	%r10, %r14, 56
    stc	%r14, 16(%r13)
    srl	%r14, 24
    stc	%r10, 23(%r13)
    stc	%r12, 22(%r13)
    stc	%r5, 21(%r13)
    lgrl	%r5, sparc_fp_right@GOT
    stc	%r4, 20(%r13)
    stc	%r14, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r1, %r5
    srl	%r1, 16
    srlg	%r4, %r5, 32
    srlg	%r14, %r5, 40
    srlg	%r12, %r5, 48
    srlg	%r10, %r5, 56
    stc	%r5, 24(%r13)
    srl	%r5, 24
    stc	%r10, 31(%r13)
    stc	%r12, 30(%r13)
    stc	%r14, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r5, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r10, sparc_fp_result@GOT
.LBB14_39:                              # %bb.store
    sllg	%r1, %r11, 2
    lgrl	%r4, sparc_float_registers@GOT
    la	%r3, 0(%r4,%r1)
    la	%r0, 4(%r4,%r1)
    lr	%r1, %r3
    srl	%r1, 8
    lr	%r4, %r3
    srl	%r4, 16
    srlg	%r5, %r3, 32
    srlg	%r14, %r3, 40
    srlg	%r12, %r3, 48
    srlg	%r11, %r3, 56
    stc	%r3, 8(%r13)
    srl	%r3, 24
    stc	%r11, 15(%r13)
    stc	%r12, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r3, 11(%r13)
    stc	%r4, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    tmll	%r8, 1
    stc	%r1, 17(%r13)
    je	.LBB14_41
# %bb.40:
    lgrl	%r3, sparc_write_single@GOT
    j	.LBB14_42
.LBB14_41:                              # %bb.store
    lgrl	%r3, sparc_write_double@GOT
.LBB14_42:                              # %bb.store
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lghi	%r0, 1
    j	.LBB14_13
.Lfunc_end14:
    .size	asmx_lower_sparc_float, .Lfunc_end14-asmx_lower_sparc_float
    .cfi_endproc
                                        # -- End function
    .type	sparc_float_registers,@object   # @sparc_float_registers
    .section	.rodata,"a",@progbits
    .globl	sparc_float_registers
sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"
    .size	sparc_float_registers, 256

    .type	sparc_float_arguments,@object   # @sparc_float_arguments
    .globl	sparc_float_arguments
sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"
    .size	sparc_float_arguments, 66

    .type	sparc_float_call_arguments,@object # @sparc_float_call_arguments
    .globl	sparc_float_call_arguments
sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"
    .size	sparc_float_call_arguments, 72

    .type	sparc_float_operations,@object  # @sparc_float_operations
    .globl	sparc_float_operations
sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"
    .size	sparc_float_operations, 273

    .type	sparc_fp_left,@object           # @sparc_fp_left
    .globl	sparc_fp_left
sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"
    .size	sparc_fp_left, 21

    .type	sparc_fp_right,@object          # @sparc_fp_right
    .globl	sparc_fp_right
sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"
    .size	sparc_fp_right, 22

    .type	sparc_fp_result,@object         # @sparc_fp_result
    .globl	sparc_fp_result
sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"
    .size	sparc_fp_result, 23

    .type	sparc_read_single,@object       # @sparc_read_single
    .globl	sparc_read_single
sparc_read_single:
    .asciz	"    mov32 #s, #b\n"
    .size	sparc_read_single, 18

    .type	sparc_read_double,@object       # @sparc_read_double
    .globl	sparc_read_double
sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"
    .size	sparc_read_double, 38

    .type	sparc_write_single,@object      # @sparc_write_single
    .globl	sparc_write_single
sparc_write_single:
    .asciz	"    mov32 #b, #s\n"
    .size	sparc_write_single, 18

    .type	sparc_write_double,@object      # @sparc_write_double
    .globl	sparc_write_double
sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"
    .size	sparc_write_double, 38

    .type	sparc_fp_binary,@object         # @sparc_fp_binary
    .globl	sparc_fp_binary
sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"
    .size	sparc_fp_binary, 43

    .type	sparc_fp_unary,@object          # @sparc_fp_unary
    .globl	sparc_fp_unary
sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"
    .size	sparc_fp_unary, 39

    .type	sparc_fp_return,@object         # @sparc_fp_return
    .globl	sparc_fp_return
sparc_fp_return:
    .asciz	"    ret #s\n"
    .size	sparc_fp_return, 12

    .type	sparc_fp_conversions,@object    # @sparc_fp_conversions
    .globl	sparc_fp_conversions
sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "
    .size	sparc_fp_conversions, 211

    .type	sparc_fp_signed_word,@object    # @sparc_fp_signed_word
    .globl	sparc_fp_signed_word
sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"
    .size	sparc_fp_signed_word, 19

    .type	sparc_fp_kill,@object           # @sparc_fp_kill
    .globl	sparc_fp_kill
sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	sparc_fp_kill, 19

    .type	sparc_fcc_names,@object         # @sparc_fcc_names
    .globl	sparc_fcc_names
sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"
    .size	sparc_fcc_names, 20

    .type	sparc_fcc_clobbers,@object      # @sparc_fcc_clobbers
    .globl	sparc_fcc_clobbers
sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"
    .size	sparc_fcc_clobbers, 81

    .type	sparc_fp_compares,@object       # @sparc_fp_compares
    .globl	sparc_fp_compares
sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"
    .size	sparc_fp_compares, 37

    .type	sparc_fp_branches,@object       # @sparc_fp_branches
    .globl	sparc_fp_branches
sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"
    .size	sparc_fp_branches, 145

    .type	sparc_fp_predicates,@object     # @sparc_fp_predicates
    .globl	sparc_fp_predicates
sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"
    .size	sparc_fp_predicates, 374

    .type	sparc_fp_mask,@object           # @sparc_fp_mask
    .globl	sparc_fp_mask
sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"
    .size	sparc_fp_mask, 145

    .type	sparc_fp_branch,@object         # @sparc_fp_branch
    .globl	sparc_fp_branch
sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"
    .size	sparc_fp_branch, 41

    .type	sparc_fp_jump,@object           # @sparc_fp_jump
    .globl	sparc_fp_jump
sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_fp_jump, 20

    .type	sparc_fp_taken,@object          # @sparc_fp_taken
    .globl	sparc_fp_taken
sparc_fp_taken:
    .asciz	"pt"
    .size	sparc_fp_taken, 3

    .type	sparc_fp_not_taken,@object      # @sparc_fp_not_taken
    .globl	sparc_fp_not_taken
sparc_fp_not_taken:
    .asciz	"pn"
    .size	sparc_fp_not_taken, 3

    .section	".note.GNU-stack","",@progbits
