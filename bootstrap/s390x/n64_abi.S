    .file	"<stdin>"
    .text
    .globl	n64_convert_word                # -- Begin function n64_convert_word
    .p2align	1
    .type	n64_convert_word,@function
n64_convert_word:                       # @n64_convert_word
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lgrl	%r0, n64_plain_word@GOT
    lgr	%r1, %r4
    lgr	%r4, %r3
    cgije	%r6, 0, .LBB0_6
# %bb.1:                                # %next.6
    aghi	%r5, -7
    clgijh	%r5, 4, .LBB0_6
# %bb.2:                                # %next.6
    lgrl	%r3, n64_reverse_bytes@GOT
    sllg	%r5, %r5, 2
    larl	%r14, .LJTI0_0
    agf	%r14, 0(%r5,%r14)
    lgrl	%r5, n64_byte@GOT
    br	%r14
.LBB0_3:                                # %bb.words
    lgrl	%r3, n64_reverse_words@GOT
    lgrl	%r5, n64_word@GOT
    j	.LBB0_5
.LBB0_4:                                # %bb.halves
    lgrl	%r3, n64_reverse_halves@GOT
    lgrl	%r5, n64_half@GOT
.LBB0_5:                                # %bb.reversed
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r14, %r5
    srl	%r14, 16
    srlg	%r13, %r5, 32
    srlg	%r12, %r5, 40
    srlg	%r11, %r5, 48
    srlg	%r10, %r5, 56
    stc	%r5, 16(%r4)
    srl	%r5, 24
    stc	%r10, 23(%r4)
    stc	%r11, 22(%r4)
    stc	%r12, 21(%r4)
    stc	%r13, 20(%r4)
    stc	%r5, 19(%r4)
    stc	%r14, 18(%r4)
    stc	%r0, 17(%r4)
    lr	%r5, %r3
    srl	%r5, 8
    lr	%r14, %r3
    srl	%r14, 16
    srlg	%r0, %r3, 32
    srlg	%r13, %r3, 40
    srlg	%r12, %r3, 48
    srlg	%r11, %r3, 56
    stc	%r3, 24(%r4)
    srl	%r3, 24
    stc	%r11, 31(%r4)
    stc	%r12, 30(%r4)
    stc	%r13, 29(%r4)
    stc	%r0, 28(%r4)
    lgrl	%r0, n64_reverse_word@GOT
    stc	%r3, 27(%r4)
    stc	%r14, 26(%r4)
    stc	%r5, 25(%r4)
.LBB0_6:                                # %common.ret
    lgr	%r3, %r0
    lgr	%r5, %r1
    lmg	%r10, %r15, 80(%r15)
    jg	asmx_render@PLT
.Lfunc_end0:
    .size	n64_convert_word, .Lfunc_end0-n64_convert_word
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_6-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
                                        # -- End function
    .text
    .globl	asmx_receive_n64_vector         # -- Begin function asmx_receive_n64_vector
    .p2align	1
    .type	asmx_receive_n64_vector,@function
asmx_receive_n64_vector:                # @asmx_receive_n64_vector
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
    aghi	%r15, -256
    .cfi_def_cfa_offset 416
    stg	%r6, 160(%r15)                  # 8-byte Spill
    stg	%r5, 248(%r15)                  # 8-byte Spill
    stg	%r4, 216(%r15)                  # 8-byte Spill
    lgr	%r10, %r2
    stg	%r3, 224(%r15)                  # 8-byte Spill
    lgr	%r2, %r3
    brasl	%r14, asmx_is_identifier@PLT
    lhi	%r0, 1
    cgije	%r2, 0, .LBB1_15
# %bb.1:                                # %next.57
    lg	%r1, 424(%r15)
    lg	%r2, 416(%r15)
    lg	%r8, 432(%r15)
    lb	%r0, 1(%r1)
    st	%r0, 180(%r15)                  # 4-byte Spill
    lrvg	%r0, 8(%r2)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lg	%r2, 248(%r15)                  # 8-byte Reload
    srlg	%r0, %r2, 8
    srlg	%r1, %r2, 16
    srlg	%r3, %r2, 24
    srlg	%r4, %r2, 32
    lgrl	%r13, n64_plain_word@GOT
    aghi	%r10, -7
    stg	%r10, 168(%r15)                 # 8-byte Spill
    lhi	%r7, 0
    lhi	%r10, 0
    srlg	%r6, %r2, 40
    srlg	%r12, %r2, 48
    srlg	%r5, %r2, 56
    stg	%r0, 240(%r15)                  # 8-byte Spill
    stg	%r3, 200(%r15)                  # 8-byte Spill
    stg	%r4, 192(%r15)                  # 8-byte Spill
    stg	%r6, 232(%r15)                  # 8-byte Spill
    stg	%r5, 184(%r15)                  # 8-byte Spill
.LBB1_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    lg	%r2, 248(%r15)                  # 8-byte Reload
    stcy	%r2, 8192(%r8)
    stcy	%r0, 8193(%r8)
    lgr	%r11, %r1
    stcy	%r1, 8194(%r8)
    stcy	%r3, 8195(%r8)
    stcy	%r4, 8196(%r8)
    stcy	%r6, 8197(%r8)
    stcy	%r12, 8198(%r8)
    stcy	%r5, 8199(%r8)
    lhi	%r0, 0
    sthy	%r0, 8205(%r8)
    stcy	%r10, 8200(%r8)
    sty	%r0, 8201(%r8)
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    mviy	8207(%r8), 0
    je	.LBB1_4
# %bb.3:                                # %bb.parameter
                                        #   in Loop: Header=BB1_2 Depth=1
    lay	%r2, 12320(%r8)
    lay	%r4, 8192(%r8)
    lgrl	%r3, n64_named_operand@GOT
    lg	%r5, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lgr	%r9, %r8
    j	.LBB1_5
.LBB1_4:                                # %next.76
                                        #   in Loop: Header=BB1_2 Depth=1
    lay	%r4, 8192(%r8)
    lgr	%r2, %r8
    lgrl	%r3, n64_extract_word@GOT
    lg	%r5, 216(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lgr	%r9, %r2
    lay	%r2, 12320(%r8)
    lay	%r4, 8192(%r8)
    lghi	%r5, 0
    lgrl	%r3, n64_raw_operand@GOT
    brasl	%r14, asmx_render@PLT
.LBB1_5:                                # %bb.convert
                                        #   in Loop: Header=BB1_2 Depth=1
    l	%r0, 180(%r15)                  # 4-byte Reload
    tmll	%r0, 255
    lgr	%r3, %r13
    je	.LBB1_11
# %bb.6:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    clghsi	168(%r15), 4                    # 8-byte Folded Reload
    lgr	%r3, %r13
    jh	.LBB1_11
# %bb.7:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    lg	%r0, 168(%r15)                  # 8-byte Reload
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI1_0
    agf	%r2, 0(%r1,%r2)
    lgrl	%r1, n64_byte@GOT
    lgrl	%r0, n64_reverse_bytes@GOT
    lgr	%r3, %r13
    br	%r2
.LBB1_8:                                # %bb.words.i
                                        #   in Loop: Header=BB1_2 Depth=1
    lgrl	%r1, n64_word@GOT
    lgrl	%r0, n64_reverse_words@GOT
    j	.LBB1_10
.LBB1_9:                                # %bb.halves.i
                                        #   in Loop: Header=BB1_2 Depth=1
    lgrl	%r1, n64_half@GOT
    lgrl	%r0, n64_reverse_halves@GOT
.LBB1_10:                               # %bb.reversed.i
                                        #   in Loop: Header=BB1_2 Depth=1
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r3, %r1
    srl	%r3, 16
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r13, %r1, 56
    stcy	%r1, 8208(%r8)
    srl	%r1, 24
    stcy	%r13, 8215(%r8)
    stcy	%r14, 8214(%r8)
    stcy	%r5, 8213(%r8)
    stcy	%r4, 8212(%r8)
    stcy	%r1, 8211(%r8)
    stcy	%r3, 8210(%r8)
    stcy	%r2, 8209(%r8)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 8216(%r8)
    srl	%r0, 24
    stcy	%r14, 8223(%r8)
    stcy	%r5, 8222(%r8)
    stcy	%r4, 8221(%r8)
    stcy	%r3, 8220(%r8)
    stcy	%r0, 8219(%r8)
    stcy	%r2, 8218(%r8)
    stcy	%r1, 8217(%r8)
    lgrl	%r3, n64_reverse_word@GOT
.LBB1_11:                               # %n64_convert_word.exit
                                        #   in Loop: Header=BB1_2 Depth=1
    lay	%r4, 8192(%r8)
    lay	%r5, 12320(%r8)
    lgr	%r2, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r9, %r2
    lay	%r1, 8192(%r8)
    stc	%r10, 0(%r1)
    mvi	7(%r1), 0
    mvhhi	5(%r1), 0
    lay	%r2, 8224(%r8)
    lay	%r4, 8192(%r8)
    mvhi	1(%r1), 0
    lgrl	%r3, n64_symbol_slot@GOT
    lg	%r5, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lay	%r2, 8224(%r8)
    lg	%r3, 416(%r15)
    lg	%r4, 440(%r15)
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB1_14
# %bb.12:                               # %next.138
                                        #   in Loop: Header=BB1_2 Depth=1
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stcy	%r0, 8192(%r8)
    lgr	%r6, %r12
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stcy	%r0, 8193(%r8)
    stcy	%r11, 8194(%r8)
    lg	%r10, 200(%r15)                 # 8-byte Reload
    stcy	%r10, 8195(%r8)
    lg	%r13, 192(%r15)                 # 8-byte Reload
    stcy	%r13, 8196(%r8)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r8)
    stcy	%r6, 8198(%r8)
    lay	%r4, 8192(%r8)
    lay	%r5, 8224(%r8)
    lg	%r12, 184(%r15)                 # 8-byte Reload
    stcy	%r12, 8199(%r8)
    lgr	%r2, %r9
    lgrl	%r3, n64_store_word@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r8
    lg	%r3, 208(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    lgr	%r5, %r12
    lgr	%r4, %r13
    lgr	%r3, %r10
    lgr	%r1, %r11
    chi	%r2, -1
    ipm	%r0
    afi	%r0, 1879048192
    srl	%r0, 31
    xilf	%r7, 4294967295
    lhi	%r10, 1
    nr	%r7, %r0
    lg	%r0, 240(%r15)                  # 8-byte Reload
    lgr	%r12, %r6
    lgrl	%r13, n64_plain_word@GOT
    lg	%r6, 232(%r15)                  # 8-byte Reload
    lhi	%r7, 1
    jl	.LBB1_2
# %bb.13:                               # %common.ret.loopexit.split.loop.exit31
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    j	.LBB1_15
.LBB1_14:
    lhi	%r0, 1
.LBB1_15:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 304(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_receive_n64_vector, .Lfunc_end1-asmx_receive_n64_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_10-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_8-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_8-.LJTI1_0
                                        # -- End function
    .text
    .globl	asmx_send_n64_vector            # -- Begin function asmx_send_n64_vector
    .p2align	1
    .type	asmx_send_n64_vector,@function
asmx_send_n64_vector:                   # @asmx_send_n64_vector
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
    aghi	%r15, -232
    .cfi_def_cfa_offset 392
    lgr	%r9, %r5
    lgr	%r10, %r4
    lgr	%r8, %r3
    lgr	%r13, %r2
    lgr	%r2, %r3
    brasl	%r14, asmx_is_identifier@PLT
    lhi	%r0, 1
    cgije	%r2, 0, .LBB2_3
# %bb.1:                                # %next.180
    stg	%r13, 224(%r15)                 # 8-byte Spill
    lg	%r13, 392(%r15)
    lg	%r12, 400(%r15)
    lb	%r11, 1(%r6)
    lrvg	%r6, 8(%r9)
    lgrl	%r3, n64_symbol_slot@GOT
    lghi	%r7, 0
    lay	%r2, 8224(%r13)
    lay	%r4, 8192(%r13)
    stg	%r7, 8192(%r13)
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    lay	%r2, 8224(%r13)
    lay	%r3, 12320(%r13)
    lgr	%r4, %r9
    lgr	%r5, %r12
    brasl	%r14, asmx_read_operand@PLT
    cije	%r2, 0, .LBB2_4
.LBB2_2:
    lhi	%r0, 1
.LBB2_3:                                # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 280(%r15)
    br	%r14
.LBB2_4:                                # %next.214
    stg	%r6, 216(%r15)                  # 8-byte Spill
    srlg	%r1, %r10, 8
    srlg	%r2, %r10, 16
    srlg	%r3, %r10, 24
    srlg	%r4, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r0, %r10, 56
    stcy	%r10, 8192(%r13)
    stg	%r1, 200(%r15)                  # 8-byte Spill
    stcy	%r1, 8193(%r13)
    stg	%r2, 192(%r15)                  # 8-byte Spill
    stcy	%r2, 8194(%r13)
    stg	%r3, 184(%r15)                  # 8-byte Spill
    stcy	%r3, 8195(%r13)
    stg	%r4, 176(%r15)                  # 8-byte Spill
    stcy	%r4, 8196(%r13)
    stg	%r5, 168(%r15)                  # 8-byte Spill
    stcy	%r5, 8197(%r13)
    stg	%r14, 160(%r15)                 # 8-byte Spill
    stcy	%r14, 8198(%r13)
    lgrl	%r3, n64_plain_word@GOT
    stg	%r0, 208(%r15)                  # 8-byte Spill
    stcy	%r0, 8199(%r13)
    tmll	%r11, 255
    stg	%r7, 8200(%r13)
    lr	%r6, %r11
    je	.LBB2_8
# %bb.5:                                # %next.6.i
    lg	%r11, 224(%r15)                 # 8-byte Reload
    lgr	%r1, %r11
    aghi	%r1, -7
    clgijh	%r1, 4, .LBB2_11
# %bb.6:                                # %next.6.i
    lgrl	%r0, n64_reverse_bytes@GOT
    sllg	%r1, %r1, 2
    larl	%r2, .LJTI2_0
    agf	%r2, 0(%r1,%r2)
    lgrl	%r1, n64_byte@GOT
    br	%r2
.LBB2_7:                                # %bb.words.i
    lgrl	%r0, n64_reverse_words@GOT
    lgrl	%r1, n64_word@GOT
    j	.LBB2_10
.LBB2_8:
    lg	%r11, 224(%r15)                 # 8-byte Reload
    j	.LBB2_11
.LBB2_9:                                # %bb.halves.i
    lgrl	%r0, n64_reverse_halves@GOT
    lgrl	%r1, n64_half@GOT
.LBB2_10:                               # %bb.reversed.i
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r3, %r1
    srl	%r3, 16
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r7, %r1, 56
    stcy	%r1, 8208(%r13)
    srl	%r1, 24
    stcy	%r7, 8215(%r13)
    stcy	%r14, 8214(%r13)
    stcy	%r5, 8213(%r13)
    stcy	%r4, 8212(%r13)
    stcy	%r1, 8211(%r13)
    stcy	%r3, 8210(%r13)
    stcy	%r2, 8209(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 8216(%r13)
    srl	%r0, 24
    stcy	%r14, 8223(%r13)
    stcy	%r5, 8222(%r13)
    stcy	%r4, 8221(%r13)
    stcy	%r3, 8220(%r13)
    lgrl	%r3, n64_reverse_word@GOT
    stcy	%r0, 8219(%r13)
    stcy	%r2, 8218(%r13)
    stcy	%r1, 8217(%r13)
.LBB2_11:                               # %n64_convert_word.exit
    lay	%r4, 8192(%r13)
    lay	%r5, 12320(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lg	%r3, 216(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB2_2
# %bb.12:                               # %next.240
    lgrl	%r3, n64_symbol_slot@GOT
    llihh	%r7, 256
    lay	%r2, 8224(%r13)
    lay	%r4, 8192(%r13)
    lay	%r1, 8192(%r13)
    stg	%r7, 0(%r1)
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    lay	%r2, 8224(%r13)
    lay	%r3, 12320(%r13)
    lgr	%r4, %r9
    lgr	%r5, %r12
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB2_2
# %bb.13:                               # %next.214.1
    stcy	%r10, 8192(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stcy	%r0, 8193(%r13)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stcy	%r0, 8194(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stcy	%r0, 8195(%r13)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r13)
    lg	%r0, 168(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r13)
    lg	%r0, 160(%r15)                  # 8-byte Reload
    stcy	%r0, 8198(%r13)
    lgrl	%r3, n64_plain_word@GOT
    lg	%r0, 208(%r15)                  # 8-byte Reload
    stcy	%r0, 8199(%r13)
    tmll	%r6, 255
    stg	%r7, 8200(%r13)
    je	.LBB2_19
# %bb.14:                               # %next.6.i.1
    aghi	%r11, -7
    clgijh	%r11, 4, .LBB2_19
# %bb.15:                               # %next.6.i.1
    lgrl	%r0, n64_reverse_bytes@GOT
    sllg	%r1, %r11, 2
    larl	%r2, .LJTI2_1
    agf	%r2, 0(%r1,%r2)
    lgrl	%r1, n64_byte@GOT
    br	%r2
.LBB2_16:                               # %bb.words.i.1
    lgrl	%r0, n64_reverse_words@GOT
    lgrl	%r1, n64_word@GOT
    j	.LBB2_18
.LBB2_17:                               # %bb.halves.i.1
    lgrl	%r0, n64_reverse_halves@GOT
    lgrl	%r1, n64_half@GOT
.LBB2_18:                               # %bb.reversed.i.1
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r3, %r1
    srl	%r3, 16
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r11, %r1, 56
    stcy	%r1, 8208(%r13)
    srl	%r1, 24
    stcy	%r11, 8215(%r13)
    stcy	%r14, 8214(%r13)
    stcy	%r5, 8213(%r13)
    stcy	%r4, 8212(%r13)
    stcy	%r1, 8211(%r13)
    stcy	%r3, 8210(%r13)
    stcy	%r2, 8209(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stcy	%r0, 8216(%r13)
    srl	%r0, 24
    stcy	%r14, 8223(%r13)
    stcy	%r5, 8222(%r13)
    stcy	%r4, 8221(%r13)
    stcy	%r3, 8220(%r13)
    lgrl	%r3, n64_reverse_word@GOT
    stcy	%r0, 8219(%r13)
    stcy	%r2, 8218(%r13)
    stcy	%r1, 8217(%r13)
.LBB2_19:                               # %n64_convert_word.exit.1
    lay	%r4, 8192(%r13)
    lay	%r5, 12320(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lg	%r11, 216(%r15)                 # 8-byte Reload
    lgr	%r3, %r11
    brasl	%r14, fputs@PLT
    lhi	%r0, 1
    cije	%r2, -1, .LBB2_3
# %bb.20:                               # %next.240.1
    lgrl	%r3, n64_pack_words@GOT
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r11
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    j	.LBB2_3
.Lfunc_end2:
    .size	asmx_send_n64_vector, .Lfunc_end2-asmx_send_n64_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_10-.LJTI2_0
    .long	.LBB2_9-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
.LJTI2_1:
    .long	.LBB2_18-.LJTI2_1
    .long	.LBB2_17-.LJTI2_1
    .long	.LBB2_16-.LJTI2_1
    .long	.LBB2_19-.LJTI2_1
    .long	.LBB2_16-.LJTI2_1
                                        # -- End function
    .text
    .globl	asmx_n64_parameter              # -- Begin function asmx_n64_parameter
    .p2align	1
    .type	asmx_n64_parameter,@function
asmx_n64_parameter:                     # @asmx_n64_parameter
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
    ltgr	%r10, %r4
    lgr	%r11, %r3
    lgr	%r12, %r2
    lay	%r9, 8192(%r6)
    je	.LBB3_4
# %bb.1:                                # %next.275
    lgrl	%r3, n64_comma@GOT
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    lgr	%r2, %r6
    brasl	%r14, asmx_render@PLT
    tm	2(%r13), 1
    je	.LBB3_3
.LBB3_2:                                # %next.290
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 0(%r9)
    srl	%r10, 24
    stc	%r14, 7(%r9)
    stc	%r5, 6(%r9)
    stc	%r4, 5(%r9)
    stc	%r3, 4(%r9)
    stc	%r10, 3(%r9)
    lgrl	%r3, n64_parameter_padding@GOT
    stc	%r1, 2(%r9)
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    stc	%r0, 1(%r9)
    brasl	%r14, asmx_render@PLT
.LBB3_3:                                # %bb.pair
    lgrl	%r3, n64_parameter_pair@GOT
    lay	%r4, 8192(%r6)
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    mvi	2(%r13), 0
    lgr	%r2, %r6
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB3_4:
    lgr	%r2, %r6
    tm	2(%r13), 1
    jne	.LBB3_2
    j	.LBB3_3
.Lfunc_end3:
    .size	asmx_n64_parameter, .Lfunc_end3-asmx_n64_parameter
    .cfi_endproc
                                        # -- End function
    .globl	asmx_n64_argument               # -- Begin function asmx_n64_argument
    .p2align	1
    .type	asmx_n64_argument,@function
asmx_n64_argument:                      # @asmx_n64_argument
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
    lgr	%r12, %r5
    lgr	%r11, %r3
    lgr	%r13, %r2
    cgije	%r4, 0, .LBB4_4
# %bb.1:                                # %next.333
    lgrl	%r3, n64_comma@GOT
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    lgr	%r2, %r6
    brasl	%r14, asmx_render@PLT
    tm	2(%r12), 1
    je	.LBB4_3
.LBB4_2:                                # %next.348
    lgrl	%r3, n64_argument_padding@GOT
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
.LBB4_3:                                # %bb.pair
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stcy	%r11, 8192(%r6)
    srl	%r11, 24
    stcy	%r14, 8199(%r6)
    stcy	%r5, 8198(%r6)
    stcy	%r4, 8197(%r6)
    stcy	%r3, 8196(%r6)
    stcy	%r11, 8195(%r6)
    lgrl	%r3, n64_argument_pair@GOT
    stcy	%r1, 8194(%r6)
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    stcy	%r0, 8193(%r6)
    brasl	%r14, asmx_render@PLT
    mvi	2(%r12), 0
    lgr	%r2, %r6
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB4_4:
    lgr	%r2, %r6
    tm	2(%r12), 1
    jne	.LBB4_2
    j	.LBB4_3
.Lfunc_end4:
    .size	asmx_n64_argument, .Lfunc_end4-asmx_n64_argument
    .cfi_endproc
                                        # -- End function
    .type	n64_byte,@object                # @n64_byte
    .section	.rodata,"a",@progbits
    .globl	n64_byte
n64_byte:
    .asciz	"<8 x i8>"
    .size	n64_byte, 9

    .type	n64_half,@object                # @n64_half
    .globl	n64_half
n64_half:
    .asciz	"<4 x i16>"
    .size	n64_half, 10

    .type	n64_word,@object                # @n64_word
    .globl	n64_word
n64_word:
    .asciz	"<2 x i32>"
    .size	n64_word, 10

    .type	n64_reverse_bytes,@object       # @n64_reverse_bytes
    .globl	n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_bytes, 67

    .type	n64_reverse_halves,@object      # @n64_reverse_halves
    .globl	n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_halves, 39

    .type	n64_reverse_words,@object       # @n64_reverse_words
    .globl	n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	n64_reverse_words, 25

    .type	n64_plain_word,@object          # @n64_plain_word
    .globl	n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"
    .size	n64_plain_word, 32

    .type	n64_reverse_word,@object        # @n64_reverse_word
    .globl	n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"
    .size	n64_reverse_word, 145

    .type	n64_symbol_slot,@object         # @n64_symbol_slot
    .globl	n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	n64_symbol_slot, 15

    .type	n64_extract_word,@object        # @n64_extract_word
    .globl	n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"
    .size	n64_extract_word, 50

    .type	n64_raw_operand,@object         # @n64_raw_operand
    .globl	n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"
    .size	n64_raw_operand, 12

    .type	n64_named_operand,@object       # @n64_named_operand
    .globl	n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"
    .size	n64_named_operand, 6

    .type	n64_store_word,@object          # @n64_store_word
    .globl	n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"
    .size	n64_store_word, 37

    .type	n64_pack_words,@object          # @n64_pack_words
    .globl	n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"
    .size	n64_pack_words, 142

    .type	n64_comma,@object               # @n64_comma
    .globl	n64_comma
n64_comma:
    .asciz	", "
    .size	n64_comma, 3

    .type	n64_parameter_padding,@object   # @n64_parameter_padding
    .globl	n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "
    .size	n64_parameter_padding, 18

    .type	n64_argument_padding,@object    # @n64_argument_padding
    .globl	n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "
    .size	n64_argument_padding, 12

    .type	n64_parameter_pair,@object      # @n64_parameter_pair
    .globl	n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"
    .size	n64_parameter_pair, 37

    .type	n64_argument_pair,@object       # @n64_argument_pair
    .globl	n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"
    .size	n64_argument_pair, 45

    .section	".note.GNU-stack","",@progbits
