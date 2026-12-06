    .file	"<stdin>"
    .text
    .globl	asmx_elf_word                   # -- Begin function asmx_elf_word
    .p2align	1
    .type	asmx_elf_word,@function
asmx_elf_word:                          # @asmx_elf_word
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    lgr	%r1, %r2
    agr	%r1, %r3
    lay	%r14, -1(%r4)
    cgije	%r5, 0, .LBB0_2
# %bb.1:                                # %entry
    lghi	%r14, 0
.LBB0_2:                                # %entry
    llgc	%r2, 0(%r14,%r1)
    clgijl	%r4, 2, .LBB0_11
# %bb.3:                                # %next.27.preheader
    lghi	%r3, -1
    cgije	%r5, 0, .LBB0_5
# %bb.4:                                # %next.27.preheader
    lghi	%r3, 1
.LBB0_5:                                # %next.27.preheader
    lay	%r5, -1(%r4)
    lay	%r4, -2(%r4)
    risbg	%r0, %r5, 62, 191, 0
    la	%r1, 0(%r14,%r1)
    clgijl	%r4, 3, .LBB0_9
# %bb.6:                                # %next.27.preheader.new
    nill	%r5, 65532
    sllg	%r4, %r3, 2
    lgr	%r14, %r3
    mghi	%r14, 3
    sllg	%r13, %r3, 1
.LBB0_7:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r12, 0(%r3,%r1)
    sllg	%r2, %r2, 16
    rosbg	%r2, %r12, 0, 55, 8
    ic	%r2, 0(%r1,%r13)
    llgc	%r12, 0(%r1,%r14)
    la	%r11, 0(%r3,%r1)
    sllg	%r2, %r2, 16
    rosbg	%r2, %r12, 0, 55, 8
    ic	%r2, 0(%r1,%r4)
    la	%r1, 0(%r3,%r11)
    agr	%r1, %r3
    agr	%r1, %r3
    aghi	%r5, -4
    jne	.LBB0_7
# %bb.8:                                # %bb.result.loopexit.unr-lcssa
    cgije	%r0, 0, .LBB0_11
.LBB0_9:                                # %next.27.epil.preheader
    agr	%r1, %r3
.LBB0_10:                               # %next.27.epil
                                        # =>This Inner Loop Header: Depth=1
    sllg	%r2, %r2, 8
    ic	%r2, 0(%r1)
    agr	%r1, %r3
    brctg	%r0, .LBB0_10
.LBB0_11:                               # %bb.result
    lmg	%r11, %r15, 88(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_elf_word, .Lfunc_end0-asmx_elf_word
                                        # -- End function
    .globl	asmx_elf_header                 # -- Begin function asmx_elf_header
    .p2align	1
    .type	asmx_elf_header,@function
asmx_elf_header:                        # @asmx_elf_header
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -184
    lgr	%r1, %r2
    lghi	%r2, 0
    clgijl	%r3, 52, .LBB1_25
# %bb.1:                                # %next.42
    lrv	%r0, 0(%r1)
    cfi	%r0, 1179403647
    jlh	.LBB1_25
# %bb.2:                                # %next.48
    lb	%r0, 5(%r1)
    lr	%r5, %r0
    ahi	%r5, -3
    llcr	%r5, %r5
    chi	%r5, 254
    jl	.LBB1_25
# %bb.3:                                # %next.58
    cli	6(%r1), 1
    jlh	.LBB1_25
# %bb.4:                                # %next.66
    llcr	%r10, %r0
    chi	%r10, 2
    ipm	%r14
    lghi	%r5, -1
    jlh	.LBB1_6
# %bb.5:                                # %next.66
    lghi	%r5, 1
.LBB1_6:                                # %next.66
    afi	%r14, 1879048192
    risbg	%r11, %r14, 63, 191, 33
    llgc	%r13, 16(%r11,%r1)
    la	%r14, 0(%r11,%r1)
    sllg	%r13, %r13, 8
    ic	%r13, 16(%r5,%r14)
    cgijlh	%r13, 1, .LBB1_25
# %bb.7:                                # %next.77
    lb	%r12, 4(%r1)
    lb	%r13, 18(%r11,%r1)
    lb	%r14, 18(%r5,%r14)
    llcr	%r9, %r12
    cije	%r9, 2, .LBB1_13
# %bb.8:                                # %next.77
    cijlh	%r9, 1, .LBB1_25
# %bb.9:                                # %next.92
    llgc	%r9, 46(%r11,%r1)
    la	%r8, 0(%r11,%r1)
    sllg	%r9, %r9, 8
    ic	%r9, 46(%r5,%r8)
    cgijlh	%r9, 40, .LBB1_25
# %bb.10:                               # %next.117
    chi	%r10, 2
    lghi	%r10, 3
    jlh	.LBB1_12
# %bb.11:                               # %next.117
    lghi	%r10, 0
.LBB1_12:                               # %next.117
    llgc	%r9, 32(%r10,%r1)
    la	%r8, 0(%r10,%r1)
    llgc	%r7, 32(%r5,%r8)
    sllg	%r9, %r9, 16
    la	%r8, 32(%r5,%r8)
    rosbg	%r9, %r7, 0, 55, 8
    ic	%r9, 0(%r5,%r8)
    la	%r8, 0(%r5,%r8)
    sllg	%r9, %r9, 8
    ic	%r9, 0(%r5,%r8)
    la	%r10, 36(%r10,%r1)
    stg	%r10, 168(%r15)                 # 8-byte Spill
    lghi	%r8, 40
    lghi	%r7, 50
    lghi	%r6, 48
    j	.LBB1_20
.LBB1_13:                               # %bb.elf64
    clgijl	%r3, 64, .LBB1_25
# %bb.14:                               # %next.135
    llgc	%r9, 58(%r11,%r1)
    la	%r8, 0(%r11,%r1)
    sllg	%r9, %r9, 8
    ic	%r9, 58(%r5,%r8)
    cgijlh	%r9, 64, .LBB1_25
# %bb.15:                               # %next.160
    chi	%r10, 2
    lghi	%r10, 7
    jlh	.LBB1_17
# %bb.16:                               # %next.160
    lghi	%r10, 0
.LBB1_17:                               # %next.160
    llgc	%r9, 40(%r10,%r1)
    la	%r10, 0(%r10,%r1)
    llgc	%r7, 40(%r5,%r10)
    sllg	%r9, %r9, 16
    la	%r8, 40(%r5,%r10)
    lghi	%r10, 3
    jlh	.LBB1_19
# %bb.18:                               # %next.160
    lghi	%r10, 0
.LBB1_19:                               # %next.160
    rosbg	%r9, %r7, 0, 55, 8
    ic	%r9, 0(%r5,%r8)
    la	%r8, 0(%r5,%r8)
    llgc	%r7, 0(%r5,%r8)
    sllg	%r9, %r9, 16
    la	%r8, 0(%r5,%r8)
    rosbg	%r9, %r7, 0, 55, 8
    ic	%r9, 0(%r5,%r8)
    la	%r8, 0(%r5,%r8)
    llgc	%r7, 0(%r5,%r8)
    sllg	%r9, %r9, 16
    la	%r8, 0(%r5,%r8)
    rosbg	%r9, %r7, 0, 55, 8
    ic	%r9, 0(%r5,%r8)
    la	%r8, 0(%r5,%r8)
    sllg	%r9, %r9, 8
    ic	%r9, 0(%r5,%r8)
    la	%r10, 48(%r10,%r1)
    stg	%r10, 168(%r15)                 # 8-byte Spill
    lghi	%r8, 64
    lghi	%r7, 62
    lghi	%r6, 60
.LBB1_20:                               # %bb.validate
    agr	%r7, %r1
    la	%r10, 0(%r11,%r7)
    lb	%r10, 0(%r5,%r10)
    lb	%r7, 0(%r11,%r7)
    stg	%r10, 176(%r15)                 # 8-byte Spill
    llgcr	%r10, %r10
    rosbg	%r10, %r7, 48, 55, 8
    cgije	%r10, 0, .LBB1_25
# %bb.21:                               # %bb.validate
    agr	%r1, %r6
    la	%r6, 0(%r11,%r1)
    lb	%r6, 0(%r5,%r6)
    lb	%r1, 0(%r11,%r1)
    llgcr	%r11, %r6
    rosbg	%r11, %r1, 48, 55, 8
    cgrjhe	%r10, %r11, .LBB1_25
# %bb.22:                               # %bb.validate
    clgrjl	%r3, %r9, .LBB1_25
# %bb.23:                               # %next.186
    msgr	%r11, %r8
    sgr	%r3, %r9
    clgrjh	%r11, %r3, .LBB1_25
# %bb.24:                               # %next.197
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lb	%r3, 0(%r2)
    st	%r3, 164(%r15)                  # 4-byte Spill
    la	%r11, 0(%r5,%r2)
    lb	%r3, 0(%r5,%r2)
    la	%r10, 0(%r5,%r11)
    lb	%r11, 0(%r5,%r11)
    lb	%r5, 0(%r5,%r10)
    stc	%r12, 0(%r4)
    mvi	7(%r4), 0
    mvhhi	5(%r4), 0
    mvhi	1(%r4), 0
    stc	%r0, 8(%r4)
    mvghi	9(%r4), 1
    mvi	23(%r4), 0
    mvhhi	21(%r4), 0
    mvhi	17(%r4), 0
    stc	%r13, 25(%r4)
    stc	%r14, 24(%r4)
    mvhhi	30(%r4), 0
    mvhi	26(%r4), 0
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r14, %r9
    srl	%r14, 16
    srlg	%r13, %r9, 32
    srlg	%r12, %r9, 40
    srlg	%r10, %r9, 48
    srlg	%r2, %r9, 56
    stc	%r9, 32(%r4)
    srl	%r9, 24
    stc	%r2, 39(%r4)
    stc	%r10, 38(%r4)
    stc	%r12, 37(%r4)
    stc	%r13, 36(%r4)
    stc	%r9, 35(%r4)
    stc	%r14, 34(%r4)
    stc	%r0, 33(%r4)
    l	%r0, 164(%r15)                  # 4-byte Reload
    stc	%r0, 43(%r4)
    stc	%r3, 42(%r4)
    stc	%r11, 41(%r4)
    stc	%r5, 40(%r4)
    mvhi	44(%r4), 0
    stc	%r8, 48(%r4)
    mvi	55(%r4), 0
    mvhhi	53(%r4), 0
    mvhi	49(%r4), 0
    stc	%r1, 57(%r4)
    stc	%r6, 56(%r4)
    mvhhi	62(%r4), 0
    mvhi	58(%r4), 0
    stc	%r7, 65(%r4)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stc	%r0, 64(%r4)
    mvhhi	70(%r4), 0
    mvhi	66(%r4), 0
    lghi	%r2, 1
.LBB1_25:                               # %common.ret
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_elf_header, .Lfunc_end1-asmx_elf_header
                                        # -- End function
    .globl	asmx_elf_section                # -- Begin function asmx_elf_section
    .p2align	1
    .type	asmx_elf_section,@function
asmx_elf_section:                       # @asmx_elf_section
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -360
    lrvg	%r0, 56(%r4)
    stg	%r6, 320(%r15)                  # 8-byte Spill
    clgrjhe	%r5, %r0, .LBB2_47
# %bb.1:                                # %next.238
    stg	%r3, 248(%r15)                  # 8-byte Spill
    lrvg	%r0, 48(%r4)
    msgr	%r0, %r5
    lrvg	%r3, 0(%r4)
    lrvg	%r1, 32(%r4)
    stg	%r0, 288(%r15)                  # 8-byte Spill
    lgr	%r11, %r0
    lrvg	%r0, 8(%r4)
    agr	%r11, %r2
    stg	%r3, 168(%r15)                  # 8-byte Spill
    lghi	%r6, 8
    cgije	%r3, 2, .LBB2_3
# %bb.2:                                # %next.238
    lghi	%r6, 4
.LBB2_3:                                # %next.238
    stg	%r1, 280(%r15)                  # 8-byte Spill
    agr	%r11, %r1
    cghi	%r0, 2
    lghi	%r3, 0
    lghi	%r7, 0
    je	.LBB2_5
# %bb.4:                                # %next.238
    lghi	%r7, 3
.LBB2_5:                                # %next.238
    stg	%r2, 312(%r15)                  # 8-byte Spill
    lghi	%r1, 1
    je	.LBB2_7
# %bb.6:                                # %next.238
    lghi	%r1, -1
.LBB2_7:                                # %next.238
    la	%r4, 0(%r11,%r7)
    la	%r2, 0(%r1,%r4)
    la	%r4, 4(%r1,%r4)
    je	.LBB2_9
# %bb.8:                                # %next.238
    lay	%r3, -1(%r6)
.LBB2_9:                                # %next.238
    lgr	%r13, %r2
    la	%r12, 0(%r1,%r2)
    lgr	%r5, %r4
    la	%r2, 0(%r1,%r4)
    la	%r14, 8(%r3,%r11)
    stg	%r3, 328(%r15)                  # 8-byte Spill
    stg	%r11, 240(%r15)                 # 8-byte Spill
    llgc	%r3, 8(%r3,%r11)
    lay	%r4, -2(%r6)
    lay	%r0, -2(%r6)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lgr	%r11, %r1
    mghi	%r11, 3
    stg	%r11, 352(%r15)                 # 8-byte Spill
    cgije	%r4, 2, .LBB2_12
# %bb.10:                               # %next.238.new
    sllg	%r11, %r1, 2
    sllg	%r10, %r1, 1
    lgr	%r9, %r6
    aghi	%r9, -4
    lg	%r4, 352(%r15)                  # 8-byte Reload
.LBB2_11:                               # %next.27.i89
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r1,%r14)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    ic	%r3, 0(%r14,%r10)
    llgc	%r0, 0(%r14,%r4)
    la	%r8, 0(%r1,%r14)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    ic	%r3, 0(%r14,%r11)
    la	%r14, 0(%r1,%r8)
    agr	%r14, %r1
    agr	%r14, %r1
    aghi	%r9, -4
    jne	.LBB2_11
.LBB2_12:                               # %next.27.i89.epil.preheader
    lg	%r9, 240(%r15)                  # 8-byte Reload
    lb	%r0, 0(%r9,%r7)
    st	%r0, 188(%r15)                  # 4-byte Spill
    la	%r11, 0(%r9,%r7)
    lb	%r0, 0(%r1,%r11)
    st	%r0, 184(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r1,%r13)
    st	%r0, 180(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r1,%r12)
    st	%r0, 176(%r15)                  # 4-byte Spill
    llgc	%r0, 4(%r9,%r7)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    la	%r4, 0(%r9,%r7)
    stg	%r4, 224(%r15)                  # 8-byte Spill
    lb	%r0, 4(%r1,%r11)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    lb	%r0, 0(%r1,%r5)
    stg	%r0, 272(%r15)                  # 8-byte Spill
    lb	%r0, 0(%r1,%r2)
    stg	%r0, 304(%r15)                  # 8-byte Spill
    la	%r4, 4(%r9,%r7)
    stg	%r4, 232(%r15)                  # 8-byte Spill
    agr	%r14, %r1
    lghi	%r0, 3
.LBB2_13:                               # %next.27.i89.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r4, 0(%r14)
    lgr	%r13, %r3
    sllg	%r5, %r3, 8
    lgr	%r3, %r5
    rosbg	%r3, %r4, 56, 63, 0
    agr	%r14, %r1
    brctg	%r0, .LBB2_13
# %bb.14:                               # %asmx_elf_word.exit102.epilog-lcssa
    stg	%r13, 192(%r15)                 # 8-byte Spill
    stg	%r4, 200(%r15)                  # 8-byte Spill
    la	%r4, 8(%r9,%r6)
    lg	%r8, 328(%r15)                  # 8-byte Reload
    llgc	%r3, 0(%r8,%r4)
    lay	%r0, -2(%r6)
    cghi	%r0, 2
    la	%r14, 0(%r8,%r4)
    lg	%r0, 312(%r15)                  # 8-byte Reload
    je	.LBB2_18
# %bb.15:                               # %asmx_elf_word.exit102.new
    lgr	%r11, %r8
    ag	%r11, 280(%r15)                 # 8-byte Folded Reload
    agr	%r11, %r0
    ag	%r11, 288(%r15)                 # 8-byte Folded Reload
    lghi	%r9, -8
    sgr	%r9, %r11
    sllg	%r4, %r1, 2
    la	%r14, 8(%r4,%r11)
    lg	%r13, 352(%r15)                 # 8-byte Reload
    la	%r13, 8(%r13,%r11)
    sllg	%r12, %r1, 1
    la	%r12, 8(%r12,%r11)
    la	%r11, 8(%r1,%r11)
    lghi	%r10, 4
.LBB2_16:                               # %next.27.i113
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r11,%r6)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    ic	%r3, 0(%r12,%r6)
    llgc	%r0, 0(%r13,%r6)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    ic	%r3, 0(%r14,%r6)
    sgr	%r9, %r4
    la	%r14, 0(%r4,%r14)
    la	%r13, 0(%r4,%r13)
    la	%r12, 0(%r4,%r12)
    la	%r10, 4(%r10)
    la	%r11, 0(%r4,%r11)
    cgrjlh	%r6, %r10, .LBB2_16
# %bb.17:                               # %next.27.i113.epil.preheader.loopexit
    lgr	%r14, %r6
    sgr	%r14, %r9
    lg	%r9, 240(%r15)                  # 8-byte Reload
.LBB2_18:                               # %next.27.i113.epil.preheader
    la	%r4, 8(%r6)
    agr	%r14, %r1
    lghi	%r2, 3
.LBB2_19:                               # %next.27.i113.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r10, 0(%r14)
    lgr	%r11, %r3
    sllg	%r7, %r3, 8
    lgr	%r3, %r7
    rosbg	%r3, %r10, 56, 63, 0
    agr	%r14, %r1
    brctg	%r2, .LBB2_19
# %bb.20:                               # %asmx_elf_word.exit126.epilog-lcssa
    agr	%r4, %r6
    stg	%r4, 344(%r15)                  # 8-byte Spill
    lgr	%r2, %r4
    agr	%r2, %r9
    llgc	%r9, 0(%r8,%r2)
    lay	%r0, -2(%r6)
    la	%r3, 0(%r8,%r2)
    cgije	%r0, 2, .LBB2_23
# %bb.21:                               # %asmx_elf_word.exit126.new
    sllg	%r2, %r1, 2
    sllg	%r14, %r1, 1
    lgr	%r13, %r6
    aghi	%r13, -4
    lg	%r4, 352(%r15)                  # 8-byte Reload
.LBB2_22:                               # %next.27.i137
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r1,%r3)
    sllg	%r12, %r9, 16
    rosbg	%r12, %r0, 0, 55, 8
    ic	%r12, 0(%r3,%r14)
    llgc	%r0, 0(%r3,%r4)
    la	%r8, 0(%r1,%r3)
    sllg	%r9, %r12, 16
    rosbg	%r9, %r0, 0, 55, 8
    ic	%r9, 0(%r3,%r2)
    la	%r3, 0(%r1,%r8)
    agr	%r3, %r1
    agr	%r3, %r1
    aghi	%r13, -4
    jne	.LBB2_22
.LBB2_23:                               # %next.27.i137.epil.preheader
    agr	%r3, %r1
    lghi	%r2, 3
.LBB2_24:                               # %next.27.i137.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r13, 0(%r3)
    lgr	%r14, %r9
    sllg	%r8, %r9, 8
    lgr	%r9, %r8
    rosbg	%r9, %r13, 56, 63, 0
    agr	%r3, %r1
    brctg	%r2, .LBB2_24
# %bb.25:                               # %asmx_elf_word.exit150.epilog-lcssa
    lgr	%r2, %r6
    ag	%r2, 240(%r15)                  # 8-byte Folded Reload
    stg	%r2, 264(%r15)                  # 8-byte Spill
    lg	%r4, 344(%r15)                  # 8-byte Reload
    agr	%r4, %r2
    lg	%r2, 328(%r15)                  # 8-byte Reload
    llgc	%r3, 0(%r2,%r4)
    lay	%r0, -2(%r6)
    la	%r2, 0(%r2,%r4)
    stg	%r6, 296(%r15)                  # 8-byte Spill
    cgije	%r0, 2, .LBB2_28
# %bb.26:                               # %asmx_elf_word.exit150.new
    sllg	%r4, %r1, 2
    stg	%r4, 344(%r15)                  # 8-byte Spill
    sllg	%r4, %r1, 1
    stg	%r4, 336(%r15)                  # 8-byte Spill
    aghi	%r6, -4
    lg	%r12, 344(%r15)                 # 8-byte Reload
.LBB2_27:                               # %next.27.i161
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r1,%r2)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    lg	%r4, 336(%r15)                  # 8-byte Reload
    ic	%r3, 0(%r2,%r4)
    lg	%r4, 352(%r15)                  # 8-byte Reload
    llgc	%r0, 0(%r2,%r4)
    la	%r4, 0(%r1,%r2)
    sllg	%r3, %r3, 16
    rosbg	%r3, %r0, 0, 55, 8
    ic	%r3, 0(%r2,%r12)
    la	%r2, 0(%r1,%r4)
    agr	%r2, %r1
    agr	%r2, %r1
    aghi	%r6, -4
    jne	.LBB2_27
.LBB2_28:                               # %next.27.i161.epil.preheader
    agr	%r2, %r1
    lghi	%r0, 3
.LBB2_29:                               # %next.27.i161.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r4, 0(%r2)
    lgr	%r12, %r3
    sllg	%r6, %r3, 8
    lgr	%r3, %r6
    rosbg	%r3, %r4, 56, 63, 0
    agr	%r2, %r1
    brctg	%r0, .LBB2_29
# %bb.30:                               # %asmx_elf_word.exit174.epilog-lcssa
    stg	%r1, 336(%r15)                  # 8-byte Spill
    lg	%r0, 208(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 24
    cghsi	168(%r15), 2                    # 8-byte Folded Reload
    lghi	%r2, 40
    je	.LBB2_32
# %bb.31:                               # %asmx_elf_word.exit174.epilog-lcssa
    lghi	%r2, 24
.LBB2_32:                               # %asmx_elf_word.exit174.epilog-lcssa
    stg	%r2, 256(%r15)                  # 8-byte Spill
    lg	%r1, 320(%r15)                  # 8-byte Reload
    l	%r2, 188(%r15)                  # 4-byte Reload
    stc	%r2, 3(%r1)
    l	%r2, 184(%r15)                  # 4-byte Reload
    stc	%r2, 2(%r1)
    l	%r2, 180(%r15)                  # 4-byte Reload
    stc	%r2, 1(%r1)
    l	%r2, 176(%r15)                  # 4-byte Reload
    stc	%r2, 0(%r1)
    lg	%r2, 272(%r15)                  # 8-byte Reload
    rosbg	%r0, %r2, 48, 55, 8
    stg	%r0, 344(%r15)                  # 8-byte Spill
    mvhi	4(%r1), 0
    stc	%r2, 9(%r1)
    lg	%r0, 208(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r1)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r1)
    lg	%r0, 304(%r15)                  # 8-byte Reload
    stc	%r0, 8(%r1)
    mvhi	12(%r1), 0
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 17(%r1)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 16(%r1)
    srlg	%r0, %r5, 56
    stc	%r0, 23(%r1)
    srlg	%r0, %r5, 48
    stc	%r0, 22(%r1)
    srlg	%r0, %r5, 40
    stc	%r0, 21(%r1)
    srlg	%r0, %r5, 32
    stc	%r0, 20(%r1)
    lr	%r0, %r5
    lr	%r2, %r5
    srl	%r2, 24
    stc	%r2, 19(%r1)
    srl	%r0, 16
    stc	%r0, 18(%r1)
    stc	%r11, 25(%r1)
    stc	%r10, 24(%r1)
    srlg	%r0, %r7, 56
    stc	%r0, 31(%r1)
    srlg	%r0, %r7, 48
    stc	%r0, 30(%r1)
    srlg	%r0, %r7, 40
    stc	%r0, 29(%r1)
    srlg	%r0, %r7, 32
    stc	%r0, 28(%r1)
    lr	%r0, %r7
    lr	%r2, %r7
    srl	%r2, 24
    stc	%r2, 27(%r1)
    srl	%r0, 16
    stc	%r0, 26(%r1)
    stc	%r14, 33(%r1)
    lr	%r0, %r8
    srl	%r0, 16
    lr	%r2, %r8
    srl	%r2, 24
    stc	%r13, 32(%r1)
    srlg	%r5, %r8, 56
    stc	%r5, 39(%r1)
    srlg	%r5, %r8, 48
    stc	%r5, 38(%r1)
    srlg	%r5, %r8, 32
    srlg	%r14, %r8, 40
    stc	%r14, 37(%r1)
    stc	%r5, 36(%r1)
    stc	%r2, 35(%r1)
    stc	%r0, 34(%r1)
    lr	%r0, %r6
    srl	%r0, 16
    lr	%r2, %r6
    srl	%r2, 24
    srlg	%r5, %r6, 32
    srlg	%r14, %r6, 40
    stc	%r4, 40(%r1)
    srlg	%r4, %r6, 48
    srlg	%r13, %r6, 56
    stc	%r12, 41(%r1)
    stc	%r13, 47(%r1)
    stc	%r4, 46(%r1)
    stc	%r14, 45(%r1)
    stc	%r5, 44(%r1)
    stc	%r2, 43(%r1)
    stc	%r0, 42(%r1)
    lg	%r1, 224(%r15)                  # 8-byte Reload
    lg	%r4, 256(%r15)                  # 8-byte Reload
    la	%r2, 0(%r4,%r1)
    lg	%r1, 336(%r15)                  # 8-byte Reload
    stg	%r2, 168(%r15)                  # 8-byte Spill
    la	%r5, 0(%r1,%r2)
    la	%r2, 0(%r1,%r5)
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lg	%r2, 232(%r15)                  # 8-byte Reload
    agr	%r2, %r4
    stg	%r2, 232(%r15)                  # 8-byte Spill
    la	%r13, 0(%r1,%r2)
    lg	%r2, 240(%r15)                  # 8-byte Reload
    lgr	%r14, %r4
    la	%r12, 8(%r2,%r4)
    lg	%r11, 328(%r15)                 # 8-byte Reload
    llgc	%r4, 0(%r11,%r12)
    la	%r6, 0(%r1,%r13)
    cghsi	160(%r15), 2                    # 8-byte Folded Reload
    la	%r12, 0(%r11,%r12)
    je	.LBB2_35
# %bb.33:                               # %asmx_elf_word.exit174.new
    sllg	%r11, %r1, 2
    sllg	%r10, %r1, 1
    lg	%r8, 296(%r15)                  # 8-byte Reload
    aghi	%r8, -4
    lg	%r2, 352(%r15)                  # 8-byte Reload
.LBB2_34:                               # %next.27.i231
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r1,%r12)
    sllg	%r4, %r4, 16
    rosbg	%r4, %r0, 0, 55, 8
    ic	%r4, 0(%r12,%r10)
    llgc	%r0, 0(%r12,%r2)
    la	%r7, 0(%r1,%r12)
    sllg	%r4, %r4, 16
    rosbg	%r4, %r0, 0, 55, 8
    ic	%r4, 0(%r12,%r11)
    la	%r12, 0(%r1,%r7)
    agr	%r12, %r1
    agr	%r12, %r1
    aghi	%r8, -4
    jne	.LBB2_34
.LBB2_35:                               # %next.27.i231.epil.preheader
    lg	%r0, 216(%r15)                  # 8-byte Reload
    lg	%r2, 344(%r15)                  # 8-byte Reload
    rosbg	%r2, %r0, 40, 47, 16
    stg	%r2, 344(%r15)                  # 8-byte Spill
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lgr	%r8, %r14
    lb	%r0, 0(%r14,%r2)
    st	%r0, 208(%r15)                  # 4-byte Spill
    lg	%r14, 168(%r15)                 # 8-byte Reload
    lb	%r0, 0(%r1,%r14)
    st	%r0, 168(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r1,%r5)
    st	%r0, 200(%r15)                  # 4-byte Spill
    lg	%r5, 192(%r15)                  # 8-byte Reload
    lb	%r0, 0(%r1,%r5)
    st	%r0, 192(%r15)                  # 4-byte Spill
    lb	%r0, 4(%r8,%r2)
    st	%r0, 240(%r15)                  # 4-byte Spill
    lg	%r2, 232(%r15)                  # 8-byte Reload
    lb	%r0, 0(%r1,%r2)
    st	%r0, 232(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r1,%r13)
    st	%r0, 224(%r15)                  # 4-byte Spill
    lb	%r0, 0(%r1,%r6)
    st	%r0, 216(%r15)                  # 4-byte Spill
    la	%r5, 8(%r8)
    agr	%r12, %r1
    lghi	%r14, 3
.LBB2_36:                               # %next.27.i231.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r13, 0(%r12)
    lgr	%r0, %r4
    sllg	%r2, %r4, 8
    lgr	%r4, %r2
    rosbg	%r4, %r13, 56, 63, 0
    agr	%r12, %r1
    brctg	%r14, .LBB2_36
# %bb.37:                               # %asmx_elf_word.exit244.epilog-lcssa
    lg	%r1, 264(%r15)                  # 8-byte Reload
    agr	%r1, %r5
    lg	%r10, 328(%r15)                 # 8-byte Reload
    llgc	%r4, 0(%r10,%r1)
    cghsi	160(%r15), 2                    # 8-byte Folded Reload
    la	%r14, 0(%r10,%r1)
    lg	%r1, 312(%r15)                  # 8-byte Reload
    lg	%r11, 352(%r15)                 # 8-byte Reload
    je	.LBB2_41
# %bb.38:                               # %asmx_elf_word.exit244.new
    agr	%r10, %r8
    ag	%r10, 280(%r15)                 # 8-byte Folded Reload
    agr	%r10, %r1
    ag	%r10, 288(%r15)                 # 8-byte Folded Reload
    lghi	%r5, -8
    sgr	%r5, %r10
    lg	%r1, 336(%r15)                  # 8-byte Reload
    sllg	%r12, %r1, 2
    la	%r6, 8(%r12,%r10)
    la	%r14, 8(%r11,%r10)
    sllg	%r11, %r1, 1
    la	%r11, 8(%r11,%r10)
    la	%r10, 8(%r1,%r10)
    lghi	%r8, 4
    lg	%r1, 296(%r15)                  # 8-byte Reload
.LBB2_39:                               # %next.27.i255
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r7, 0(%r10,%r1)
    sllg	%r4, %r4, 16
    rosbg	%r4, %r7, 0, 55, 8
    ic	%r4, 0(%r11,%r1)
    llgc	%r7, 0(%r14,%r1)
    sllg	%r4, %r4, 16
    rosbg	%r4, %r7, 0, 55, 8
    ic	%r4, 0(%r6,%r1)
    sgr	%r5, %r12
    la	%r6, 0(%r12,%r6)
    la	%r14, 0(%r12,%r14)
    la	%r11, 0(%r12,%r11)
    la	%r8, 4(%r8)
    la	%r10, 0(%r12,%r10)
    cgrjlh	%r1, %r8, .LBB2_39
# %bb.40:                               # %next.27.i255.epil.preheader.loopexit
    sgr	%r1, %r5
    lgr	%r14, %r1
.LBB2_41:                               # %next.27.i255.epil.preheader
    lg	%r1, 336(%r15)                  # 8-byte Reload
    agr	%r14, %r1
    lghi	%r11, 3
.LBB2_42:                               # %next.27.i255.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r6, 0(%r14)
    lgr	%r12, %r4
    sllg	%r5, %r4, 8
    lgr	%r4, %r5
    rosbg	%r4, %r6, 56, 63, 0
    agr	%r14, %r1
    brctg	%r11, .LBB2_42
# %bb.43:                               # %asmx_elf_word.exit268.epilog-lcssa
    lg	%r1, 304(%r15)                  # 8-byte Reload
    lg	%r7, 344(%r15)                  # 8-byte Reload
    rosbg	%r7, %r1, 56, 63, 0
    lg	%r8, 320(%r15)                  # 8-byte Reload
    l	%r1, 208(%r15)                  # 4-byte Reload
    stc	%r1, 51(%r8)
    l	%r1, 168(%r15)                  # 4-byte Reload
    stc	%r1, 50(%r8)
    l	%r1, 200(%r15)                  # 4-byte Reload
    stc	%r1, 49(%r8)
    l	%r1, 192(%r15)                  # 4-byte Reload
    stc	%r1, 48(%r8)
    mvhi	52(%r8), 0
    l	%r1, 240(%r15)                  # 4-byte Reload
    stc	%r1, 59(%r8)
    l	%r1, 232(%r15)                  # 4-byte Reload
    stc	%r1, 58(%r8)
    l	%r1, 224(%r15)                  # 4-byte Reload
    stc	%r1, 57(%r8)
    l	%r1, 216(%r15)                  # 4-byte Reload
    stc	%r1, 56(%r8)
    mvhi	60(%r8), 0
    lr	%r1, %r2
    srl	%r1, 16
    lr	%r4, %r2
    srl	%r4, 24
    srlg	%r14, %r2, 32
    srlg	%r11, %r2, 40
    srlg	%r10, %r2, 48
    srlg	%r2, %r2, 56
    stc	%r0, 65(%r8)
    stc	%r13, 64(%r8)
    stc	%r2, 71(%r8)
    stc	%r10, 70(%r8)
    stc	%r11, 69(%r8)
    stc	%r14, 68(%r8)
    stc	%r4, 67(%r8)
    stc	%r1, 66(%r8)
    lr	%r0, %r5
    srl	%r0, 16
    lr	%r1, %r5
    srl	%r1, 24
    srlg	%r2, %r5, 32
    srlg	%r4, %r5, 40
    srlg	%r14, %r5, 48
    srlg	%r5, %r5, 56
    stc	%r6, 72(%r8)
    stc	%r12, 73(%r8)
    stc	%r5, 79(%r8)
    stc	%r14, 78(%r8)
    stc	%r4, 77(%r8)
    stc	%r2, 76(%r8)
    stc	%r1, 75(%r8)
    stc	%r0, 74(%r8)
    lghi	%r2, 1
    cgije	%r7, 8, .LBB2_46
# %bb.44:                               # %next.393
    lg	%r0, 248(%r15)                  # 8-byte Reload
    slgr	%r0, %r9
    jle	.LBB2_47
# %bb.45:                               # %next.393
    clgrjh	%r3, %r0, .LBB2_47
.LBB2_46:                               # %common.ret
    lmg	%r6, %r15, 408(%r15)
    br	%r14
.LBB2_47:                               # %bb.invalid
    lghi	%r2, 0
    lmg	%r6, %r15, 408(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_elf_section, .Lfunc_end2-asmx_elf_section
                                        # -- End function
    .globl	asmx_elf_string                 # -- Begin function asmx_elf_string
    .p2align	1
    .type	asmx_elf_string,@function
asmx_elf_string:                        # @asmx_elf_string
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    lgr	%r0, %r2
    lghi	%r2, 0
    clgrjhe	%r4, %r3, .LBB3_10
# %bb.1:                                # %next.417.preheader
    lay	%r1, -3(%r3)
    lay	%r5, -2(%r3)
    lay	%r14, -1(%r3)
    lgr	%r13, %r4
.LBB3_2:                                # %next.417
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r12, %r0
    agr	%r12, %r13
    cli	0(%r12), 0
    je	.LBB3_11
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB3_2 Depth=1
    cgrje	%r14, %r13, .LBB3_10
# %bb.4:                                # %next.417.1
                                        #   in Loop: Header=BB3_2 Depth=1
    cli	1(%r12), 0
    je	.LBB3_11
# %bb.5:                                # %bb.scan.1
                                        #   in Loop: Header=BB3_2 Depth=1
    cgrje	%r5, %r13, .LBB3_10
# %bb.6:                                # %next.417.2
                                        #   in Loop: Header=BB3_2 Depth=1
    cli	2(%r12), 0
    je	.LBB3_11
# %bb.7:                                # %bb.scan.2
                                        #   in Loop: Header=BB3_2 Depth=1
    cgrje	%r1, %r13, .LBB3_10
# %bb.8:                                # %next.417.3
                                        #   in Loop: Header=BB3_2 Depth=1
    cli	3(%r12), 0
    je	.LBB3_11
# %bb.9:                                # %bb.scan.3
                                        #   in Loop: Header=BB3_2 Depth=1
    la	%r13, 4(%r13)
    cgrjlh	%r3, %r13, .LBB3_2
.LBB3_10:                               # %common.ret
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB3_11:                               # %bb.valid
    agr	%r4, %r0
    lgr	%r2, %r4
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_elf_string, .Lfunc_end3-asmx_elf_string
                                        # -- End function
    .globl	asmx_validate_native_elf        # -- Begin function asmx_validate_native_elf
    .p2align	1
    .type	asmx_validate_native_elf,@function
asmx_validate_native_elf:               # @asmx_validate_native_elf
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
    aghi	%r15, -160
    lgr	%r8, %r4
    aghi	%r8, -1
    lghi	%r13, 0
    clgijh	%r8, 15, .LBB4_10
# %bb.1:                                # %next.441
    lgr	%r12, %r5
    lgr	%r9, %r4
    lgr	%r10, %r2
    lgr	%r11, %r3
    lgr	%r4, %r5
    brasl	%r14, asmx_elf_header@PLT
    cgije	%r2, 0, .LBB4_10
# %bb.2:                                # %next.450
    lgrl	%r1, native_elf_machine@GOT
    sllg	%r2, %r8, 1
    llh	%r0, 0(%r1,%r2)
    lrvg	%r1, 24(%r12)
    lrvr	%r0, %r0
    srl	%r0, 16
    clgfr	%r1, %r0
    jlh	.LBB4_10
# %bb.3:                                # %next.463
    lgrl	%r1, native_elf_layout@GOT
    sllg	%r2, %r8, 2
    llgc	%r0, 0(%r1,%r2)
    lrvg	%r3, 0(%r12)
    cgrjlh	%r3, %r0, .LBB4_10
# %bb.4:                                # %next.478
    llgc	%r0, 1(%r2,%r1)
    lrvg	%r3, 8(%r12)
    cgrjlh	%r3, %r0, .LBB4_10
# %bb.5:                                # %next.487
    lb	%r0, 2(%r2,%r1)
    lb	%r3, 40(%r12)
    llc	%r1, 3(%r2,%r1)
    nr	%r3, %r0
    llcr	%r0, %r3
    crjlh	%r0, %r1, .LBB4_10
# %bb.6:                                # %next.501
    risbg	%r0, %r9, 59, 190, 0
    cgijlh	%r0, 14, .LBB4_8
# %bb.7:                                # %next.501
    lb	%r0, 41(%r12)
    nilf	%r0, 240
    cijlh	%r0, 16, .LBB4_10
.LBB4_8:                                # %bb.section_names
    lrvg	%r5, 64(%r12)
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB4_10
# %bb.9:                                # %next.530
    lrvg	%r0, 8(%r6)
    cghi	%r0, 3
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r13, %r0, 63, 191, 33
.LBB4_10:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_validate_native_elf, .Lfunc_end4-asmx_validate_native_elf
                                        # -- End function
    .type	native_elf_machine,@object      # @native_elf_machine
    .section	.rodata,"a",@progbits
    .globl	native_elf_machine
native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"
    .size	native_elf_machine, 32

    .type	native_elf_layout,@object       # @native_elf_layout
    .globl	native_elf_layout
native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"
    .size	native_elf_layout, 64

    .section	".note.GNU-stack","",@progbits
