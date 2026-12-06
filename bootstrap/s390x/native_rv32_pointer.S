    .file	"<stdin>"
    .text
    .globl	asmx_rv32_pointer_mask          # -- Begin function asmx_rv32_pointer_mask
    .p2align	1
    .type	asmx_rv32_pointer_mask,@function
asmx_rv32_pointer_mask:                 # @asmx_rv32_pointer_mask
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    lghi	%r0, 0
    cgije	%r2, 0, .LBB0_8
# %bb.1:                                # %next.2
    llgc	%r3, 1(%r2)
    llgc	%r1, 0(%r2)
    llgc	%r4, 2(%r2)
    sllg	%r3, %r3, 8
    llgc	%r5, 3(%r2)
    ogr	%r3, %r1
    sllg	%r4, %r4, 16
    llgc	%r14, 4(%r2)
    rosbg	%r4, %r5, 0, 39, 24
    ogr	%r4, %r3
    llgc	%r3, 5(%r2)
    sllg	%r5, %r14, 32
    lgb	%r14, 7(%r2)
    llgc	%r13, 6(%r2)
    rosbg	%r5, %r3, 0, 23, 40
    lr	%r5, %r4
    sllg	%r3, %r14, 56
    rosbg	%r3, %r13, 0, 15, 48
    ogr	%r3, %r5
    je	.LBB0_8
# %bb.2:                                # %next.9.lr.ph
    risbg	%r1, %r1, 62, 191, 0
    lghi	%r4, 0
    lghi	%r14, 0
    clgijl	%r3, 4, .LBB0_6
# %bb.3:                                # %next.9.lr.ph.new
    sgr	%r3, %r1
    la	%r5, 27(%r2)
.LBB0_4:                                # %next.9
                                        # =>This Inner Loop Header: Depth=1
    llc	%r13, -3(%r5)
    chi	%r13, 3
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    sllg	%r12, %r12, 0(%r14)
    ogr	%r12, %r0
    chi	%r13, 1
    ipm	%r0
    llc	%r13, -2(%r5)
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
    agr	%r11, %r14
    chi	%r13, 3
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    sllg	%r0, %r0, 1(%r11)
    ogr	%r0, %r12
    chi	%r13, 1
    ipm	%r14
    llc	%r13, -1(%r5)
    afi	%r14, -268435456
    risbg	%r14, %r14, 63, 191, 33
    la	%r14, 1(%r14,%r11)
    chi	%r13, 3
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    sllg	%r12, %r12, 1(%r14)
    ogr	%r12, %r0
    chi	%r13, 1
    ipm	%r0
    llc	%r13, 0(%r5)
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
    la	%r14, 1(%r11,%r14)
    chi	%r13, 3
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    sllg	%r0, %r0, 1(%r14)
    ogr	%r0, %r12
    chi	%r13, 1
    ipm	%r13
    afi	%r13, -268435456
    risbg	%r13, %r13, 63, 191, 33
    la	%r14, 2(%r13,%r14)
    la	%r4, 4(%r4)
    la	%r5, 4(%r5)
    cgrjlh	%r3, %r4, .LBB0_4
# %bb.5:                                # %bb.done.loopexit.unr-lcssa
    cgije	%r1, 0, .LBB0_8
.LBB0_6:                                # %next.9.epil.preheader
    la	%r2, 24(%r2,%r4)
.LBB0_7:                                # %next.9.epil
                                        # =>This Inner Loop Header: Depth=1
    llc	%r3, 0(%r2)
    chi	%r3, 3
    ipm	%r4
    afi	%r4, -268435456
    risbg	%r4, %r4, 63, 191, 33
    sllg	%r4, %r4, 0(%r14)
    ogr	%r0, %r4
    chi	%r3, 1
    ipm	%r3
    afi	%r3, -268435456
    risbg	%r3, %r3, 63, 191, 33
    la	%r14, 1(%r3,%r14)
    la	%r2, 1(%r2)
    brctg	%r1, .LBB0_7
.LBB0_8:                                # %bb.done
    lgr	%r2, %r0
    lmg	%r11, %r15, 88(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_rv32_pointer_mask, .Lfunc_end0-asmx_rv32_pointer_mask
                                        # -- End function
    .globl	rv32_typed_pointer              # -- Begin function rv32_typed_pointer
    .p2align	1
    .type	rv32_typed_pointer,@function
rv32_typed_pointer:                     # @rv32_typed_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r3
    brasl	%r14, asmx_rv_register@PLT
    ltgr	%r1, %r2
    lghi	%r2, 0
    je	.LBB1_4
# %bb.1:                                # %next.40
    llh	%r0, 0(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 12664
    jlh	.LBB1_4
# %bb.2:                                # %next.46
    llgc	%r3, 2(%r1)
    aghi	%r3, -48
    clgijhe	%r3, 8, .LBB1_4
# %bb.3:                                # %next.54
    srlg	%r0, %r13, 0(%r3)
    risbg	%r0, %r0, 63, 191, 0
    lcgr	%r2, %r0
    ngr	%r2, %r1
.LBB1_4:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end1:
    .size	rv32_typed_pointer, .Lfunc_end1-rv32_typed_pointer
    .cfi_endproc
                                        # -- End function
    .globl	rv32_pointer_operation          # -- Begin function rv32_pointer_operation
    .p2align	1
    .type	rv32_pointer_operation,@function
rv32_pointer_operation:                 # @rv32_pointer_operation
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
    cli	0(%r3), 0
    lghi	%r13, 0
    je	.LBB2_5
# %bb.1:                                # %next.71.preheader
    lgr	%r12, %r3
    lgr	%r11, %r2
.LBB2_2:                                # %next.71
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_4
# %bb.3:                                # %next.78
                                        #   in Loop: Header=BB2_2 Depth=1
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    la	%r1, 0(%r2,%r12)
    cli	1(%r1), 0
    la	%r12, 1(%r2,%r12)
    jlh	.LBB2_2
    j	.LBB2_5
.LBB2_4:
    lghi	%r13, 1
.LBB2_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	rv32_pointer_operation, .Lfunc_end2-rv32_pointer_operation
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv32_pointer         # -- Begin function asmx_lower_rv32_pointer
    .p2align	1
    .type	asmx_lower_rv32_pointer,@function
asmx_lower_rv32_pointer:                # @asmx_lower_rv32_pointer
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lghi	%r10, 0
    cgije	%r6, 0, .LBB3_7
# %bb.1:                                # %next.96
    lgr	%r8, %r5
    lgr	%r11, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
    lrvg	%r9, 0(%r4)
    lgrl	%r3, rv32_pointer_ret@GOT
    lg	%r7, 328(%r15)
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    lrvg	%r0, 168(%r7)
    cgije	%r2, 0, .LBB3_5
# %bb.2:                                # %bb.returning
    cgijlh	%r8, 1, .LBB3_6
# %bb.3:                                # %next.267
    cgije	%r0, 0, .LBB3_17
.LBB3_4:                                # %bb.finished
    lg	%r1, 328(%r15)
    mvghi	168(%r1), 0
    j	.LBB3_7
.LBB3_5:                                # %next.108
    stg	%r13, 160(%r15)                 # 8-byte Spill
    cgije	%r0, 0, .LBB3_8
.LBB3_6:                                # %bb.invalid
    lghi	%r10, -1
.LBB3_7:                                # %common.ret
    lgr	%r2, %r10
    lmg	%r7, %r15, 224(%r15)
    br	%r14
.LBB3_8:                                # %bb.next.preheader
    clgijl	%r8, 2, .LBB3_7
# %bb.9:                                # %next.115.preheader
    la	%r7, 8(%r11)
    lghi	%r13, 1
    j	.LBB3_11
.LBB3_10:                               # %bb.advance
                                        #   in Loop: Header=BB3_11 Depth=1
    la	%r13, 1(%r13)
    la	%r7, 8(%r7)
    cgrje	%r8, %r13, .LBB3_21
.LBB3_11:                               # %next.115
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 0(%r7)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_10
# %bb.12:                               # %next.40.i
                                        #   in Loop: Header=BB3_11 Depth=1
    llh	%r0, 0(%r2)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 12664
    jlh	.LBB3_10
# %bb.13:                               # %next.46.i
                                        #   in Loop: Header=BB3_11 Depth=1
    llgc	%r1, 2(%r2)
    aghi	%r1, -48
    clgijh	%r1, 7, .LBB3_10
# %bb.14:                               # %next.54.i
                                        #   in Loop: Header=BB3_11 Depth=1
    srlg	%r0, %r6, 0(%r1)
    tmll	%r0, 1
    je	.LBB3_10
# %bb.15:                               # %next.127
                                        #   in Loop: Header=BB3_11 Depth=1
    clgijh	%r13, 63, .LBB3_6
# %bb.16:                               # %next.131
                                        #   in Loop: Header=BB3_11 Depth=1
    lghi	%r0, 1
    sllg	%r0, %r0, 0(%r13)
    ogr	%r10, %r0
    j	.LBB3_10
.LBB3_17:                               # %next.269
    lg	%r1, 328(%r15)
    lrvg	%r0, 152(%r1)
    cgije	%r0, 6, .LBB3_7
# %bb.18:                               # %next.275
    cghi	%r0, 1
    lghi	%r0, 3
    je	.LBB3_20
# %bb.19:                               # %next.275
    lghi	%r0, 1
.LBB3_20:                               # %next.275
    ngr	%r0, %r6
    jl	.LBB3_6
    j	.LBB3_4
.LBB3_21:                               # %bb.classify
    clgijh	%r10, 34, .LBB3_6
# %bb.22:                               # %bb.classify
    sllg	%r1, %r10, 2
    larl	%r2, .LJTI3_0
    agf	%r2, 0(%r1,%r2)
    br	%r2
.LBB3_23:                               # %bb.check_move
    cgijlh	%r8, 4, .LBB3_6
# %bb.24:                               # %next.163
    lgrl	%r3, rv32_pointer_mov@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    j	.LBB3_35
.LBB3_25:                               # %bb.advance_pointer
    cgijlh	%r8, 6, .LBB3_6
# %bb.26:                               # %next.209
    lgrl	%r3, rv32_pointer_addi@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB3_6
# %bb.27:                               # %next.217
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    lrvg	%r0, 24(%r11)
    lgr	%r10, %r2
    lgr	%r2, %r0
    brasl	%r14, asmx_rv_register@PLT
    cgrjlh	%r2, %r10, .LBB3_6
# %bb.28:                               # %next.232
    lrvg	%r2, 40(%r11)
    lg	%r3, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_6
# %bb.29:                               # %next.241
    lg	%r4, 160(%r15)                  # 8-byte Reload
    lgb	%r0, 1(%r4)
    llgc	%r1, 0(%r4)
    sllg	%r0, %r0, 60
    rosbg	%r0, %r1, 0, 11, 52
    srag	%r0, %r0, 52
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r13, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r4)
    srl	%r0, 24
    stc	%r14, 7(%r4)
    stc	%r5, 6(%r4)
    stc	%r13, 5(%r4)
    stc	%r3, 4(%r4)
    stc	%r0, 3(%r4)
    stc	%r2, 2(%r4)
    stc	%r1, 1(%r4)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 8(%r4)
    srl	%r10, 24
    stc	%r5, 15(%r4)
    stc	%r14, 14(%r4)
    stc	%r3, 13(%r4)
    stc	%r2, 12(%r4)
    lgrl	%r3, rv32_pointer_add@GOT
    stc	%r10, 11(%r4)
    stc	%r1, 10(%r4)
    lghi	%r5, 0
    stc	%r0, 9(%r4)
    lgr	%r2, %r12
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 1
    j	.LBB3_7
.LBB3_30:                               # %bb.memory
    cgijlh	%r8, 7, .LBB3_6
# %bb.31:                               # %next.143
    lgrl	%r3, rv32_pointer_loads@GOT
    lgr	%r2, %r9
    brasl	%r14, rv32_pointer_operation@PLT
    lghi	%r10, 0
    cgijlh	%r2, 0, .LBB3_7
# %bb.32:                               # %next.151
    lgrl	%r3, rv32_pointer_stores@GOT
    lgr	%r2, %r9
    brasl	%r14, rv32_pointer_operation@PLT
    cgijlh	%r2, 0, .LBB3_7
    j	.LBB3_6
.LBB3_33:                               # %bb.check_load
    cgijlh	%r8, 7, .LBB3_6
# %bb.34:                               # %next.175
    lgrl	%r3, rv32_pointer_loads@GOT
    lgr	%r2, %r9
    brasl	%r14, rv32_pointer_operation@PLT
.LBB3_35:                               # %next.175
    cgije	%r2, 0, .LBB3_6
# %bb.36:                               # %bb.finish_scalar
    lg	%r1, 328(%r15)
    lrvg	%r0, 152(%r1)
    cgijlh	%r0, 2, .LBB3_6
# %bb.37:                               # %next.189
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_6
# %bb.38:                               # %next.196
    lrv	%r0, 0(%r2)
    cfi	%r0, 3158392
    jlh	.LBB3_6
# %bb.39:                               # %next.202
    llihh	%r0, 256
    lg	%r1, 328(%r15)
    stg	%r0, 168(%r1)
    lghi	%r10, 0
    j	.LBB3_7
.Lfunc_end3:
    .size	asmx_lower_rv32_pointer, .Lfunc_end3-asmx_lower_rv32_pointer
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_7-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_23-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_25-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_30-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_33-.LJTI3_0
                                        # -- End function
    .type	rv32_pointer_addi,@object       # @rv32_pointer_addi
    .globl	rv32_pointer_addi
rv32_pointer_addi:
    .asciz	"addi"
    .size	rv32_pointer_addi, 5

    .type	rv32_pointer_mov,@object        # @rv32_pointer_mov
    .globl	rv32_pointer_mov
rv32_pointer_mov:
    .asciz	"mv"
    .size	rv32_pointer_mov, 3

    .type	rv32_pointer_ret,@object        # @rv32_pointer_ret
    .globl	rv32_pointer_ret
rv32_pointer_ret:
    .asciz	"ret"
    .size	rv32_pointer_ret, 4

    .type	rv32_pointer_add,@object        # @rv32_pointer_add
    .globl	rv32_pointer_add
rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"
    .size	rv32_pointer_add, 20

    .type	rv32_pointer_loads,@object      # @rv32_pointer_loads
    .globl	rv32_pointer_loads
rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"
    .size	rv32_pointer_loads, 18

    .type	rv32_pointer_stores,@object     # @rv32_pointer_stores
    .globl	rv32_pointer_stores
rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"
    .size	rv32_pointer_stores, 10

    .section	".note.GNU-stack","",@progbits
