    .file	"<stdin>"
    .text
    .globl	asmx_emit_data                  # -- Begin function asmx_emit_data
    .p2align	1
    .type	asmx_emit_data,@function
asmx_emit_data:                         # @asmx_emit_data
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
    aghi	%r15, -192
    .cfi_def_cfa_offset 352
    lhi	%r10, 1
    clgijl	%r6, 4, .LBB0_25
# %bb.1:                                # %next.9
    lrvg	%r1, 16(%r5)
    cli	0(%r1), 44
    jlh	.LBB0_25
# %bb.2:                                # %next.17
    lg	%r11, 352(%r15)
    lgr	%r13, %r11
    lrvg	%r1, 24(%r5)
    aghi	%r13, 20480
    cgije	%r4, 0, .LBB0_6
# %bb.3:                                # %bb.zero_count
    cgijlh	%r6, 4, .LBB0_25
# %bb.4:                                # %next.95
    stg	%r5, 168(%r15)                  # 8-byte Spill
    stg	%r3, 176(%r15)                  # 8-byte Spill
    stg	%r4, 160(%r15)                  # 8-byte Spill
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lgr	%r2, %r1
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_25
# %bb.5:                                # %next.102
    lrvg	%r9, 0(%r13)
    cgijhe	%r9, 0, .LBB0_16
    j	.LBB0_25
.LBB0_6:                                # %next.23
    cli	0(%r1), 34
    jlh	.LBB0_9
# %bb.7:                                # %bb.string_value
    cgijlh	%r6, 4, .LBB0_25
# %bb.8:                                # %next.82
    stg	%r5, 168(%r15)                  # 8-byte Spill
    stg	%r3, 176(%r15)                  # 8-byte Spill
    stg	%r4, 160(%r15)                  # 8-byte Spill
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lgr	%r2, %r1
    lgr	%r3, %r11
    brasl	%r14, asmx_decode_string@PLT
    lgr	%r9, %r2
    cgijlh	%r2, -1, .LBB0_16
    j	.LBB0_25
.LBB0_9:                                # %bb.byte_value.preheader
    stg	%r3, 176(%r15)                  # 8-byte Spill
    stg	%r4, 160(%r15)                  # 8-byte Spill
    stg	%r2, 184(%r15)                  # 8-byte Spill
    stg	%r5, 168(%r15)                  # 8-byte Spill
    la	%r9, 24(%r5)
    lghi	%r8, 4
    sgr	%r8, %r6
    lghi	%r12, 5
    lghi	%r7, -1
.LBB0_10:                               # %bb.byte_value
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 0(%r9)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_25
# %bb.11:                               # %next.41
                                        #   in Loop: Header=BB0_10 Depth=1
    lb	%r0, 1(%r13)
    lb	%r1, 2(%r13)
    lb	%r2, 7(%r13)
    lb	%r3, 6(%r13)
    lb	%r4, 5(%r13)
    lb	%r5, 4(%r13)
    lb	%r14, 3(%r13)
    or	%r3, %r2
    or	%r3, %r4
    or	%r3, %r5
    or	%r3, %r14
    or	%r3, %r1
    or	%r3, %r0
    tmll	%r3, 255
    jne	.LBB0_25
# %bb.12:                               # %next.47
                                        #   in Loop: Header=BB0_10 Depth=1
    lb	%r0, 0(%r13)
    lgr	%r1, %r8
    agr	%r1, %r12
    stc	%r0, 0(%r11)
    cgije	%r1, 5, .LBB0_15
# %bb.13:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
    clgrjhe	%r12, %r6, .LBB0_25
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
    lrvg	%r1, 8(%r9)
    lb	%r0, 0(%r1)
    la	%r9, 16(%r9)
    la	%r12, 2(%r12)
    aghi	%r7, -1
    llcr	%r0, %r0
    la	%r11, 1(%r11)
    cije	%r0, 44, .LBB0_10
    j	.LBB0_25
.LBB0_15:                               # %bb.header.loopexit
    lcgr	%r9, %r7
    lg	%r11, 352(%r15)
.LBB0_16:                               # %bb.header
    lay	%r10, 4096(%r11)
    lg	%r1, 168(%r15)                  # 8-byte Reload
    lg	%r0, 8(%r1)
    lr	%r1, %r9
    srl	%r1, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stcy	%r9, 20480(%r11)
    lr	%r12, %r9
    srl	%r12, 24
    stcy	%r1, 20481(%r11)
    stcy	%r2, 20482(%r11)
    stcy	%r12, 20483(%r11)
    stcy	%r3, 20484(%r11)
    stcy	%r4, 20485(%r11)
    stcy	%r5, 20486(%r11)
    stcy	%r14, 20487(%r11)
    stg	%r0, 20488(%r11)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 20496(%r11)
    srl	%r0, 24
    stcy	%r1, 20497(%r11)
    stcy	%r2, 20498(%r11)
    stcy	%r0, 20499(%r11)
    stcy	%r3, 20500(%r11)
    stcy	%r4, 20501(%r11)
    lgrl	%r3, data_ir_header@GOT
    stcy	%r5, 20502(%r11)
    lay	%r2, 4096(%r11)
    lghi	%r5, 0
    stcy	%r14, 20503(%r11)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, data_ir_zero@GOT
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    jlh	.LBB0_24
# %bb.17:                               # %bb.header
    cgije	%r9, 0, .LBB0_24
# %bb.18:                               # %next.134
    lgrl	%r3, data_ir_open@GOT
    lghi	%r5, 0
    lghi	%r8, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lay	%r1, -1(%r9)
    risbg	%r0, %r9, 62, 191, 0
    clgijl	%r1, 3, .LBB0_22
# %bb.19:                               # %next.134.new
    lgrl	%r1, data_ir_hex@GOT
    nill	%r9, 65532
    lgr	%r3, %r11
.LBB0_20:                               # %bb.hex_byte
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r4, 0(%r3)
    srlg	%r5, %r4, 4
    risbg	%r4, %r4, 60, 191, 0
    lb	%r5, 0(%r1,%r5)
    lb	%r4, 0(%r1,%r4)
    mvi	0(%r2), 92
    stc	%r5, 1(%r2)
    stc	%r4, 2(%r2)
    llgc	%r4, 1(%r3)
    srlg	%r5, %r4, 4
    risbg	%r4, %r4, 60, 191, 0
    lb	%r5, 0(%r1,%r5)
    lb	%r4, 0(%r1,%r4)
    mvi	3(%r2), 92
    stc	%r5, 4(%r2)
    stc	%r4, 5(%r2)
    llgc	%r4, 2(%r3)
    srlg	%r5, %r4, 4
    risbg	%r4, %r4, 60, 191, 0
    lb	%r5, 0(%r1,%r5)
    lb	%r4, 0(%r1,%r4)
    mvi	6(%r2), 92
    stc	%r5, 7(%r2)
    stc	%r4, 8(%r2)
    llgc	%r4, 3(%r3)
    srlg	%r5, %r4, 4
    risbg	%r4, %r4, 60, 191, 0
    lb	%r5, 0(%r1,%r5)
    lb	%r4, 0(%r1,%r4)
    mvi	9(%r2), 92
    stc	%r5, 10(%r2)
    stc	%r4, 11(%r2)
    la	%r2, 12(%r2)
    la	%r8, 4(%r8)
    la	%r3, 4(%r3)
    cgrjlh	%r9, %r8, .LBB0_20
# %bb.21:                               # %bb.finish.loopexit.unr-lcssa
    cgije	%r0, 0, .LBB0_26
.LBB0_22:                               # %bb.hex_byte.epil.preheader
    lgrl	%r1, data_ir_hex@GOT
    lgrl	%r3, data_ir_close@GOT
    agr	%r8, %r11
.LBB0_23:                               # %bb.hex_byte.epil
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r4, 0(%r8)
    srlg	%r5, %r4, 4
    risbg	%r4, %r4, 60, 191, 0
    lb	%r5, 0(%r1,%r5)
    lb	%r4, 0(%r1,%r4)
    mvi	0(%r2), 92
    stc	%r5, 1(%r2)
    stc	%r4, 2(%r2)
    la	%r2, 3(%r2)
    la	%r8, 1(%r8)
    brctg	%r0, .LBB0_23
.LBB0_24:                               # %bb.finish
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r10
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r10
    afi	%r10, -268435456
    srl	%r10, 31
.LBB0_25:                               # %common.ret
    llgfr	%r2, %r10
    lmg	%r7, %r15, 248(%r15)
    br	%r14
.LBB0_26:
    lgrl	%r3, data_ir_close@GOT
    j	.LBB0_24
.Lfunc_end0:
    .size	asmx_emit_data, .Lfunc_end0-asmx_emit_data
    .cfi_endproc
                                        # -- End function
    .type	data_ir_header,@object          # @data_ir_header
    .section	.rodata,"a",@progbits
    .globl	data_ir_header
data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "
    .size	data_ir_header, 20

    .type	data_ir_zero,@object            # @data_ir_zero
    .globl	data_ir_zero
data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"
    .size	data_ir_zero, 26

    .type	data_ir_open,@object            # @data_ir_open
    .globl	data_ir_open
data_ir_open:
    .asciz	"c\""
    .size	data_ir_open, 3

    .type	data_ir_close,@object           # @data_ir_close
    .globl	data_ir_close
data_ir_close:
    .asciz	"\", align 1\n"
    .size	data_ir_close, 12

    .type	data_ir_hex,@object             # @data_ir_hex
    .globl	data_ir_hex
data_ir_hex:
    .ascii	"0123456789ABCDEF"
    .size	data_ir_hex, 16

    .section	".note.GNU-stack","",@progbits
