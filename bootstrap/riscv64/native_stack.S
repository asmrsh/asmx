    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_reset_native_stack         # -- Begin function asmx_reset_native_stack
    .p2align	1
    .type	asmx_reset_native_stack,@function
asmx_reset_native_stack:                # @asmx_reset_native_stack
# %bb.0:                                # %entry
    li	a1, 1
    sb	zero, 28(a0)
    sb	zero, 29(a0)
    sb	zero, 30(a0)
    sb	zero, 31(a0)
    sb	zero, 24(a0)
    sb	zero, 25(a0)
    sb	zero, 26(a0)
    sb	zero, 27(a0)
    sb	zero, 36(a0)
    sb	zero, 37(a0)
    sb	zero, 38(a0)
    sb	zero, 39(a0)
    sb	zero, 32(a0)
    sb	zero, 33(a0)
    sb	zero, 34(a0)
    sb	zero, 35(a0)
    sb	zero, 44(a0)
    sb	zero, 45(a0)
    sb	zero, 46(a0)
    sb	zero, 47(a0)
    sb	zero, 40(a0)
    sb	zero, 41(a0)
    sb	zero, 42(a0)
    sb	zero, 43(a0)
    sb	zero, 48(a0)
    sb	zero, 49(a0)
    sb	a1, 50(a0)
    sb	zero, 220(a0)
    sb	zero, 221(a0)
    sb	zero, 222(a0)
    sb	zero, 223(a0)
    sb	zero, 216(a0)
    sb	zero, 217(a0)
    sb	zero, 218(a0)
    sb	zero, 219(a0)
    sb	zero, 228(a0)
    sb	zero, 229(a0)
    sb	zero, 230(a0)
    sb	zero, 231(a0)
    sb	zero, 224(a0)
    sb	zero, 225(a0)
    sb	zero, 226(a0)
    sb	zero, 227(a0)
    sb	zero, 236(a0)
    sb	zero, 237(a0)
    sb	zero, 238(a0)
    sb	zero, 239(a0)
    sb	zero, 232(a0)
    sb	zero, 233(a0)
    sb	zero, 234(a0)
    sb	zero, 235(a0)
    sb	zero, 244(a0)
    sb	zero, 245(a0)
    sb	zero, 246(a0)
    sb	zero, 247(a0)
    sb	zero, 240(a0)
    sb	zero, 241(a0)
    sb	zero, 242(a0)
    sb	zero, 243(a0)
    sb	zero, 252(a0)
    sb	zero, 253(a0)
    sb	zero, 254(a0)
    sb	zero, 255(a0)
    sb	zero, 248(a0)
    sb	zero, 249(a0)
    sb	zero, 250(a0)
    sb	zero, 251(a0)
    sb	zero, 260(a0)
    sb	zero, 261(a0)
    sb	zero, 262(a0)
    sb	zero, 263(a0)
    sb	zero, 256(a0)
    sb	zero, 257(a0)
    sb	zero, 258(a0)
    sb	zero, 259(a0)
    sb	zero, 268(a0)
    sb	zero, 269(a0)
    sb	zero, 270(a0)
    sb	zero, 271(a0)
    sb	zero, 264(a0)
    sb	zero, 265(a0)
    sb	zero, 266(a0)
    sb	zero, 267(a0)
    sb	zero, 276(a0)
    sb	zero, 277(a0)
    sb	zero, 278(a0)
    sb	zero, 279(a0)
    sb	zero, 272(a0)
    sb	zero, 273(a0)
    sb	zero, 274(a0)
    sb	zero, 275(a0)
    sb	zero, 284(a0)
    sb	zero, 285(a0)
    sb	zero, 286(a0)
    sb	zero, 287(a0)
    sb	zero, 280(a0)
    sb	zero, 281(a0)
    sb	zero, 282(a0)
    sb	zero, 283(a0)
    sb	zero, 292(a0)
    sb	zero, 293(a0)
    sb	zero, 294(a0)
    sb	zero, 295(a0)
    sb	zero, 288(a0)
    sb	zero, 289(a0)
    sb	zero, 290(a0)
    sb	zero, 291(a0)
    sb	zero, 300(a0)
    sb	zero, 301(a0)
    sb	zero, 302(a0)
    sb	zero, 303(a0)
    sb	zero, 296(a0)
    sb	zero, 297(a0)
    sb	zero, 298(a0)
    sb	zero, 299(a0)
    sb	zero, 308(a0)
    sb	zero, 309(a0)
    sb	zero, 310(a0)
    sb	zero, 311(a0)
    sb	zero, 304(a0)
    sb	zero, 305(a0)
    sb	zero, 306(a0)
    sb	zero, 307(a0)
    ret
.Lfunc_end0:
    .size	asmx_reset_native_stack, .Lfunc_end0-asmx_reset_native_stack
                                        # -- End function
    .globl	frame_preserved_slot            # -- Begin function frame_preserved_slot
    .p2align	1
    .type	frame_preserved_slot,@function
frame_preserved_slot:                   # @frame_preserved_slot
# %bb.0:                                # %entry
    beqz	a1, .LBB1_3
# %bb.1:                                # %bb.next.preheader
    lbu	a2, 217(a0)
    lbu	a3, 216(a0)
    lbu	a4, 221(a0)
    lbu	a5, 222(a0)
    lbu	a6, 223(a0)
    lbu	a7, 220(a0)
    lbu	t0, 218(a0)
    lbu	t1, 219(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_4
# %bb.2:
    addi	a0, a0, 216
    ret
.LBB1_3:
    li	a0, 0
    ret
.LBB1_4:                                # %next.33
    lbu	a2, 225(a0)
    lbu	a3, 224(a0)
    lbu	a4, 229(a0)
    lbu	a5, 230(a0)
    lbu	a6, 231(a0)
    lbu	a7, 228(a0)
    lbu	t0, 226(a0)
    lbu	t1, 227(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_6
# %bb.5:
    addi	a0, a0, 224
    ret
.LBB1_6:                                # %next.33.1
    lbu	a2, 233(a0)
    lbu	a3, 232(a0)
    lbu	a4, 237(a0)
    lbu	a5, 238(a0)
    lbu	a6, 239(a0)
    lbu	a7, 236(a0)
    lbu	t0, 234(a0)
    lbu	t1, 235(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_8
# %bb.7:
    addi	a0, a0, 232
    ret
.LBB1_8:                                # %next.33.2
    lbu	a2, 241(a0)
    lbu	a3, 240(a0)
    lbu	a4, 245(a0)
    lbu	a5, 246(a0)
    lbu	a6, 247(a0)
    lbu	a7, 244(a0)
    lbu	t0, 242(a0)
    lbu	t1, 243(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_10
# %bb.9:
    addi	a0, a0, 240
    ret
.LBB1_10:                               # %next.33.3
    lbu	a2, 249(a0)
    lbu	a3, 248(a0)
    lbu	a4, 253(a0)
    lbu	a5, 254(a0)
    lbu	a6, 255(a0)
    lbu	a7, 252(a0)
    lbu	t0, 250(a0)
    lbu	t1, 251(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_12
# %bb.11:
    addi	a0, a0, 248
    ret
.LBB1_12:                               # %next.33.4
    lbu	a2, 257(a0)
    lbu	a3, 256(a0)
    lbu	a4, 261(a0)
    lbu	a5, 262(a0)
    lbu	a6, 263(a0)
    lbu	a7, 260(a0)
    lbu	t0, 258(a0)
    lbu	t1, 259(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_14
# %bb.13:
    addi	a0, a0, 256
    ret
.LBB1_14:                               # %next.33.5
    lbu	a2, 265(a0)
    lbu	a3, 264(a0)
    lbu	a4, 269(a0)
    lbu	a5, 270(a0)
    lbu	a6, 271(a0)
    lbu	a7, 268(a0)
    lbu	t0, 266(a0)
    lbu	t1, 267(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_16
# %bb.15:
    addi	a0, a0, 264
    ret
.LBB1_16:                               # %next.33.6
    lbu	a2, 273(a0)
    lbu	a3, 272(a0)
    lbu	a4, 277(a0)
    lbu	a5, 278(a0)
    lbu	a6, 279(a0)
    lbu	a7, 276(a0)
    lbu	t0, 274(a0)
    lbu	t1, 275(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_18
# %bb.17:
    addi	a0, a0, 272
    ret
.LBB1_18:                               # %next.33.7
    lbu	a2, 281(a0)
    lbu	a3, 280(a0)
    lbu	a4, 285(a0)
    lbu	a5, 286(a0)
    lbu	a6, 287(a0)
    lbu	a7, 284(a0)
    lbu	t0, 282(a0)
    lbu	t1, 283(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_20
# %bb.19:
    addi	a0, a0, 280
    ret
.LBB1_20:                               # %next.33.8
    lbu	a2, 289(a0)
    lbu	a3, 288(a0)
    lbu	a4, 293(a0)
    lbu	a5, 294(a0)
    lbu	a6, 295(a0)
    lbu	a7, 292(a0)
    lbu	t0, 290(a0)
    lbu	t1, 291(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_22
# %bb.21:
    addi	a0, a0, 288
    ret
.LBB1_22:                               # %next.33.9
    lbu	a2, 297(a0)
    lbu	a3, 296(a0)
    lbu	a4, 301(a0)
    lbu	a5, 302(a0)
    lbu	a6, 303(a0)
    lbu	a7, 300(a0)
    lbu	t0, 298(a0)
    lbu	t1, 299(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bne	a2, a1, .LBB1_24
# %bb.23:
    addi	a0, a0, 296
    ret
.LBB1_24:                               # %next.33.10
    lbu	a2, 305(a0)
    lbu	a3, 304(a0)
    lbu	a4, 309(a0)
    lbu	a5, 310(a0)
    lbu	a6, 311(a0)
    lbu	a7, 308(a0)
    lbu	t0, 306(a0)
    lbu	t1, 307(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    xor	a1, a1, a2
    snez	a1, a1
    addi	a0, a0, 304
    addi	a1, a1, -1
    and	a0, a0, a1
    ret
.Lfunc_end1:
    .size	frame_preserved_slot, .Lfunc_end1-frame_preserved_slot
                                        # -- End function
    .globl	asmx_x86_frame_registers        # -- Begin function asmx_x86_frame_registers
    .p2align	1
    .type	asmx_x86_frame_registers,@function
asmx_x86_frame_registers:               # @asmx_x86_frame_registers
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    mv	s0, a2
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	t1, 3(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	s2, a3, a2
    lbu	a2, 0(s2)
    li	a3, 46
    li	s1, 1
    beq	a2, a3, .LBB2_13
# %bb.1:                                # %next.56
    mv	s3, a0
    mv	s4, a1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(frame_push)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s2
    call	asmx_streq
    bnez	a0, .LBB2_13
# %bb.2:                                # %next.64
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(frame_pop)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s2
    call	asmx_streq
    sltiu	a1, s4, 2
    snez	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB2_13
# %bb.3:                                # %next.77.lr.ph
    addi	s3, s3, 8
    addi	s4, s4, -1
    li	s5, 37
    li	s6, -1
    j	.LBB2_5
.LBB2_4:                                # %bb.advance
                                        #   in Loop: Header=BB2_5 Depth=1
    addi	s4, s4, -1
    addi	s3, s3, 8
    beqz	s4, .LBB2_13
.LBB2_5:                                # %next.77
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s2, a2, a0
    lbu	a0, 0(s2)
    bne	a0, s5, .LBB2_4
# %bb.6:                                # %next.88
                                        #   in Loop: Header=BB2_5 Depth=1
    li	a1, 56
    mv	a0, s2
    call	asmx_x86_register
    bnez	a0, .LBB2_10
# %bb.7:                                # %next.94
                                        #   in Loop: Header=BB2_5 Depth=1
    li	a1, 52
    mv	a0, s2
    call	asmx_x86_register
    bnez	a0, .LBB2_10
# %bb.8:                                # %next.100
                                        #   in Loop: Header=BB2_5 Depth=1
    li	a1, 50
    mv	a0, s2
    call	asmx_x86_register
    bnez	a0, .LBB2_10
# %bb.9:                                # %next.106
                                        #   in Loop: Header=BB2_5 Depth=1
    li	a1, 49
    mv	a0, s2
    call	asmx_x86_register
.LBB2_10:                               # %bb.selected
                                        #   in Loop: Header=BB2_5 Depth=1
    call	asmx_x86_preserved_index
    beq	a0, s6, .LBB2_4
# %bb.11:                               # %next.117
                                        #   in Loop: Header=BB2_5 Depth=1
    slli	a0, a0, 3
    add	a0, a0, s0
    lbu	a1, 217(a0)
    lbu	a2, 216(a0)
    lbu	a3, 221(a0)
    lbu	a4, 222(a0)
    lbu	a5, 223(a0)
    lbu	a6, 220(a0)
    lbu	a7, 218(a0)
    lbu	a0, 219(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bnez	a0, .LBB2_4
# %bb.12:
    li	s1, 0
.LBB2_13:                               # %common.ret
    mv	a0, s1
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_x86_frame_registers, .Lfunc_end2-asmx_x86_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	frame_character                 # -- Begin function frame_character
    .p2align	1
    .type	frame_character,@function
frame_character:                        # @frame_character
# %bb.0:                                # %entry
    slli	a1, a1, 3
    add	a0, a0, a1
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    ret
.Lfunc_end3:
    .size	frame_character, .Lfunc_end3-frame_character
                                        # -- End function
    .globl	frame_write                     # -- Begin function frame_write
    .p2align	1
    .type	frame_write,@function
frame_write:                            # @frame_write
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    mv	a5, a2
    mv	s0, a1
    mv	s1, a0
    srli	a0, a3, 8
    srli	a1, a3, 16
    srli	a6, a3, 24
    srli	a7, a3, 32
    srli	t0, a3, 40
    srli	t1, a3, 48
    lui	a2, 2
    srli	t2, a3, 56
    add	a2, a2, s0
    sb	a7, 4(a2)
    sb	t0, 5(a2)
    sb	t1, 6(a2)
    sb	t2, 7(a2)
    sb	a3, 0(a2)
    sb	a0, 1(a2)
    sb	a1, 2(a2)
    sb	a6, 3(a2)
    mv	a0, s0
    mv	a1, a5
    mv	a3, a4
    call	asmx_render
    mv	a0, s0
    mv	a1, s1
    call	fputs
    sltiu	a0, a0, -1
    addi	a0, a0, -1
    ori	a0, a0, 1
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	frame_write, .Lfunc_end4-frame_write
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_frame_registers        # -- Begin function asmx_arm_frame_registers
    .p2align	1
    .type	asmx_arm_frame_registers,@function
asmx_arm_frame_registers:               # @asmx_arm_frame_registers
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_remember_state
    mv	s0, a3
    mv	s1, a2
    mv	s3, a0
    mv	s4, a1
    lbu	a0, 1(a0)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s5, a2, a0
    lbu	a0, 0(s5)
    li	a1, 46
    li	s2, 1
    beq	a0, a1, .LBB5_8
# %bb.1:                                # %next.183
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(frame_stp)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s5
    call	asmx_streq
    li	s6, 48
    li	s7, 8
    bnez	a0, .LBB5_5
# %bb.2:                                # %next.191
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(frame_ldp)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s5
    call	asmx_streq
    bnez	a0, .LBB5_5
# %bb.3:                                # %next.199
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(frame_str)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s5
    call	asmx_streq
    li	s6, 32
    li	s7, 6
    bnez	a0, .LBB5_5
# %bb.4:                                # %next.207
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(frame_ldr)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB5_6
.LBB5_5:                                # %bb.stack_base
    bgeu	s4, s7, .LBB5_7
.LBB5_6:                                # %bb.ordinary
    li	a0, 2
    bltu	s4, a0, .LBB5_8
    j	.LBB5_9
.LBB5_7:                                # %next.220
    add	s6, s6, s3
    lbu	a0, 1(s6)
    lbu	a1, 0(s6)
    lbu	a2, 5(s6)
    lbu	a3, 6(s6)
    lbu	a4, 7(s6)
    lbu	a5, 4(s6)
    lbu	a6, 2(s6)
    lbu	a7, 3(s6)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    call	asmx_streq
    beqz	a0, .LBB5_9
.LBB5_8:                                # %common.ret
    mv	a0, s2
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB5_9:                                # %next.236.lr.ph
    .cfi_restore_state
    addi	s3, s3, 8
    addi	s4, s4, -1
    li	s5, 254
    li	s6, -1
    j	.LBB5_11
.LBB5_10:                               # %bb.advance
                                        #   in Loop: Header=BB5_11 Depth=1
    addi	s4, s4, -1
    addi	s3, s3, 8
    beqz	s4, .LBB5_8
.LBB5_11:                               # %next.236
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    bltu	a2, s5, .LBB5_10
# %bb.12:                               # %next.252
                                        #   in Loop: Header=BB5_11 Depth=1
    zext.b	a1, a1
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB5_10
# %bb.13:                               # %next.261
                                        #   in Loop: Header=BB5_11 Depth=1
    call	asmx_arm_preserved_index
    beq	a0, s6, .LBB5_10
# %bb.14:                               # %next.268
                                        #   in Loop: Header=BB5_11 Depth=1
    slli	a0, a0, 3
    add	a0, a0, s1
    lbu	a1, 217(a0)
    lbu	a2, 216(a0)
    lbu	a3, 221(a0)
    lbu	a4, 222(a0)
    lbu	a5, 223(a0)
    lbu	a6, 220(a0)
    lbu	a7, 218(a0)
    lbu	a0, 219(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bnez	a0, .LBB5_10
# %bb.15:
    li	s2, 0
    j	.LBB5_8
.Lfunc_end5:
    .size	asmx_arm_frame_registers, .Lfunc_end5-asmx_arm_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_frame_registers         # -- Begin function asmx_rv_frame_registers
    .p2align	1
    .type	asmx_rv_frame_registers,@function
asmx_rv_frame_registers:                # @asmx_rv_frame_registers
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    mv	s0, a2
    mv	s2, a0
    lbu	a0, 1(a0)
    lbu	a2, 0(s2)
    lbu	a4, 5(s2)
    lbu	a5, 6(s2)
    lbu	a6, 7(s2)
    lbu	a7, 4(s2)
    lbu	t0, 2(s2)
    lbu	t1, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a2, a2, a4
    or	a0, a0, a5
    slli	a2, a2, 32
    or	s3, a2, a0
    lbu	a0, 0(s3)
    li	a2, 46
    li	s1, 1
    beq	a0, a2, .LBB6_15
# %bb.1:                                # %next.293
    addi	a0, a1, -7
    andi	a3, a3, 1
    snez	a0, a0
    seqz	a2, a3
    or	a0, a0, a2
    beqz	a0, .LBB6_3
# %bb.2:                                # %bb.ordinary
    li	a0, 2
    mv	s4, a1
    bgeu	a1, a0, .LBB6_7
    j	.LBB6_15
.LBB6_3:                                # %next.300
    mv	s4, a1
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(frame_sd)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB6_5
# %bb.4:                                # %next.308
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(frame_ld)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB6_7
.LBB6_5:                                # %bb.stack_base
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s3, a2, a0
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB6_15
# %bb.6:                                # %risc_frame_register.exit
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(frame_x2)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB6_15
.LBB6_7:                                # %next.330.lr.ph
    addi	s2, s2, 8
    addi	s3, s4, -1
    li	s4, 120
    li	s5, -1
    li	s6, 115
    j	.LBB6_9
.LBB6_8:                                # %bb.advance
                                        #   in Loop: Header=BB6_9 Depth=1
    addi	s3, s3, -1
    addi	s2, s2, 8
    beqz	s3, .LBB6_15
.LBB6_9:                                # %next.330
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 5(s2)
    lbu	a3, 6(s2)
    lbu	a4, 7(s2)
    lbu	a5, 4(s2)
    lbu	a6, 2(s2)
    lbu	a7, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    beq	a1, s4, .LBB6_11
# %bb.10:                               # %next.330
                                        #   in Loop: Header=BB6_9 Depth=1
    bne	a1, s6, .LBB6_8
.LBB6_11:                               # %next.346
                                        #   in Loop: Header=BB6_9 Depth=1
    call	asmx_rv_register
    beqz	a0, .LBB6_8
# %bb.12:                               # %next.351
                                        #   in Loop: Header=BB6_9 Depth=1
    call	asmx_rv_preserved_index
    beq	a0, s5, .LBB6_8
# %bb.13:                               # %next.358
                                        #   in Loop: Header=BB6_9 Depth=1
    slli	a0, a0, 3
    add	a0, a0, s0
    lbu	a1, 217(a0)
    lbu	a2, 216(a0)
    lbu	a3, 221(a0)
    lbu	a4, 222(a0)
    lbu	a5, 223(a0)
    lbu	a6, 220(a0)
    lbu	a7, 218(a0)
    lbu	a0, 219(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bnez	a0, .LBB6_8
# %bb.14:
    li	s1, 0
.LBB6_15:                               # %common.ret
    mv	a0, s1
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end6:
    .size	asmx_rv_frame_registers, .Lfunc_end6-asmx_rv_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	frame_release                   # -- Begin function frame_release
    .p2align	1
    .type	frame_release,@function
frame_release:                          # @frame_release
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    mv	s0, a0
    lbu	a0, 217(a1)
    lbu	a6, 216(a1)
    lbu	a7, 221(a1)
    lbu	t0, 222(a1)
    lbu	t1, 223(a1)
    lbu	t2, 220(a1)
    lbu	t3, 218(a1)
    lbu	t4, 219(a1)
    slli	a0, a0, 8
    or	a0, a0, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a0, t0, a0
    slli	a6, a6, 32
    or	a6, a6, a0
    li	a0, -1
    bltu	a4, a6, .LBB7_19
# %bb.1:                                # %next.384
    lbu	a6, 225(a1)
    lbu	a7, 224(a1)
    lbu	t0, 229(a1)
    lbu	t1, 230(a1)
    lbu	t2, 231(a1)
    lbu	t3, 228(a1)
    lbu	t4, 226(a1)
    lbu	t5, 227(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.2:                                # %next.384.1
    lbu	a6, 233(a1)
    lbu	a7, 232(a1)
    lbu	t0, 237(a1)
    lbu	t1, 238(a1)
    lbu	t2, 239(a1)
    lbu	t3, 236(a1)
    lbu	t4, 234(a1)
    lbu	t5, 235(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.3:                                # %next.384.2
    lbu	a6, 241(a1)
    lbu	a7, 240(a1)
    lbu	t0, 245(a1)
    lbu	t1, 246(a1)
    lbu	t2, 247(a1)
    lbu	t3, 244(a1)
    lbu	t4, 242(a1)
    lbu	t5, 243(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.4:                                # %next.384.3
    lbu	a6, 249(a1)
    lbu	a7, 248(a1)
    lbu	t0, 253(a1)
    lbu	t1, 254(a1)
    lbu	t2, 255(a1)
    lbu	t3, 252(a1)
    lbu	t4, 250(a1)
    lbu	t5, 251(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.5:                                # %next.384.4
    lbu	a6, 257(a1)
    lbu	a7, 256(a1)
    lbu	t0, 261(a1)
    lbu	t1, 262(a1)
    lbu	t2, 263(a1)
    lbu	t3, 260(a1)
    lbu	t4, 258(a1)
    lbu	t5, 259(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.6:                                # %next.384.5
    lbu	a6, 265(a1)
    lbu	a7, 264(a1)
    lbu	t0, 269(a1)
    lbu	t1, 270(a1)
    lbu	t2, 271(a1)
    lbu	t3, 268(a1)
    lbu	t4, 266(a1)
    lbu	t5, 267(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.7:                                # %next.384.6
    lbu	a6, 273(a1)
    lbu	a7, 272(a1)
    lbu	t0, 277(a1)
    lbu	t1, 278(a1)
    lbu	t2, 279(a1)
    lbu	t3, 276(a1)
    lbu	t4, 274(a1)
    lbu	t5, 275(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.8:                                # %next.384.7
    lbu	a6, 281(a1)
    lbu	a7, 280(a1)
    lbu	t0, 285(a1)
    lbu	t1, 286(a1)
    lbu	t2, 287(a1)
    lbu	t3, 284(a1)
    lbu	t4, 282(a1)
    lbu	t5, 283(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.9:                                # %next.384.8
    lbu	a6, 289(a1)
    lbu	a7, 288(a1)
    lbu	t0, 293(a1)
    lbu	t1, 294(a1)
    lbu	t2, 295(a1)
    lbu	t3, 292(a1)
    lbu	t4, 290(a1)
    lbu	t5, 291(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.10:                               # %next.384.9
    lbu	a6, 297(a1)
    lbu	a7, 296(a1)
    lbu	t0, 301(a1)
    lbu	t1, 302(a1)
    lbu	t2, 303(a1)
    lbu	t3, 300(a1)
    lbu	t4, 298(a1)
    lbu	t5, 299(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    bltu	a4, a6, .LBB7_19
# %bb.11:                               # %next.384.10
    lbu	a5, 305(a1)
    lbu	a6, 304(a1)
    lbu	a7, 309(a1)
    lbu	t0, 310(a1)
    lbu	t1, 311(a1)
    lbu	t2, 308(a1)
    lbu	t3, 306(a1)
    lbu	t4, 307(a1)
    slli	a5, a5, 8
    or	a5, a5, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a5, t0, a5
    slli	a6, a6, 32
    or	a5, a6, a5
    bltu	a4, a5, .LBB7_19
# %bb.12:                               # %next.384.11
    lbu	a0, 33(a1)
    lbu	a5, 34(a1)
    lbu	a6, 32(a1)
    lbu	a7, 35(a1)
    srli	t0, a4, 8
    srli	t1, a4, 16
    lbu	t2, 37(a1)
    slli	a0, a0, 8
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a0, a0, a6
    or	a5, a7, a5
    lbu	a6, 36(a1)
    lbu	a7, 38(a1)
    lbu	t3, 39(a1)
    srli	t4, a4, 24
    or	a0, a0, a5
    srli	a5, a4, 32
    slli	t2, t2, 8
    or	a6, t2, a6
    srli	t2, a4, 40
    slli	a7, a7, 16
    slli	t3, t3, 24
    or	a7, t3, a7
    srli	t3, a4, 48
    or	a6, a7, a6
    srli	a7, a4, 56
    slli	a6, a6, 32
    sb	a5, 28(a1)
    sb	t2, 29(a1)
    sb	t3, 30(a1)
    sb	a7, 31(a1)
    or	a0, a6, a0
    sb	a4, 24(a1)
    sb	t0, 25(a1)
    sb	t1, 26(a1)
    sb	t4, 27(a1)
    bgeu	a4, a0, .LBB7_14
# %bb.13:                               # %next.400
    sb	zero, 36(a1)
    sb	zero, 37(a1)
    sb	zero, 38(a1)
    sb	zero, 39(a1)
    sb	zero, 32(a1)
    sb	zero, 33(a1)
    sb	zero, 34(a1)
    sb	zero, 35(a1)
.LBB7_14:                               # %bb.word.preheader
    bgeu	a4, a3, .LBB7_18
# %bb.15:
    mv	s4, a4
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(frame_ir_kill)
    ld	s1, %pcrel_lo(.Lpcrel_hi11)(a0)
    lui	s2, 2
    add	s2, s2, a2
.LBB7_16:                               # %next.407
                                        # =>This Inner Loop Header: Depth=1
    srli	a0, a3, 8
    srli	a1, a3, 16
    srli	a4, a3, 24
    srli	a5, a3, 32
    srli	a6, a3, 40
    srli	a7, a3, 48
    srli	t0, a3, 56
    sb	a5, 4(s2)
    sb	a6, 5(s2)
    sb	a7, 6(s2)
    sb	t0, 7(s2)
    sb	a3, 0(s2)
    sb	a0, 1(s2)
    sb	a1, 2(s2)
    sb	a4, 3(s2)
    mv	a0, a2
    mv	a1, s1
    mv	s3, a2
    mv	a2, s2
    mv	s5, a3
    li	a3, 0
    call	asmx_render
    mv	a0, s3
    mv	a1, s0
    call	fputs
    mv	a1, a0
    li	a0, -1
    beq	a1, a0, .LBB7_19
# %bb.17:                               # %bb.word
                                        #   in Loop: Header=BB7_16 Depth=1
    mv	a2, s3
    addi	a3, s5, -8
    bltu	s4, a3, .LBB7_16
.LBB7_18:
    li	a0, 1
.LBB7_19:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end7:
    .size	frame_release, .Lfunc_end7-frame_release
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_x86_call_clobbers     # -- Begin function asmx_emit_x86_call_clobbers
    .p2align	1
    .type	asmx_emit_x86_call_clobbers,@function
asmx_emit_x86_call_clobbers:            # @asmx_emit_x86_call_clobbers
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    mv	s0, a1
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(frame_x86_clobbers)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	s2, a0
    li	a0, 0
    call	asmx_x86_packed_name
    mv	a3, a0
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(frame_x86_fp_clobbers)
    ld	s1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 1
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 2
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 3
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 4
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 5
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 6
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 7
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 8
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 9
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 10
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 11
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 12
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 13
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 14
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    call	asmx_render
    mv	s2, a0
    li	a0, 15
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end8:
    .size	asmx_emit_x86_call_clobbers, .Lfunc_end8-asmx_emit_x86_call_clobbers
    .cfi_endproc
                                        # -- End function
    .globl	frame_direct_call               # -- Begin function frame_direct_call
    .p2align	1
    .type	frame_direct_call,@function
frame_direct_call:                      # @frame_direct_call
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -176
    .cfi_def_cfa_offset 176
    sd	ra, 168(sp)                     # 8-byte Folded Spill
    sd	s0, 160(sp)                     # 8-byte Folded Spill
    sd	s1, 152(sp)                     # 8-byte Folded Spill
    sd	s2, 144(sp)                     # 8-byte Folded Spill
    sd	s3, 136(sp)                     # 8-byte Folded Spill
    sd	s4, 128(sp)                     # 8-byte Folded Spill
    sd	s5, 120(sp)                     # 8-byte Folded Spill
    sd	s6, 112(sp)                     # 8-byte Folded Spill
    sd	s7, 104(sp)                     # 8-byte Folded Spill
    sd	s8, 96(sp)                      # 8-byte Folded Spill
    sd	s9, 88(sp)                      # 8-byte Folded Spill
    sd	s10, 80(sp)                     # 8-byte Folded Spill
    sd	s11, 72(sp)                     # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_offset s8, -80
    .cfi_offset s9, -88
    .cfi_offset s10, -96
    .cfi_offset s11, -104
    .cfi_remember_state
    mv	s3, a7
    mv	s1, a4
    mv	s0, a3
    li	a4, 2
    mv	a3, a0
    beq	a2, a4, .LBB9_3
# %bb.1:                                # %next.470
    addi	a0, s0, -3
    andi	a4, a6, 1
    snez	a0, a0
    seqz	a4, a4
    or	a0, a0, a4
    beqz	a0, .LBB9_3
.LBB9_2:
    li	a0, -1
    j	.LBB9_12
.LBB9_3:                                # %bb.alignment
    lbu	a0, 25(s1)
    lbu	a4, 24(s1)
    lbu	a7, 29(s1)
    lbu	t0, 30(s1)
    lbu	t1, 31(s1)
    lbu	t2, 28(s1)
    lbu	t3, 26(s1)
    lbu	t4, 27(s1)
    slli	a0, a0, 8
    or	a0, a0, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a4, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a4, a7, a4
    or	a0, t0, a0
    slli	a4, a4, 32
    or	a4, a4, a0
    beqz	s3, .LBB9_11
# %bb.4:                                # %bb.tail_alignment
    li	a0, -1
    bnez	a4, .LBB9_12
# %bb.5:                                # %next.508
    lbu	a4, 50(s1)
    beqz	a4, .LBB9_12
# %bb.6:                                # %next.512
    li	a0, 1
    beq	s0, a0, .LBB9_15
.LBB9_7:                                # %next.523
    mv	s5, a2
    mv	s4, a3
    mv	s2, a5
    mv	a0, s0
    mv	s6, a1
    li	a1, 0
    mv	s7, a6
    call	asmx_native_parameter
    mv	a1, s6
    mv	s6, a0
    lbu	a0, 9(a1)
    lbu	a2, 8(a1)
    lbu	a3, 13(a1)
    lbu	a4, 14(a1)
    lbu	a5, 15(a1)
    lbu	a6, 12(a1)
    lbu	a7, 10(a1)
    lbu	t0, 11(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	s8, a2, a0
    beqz	s7, .LBB9_20
# %bb.8:                                # %next.525
    li	a0, 2
    bne	s0, a0, .LBB9_23
# %bb.9:                                # %bb.arm_pointer
    li	a1, 120
    mv	a0, s8
    mv	a2, s2
    call	asmx_arm_register
    mv	s11, a0
    li	a0, -1
    beqz	s11, .LBB9_12
# %bb.10:                               # %next.546
    lbu	a2, 0(s11)
    li	a3, 48
    mv	a1, s2
    beq	a2, a3, .LBB9_12
    j	.LBB9_25
.LBB9_11:                               # %next.483
    lbu	a7, 49(s1)
    li	a0, -1
    beqz	a7, .LBB9_13
.LBB9_12:                               # %common.ret
    ld	ra, 168(sp)                     # 8-byte Folded Reload
    ld	s0, 160(sp)                     # 8-byte Folded Reload
    ld	s1, 152(sp)                     # 8-byte Folded Reload
    ld	s2, 144(sp)                     # 8-byte Folded Reload
    ld	s3, 136(sp)                     # 8-byte Folded Reload
    ld	s4, 128(sp)                     # 8-byte Folded Reload
    ld	s5, 120(sp)                     # 8-byte Folded Reload
    ld	s6, 112(sp)                     # 8-byte Folded Reload
    ld	s7, 104(sp)                     # 8-byte Folded Reload
    ld	s8, 96(sp)                      # 8-byte Folded Reload
    ld	s9, 88(sp)                      # 8-byte Folded Reload
    ld	s10, 80(sp)                     # 8-byte Folded Reload
    ld	s11, 72(sp)                     # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    .cfi_restore s9
    .cfi_restore s10
    .cfi_restore s11
    addi	sp, sp, 176
    .cfi_def_cfa_offset 0
    ret
.LBB9_13:                               # %next.487
    .cfi_restore_state
    li	a7, 1
    andi	a4, a4, 15
    bne	s0, a7, .LBB9_17
# %bb.14:                               # %bb.x86_alignment
    li	a2, 8
    bne	a4, a2, .LBB9_12
.LBB9_15:                               # %bb.x86_pointer
    lbu	a0, 9(a1)
    lbu	a2, 8(a1)
    lbu	a4, 13(a1)
    lbu	a6, 14(a1)
    lbu	a7, 15(a1)
    lbu	t0, 12(a1)
    lbu	t1, 10(a1)
    lbu	a1, 11(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a4, a4, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a4, t0
    or	a4, a7, a6
    slli	t1, t1, 16
    slli	a1, a1, 24
    or	a1, a1, t1
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s8, a2, a0
    lbu	a0, 0(s8)
    mv	s4, a3
    mv	s2, a5
    li	a1, 42
    bne	a0, a1, .LBB9_19
# %bb.16:                               # %next.558
    addi	a0, s8, 1
    li	a1, 56
    call	asmx_x86_register
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(frame_rax)
    ld	s6, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB9_24
.LBB9_17:                               # %next.491
    bnez	a4, .LBB9_12
# %bb.18:                               # %next.493
    lbu	a4, 33(s1)
    lbu	a7, 32(s1)
    lbu	t0, 37(s1)
    lbu	t1, 38(s1)
    lbu	t2, 39(s1)
    lbu	t3, 36(s1)
    lbu	t4, 34(s1)
    lbu	t5, 35(s1)
    slli	a4, a4, 8
    or	a4, a4, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a4, t1, a4
    slli	a7, a7, 32
    or	a4, a7, a4
    bnez	a4, .LBB9_7
    j	.LBB9_12
.LBB9_19:
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(frame_rax)
    ld	s6, %pcrel_lo(.Lpcrel_hi14)(a0)
.LBB9_20:                               # %bb.direct_contract
    mv	a0, s8
    mv	a1, s1
    call	asmx_get_native_call_signature
    mv	s9, a0
    li	a0, -1
    beqz	s9, .LBB9_12
# %bb.21:                               # %next.599
    lbu	a1, 9(s9)
    lbu	a2, 8(s9)
    lbu	a3, 13(s9)
    lbu	a4, 14(s9)
    lbu	a5, 15(s9)
    lbu	a6, 12(s9)
    lbu	a7, 10(s9)
    lbu	t0, 11(s9)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    li	a2, 2
    bltu	a2, a1, .LBB9_12
# %bb.22:
    sd	s4, 64(sp)                      # 8-byte Folded Spill
    li	s11, 0
    j	.LBB9_28
.LBB9_23:                               # %next.529
    mv	a0, a1
    mv	a1, s5
    mv	a2, s2
    mv	a3, s3
    call	frame_rv_indirect_pointer
.LBB9_24:                               # %bb.pointer_contract
    mv	s11, a0
    mv	a1, s2
    beqz	a0, .LBB9_2
.LBB9_25:                               # %next.566
    sd	s4, 64(sp)                      # 8-byte Folded Spill
    lbu	a0, 145(s1)
    lbu	a2, 144(s1)
    lbu	a3, 146(s1)
    lbu	a4, 147(s1)
    lbu	a5, 149(s1)
    slli	a0, a0, 8
    or	a0, a0, a2
    lbu	a2, 148(s1)
    lbu	a6, 150(s1)
    lbu	a7, 151(s1)
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    or	a2, a2, a5
    lui	a4, 2
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a7, a6
    addi	a4, a4, 8
    add	a4, a4, a1
    or	a2, a2, a5
    or	a0, a0, a3
    slli	a2, a2, 32
    addi	s8, a4, -200
    or	a2, a2, a0
    mv	a0, s8
    mv	s2, a1
    call	asmx_native_indirect_name
    mv	a0, s8
    mv	a1, s1
    call	asmx_get_native_signature
    mv	s9, a0
    li	a0, -1
    beqz	s9, .LBB9_12
# %bb.26:                               # %next.584
    lbu	a1, 9(s9)
    lbu	a2, 8(s9)
    lbu	a3, 13(s9)
    lbu	a4, 14(s9)
    lbu	a5, 15(s9)
    lbu	a6, 12(s9)
    lbu	a7, 10(s9)
    lbu	t0, 11(s9)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    li	a2, 3
    bne	a1, a2, .LBB9_12
# %bb.27:                               # %next.590
    sb	zero, 12(s9)
    sb	zero, 13(s9)
    sb	zero, 14(s9)
    sb	zero, 15(s9)
    li	a0, 4
    sb	a0, 8(s9)
    sb	zero, 9(s9)
    sb	zero, 10(s9)
    sb	zero, 11(s9)
.LBB9_28:                               # %bb.register_contract
    mv	a0, s9
    mv	a1, s0
    call	asmx_native_word_contract
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB9_12
# %bb.29:                               # %next.612
    lbu	a5, 16(s9)
    lbu	a6, 17(s9)
    lbu	a7, 20(s9)
    lbu	t0, 21(s9)
    lbu	t1, 22(s9)
    lbu	t2, 23(s9)
    lbu	a1, 0(s9)
    lbu	a4, 1(s9)
    lbu	a2, 2(s9)
    lbu	a3, 3(s9)
    lbu	t3, 18(s9)
    lbu	t4, 19(s9)
    slli	a6, a6, 8
    or	t5, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	t6, t0, a7
    or	t1, t2, t1
    lbu	a5, 4(s9)
    lbu	t0, 5(s9)
    lbu	a6, 6(s9)
    lbu	a7, 7(s9)
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t2, t4, t3
    or	t1, t1, t6
    or	t2, t2, t5
    slli	t1, t1, 32
    or	s7, t1, t2
    beqz	s3, .LBB9_31
# %bb.30:                               # %next.618
    lbu	t1, 153(s1)
    lbu	t2, 152(s1)
    lbu	t3, 157(s1)
    lbu	t4, 158(s1)
    lbu	t5, 159(s1)
    lbu	t6, 156(s1)
    lbu	s4, 154(s1)
    lbu	s5, 155(s1)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s4, s4, 16
    slli	s5, s5, 24
    or	t4, s5, s4
    or	t2, t3, t2
    or	t1, t4, t1
    slli	t2, t2, 32
    or	t1, t2, t1
    seqz	t2, s7
    seqz	t3, t1
    add	t2, t2, s7
    add	t1, t1, t3
    bne	t1, t2, .LBB9_12
.LBB9_31:                               # %bb.register_result
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 32(sp)                      # 8-byte Folded Spill
    slli	a4, a4, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	t0, t0, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, t0, a5
    or	a4, a7, a6
    or	a2, a2, a3
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	s6, a0, a1
    lui	s5, 2
    addi	s4, s5, 8
    andi	a0, s7, -2
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    mv	a3, s2
    add	s5, s5, s2
    add	s4, s4, s2
    sd	s7, 56(sp)                      # 8-byte Folded Spill
    beqz	s6, .LBB9_47
# %bb.32:                               # %next.651.lr.ph
    sd	s11, 8(sp)                      # 8-byte Folded Spill
    sd	s8, 16(sp)                      # 8-byte Folded Spill
    li	s10, 0
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(frame_ir_rv_unbox)
    addi	s8, s9, 24
    ld	a0, %pcrel_lo(.Lpcrel_hi16)(a0)
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    add	s11, s8, s6
    li	s3, 4
    li	a1, 1
    mv	s7, a3
    j	.LBB9_37
.LBB9_33:                               # %bb.next_float
                                        #   in Loop: Header=BB9_37 Depth=1
    li	a1, 1
    mv	a3, s2
.LBB9_34:                               # %bb.next_float
                                        #   in Loop: Header=BB9_37 Depth=1
    mv	s7, a0
.LBB9_35:                               # %bb.next_float
                                        #   in Loop: Header=BB9_37 Depth=1
    addi	s10, s10, 1
.LBB9_36:                               # %bb.next_prepared
                                        #   in Loop: Header=BB9_37 Depth=1
    addi	s8, s8, 1
    beq	s8, s11, .LBB9_46
.LBB9_37:                               # %next.651
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s8)
    bltu	a0, s3, .LBB9_36
# %bb.38:                               # %next.660
                                        #   in Loop: Header=BB9_37 Depth=1
    bne	s0, a1, .LBB9_41
# %bb.39:                               # %bb.prepare_sse
                                        #   in Loop: Header=BB9_37 Depth=1
    beq	a0, s3, .LBB9_35
# %bb.40:                               # %next.694
                                        #   in Loop: Header=BB9_37 Depth=1
    sltiu	a0, a0, 7
    xori	s2, a0, 1
    slli	s2, s2, 1
    mv	a0, s10
    mv	s3, s11
    mv	s11, s4
    mv	s4, a3
    call	asmx_x86_packed_name
    mv	a2, a0
    mv	a0, s7
    mv	a1, s5
    mv	a3, s2
    call	asmx_x86_sync_low
    li	a1, 1
    mv	a3, s4
    mv	s4, s11
    mv	s11, s3
    li	s3, 4
    j	.LBB9_34
.LBB9_41:                               # %next.662
                                        #   in Loop: Header=BB9_37 Depth=1
    li	a2, 2
    bne	s0, a2, .LBB9_44
# %bb.42:                               # %bb.prepare_neon
                                        #   in Loop: Header=BB9_37 Depth=1
    li	a2, 7
    bltu	a0, a2, .LBB9_35
# %bb.43:                               # %next.714
                                        #   in Loop: Header=BB9_37 Depth=1
    mv	a0, s10
    mv	s2, a3
    call	asmx_arm_fp_name
    mv	a2, a0
    mv	a0, s7
    mv	a1, s5
    li	a3, 0
    call	asmx_arm_vector_low
    j	.LBB9_33
.LBB9_44:                               # %next.664
                                        #   in Loop: Header=BB9_37 Depth=1
    bne	a0, s3, .LBB9_35
# %bb.45:                               # %next.668
                                        #   in Loop: Header=BB9_37 Depth=1
    li	a2, 4
    mv	a0, s0
    mv	a1, s10
    mv	s2, a3
    call	asmx_native_fp_register
    srli	a1, s10, 8
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    srli	t1, s10, 16
    srli	t2, s10, 24
    srli	t3, s10, 32
    srli	t4, s10, 40
    srli	t5, s10, 48
    srli	t6, s10, 56
    sb	t3, 4(s5)
    sb	t4, 5(s5)
    sb	t5, 6(s5)
    sb	t6, 7(s5)
    sb	s10, 0(s5)
    sb	a1, 1(s5)
    sb	t1, 2(s5)
    sb	t2, 3(s5)
    sb	a5, 4(s4)
    sb	a6, 5(s4)
    sb	a7, 6(s4)
    sb	t0, 7(s4)
    sb	a0, 0(s4)
    sb	a2, 1(s4)
    sb	a3, 2(s4)
    sb	a4, 3(s4)
    mv	a0, s7
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    mv	a2, s5
    li	a3, 0
    call	asmx_render
    j	.LBB9_33
.LBB9_46:
    mv	a0, s7
    ld	s7, 56(sp)                      # 8-byte Folded Reload
    ld	s8, 16(sp)                      # 8-byte Folded Reload
    ld	s11, 8(sp)                      # 8-byte Folded Reload
    j	.LBB9_48
.LBB9_47:                               # %bb.register_result.bb.write_call_crit_edge
    mv	a0, a3
.LBB9_48:                               # %bb.write_call
    li	a2, 4
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    beq	a1, a2, .LBB9_50
# %bb.49:                               # %bb.write_call
    ld	s10, 32(sp)                     # 8-byte Folded Reload
    j	.LBB9_51
.LBB9_50:
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(frame_ir_fp_temp)
    ld	s10, %pcrel_lo(.Lpcrel_hi17)(a1)
.LBB9_51:                               # %bb.write_call
    li	a1, 6
    bgeu	a1, s7, .LBB9_53
# %bb.52:
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(frame_ir_vector_temp)
    ld	s10, %pcrel_lo(.Lpcrel_hi18)(a1)
.LBB9_53:                               # %bb.write_call
    srli	t0, s10, 8
    srli	a1, s10, 16
    srli	a2, s10, 24
    srli	a4, s10, 32
    srli	a5, s10, 40
    srli	a6, s10, 48
    srli	a7, s10, 56
    sb	a4, 4(s4)
    sb	a5, 5(s4)
    sb	a6, 6(s4)
    sb	a7, 7(s4)
    sb	s10, 0(s4)
    sb	t0, 1(s4)
    sb	a1, 2(s4)
    sb	a2, 3(s4)
    beqz	s11, .LBB9_55
# %bb.54:                               # %next.746
    srli	a2, s11, 8
    srli	a4, s11, 16
    srli	a5, s11, 24
    srli	a6, s11, 32
    srli	a7, s11, 40
    srli	t0, s11, 48
    srli	t1, s11, 56
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(frame_ir_icall_void)
.Lpcrel_hi22:
    auipc	t2, %got_pcrel_hi(frame_ir_icall)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    ld	t2, %pcrel_lo(.Lpcrel_hi22)(t2)
    sb	a6, 12(s4)
    sb	a7, 13(s4)
    sb	t0, 14(s4)
    sb	t1, 15(s4)
    sb	s11, 8(s4)
    sb	a2, 9(s4)
    sb	a4, 10(s4)
    sb	a5, 11(s4)
    j	.LBB9_56
.LBB9_55:
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(frame_ir_call_void)
.Lpcrel_hi20:
    auipc	a2, %got_pcrel_hi(frame_ir_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    ld	t2, %pcrel_lo(.Lpcrel_hi20)(a2)
.LBB9_56:                               # %bb.call_format
    sd	a3, 40(sp)                      # 8-byte Folded Spill
    li	a2, 6
    beq	s7, a2, .LBB9_58
# %bb.57:                               # %bb.call_format
    mv	a1, t2
.LBB9_58:                               # %bb.call_format
    mv	a2, s5
    mv	a3, s8
    call	asmx_render
    beqz	s6, .LBB9_70
# %bb.59:                               # %next.769.lr.ph
    li	s2, 0
    li	s7, 0
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(frame_ir_rv_argument)
.Lpcrel_hi24:
    auipc	a2, %got_pcrel_hi(frame_ir_parameter)
    ld	s3, %pcrel_lo(.Lpcrel_hi23)(a1)
    ld	s11, %pcrel_lo(.Lpcrel_hi24)(a2)
    addi	s9, s9, 24
    li	s4, 3
    j	.LBB9_64
.LBB9_60:                               # %next.778
                                        #   in Loop: Header=BB9_64 Depth=1
    mv	s8, a0
    mv	a0, s0
    mv	a1, s2
    call	asmx_native_parameter
    beqz	a0, .LBB9_2
# %bb.61:                               # %next.785
                                        #   in Loop: Header=BB9_64 Depth=1
    mv	a3, a0
    addi	s2, s2, 1
.LBB9_62:                               # %bb.regular_argument
                                        #   in Loop: Header=BB9_64 Depth=1
    mv	a0, s8
    mv	a1, s11
    mv	a2, s5
.LBB9_63:                               # %bb.next_argument
                                        #   in Loop: Header=BB9_64 Depth=1
    call	asmx_render
    addi	s6, s6, -1
    addi	s9, s9, 1
    beqz	s6, .LBB9_70
.LBB9_64:                               # %next.769
                                        # =>This Inner Loop Header: Depth=1
    lbu	a2, 0(s9)
    bgeu	s4, a2, .LBB9_60
# %bb.65:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_64 Depth=1
    bne	s0, s4, .LBB9_68
# %bb.66:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_64 Depth=1
    li	a1, 4
    bne	a2, a1, .LBB9_68
# %bb.67:                               # %bb.unboxed_argument
                                        #   in Loop: Header=BB9_64 Depth=1
    srli	a1, s7, 8
    srli	a2, s7, 16
    srli	a3, s7, 24
    srli	a4, s7, 32
    srli	a5, s7, 40
    srli	a6, s7, 48
    srli	a7, s7, 56
    sb	a4, 4(s5)
    sb	a5, 5(s5)
    sb	a6, 6(s5)
    sb	a7, 7(s5)
    sb	s7, 0(s5)
    sb	a1, 1(s5)
    sb	a2, 2(s5)
    sb	a3, 3(s5)
    addi	s7, s7, 1
    mv	a1, s3
    mv	a2, s5
    li	a3, 0
    j	.LBB9_63
.LBB9_68:                               # %next.794
                                        #   in Loop: Header=BB9_64 Depth=1
    mv	s8, a0
    mv	a0, s0
    mv	a1, s7
    call	asmx_native_fp_register
    beqz	a0, .LBB9_2
# %bb.69:                               # %next.803
                                        #   in Loop: Header=BB9_64 Depth=1
    mv	a3, a0
    addi	s7, s7, 1
    j	.LBB9_62
.LBB9_70:                               # %bb.call_end
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    beqz	a1, .LBB9_73
# %bb.71:                               # %next.833
    li	a1, 6
    ld	a2, 56(sp)                      # 8-byte Folded Reload
    beq	a2, a1, .LBB9_75
# %bb.72:                               # %next.833
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(frame_ir_tail_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    j	.LBB9_76
.LBB9_73:                               # %bb.clobbers
    li	a1, 1
    ld	s7, 56(sp)                      # 8-byte Folded Reload
    bne	s0, a1, .LBB9_79
# %bb.74:                               # %bb.x86_clobbers
    sb	zero, 40(s1)
    mv	a1, s5
    call	asmx_emit_x86_call_clobbers
    mv	s1, a0
    ld	s6, 32(sp)                      # 8-byte Folded Reload
    j	.LBB9_88
.LBB9_75:
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(frame_ir_tail_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
.LBB9_76:                               # %next.833
    mv	a2, s5
    mv	a3, s10
    call	asmx_render
    li	s3, 2
.LBB9_77:                               # %common.ret.sink.split
    ld	a0, 40(sp)                      # 8-byte Folded Reload
.LBB9_78:                               # %common.ret.sink.split
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    call	fputs
    sltiu	a0, a0, -1
    addi	a0, a0, -1
    or	a0, a0, s3
    j	.LBB9_12
.LBB9_79:                               # %next.872
    li	s2, 2
    sb	zero, 50(s1)
    ld	s6, 32(sp)                      # 8-byte Folded Reload
    beq	s0, s2, .LBB9_81
# %bb.80:                               # %next.872
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(frame_rv_clobbers)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    j	.LBB9_82
.LBB9_81:
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(frame_arm_clobbers)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
.LBB9_82:                               # %next.872
    beq	s0, s2, .LBB9_84
# %bb.83:                               # %next.872
.Lpcrel_hi30:
    auipc	a2, %got_pcrel_hi(frame_rv_fp_clobbers)
    ld	s1, %pcrel_lo(.Lpcrel_hi30)(a2)
    j	.LBB9_85
.LBB9_84:
.Lpcrel_hi29:
    auipc	a2, %got_pcrel_hi(frame_arm_fp_clobbers)
    ld	s1, %pcrel_lo(.Lpcrel_hi29)(a2)
.LBB9_85:                               # %next.872
    mv	a2, s5
    li	a3, 0
    call	asmx_render
    mv	a1, s1
    mv	a2, s5
    li	a3, 0
    call	asmx_render
    mv	s1, a0
    bne	s0, s2, .LBB9_88
# %bb.86:                               # %next.917.preheader
    li	s2, 0
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(frame_arm_fp_upper)
    ld	s3, %pcrel_lo(.Lpcrel_hi31)(a0)
    li	s4, 32
.LBB9_87:                               # %next.917
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    call	asmx_arm_fp_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s3
    mv	a2, s5
    call	asmx_render
    addi	s2, s2, 1
    mv	s1, a0
    bne	s2, s4, .LBB9_87
.LBB9_88:                               # %bb.assign_result
    li	a0, 3
    bgeu	a0, s7, .LBB9_92
# %bb.89:                               # %bb.result_code
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(frame_ir_kill_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a0)
    mv	a0, s1
    mv	a2, s5
    mv	a3, s6
    call	asmx_render
    li	a1, 6
    bgeu	a1, s7, .LBB9_95
# %bb.90:                               # %bb.vector_copy
    mv	s6, a0
    li	a1, 12
    bltu	a1, s7, .LBB9_99
# %bb.91:                               # %bb.vector_copy
    li	s3, 2
    j	.LBB9_100
.LBB9_92:                               # %next.940
    li	s3, 1
    bne	s0, a0, .LBB9_77
# %bb.93:                               # %next.940
    li	a0, 2
    bne	s7, a0, .LBB9_77
# %bb.94:                               # %next.960.thread
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(frame_ir_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a0, s1
    mv	a2, s5
    mv	a3, s6
    call	asmx_render
    j	.LBB9_77
.LBB9_95:                               # %next.960
    li	a1, 4
    li	s3, 1
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    bne	a2, a1, .LBB9_77
# %bb.96:                               # %next.962
    mv	s2, a0
    mv	a0, s0
    li	a1, 0
    mv	a2, s7
    call	asmx_native_fp_register
    mv	s1, a0
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(frame_ir_fp_copy)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s2
    mv	a2, s5
    mv	a3, s1
    call	asmx_render
    li	a1, 3
    bne	s0, a1, .LBB9_105
# %bb.97:                               # %next.962
    li	a1, 4
    bne	s7, a1, .LBB9_105
# %bb.98:                               # %bb.box_result
    mv	a1, s5
    mv	a2, s1
    call	asmx_rv_box_float
    j	.LBB9_77
.LBB9_99:
    li	s3, 4
.LBB9_100:                              # %bb.vector_copy
    mv	a0, s0
    li	a1, 0
    mv	a2, s7
    call	asmx_native_fp_register
    mv	s1, a0
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(frame_ir_vector_copy)
    ld	s2, %pcrel_lo(.Lpcrel_hi35)(a0)
    li	s4, 0
    mv	a0, s6
.LBB9_101:                              # %next.1017
                                        # =>This Inner Loop Header: Depth=1
    sb	zero, 4(s5)
    sb	zero, 5(s5)
    sb	zero, 6(s5)
    sb	zero, 7(s5)
    sb	s4, 0(s5)
    sb	zero, 1(s5)
    sb	zero, 2(s5)
    sb	zero, 3(s5)
    mv	a1, s2
    mv	a2, s5
    mv	a3, s1
    call	asmx_render
    addi	s4, s4, 1
    bne	s3, s4, .LBB9_101
# %bb.102:                              # %bb.finish_vector
    li	s3, 1
    bne	s0, s3, .LBB9_104
# %bb.103:                              # %next.1034
    li	a3, 3
    mv	a1, s5
    mv	a2, s1
    call	asmx_x86_sync_low
    j	.LBB9_77
.LBB9_104:                              # %bb.unpack_neon
    li	a3, 1
    mv	a1, s5
    mv	a2, s1
    call	asmx_arm_vector_low
    j	.LBB9_77
.LBB9_105:                              # %next.985
    li	s3, 1
    bne	s0, s3, .LBB9_77
# %bb.106:                              # %next.985
    mv	s0, a0
    li	a1, 5
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    bne	s7, a1, .LBB9_78
# %bb.107:                              # %next.992
    li	a0, 0
    call	asmx_x86_packed_name
    mv	a2, a0
    li	a3, 1
    mv	a0, s0
    mv	a1, s5
    li	s3, 1
    call	asmx_x86_sync_low
    j	.LBB9_77
.Lfunc_end9:
    .size	frame_direct_call, .Lfunc_end9-frame_direct_call
    .cfi_endproc
                                        # -- End function
    .globl	x86_frame_instruction           # -- Begin function x86_frame_instruction
    .p2align	1
    .type	x86_frame_instruction,@function
x86_frame_instruction:                  # @x86_frame_instruction
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    sd	s8, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_offset s8, -80
    .cfi_remember_state
    mv	s0, a4
    mv	s2, a3
    mv	s5, a2
    mv	s3, a1
    mv	s1, a0
    lbu	a0, 1(a1)
    lbu	a1, 0(a1)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s6, a2, a0
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(frame_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a0)
    mv	a0, s6
    call	asmx_streq
    bnez	a0, .LBB10_2
# %bb.1:                                # %next.1084
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(frame_callq)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_3
.LBB10_2:                               # %bb.call_form
    li	a3, 1
    mv	a0, s1
    mv	a1, s3
    mv	a2, s5
    mv	a4, s2
    mv	a5, s0
    li	a6, 0
    li	a7, 0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_direct_call
.LBB10_3:                               # %next.1092
    .cfi_restore_state
    .cfi_remember_state
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(frame_push)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a0)
    mv	a0, s6
    call	asmx_streq
    mv	s4, a0
    bnez	a0, .LBB10_5
# %bb.4:                                # %next.1100
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(frame_pop)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_14
.LBB10_5:                               # %bb.push_pop
    li	a1, 2
    li	a0, -1
    bne	s5, a1, .LBB10_7
# %bb.6:                                # %next.1152
    lbu	a1, 49(s2)
    beqz	a1, .LBB10_8
.LBB10_7:                               # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB10_8:                               # %next.1156
    .cfi_restore_state
    .cfi_remember_state
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB10_61
# %bb.9:                                # %next.1164
    mv	s3, a0
    call	asmx_x86_preserved_index
    mv	s6, a0
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 26(s2)
    lbu	a3, 27(s2)
    slli	a0, a0, 8
    lbu	a4, 29(s2)
    lbu	a5, 30(s2)
    lbu	a6, 31(s2)
    lbu	a7, 28(s2)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    slli	a4, s6, 3
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    addi	s7, a4, 216
    or	s5, a1, a0
    beqz	s4, .LBB10_26
# %bb.10:                               # %next.1177
    addi	a3, s5, 8
    lui	a1, 1
    li	a0, -1
    bltu	a1, a3, .LBB10_7
# %bb.11:                               # %next.1183
    li	a0, -1
    beq	s6, a0, .LBB10_33
# %bb.12:                               # %next.1185
    add	a2, s7, s2
    lbu	a1, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 5(a2)
    lbu	a6, 6(a2)
    lbu	a7, 7(a2)
    lbu	t0, 4(a2)
    lbu	t1, 2(a2)
    lbu	t2, 3(a2)
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a1, a6, a1
    slli	a4, a4, 32
    or	a1, a1, a4
    bnez	a1, .LBB10_7
# %bb.13:                               # %next.1190
    li	a0, 0
    li	a4, 0
    li	a7, 0
    li	a5, 0
    li	a6, 0
    srli	t0, a3, 8
    sb	zero, 4(a2)
    sb	zero, 5(a2)
    sb	zero, 6(a2)
    sb	zero, 7(a2)
    sb	a3, 0(a2)
    sb	t0, 1(a2)
    sb	zero, 2(a2)
    sb	zero, 3(a2)
    j	.LBB10_34
.LBB10_14:                              # %next.1108
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(frame_subq)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a0)
    mv	a0, s6
    call	asmx_streq
    mv	s4, a0
    bnez	a0, .LBB10_16
# %bb.15:                               # %next.1116
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(frame_addq)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_30
.LBB10_16:                              # %bb.adjust
    li	a0, 4
    bne	s5, a0, .LBB10_32
# %bb.17:                               # %next.1269
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi45:
    auipc	a1, %got_pcrel_hi(frame_rsp)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a1)
    call	asmx_streq
    beqz	a0, .LBB10_7
# %bb.18:                               # %next.1279
    lbu	a1, 49(s2)
    li	a0, -1
    bnez	a1, .LBB10_7
# %bb.19:                               # %next.1283
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB10_7
# %bb.20:                               # %next.1291
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	t0, 11(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a2, 0(a1)
    li	a3, 36
    bne	a2, a3, .LBB10_7
# %bb.21:                               # %next.1299
    addi	a0, a1, 1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB10_61
# %bb.22:                               # %next.1308
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    lui	a0, 1
    andi	a2, a1, 7
    sltu	a0, a0, a1
    snez	a2, a2
    or	a2, a2, a0
    li	a0, -1
    bnez	a2, .LBB10_7
# %bb.23:                               # %next.1318
    lbu	a2, 25(s2)
    lbu	a3, 24(s2)
    lbu	a4, 29(s2)
    lbu	a5, 30(s2)
    lbu	a6, 31(s2)
    lbu	a7, 28(s2)
    lbu	t0, 26(s2)
    lbu	t1, 27(s2)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a3, a3, a2
    beqz	s4, .LBB10_55
# %bb.24:                               # %bb.expand
    add	a1, a1, a3
    lui	a2, 1
    bltu	a2, a1, .LBB10_7
# %bb.25:                               # %next.1350
    srli	a0, a1, 8
    sb	zero, 28(s2)
    sb	zero, 29(s2)
    sb	zero, 30(s2)
    sb	zero, 31(s2)
    sb	a1, 24(s2)
    sb	a0, 25(s2)
    sb	zero, 26(s2)
    sb	zero, 27(s2)
    li	a0, 1
    j	.LBB10_7
.LBB10_26:                              # %bb.pop_word
    li	a1, 8
    li	a0, -1
    bltu	s5, a1, .LBB10_7
# %bb.27:                               # %next.1215
    mv	a0, s2
    mv	a1, s5
    call	frame_preserved_slot
    mv	a1, a0
    li	a0, -1
    beq	s6, a0, .LBB10_36
# %bb.28:                               # %next.1222
    add	s7, s7, s2
    bne	a1, s7, .LBB10_7
# %bb.29:                               # %next.1230
    sb	zero, 4(s7)
    sb	zero, 5(s7)
    sb	zero, 6(s7)
    sb	zero, 7(s7)
    sb	zero, 0(s7)
    sb	zero, 1(s7)
    sb	zero, 2(s7)
    sb	zero, 3(s7)
    j	.LBB10_37
.LBB10_30:                              # %next.1124
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(frame_movq)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_7
# %bb.31:                               # %bb.move
    addi	s7, s5, -6
    li	s8, 1
    bgeu	s8, s7, .LBB10_40
.LBB10_32:
    li	a0, 0
    j	.LBB10_7
.LBB10_33:                              # %next.1183.bb.push_value_crit_edge
    li	a0, 0
    li	a1, 0
    li	a4, 0
    li	a7, 0
    li	a5, 0
    li	a6, 0
    srli	t0, a3, 8
.LBB10_34:                              # %bb.push_value
.Lpcrel_hi43:
    auipc	a2, %got_pcrel_hi(frame_ir_push)
    ld	a2, %pcrel_lo(.Lpcrel_hi43)(a2)
    sb	a3, 24(s2)
    sb	t0, 25(s2)
    sb	a0, 26(s2)
    sb	a1, 27(s2)
    sb	a4, 28(s2)
    sb	a7, 29(s2)
    mv	a0, s1
    mv	a1, s0
    mv	a4, s3
    sb	a5, 30(s2)
    sb	a6, 31(s2)
.LBB10_35:                              # %next.1479
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_write
.LBB10_36:                              # %bb.pop_ordinary
    .cfi_restore_state
    .cfi_remember_state
    bnez	a1, .LBB10_7
.LBB10_37:                              # %bb.pop_value
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(frame_ir_pop)
    ld	a2, %pcrel_lo(.Lpcrel_hi44)(a0)
    mv	a0, s1
    mv	a1, s0
    mv	a3, s5
    mv	a4, s3
    call	frame_write
    mv	a1, a0
    li	a0, -1
    beq	a1, a0, .LBB10_7
# %bb.38:                               # %next.1250
    addi	a4, s5, -8
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    mv	a3, s5
.LBB10_39:                              # %next.1327
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_release
.LBB10_40:                              # %next.1360
    .cfi_restore_state
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	s5, 0(a0)
    li	a0, 37
    bne	s5, a0, .LBB10_42
# %bb.41:
    li	s8, 3
.LBB10_42:                              # %next.1360
    add	s6, s8, s7
    slli	s6, s6, 3
    add	s4, s3, s6
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi46:
    auipc	a1, %got_pcrel_hi(frame_rsp)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a1)
    call	asmx_streq
    beqz	a0, .LBB10_7
# %bb.43:                               # %next.1386
    lbu	a1, 49(s2)
    li	a0, -1
    bnez	a1, .LBB10_7
# %bb.44:                               # %next.1390
    beqz	s7, .LBB10_47
# %bb.45:                               # %next.1392
    slli	s8, s8, 3
    add	s8, s8, s3
    lbu	a0, 1(s8)
    lbu	a1, 0(s8)
    lbu	a2, 5(s8)
    lbu	a3, 6(s8)
    lbu	a4, 7(s8)
    lbu	a5, 4(s8)
    lbu	a6, 2(s8)
    lbu	a7, 3(s8)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB10_61
# %bb.46:                               # %bb.address
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    andi	a2, a1, 7
    li	a0, -1
    bnez	a2, .LBB10_7
    j	.LBB10_48
.LBB10_47:
    li	a1, 0
.LBB10_48:                              # %next.1410
    lbu	a2, 25(s2)
    lbu	a3, 24(s2)
    lbu	a4, 29(s2)
    lbu	a5, 30(s2)
    lbu	a6, 31(s2)
    lbu	a7, 28(s2)
    lbu	t0, 26(s2)
    lbu	t1, 27(s2)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bgeu	a1, a2, .LBB10_7
# %bb.49:                               # %next.1417
    mv	s7, s4
    li	a0, 37
    sub	s4, a2, a1
    bne	s5, a0, .LBB10_51
# %bb.50:                               # %next.1422
    mv	a0, s2
    mv	a1, s4
    call	frame_preserved_slot
    bnez	a0, .LBB10_61
.LBB10_51:                              # %bb.brackets
    lbu	a1, 1(s7)
    lbu	a2, 0(s7)
    lbu	a3, 5(s7)
    lbu	a4, 6(s7)
    lbu	a5, 7(s7)
    lbu	a6, 4(s7)
    lbu	a7, 2(s7)
    lbu	a0, 3(s7)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 40
    bne	a0, a1, .LBB10_61
# %bb.52:                               # %next.1438
    lbu	a0, 17(s7)
    lbu	a1, 16(s7)
    lbu	a2, 21(s7)
    lbu	a3, 22(s7)
    lbu	a4, 23(s7)
    lbu	a5, 20(s7)
    lbu	a6, 18(s7)
    lbu	a7, 19(s7)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 41
    bne	a0, a1, .LBB10_61
# %bb.53:                               # %next.1449
    li	a0, 37
    bne	s5, a0, .LBB10_57
# %bb.54:                               # %next.1449
    li	a0, 16
    j	.LBB10_58
.LBB10_55:                              # %next.1322
    bltu	a3, a1, .LBB10_7
# %bb.56:                               # %next.1327
    sub	a4, a3, a1
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    j	.LBB10_39
.LBB10_57:
    addi	a0, s6, 24
.LBB10_58:                              # %next.1449
    add	a0, a0, s3
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB10_61
# %bb.59:                               # %next.1463
    li	a0, 37
    bne	s5, a0, .LBB10_62
# %bb.60:                               # %next.1463
    li	a0, 8
    j	.LBB10_63
.LBB10_61:
    li	a0, -1
    j	.LBB10_7
.LBB10_62:
    addi	a0, s6, 32
.LBB10_63:                              # %next.1463
    add	a0, a0, s3
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a1, 56
    call	asmx_x86_register
    mv	a4, a0
    li	a0, -1
    beqz	a4, .LBB10_7
# %bb.64:                               # %next.1479
    li	a0, 37
    beq	s5, a0, .LBB10_66
# %bb.65:                               # %next.1479
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(frame_ir_load)
    ld	a2, %pcrel_lo(.Lpcrel_hi48)(a0)
    j	.LBB10_67
.LBB10_66:
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(frame_ir_store)
    ld	a2, %pcrel_lo(.Lpcrel_hi47)(a0)
.LBB10_67:                              # %next.1479
    mv	a0, s1
    mv	a1, s0
    mv	a3, s4
    j	.LBB10_35
.Lfunc_end10:
    .size	x86_frame_instruction, .Lfunc_end10-x86_frame_instruction
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_register             # -- Begin function risc_frame_register
    .p2align	1
    .type	risc_frame_register,@function
risc_frame_register:                    # @risc_frame_register
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_remember_state
    mv	s1, a2
    mv	s0, a0
    li	a2, 2
    addi	a0, a1, -2
    beq	a1, a2, .LBB11_2
# %bb.1:                                # %entry
.Lpcrel_hi50:
    auipc	a1, %got_pcrel_hi(frame_ra)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a1)
    seqz	s2, a0
    bnez	s1, .LBB11_3
    j	.LBB11_4
.LBB11_2:
.Lpcrel_hi49:
    auipc	a1, %got_pcrel_hi(frame_x30)
    ld	a1, %pcrel_lo(.Lpcrel_hi49)(a1)
    seqz	s2, a0
    beqz	s1, .LBB11_4
.LBB11_3:                               # %entry
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
.LBB11_4:                               # %entry
    mv	a0, s0
    call	asmx_streq
    snez	a1, a0
    or	a1, a1, s2
    beqz	a1, .LBB11_6
# %bb.5:                                # %bb.done
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB11_6:                               # %next.1525
    .cfi_restore_state
    beqz	s1, .LBB11_8
# %bb.7:                                # %next.1525
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(frame_x2)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a0)
    j	.LBB11_9
.LBB11_8:
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(frame_x1)
    ld	a1, %pcrel_lo(.Lpcrel_hi52)(a0)
.LBB11_9:                               # %next.1525
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_streq
.Lfunc_end11:
    .size	risc_frame_register, .Lfunc_end11-risc_frame_register
    .cfi_endproc
                                        # -- End function
    .globl	frame_rv_indirect_pointer       # -- Begin function frame_rv_indirect_pointer
    .p2align	1
    .type	frame_rv_indirect_pointer,@function
frame_rv_indirect_pointer:              # @frame_rv_indirect_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    sd	s8, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_offset s8, -80
    .cfi_remember_state
    mv	s1, a0
    lbu	a0, 9(a0)
    lbu	a4, 8(s1)
    lbu	a5, 10(s1)
    lbu	a6, 11(s1)
    slli	a0, a0, 8
    lbu	a7, 13(s1)
    lbu	t0, 14(s1)
    lbu	t1, 15(s1)
    lbu	t2, 12(s1)
    or	a0, a0, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, a7, t2
    or	a6, t1, t0
    or	a0, a0, a4
    or	a4, a6, a5
    slli	a4, a4, 32
    li	a5, 2
    or	a0, a0, a4
    bne	a1, a5, .LBB12_3
.LBB12_1:                               # %bb.register
    call	asmx_rv_register
    beqz	a0, .LBB12_19
# %bb.2:                                # %next.1634
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB12_19
    j	.LBB12_20
.LBB12_3:                               # %next.1540
    mv	s3, a1
    mv	s0, a2
    beqz	a3, .LBB12_6
# %bb.4:                                # %bb.verifies_tail
    call	asmx_rv_register
    beqz	a0, .LBB12_19
# %bb.5:                                # %next.1556
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB12_8
    j	.LBB12_19
.LBB12_6:                               # %next.1544
.Lpcrel_hi54:
    auipc	a1, %got_pcrel_hi(frame_ra)
    ld	a1, %pcrel_lo(.Lpcrel_hi54)(a1)
    mv	s2, a0
    call	asmx_streq
    bnez	a0, .LBB12_8
# %bb.7:                                # %risc_frame_register.exit
.Lpcrel_hi55:
    auipc	a0, %got_pcrel_hi(frame_x1)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB12_19
.LBB12_8:                               # %bb.link_verified
    lbu	a0, 17(s1)
    lbu	a1, 16(s1)
    lbu	a2, 21(s1)
    lbu	a3, 22(s1)
    lbu	a4, 23(s1)
    lbu	a5, 20(s1)
    lbu	a6, 18(s1)
    lbu	a7, 19(s1)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB12_19
# %bb.9:                                # %next.1570
    li	a0, 4
    beq	s3, a0, .LBB12_21
# %bb.10:                               # %next.1570
    li	a0, 6
    beq	s3, a0, .LBB12_15
# %bb.11:                               # %next.1570
    li	a0, 7
    bne	s3, a0, .LBB12_19
# %bb.12:                               # %next.1582
    lbu	a0, 33(s1)
    lbu	a1, 32(s1)
    lbu	a2, 37(s1)
    lbu	a3, 38(s1)
    lbu	a4, 39(s1)
    lbu	a5, 36(s1)
    lbu	a6, 34(s1)
    lbu	a7, 35(s1)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    li	a0, 40
    bne	a1, a0, .LBB12_19
# %bb.13:                               # %next.1590
    lbu	a1, 49(s1)
    lbu	a2, 48(s1)
    lbu	a3, 53(s1)
    lbu	a4, 54(s1)
    lbu	a5, 55(s1)
    lbu	a6, 52(s1)
    lbu	a7, 50(s1)
    lbu	t0, 51(s1)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB12_19
# %bb.14:
    li	a1, 24
    j	.LBB12_17
.LBB12_15:                              # %bb.displacement
    lbu	a0, 33(s1)
    lbu	a1, 32(s1)
    lbu	a2, 37(s1)
    lbu	a3, 38(s1)
    lbu	a4, 39(s1)
    lbu	a5, 36(s1)
    lbu	a6, 34(s1)
    lbu	a7, 35(s1)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB12_19
# %bb.16:
    li	a0, 24
    li	a1, 40
.LBB12_17:                              # %bb.zero
    add	a1, a1, s1
    add	a0, a0, s1
    lbu	a2, 0(a1)
    lbu	a3, 1(a1)
    lbu	a4, 4(a1)
    lbu	a5, 5(a1)
    lbu	a6, 6(a1)
    lbu	a7, 7(a1)
    lbu	s1, 0(a0)
    lbu	s4, 1(a0)
    lbu	s2, 2(a0)
    lbu	s3, 3(a0)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    lbu	s5, 4(a0)
    lbu	s8, 5(a0)
    lbu	s6, 6(a0)
    lbu	s7, 7(a0)
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a0, a1, t0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB12_19
# %bb.18:                               # %next.1621
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    beqz	a0, .LBB12_22
.LBB12_19:                              # %bb.invalid
    li	a0, 0
.LBB12_20:                              # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB12_21:                              # %bb.register_form
    .cfi_restore_state
    lbu	a0, 25(s1)
    lbu	a1, 24(s1)
    lbu	a2, 29(s1)
    lbu	a3, 30(s1)
    lbu	a4, 31(s1)
    lbu	a5, 28(s1)
    lbu	a6, 26(s1)
    lbu	a7, 27(s1)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    j	.LBB12_1
.LBB12_22:
    slli	s4, s4, 8
    slli	s2, s2, 16
    slli	s3, s3, 24
    or	a0, s4, s1
    slli	s8, s8, 8
    slli	s6, s6, 16
    slli	s7, s7, 24
    or	a1, s8, s5
    or	a2, s7, s6
    or	a3, s3, s2
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    j	.LBB12_1
.Lfunc_end12:
    .size	frame_rv_indirect_pointer, .Lfunc_end12-frame_rv_indirect_pointer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lift_tail                  # -- Begin function asmx_lift_tail
    .p2align	1
    .type	asmx_lift_tail,@function
asmx_lift_tail:                         # @asmx_lift_tail
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_remember_state
    mv	s4, a1
    li	a1, 2
    bgeu	a2, a1, .LBB13_2
.LBB13_1:                               # %common.ret
    li	a0, 0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB13_2:                               # %next.1653
    .cfi_restore_state
    mv	s0, a5
    mv	s1, a4
    mv	s2, a3
    mv	s3, a2
    mv	s5, a0
    lbu	a0, 1(s4)
    lbu	a1, 2(s4)
    lbu	a2, 3(s4)
    lbu	a3, 0(s4)
    lbu	a4, 5(s4)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a5, 4(s4)
    lbu	a6, 6(s4)
    lbu	a7, 7(s4)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a4, a4, 8
    or	a4, a4, a5
    lbu	a1, 9(s4)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    lbu	a3, 8(s4)
    lbu	a5, 10(s4)
    lbu	a6, 11(s4)
    or	a2, a2, a4
    slli	a1, a1, 8
    lbu	a4, 12(s4)
    lbu	a7, 13(s4)
    lbu	t0, 14(s4)
    lbu	t1, 15(s4)
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a1, a3
    or	a3, a6, a5
    or	a1, a1, a3
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a3, a7, a4
    or	a4, t1, t0
    slli	a2, a2, 32
    or	a3, a3, a4
    slli	a3, a3, 32
    li	a4, 3
    or	s7, a2, a0
    or	s6, a3, a1
    beq	s2, a4, .LBB13_10
# %bb.3:                                # %next.1653
    li	a0, 2
    beq	s2, a0, .LBB13_8
# %bb.4:                                # %next.1653
    li	a0, 1
    bne	s2, a0, .LBB13_1
# %bb.5:                                # %bb.x86
.Lpcrel_hi56:
    auipc	a0, %got_pcrel_hi(frame_jmp)
    ld	a1, %pcrel_lo(.Lpcrel_hi56)(a0)
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB13_7
# %bb.6:                                # %next.1666
.Lpcrel_hi57:
    auipc	a0, %got_pcrel_hi(frame_jmpq)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB13_1
.LBB13_7:                               # %bb.x86_operand
    lbu	a0, 0(s6)
    li	a1, 42
    bne	a0, a1, .LBB13_18
    j	.LBB13_9
.LBB13_8:                               # %bb.arm
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(frame_br)
    ld	a1, %pcrel_lo(.Lpcrel_hi58)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB13_17
.LBB13_9:
    li	a6, 1
    j	.LBB13_20
.LBB13_10:                              # %bb.rv
.Lpcrel_hi60:
    auipc	a0, %got_pcrel_hi(frame_tail)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a0)
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB13_19
# %bb.11:                               # %next.1704
.Lpcrel_hi61:
    auipc	a0, %got_pcrel_hi(frame_j)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a0)
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB13_18
# %bb.12:                               # %next.1712
.Lpcrel_hi62:
    auipc	a0, %got_pcrel_hi(frame_jr)
    ld	a1, %pcrel_lo(.Lpcrel_hi62)(a0)
    mv	a0, s7
    call	asmx_streq
    li	a6, 1
    bnez	a0, .LBB13_20
# %bb.13:                               # %next.1720
.Lpcrel_hi63:
    auipc	a0, %got_pcrel_hi(frame_jalr)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a0)
    mv	a0, s7
    call	asmx_streq
    li	a1, 2
    beq	s3, a1, .LBB13_1
# %bb.14:                               # %next.1720
    beqz	a0, .LBB13_1
# %bb.15:                               # %next.1732
    mv	a0, s6
    call	asmx_rv_register
    li	a6, 1
    beqz	a0, .LBB13_1
# %bb.16:                               # %next.1737
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB13_20
    j	.LBB13_1
.LBB13_17:                              # %next.1688
.Lpcrel_hi59:
    auipc	a0, %got_pcrel_hi(frame_b)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB13_1
.LBB13_18:                              # %bb.named_branch
    mv	a0, s6
    mv	a1, s1
    call	asmx_get_native_call_signature
    beqz	a0, .LBB13_1
.LBB13_19:
    li	a6, 0
.LBB13_20:                              # %common.ret.sink.split
    li	a7, 1
    mv	a0, s5
    mv	a1, s4
    mv	a2, s3
    mv	a3, s2
    mv	a4, s1
    mv	a5, s0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_direct_call
.Lfunc_end13:
    .size	asmx_lift_tail, .Lfunc_end13-asmx_lift_tail
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_instruction          # -- Begin function risc_frame_instruction
    .p2align	1
    .type	risc_frame_instruction,@function
risc_frame_instruction:                 # @risc_frame_instruction
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_remember_state
    mv	s0, a5
    mv	s1, a4
    mv	s3, a3
    mv	s6, a2
    mv	s4, a1
    mv	s2, a0
    lbu	a0, 1(a1)
    lbu	a1, 0(a1)
    lbu	a2, 2(s4)
    lbu	a3, 3(s4)
    slli	a0, a0, 8
    lbu	a4, 5(s4)
    lbu	a5, 6(s4)
    lbu	a6, 7(s4)
    lbu	a7, 4(s4)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 2
    or	s7, a1, a0
    beq	s3, a2, .LBB14_2
# %bb.1:                                # %entry
.Lpcrel_hi65:
    auipc	a0, %got_pcrel_hi(frame_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi65)(a0)
    j	.LBB14_3
.LBB14_2:
.Lpcrel_hi64:
    auipc	a0, %got_pcrel_hi(frame_bl)
    ld	a1, %pcrel_lo(.Lpcrel_hi64)(a0)
.LBB14_3:                               # %entry
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB14_5
# %bb.4:                                # %bb.call_form
    mv	a0, s2
    mv	a1, s4
    mv	a2, s6
    mv	a3, s3
    mv	a4, s1
    mv	a5, s0
    li	a6, 0
    j	.LBB14_10
.LBB14_5:                               # %next.1808
    li	a0, 2
    beq	s3, a0, .LBB14_7
# %bb.6:                                # %next.1808
.Lpcrel_hi67:
    auipc	a0, %got_pcrel_hi(frame_jalr)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a0)
    j	.LBB14_8
.LBB14_7:
.Lpcrel_hi66:
    auipc	a0, %got_pcrel_hi(frame_blr)
    ld	a1, %pcrel_lo(.Lpcrel_hi66)(a0)
.LBB14_8:                               # %next.1808
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB14_11
# %bb.9:                                # %bb.indirect_call
    li	a6, 1
    mv	a0, s2
    mv	a1, s4
    mv	a2, s6
    mv	a3, s3
    mv	a4, s1
    mv	a5, s0
.LBB14_10:                              # %bb.call_form
    li	a7, 0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_direct_call
.LBB14_11:                              # %next.1821
    .cfi_restore_state
    .cfi_remember_state
    li	a0, 2
    beq	s3, a0, .LBB14_13
# %bb.12:                               # %next.1821
.Lpcrel_hi69:
    auipc	a0, %got_pcrel_hi(frame_addi)
    ld	a1, %pcrel_lo(.Lpcrel_hi69)(a0)
    j	.LBB14_14
.LBB14_13:
.Lpcrel_hi68:
    auipc	a0, %got_pcrel_hi(frame_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi68)(a0)
.LBB14_14:                              # %next.1821
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB14_31
.LBB14_15:                              # %bb.adjust
    li	a1, 6
    bne	s6, a1, .LBB14_56
# %bb.16:                               # %next.1897
    mv	s6, a0
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 10(s4)
    lbu	a3, 11(s4)
    slli	a0, a0, 8
    lbu	a4, 13(s4)
    lbu	a5, 14(s4)
    lbu	a6, 15(s4)
    lbu	a7, 12(s4)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    addi	a4, s3, -2
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    seqz	s7, a4
    or	s5, a1, a0
.Lpcrel_hi73:
    auipc	a0, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi73)(a0)
    mv	a0, s5
    call	asmx_streq
    snez	a1, a0
    or	a1, a1, s7
    bnez	a1, .LBB14_18
# %bb.17:                               # %next.1525.i
.Lpcrel_hi74:
    auipc	a0, %got_pcrel_hi(frame_x2)
    ld	a1, %pcrel_lo(.Lpcrel_hi74)(a0)
    mv	a0, s5
    call	asmx_streq
.LBB14_18:                              # %risc_frame_register.exit
    beqz	a0, .LBB14_57
# %bb.19:                               # %next.1907
    lbu	a1, 49(s1)
    li	a0, -1
    bnez	a1, .LBB14_57
# %bb.20:                               # %next.1911
    lbu	a0, 25(s4)
    lbu	a1, 24(s4)
    lbu	a2, 29(s4)
    lbu	a3, 30(s4)
    lbu	a4, 31(s4)
    lbu	a5, 28(s4)
    lbu	a6, 26(s4)
    lbu	a7, 27(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a2, 1
    mv	a1, s3
    call	risc_frame_register
    beqz	a0, .LBB14_58
# %bb.21:                               # %next.1921
    lbu	a0, 17(s4)
    lbu	a1, 16(s4)
    lbu	a2, 21(s4)
    lbu	a3, 22(s4)
    lbu	a4, 23(s4)
    lbu	a5, 20(s4)
    lbu	a6, 18(s4)
    lbu	a7, 19(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a2, 0(a0)
    li	a1, 44
    li	a0, -1
    bne	a2, a1, .LBB14_57
# %bb.22:                               # %next.1929
    lbu	a2, 33(s4)
    lbu	a3, 32(s4)
    lbu	a4, 37(s4)
    lbu	a5, 38(s4)
    lbu	a6, 39(s4)
    lbu	a7, 36(s4)
    lbu	t0, 34(s4)
    lbu	t1, 35(s4)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    lbu	a2, 0(a2)
    bne	a2, a1, .LBB14_57
# %bb.23:                               # %next.1937
    lbu	a0, 41(s4)
    lbu	a1, 40(s4)
    lbu	a2, 45(s4)
    lbu	a3, 46(s4)
    lbu	a4, 47(s4)
    lbu	a5, 44(s4)
    lbu	a6, 42(s4)
    lbu	a7, 43(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a1, a1, -35
    seqz	a1, a1
    add	a0, a0, a1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB14_58
# %bb.24:                               # %next.1953
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    lbu	a4, 5(s0)
    lbu	a5, 6(s0)
    lbu	a6, 7(s0)
    lbu	a7, 4(s0)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 2
    or	a1, a1, a0
    li	a0, -1
    bne	s3, a2, .LBB14_28
# %bb.25:                               # %next.1957
    bltz	a1, .LBB14_57
# %bb.26:                               # %next.1961
    bnez	s6, .LBB14_28
# %bb.27:
    neg	a1, a1
.LBB14_28:                              # %bb.width
    andi	a2, a1, 7
    bnez	a2, .LBB14_57
# %bb.29:                               # %next.1971
    lbu	a2, 25(s1)
    lbu	a3, 24(s1)
    lbu	a4, 29(s1)
    lbu	a5, 30(s1)
    lbu	a6, 31(s1)
    lbu	a7, 28(s1)
    lbu	t0, 26(s1)
    lbu	t1, 27(s1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a3, a3, a2
    sub	a4, a3, a1
    lui	a1, 1
    bltu	a1, a4, .LBB14_57
# %bb.30:                               # %next.1980
    mv	a0, s2
    mv	a1, s1
    mv	a2, s0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_release
.LBB14_31:                              # %next.1834
    .cfi_restore_state
    .cfi_remember_state
    li	a1, 2
    bne	s3, a1, .LBB14_35
# %bb.32:                               # %next.1836
.Lpcrel_hi71:
    auipc	a1, %got_pcrel_hi(frame_sub)
    ld	a1, %pcrel_lo(.Lpcrel_hi71)(a1)
    mv	s5, a0
    mv	a0, s7
    call	asmx_streq
    mv	a1, a0
    mv	a0, s5
    bnez	a1, .LBB14_15
# %bb.33:                               # %next.1844
    mv	a0, s2
    mv	a1, s4
    mv	a2, s6
    mv	a3, s1
    mv	a4, s0
    call	arm_frame_special
    bnez	a0, .LBB14_57
# %bb.34:
.Lpcrel_hi72:
    auipc	a0, %got_pcrel_hi(frame_str)
    ld	a1, %pcrel_lo(.Lpcrel_hi72)(a0)
    j	.LBB14_36
.LBB14_35:
.Lpcrel_hi70:
    auipc	a0, %got_pcrel_hi(frame_sd)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a0)
.LBB14_36:                              # %bb.memory
    mv	a0, s7
    call	asmx_streq
    mv	s5, a0
    bnez	a0, .LBB14_41
# %bb.37:                               # %next.2006
    li	a0, 2
    beq	s3, a0, .LBB14_39
# %bb.38:                               # %next.2006
.Lpcrel_hi76:
    auipc	a0, %got_pcrel_hi(frame_ld)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a0)
    j	.LBB14_40
.LBB14_39:
.Lpcrel_hi75:
    auipc	a0, %got_pcrel_hi(frame_ldr)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a0)
.LBB14_40:                              # %next.2006
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB14_57
.LBB14_41:                              # %bb.memory_form
    li	a0, 2
    bne	s3, a0, .LBB14_49
# %bb.42:                               # %next.2021
    li	a0, 8
    beq	s6, a0, .LBB14_44
# %bb.43:                               # %next.2021
    li	a0, 6
    bne	s6, a0, .LBB14_56
.LBB14_44:                              # %next.2030
    lbu	a0, 33(s4)
    lbu	a1, 32(s4)
    lbu	a2, 37(s4)
    lbu	a3, 38(s4)
    lbu	a4, 39(s4)
    lbu	a5, 36(s4)
    lbu	a6, 34(s4)
    lbu	a7, 35(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a1, 2
    li	a2, 1
    call	risc_frame_register
    beqz	a0, .LBB14_57
# %bb.45:                               # %next.2040
    lbu	a0, 24(s1)
    andi	a1, a0, 15
    li	a0, -1
    bnez	a1, .LBB14_57
# %bb.46:                               # %next.2046
    lbu	a1, 25(s4)
    lbu	a2, 24(s4)
    lbu	a3, 29(s4)
    lbu	a4, 30(s4)
    lbu	a5, 31(s4)
    lbu	a6, 28(s4)
    lbu	a7, 26(s4)
    lbu	t0, 27(s4)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 91
    bne	a1, a2, .LBB14_57
# %bb.47:                               # %next.2054
    li	a1, 8
    beq	s6, a1, .LBB14_59
# %bb.48:                               # %next.2054
    li	a1, 40
    j	.LBB14_60
.LBB14_49:                              # %bb.rv_memory
    li	a0, 7
    bne	s6, a0, .LBB14_56
# %bb.50:                               # %next.2088
    lbu	a0, 41(s4)
    lbu	a1, 40(s4)
    lbu	a2, 45(s4)
    lbu	a3, 46(s4)
    lbu	a4, 47(s4)
    lbu	a5, 44(s4)
    lbu	a6, 42(s4)
    lbu	a7, 43(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a2, 1
    mv	a1, s3
    call	risc_frame_register
    beqz	a0, .LBB14_57
# %bb.51:                               # %next.2098
    lbu	a0, 33(s4)
    lbu	a1, 32(s4)
    lbu	a2, 37(s4)
    lbu	a3, 38(s4)
    lbu	a4, 39(s4)
    lbu	a5, 36(s4)
    lbu	a6, 34(s4)
    lbu	a7, 35(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    li	a2, 40
    li	a0, -1
    bne	a1, a2, .LBB14_57
# %bb.52:                               # %next.2106
    lbu	a1, 49(s4)
    lbu	a2, 48(s4)
    lbu	a3, 53(s4)
    lbu	a4, 54(s4)
    lbu	a5, 55(s4)
    lbu	a6, 52(s4)
    lbu	a7, 50(s4)
    lbu	t0, 51(s4)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB14_57
# %bb.53:                               # %next.2114
    lbu	a0, 25(s4)
    lbu	a1, 24(s4)
    lbu	a2, 29(s4)
    lbu	a3, 30(s4)
    lbu	a4, 31(s4)
    lbu	a5, 28(s4)
    lbu	a6, 26(s4)
    lbu	a7, 27(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.LBB14_54:                              # %bb.displacement_value
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB14_58
# %bb.55:                               # %next.2123
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    j	.LBB14_63
.LBB14_56:
    li	a0, 0
.LBB14_57:                              # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB14_58:
    .cfi_restore_state
    .cfi_remember_state
    li	a0, -1
    j	.LBB14_57
.LBB14_59:
    li	a1, 56
.LBB14_60:                              # %next.2054
    add	a1, a1, s4
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 93
    bne	a1, a2, .LBB14_57
# %bb.61:                               # %next.2065
    li	a1, 6
    bne	s6, a1, .LBB14_67
# %bb.62:
    li	a1, 0
.LBB14_63:                              # %bb.memory_address
    lbu	a2, 49(s1)
    li	a0, -1
    bnez	a2, .LBB14_57
# %bb.64:                               # %next.2129
    lbu	a2, 17(s4)
    lbu	a3, 16(s4)
    lbu	a4, 21(s4)
    lbu	a5, 22(s4)
    lbu	a6, 23(s4)
    lbu	a7, 20(s4)
    lbu	t0, 18(s4)
    lbu	t1, 19(s4)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    lbu	a2, 0(a2)
    xori	a2, a2, 44
    andi	a3, a1, 7
    or	a2, a2, a3
    bnez	a2, .LBB14_57
# %bb.65:                               # %next.2141
    lbu	a2, 25(s1)
    lbu	a3, 24(s1)
    lbu	a4, 29(s1)
    lbu	a5, 30(s1)
    lbu	a6, 31(s1)
    lbu	a7, 28(s1)
    lbu	t0, 26(s1)
    lbu	t1, 27(s1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    bgeu	a1, a2, .LBB14_57
# %bb.66:                               # %next.2148
    lbu	a0, 8(s4)
    lbu	a3, 9(s4)
    lbu	a4, 12(s4)
    lbu	a5, 13(s4)
    lbu	a6, 14(s4)
    lbu	a7, 15(s4)
    sub	a2, a2, a1
    lbu	a1, 10(s4)
    lbu	t0, 11(s4)
    slli	a3, a3, 8
    or	a0, a0, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    slli	a1, a1, 16
    slli	t0, t0, 24
    or	a1, t0, a1
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a1, a3, 32
    or	a1, a1, a0
    mv	a0, s2
    mv	a3, s3
    mv	a4, s1
    mv	a5, s0
    mv	a6, s5
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	risc_frame_slot
.LBB14_67:                              # %next.2067
    .cfi_restore_state
    lbu	a1, 41(s4)
    lbu	a2, 40(s4)
    lbu	a3, 45(s4)
    lbu	a4, 46(s4)
    lbu	a5, 47(s4)
    lbu	a6, 44(s4)
    lbu	a7, 42(s4)
    lbu	t0, 43(s4)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB14_57
# %bb.68:                               # %next.2075
    lbu	a0, 49(s4)
    lbu	a1, 48(s4)
    lbu	a2, 53(s4)
    lbu	a3, 54(s4)
    lbu	a4, 55(s4)
    lbu	a5, 52(s4)
    lbu	a6, 50(s4)
    lbu	a7, 51(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a1, a1, -35
    seqz	a1, a1
    add	a0, a0, a1
    j	.LBB14_54
.Lfunc_end14:
    .size	risc_frame_instruction, .Lfunc_end14-risc_frame_instruction
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_slot                 # -- Begin function risc_frame_slot
    .p2align	1
    .type	risc_frame_slot,@function
risc_frame_slot:                        # @risc_frame_slot
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    mv	s4, a6
    mv	s1, a5
    mv	s3, a4
    mv	s0, a2
    mv	s6, a3
    mv	s5, a1
    mv	s2, a0
    beqz	a2, .LBB15_25
# %bb.1:                                # %bb.next.preheader.i
    lbu	a0, 217(s3)
    lbu	a1, 216(s3)
    lbu	a2, 221(s3)
    lbu	a3, 222(s3)
    lbu	a4, 223(s3)
    lbu	a5, 220(s3)
    lbu	a6, 218(s3)
    lbu	a7, 219(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_3
# %bb.2:
    addi	a0, s3, 216
    j	.LBB15_24
.LBB15_3:                               # %next.33.i
    lbu	a0, 225(s3)
    lbu	a1, 224(s3)
    lbu	a2, 229(s3)
    lbu	a3, 230(s3)
    lbu	a4, 231(s3)
    lbu	a5, 228(s3)
    lbu	a6, 226(s3)
    lbu	a7, 227(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_5
# %bb.4:
    addi	a0, s3, 224
    j	.LBB15_24
.LBB15_5:                               # %next.33.1.i
    lbu	a0, 233(s3)
    lbu	a1, 232(s3)
    lbu	a2, 237(s3)
    lbu	a3, 238(s3)
    lbu	a4, 239(s3)
    lbu	a5, 236(s3)
    lbu	a6, 234(s3)
    lbu	a7, 235(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_7
# %bb.6:
    addi	a0, s3, 232
    j	.LBB15_24
.LBB15_7:                               # %next.33.2.i
    lbu	a0, 241(s3)
    lbu	a1, 240(s3)
    lbu	a2, 245(s3)
    lbu	a3, 246(s3)
    lbu	a4, 247(s3)
    lbu	a5, 244(s3)
    lbu	a6, 242(s3)
    lbu	a7, 243(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_9
# %bb.8:
    addi	a0, s3, 240
    j	.LBB15_24
.LBB15_9:                               # %next.33.3.i
    lbu	a0, 249(s3)
    lbu	a1, 248(s3)
    lbu	a2, 253(s3)
    lbu	a3, 254(s3)
    lbu	a4, 255(s3)
    lbu	a5, 252(s3)
    lbu	a6, 250(s3)
    lbu	a7, 251(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_11
# %bb.10:
    addi	a0, s3, 248
    j	.LBB15_24
.LBB15_11:                              # %next.33.4.i
    lbu	a0, 257(s3)
    lbu	a1, 256(s3)
    lbu	a2, 261(s3)
    lbu	a3, 262(s3)
    lbu	a4, 263(s3)
    lbu	a5, 260(s3)
    lbu	a6, 258(s3)
    lbu	a7, 259(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_13
# %bb.12:
    addi	a0, s3, 256
    j	.LBB15_24
.LBB15_13:                              # %next.33.5.i
    lbu	a0, 265(s3)
    lbu	a1, 264(s3)
    lbu	a2, 269(s3)
    lbu	a3, 270(s3)
    lbu	a4, 271(s3)
    lbu	a5, 268(s3)
    lbu	a6, 266(s3)
    lbu	a7, 267(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_15
# %bb.14:
    addi	a0, s3, 264
    j	.LBB15_24
.LBB15_15:                              # %next.33.6.i
    lbu	a0, 273(s3)
    lbu	a1, 272(s3)
    lbu	a2, 277(s3)
    lbu	a3, 278(s3)
    lbu	a4, 279(s3)
    lbu	a5, 276(s3)
    lbu	a6, 274(s3)
    lbu	a7, 275(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_17
# %bb.16:
    addi	a0, s3, 272
    j	.LBB15_24
.LBB15_17:                              # %next.33.7.i
    lbu	a0, 281(s3)
    lbu	a1, 280(s3)
    lbu	a2, 285(s3)
    lbu	a3, 286(s3)
    lbu	a4, 287(s3)
    lbu	a5, 284(s3)
    lbu	a6, 282(s3)
    lbu	a7, 283(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_19
# %bb.18:
    addi	a0, s3, 280
    j	.LBB15_24
.LBB15_19:                              # %next.33.8.i
    lbu	a0, 289(s3)
    lbu	a1, 288(s3)
    lbu	a2, 293(s3)
    lbu	a3, 294(s3)
    lbu	a4, 295(s3)
    lbu	a5, 292(s3)
    lbu	a6, 290(s3)
    lbu	a7, 291(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_21
# %bb.20:
    addi	a0, s3, 288
    j	.LBB15_24
.LBB15_21:                              # %next.33.9.i
    lbu	a0, 297(s3)
    lbu	a1, 296(s3)
    lbu	a2, 301(s3)
    lbu	a3, 302(s3)
    lbu	a4, 303(s3)
    lbu	a5, 300(s3)
    lbu	a6, 298(s3)
    lbu	a7, 299(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_23
# %bb.22:
    addi	a0, s3, 296
    j	.LBB15_24
.LBB15_23:                              # %next.33.10.i
    lbu	a0, 305(s3)
    lbu	a1, 304(s3)
    lbu	a2, 309(s3)
    lbu	a3, 310(s3)
    lbu	a4, 311(s3)
    lbu	a5, 308(s3)
    lbu	a6, 306(s3)
    lbu	a7, 307(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    xor	a0, a0, s0
    snez	a0, a0
    addi	a1, s3, 304
    addi	a0, a0, -1
    and	a0, a0, a1
.LBB15_24:                              # %frame_preserved_slot.exit
    andi	a1, s4, 1
    seqz	a0, a0
    seqz	a1, a1
    or	a0, a0, a1
    beqz	a0, .LBB15_56
.LBB15_25:                              # %next.2191
    addi	a0, s6, -2
    li	a1, 2
    seqz	s7, a0
    beq	s6, a1, .LBB15_27
# %bb.26:                               # %next.2191
.Lpcrel_hi78:
    auipc	a0, %got_pcrel_hi(frame_ra)
    ld	a1, %pcrel_lo(.Lpcrel_hi78)(a0)
    j	.LBB15_28
.LBB15_27:
.Lpcrel_hi77:
    auipc	a0, %got_pcrel_hi(frame_x30)
    ld	a1, %pcrel_lo(.Lpcrel_hi77)(a0)
.LBB15_28:                              # %next.2191
    mv	a0, s5
    call	asmx_streq
    snez	a1, a0
    or	a1, a1, s7
    bnez	a1, .LBB15_30
# %bb.29:                               # %next.1525.i
.Lpcrel_hi79:
    auipc	a0, %got_pcrel_hi(frame_x1)
    ld	a1, %pcrel_lo(.Lpcrel_hi79)(a0)
    mv	a0, s5
    call	asmx_streq
.LBB15_30:                              # %risc_frame_register.exit
    beqz	a0, .LBB15_34
# %bb.31:                               # %next.2201
    beqz	s4, .LBB15_41
# %bb.32:                               # %bb.save_link
    lbu	a0, 50(s3)
    beqz	a0, .LBB15_56
# %bb.33:                               # %next.2217
    srli	a0, s0, 8
    srliw	a1, s0, 16
    srliw	a3, s0, 24
    srli	a4, s0, 32
    srli	a5, s0, 40
    srli	a6, s0, 48
    srli	a7, s0, 56
    sb	a4, 36(s3)
    sb	a5, 37(s3)
    sb	a6, 38(s3)
    sb	a7, 39(s3)
    lui	a2, 2
    sb	s0, 32(s3)
    sb	a0, 33(s3)
    sb	a1, 34(s3)
    sb	a3, 35(s3)
    add	a2, a2, s1
    sb	a4, 4(a2)
    sb	a5, 5(a2)
    sb	a6, 6(a2)
    sb	a7, 7(a2)
    sb	s0, 0(a2)
    sb	a0, 1(a2)
    sb	a1, 2(a2)
    sb	a3, 3(a2)
.Lpcrel_hi80:
    auipc	a0, %got_pcrel_hi(frame_ir_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi80)(a0)
    mv	a0, s1
    li	a3, 0
    j	.LBB15_59
.LBB15_34:                              # %bb.value_register
    li	a0, 2
    bne	s6, a0, .LBB15_43
# %bb.35:                               # %bb.arm_name
    li	a1, 120
    mv	a0, s5
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB15_56
# %bb.36:                               # %next.2251
    mv	s5, a0
    call	asmx_arm_preserved_index
    li	a1, -1
    beq	a0, a1, .LBB15_45
.LBB15_37:                              # %next.2258
    slli	a0, a0, 3
    add	a0, a0, s3
    lbu	a1, 217(a0)
    lbu	a2, 216(a0)
    lbu	a3, 221(a0)
    lbu	a4, 222(a0)
    lbu	a5, 223(a0)
    lbu	a6, 220(a0)
    lbu	a7, 218(a0)
    lbu	t0, 219(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    beqz	s4, .LBB15_48
# %bb.38:                               # %bb.save_preserved
    beqz	a1, .LBB15_50
# %bb.39:                               # %next.2287.thread92
    lbu	a0, 33(s3)
    lbu	a1, 32(s3)
    lbu	a2, 37(s3)
    lbu	a3, 38(s3)
    lbu	a4, 39(s3)
    lbu	a5, 36(s3)
    lbu	a6, 34(s3)
    lbu	a7, 35(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    beq	a0, s0, .LBB15_47
# %bb.40:
.Lpcrel_hi81:
    auipc	a0, %got_pcrel_hi(frame_ir_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi81)(a0)
    j	.LBB15_58
.LBB15_41:                              # %next.2203
    lbu	a0, 33(s3)
    lbu	a1, 32(s3)
    lbu	a2, 37(s3)
    lbu	a3, 38(s3)
    lbu	a4, 39(s3)
    lbu	a5, 36(s3)
    lbu	a6, 34(s3)
    lbu	a7, 35(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    bne	a0, s0, .LBB15_56
# %bb.42:                               # %next.2210
    li	a0, 1
    sb	a0, 50(s3)
    j	.LBB15_60
.LBB15_43:                              # %next.2235
    mv	a0, s5
    call	asmx_rv_register
    beqz	a0, .LBB15_56
# %bb.44:                               # %next.2240
    mv	s5, a0
    call	asmx_rv_preserved_index
    li	a1, -1
    bne	a0, a1, .LBB15_37
.LBB15_45:                              # %next.2287
    lbu	a0, 33(s3)
    lbu	a1, 32(s3)
    lbu	a2, 37(s3)
    lbu	a3, 38(s3)
    lbu	a4, 39(s3)
    lbu	a5, 36(s3)
    lbu	a6, 34(s3)
    lbu	a7, 35(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    beqz	s4, .LBB15_51
# %bb.46:                               # %bb.store
    bne	a0, s0, .LBB15_52
.LBB15_47:
    addi	a0, s3, 32
.Lpcrel_hi86:
    auipc	a1, %got_pcrel_hi(frame_ir_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi86)(a1)
    sb	zero, 4(a0)
    sb	zero, 5(a0)
    sb	zero, 6(a0)
    sb	zero, 7(a0)
    sb	zero, 0(a0)
    sb	zero, 1(a0)
    sb	zero, 2(a0)
    sb	zero, 3(a0)
    j	.LBB15_58
.LBB15_48:                              # %next.2267
    bne	s0, a1, .LBB15_53
# %bb.49:                               # %bb.restore_preserved
.Lpcrel_hi83:
    auipc	a1, %got_pcrel_hi(frame_ir_pop)
    ld	a1, %pcrel_lo(.Lpcrel_hi83)(a1)
    sb	zero, 220(a0)
    sb	zero, 221(a0)
    sb	zero, 222(a0)
    sb	zero, 223(a0)
    sb	zero, 216(a0)
    sb	zero, 217(a0)
    sb	zero, 218(a0)
    sb	zero, 219(a0)
    j	.LBB15_58
.LBB15_50:                              # %next.2276
    srli	a2, s0, 8
    srli	a3, s0, 16
    srli	a4, s0, 24
    srli	a5, s0, 32
    srli	a6, s0, 40
    srli	a7, s0, 48
.Lpcrel_hi82:
    auipc	a1, %got_pcrel_hi(frame_ir_push)
    srli	t0, s0, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi82)(a1)
    sb	a5, 220(a0)
    sb	a6, 221(a0)
    sb	a7, 222(a0)
    sb	t0, 223(a0)
    sb	s0, 216(a0)
    sb	a2, 217(a0)
    sb	a3, 218(a0)
    sb	a4, 219(a0)
    j	.LBB15_58
.LBB15_51:                              # %next.2294
    bne	a0, s0, .LBB15_55
    j	.LBB15_56
.LBB15_52:
.Lpcrel_hi85:
    auipc	a0, %got_pcrel_hi(frame_ir_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi85)(a0)
    j	.LBB15_58
.LBB15_53:                              # %next.2272
    li	a0, -1
    beqz	a1, .LBB15_60
# %bb.54:                               # %next.2287.thread
    lbu	a1, 33(s3)
    lbu	a2, 32(s3)
    lbu	a3, 37(s3)
    lbu	a4, 38(s3)
    lbu	a5, 39(s3)
    lbu	a6, 36(s3)
    lbu	a7, 34(s3)
    lbu	t0, 35(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    beq	a1, s0, .LBB15_60
.LBB15_55:                              # %next.2296
    lbu	a0, 0(s5)
    li	a1, 48
    bne	a0, a1, .LBB15_57
.LBB15_56:
    li	a0, -1
    j	.LBB15_60
.LBB15_57:
.Lpcrel_hi84:
    auipc	a0, %got_pcrel_hi(frame_ir_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi84)(a0)
.LBB15_58:                              # %bb.output
    lui	a2, 2
    srli	a0, s0, 8
    srli	a3, s0, 16
    add	a2, a2, s1
    srli	a4, s0, 24
    srli	a5, s0, 32
    srli	a6, s0, 40
    srli	a7, s0, 48
    srli	t0, s0, 56
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    sb	s0, 0(a2)
    sb	a0, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
    mv	a0, s1
    mv	a3, s5
.LBB15_59:                              # %common.ret
    call	asmx_render
    mv	a0, s1
    mv	a1, s2
    call	fputs
    sltiu	a0, a0, -1
    addi	a0, a0, -1
    ori	a0, a0, 1
.LBB15_60:                              # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end15:
    .size	risc_frame_slot, .Lfunc_end15-risc_frame_slot
    .cfi_endproc
                                        # -- End function
    .globl	arm_frame_special               # -- Begin function arm_frame_special
    .p2align	1
    .type	arm_frame_special,@function
arm_frame_special:                      # @arm_frame_special
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    sd	s8, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_offset s8, -80
    .cfi_remember_state
    mv	s0, a4
    mv	s2, a3
    mv	s6, a2
    mv	s3, a1
    mv	s1, a0
    lbu	a0, 1(a1)
    lbu	a1, 0(a1)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s5, a2, a0
.Lpcrel_hi87:
    auipc	a0, %got_pcrel_hi(frame_stp)
    ld	a1, %pcrel_lo(.Lpcrel_hi87)(a0)
    mv	a0, s5
    call	asmx_streq
    mv	s4, a0
    bnez	a0, .LBB16_2
# %bb.1:                                # %next.2337
.Lpcrel_hi88:
    auipc	a0, %got_pcrel_hi(frame_ldp)
    ld	a1, %pcrel_lo(.Lpcrel_hi88)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB16_18
.LBB16_2:                               # %bb.pair
    li	a0, 8
    bgeu	s6, a0, .LBB16_4
# %bb.3:
    li	a0, 0
    j	.LBB16_40
.LBB16_4:                               # %next.2407
    lbu	a0, 49(s3)
    lbu	a1, 48(s3)
    lbu	a2, 53(s3)
    lbu	a3, 54(s3)
    lbu	a4, 55(s3)
    lbu	a5, 52(s3)
    lbu	a6, 50(s3)
    lbu	a7, 51(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi94:
    auipc	a1, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi94)(a1)
    call	asmx_streq
    beqz	a0, .LBB16_40
# %bb.5:                                # %next.2417
    lbu	a1, 49(s2)
    li	a0, -1
    bnez	a1, .LBB16_40
# %bb.6:                                # %next.2421
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a2, 0(a1)
    li	a1, 44
    bne	a2, a1, .LBB16_40
# %bb.7:                                # %next.2429
    lbu	a2, 33(s3)
    lbu	a3, 32(s3)
    lbu	a4, 37(s3)
    lbu	a5, 38(s3)
    lbu	a6, 39(s3)
    lbu	a7, 36(s3)
    lbu	t0, 34(s3)
    lbu	t1, 35(s3)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    lbu	a2, 0(a2)
    bne	a2, a1, .LBB16_40
# %bb.8:                                # %next.2437
    lbu	a1, 41(s3)
    lbu	a2, 40(s3)
    lbu	a3, 45(s3)
    lbu	a4, 46(s3)
    lbu	a5, 47(s3)
    lbu	a6, 44(s3)
    lbu	a7, 42(s3)
    lbu	t0, 43(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 91
    bne	a1, a2, .LBB16_40
# %bb.9:                                # %next.2445
    lbu	a1, 25(s2)
    lbu	a2, 57(s3)
    lbu	a3, 24(s2)
    lbu	a4, 26(s2)
    lbu	a5, 27(s2)
    lbu	a6, 56(s3)
    lbu	a7, 58(s3)
    lbu	t0, 59(s3)
    slli	a1, a1, 8
    slli	a2, a2, 8
    or	a3, a3, a1
    lbu	a1, 60(s3)
    lbu	t1, 61(s3)
    lbu	t2, 62(s3)
    lbu	t3, 63(s3)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a2, a6
    or	a6, t0, a7
    slli	a4, a4, 16
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a1, t1, a1
    or	a7, t3, t2
    or	a2, a6, a2
    or	a1, a7, a1
    lbu	a6, 29(s2)
    lbu	a7, 30(s2)
    lbu	t0, 28(s2)
    lbu	t1, 31(s2)
    slli	a5, a5, 24
    slli	a1, a1, 32
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t1, t1, 24
    lbu	a1, 0(a1)
    or	a2, a6, t0
    or	a5, t1, a7
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a2, a2, 32
    li	a4, 93
    or	s5, a2, a3
    beq	a1, a4, .LBB16_24
# %bb.10:                               # %next.2445
    li	a2, 44
    bne	a1, a2, .LBB16_40
# %bb.11:                               # %next.2460
    andi	a1, s6, -2
    li	a2, 10
    bne	a1, a2, .LBB16_40
# %bb.12:                               # %next.2469
    lbu	a1, 73(s3)
    lbu	a2, 72(s3)
    lbu	a3, 77(s3)
    lbu	a4, 78(s3)
    lbu	a5, 79(s3)
    lbu	a6, 76(s3)
    lbu	a7, 74(s3)
    lbu	t0, 75(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 93
    bne	a1, a2, .LBB16_40
# %bb.13:                               # %next.2477
    lbu	a0, 65(s3)
    lbu	a1, 64(s3)
    lbu	a2, 69(s3)
    lbu	a3, 70(s3)
    lbu	a4, 71(s3)
    lbu	a5, 68(s3)
    lbu	a6, 66(s3)
    lbu	a7, 67(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a1, a1, -35
    seqz	a1, a1
    add	a0, a0, a1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB16_39
# %bb.14:                               # %next.2486
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    lbu	a4, 5(s0)
    lbu	a5, 6(s0)
    lbu	a6, 7(s0)
    lbu	a7, 4(s0)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 11
    or	a1, a1, a0
    bne	s6, a2, .LBB16_41
# %bb.15:                               # %next.2490
    lbu	a0, 81(s3)
    lbu	a2, 80(s3)
    lbu	a3, 85(s3)
    lbu	a4, 86(s3)
    lbu	a5, 87(s3)
    lbu	a6, 84(s3)
    lbu	a7, 82(s3)
    lbu	t0, 83(s3)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    addi	a0, a0, -33
    seqz	a0, a0
    srli	a2, a1, 63
    and	a2, a2, a0
    li	a0, -1
    beqz	a2, .LBB16_40
# %bb.16:                               # %next.2502
    sub	s6, s5, a1
    lui	a1, 1
    bltu	a1, s6, .LBB16_40
# %bb.17:                               # %next.2509
    li	a1, 0
    srli	a2, s6, 8
    sb	zero, 28(s2)
    sb	zero, 29(s2)
    sb	zero, 30(s2)
    sb	zero, 31(s2)
    sb	s6, 24(s2)
    sb	a2, 25(s2)
    sb	zero, 26(s2)
    sb	zero, 27(s2)
    mv	s5, s6
    j	.LBB16_31
.LBB16_18:                              # %next.2345
.Lpcrel_hi89:
    auipc	a0, %got_pcrel_hi(frame_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi89)(a0)
    mv	a0, s5
    call	asmx_streq
    addi	s6, s6, -4
    snez	a0, a0
    seqz	a1, s6
    and	a0, a0, a1
    beqz	a0, .LBB16_40
# %bb.19:                               # %next.2357
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi90:
    auipc	a1, %got_pcrel_hi(frame_x29)
    ld	a1, %pcrel_lo(.Lpcrel_hi90)(a1)
    call	asmx_streq
    beqz	a0, .LBB16_40
# %bb.20:                               # %next.2367
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi91:
    auipc	a1, %got_pcrel_hi(frame_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi91)(a1)
    call	asmx_streq
    beqz	a0, .LBB16_40
# %bb.21:                               # %next.2377
    lbu	a0, 17(s3)
    lbu	a1, 16(s3)
    lbu	a2, 21(s3)
    lbu	a3, 22(s3)
    lbu	a4, 23(s3)
    lbu	a5, 20(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    li	a2, 44
    li	a0, -1
    bne	a1, a2, .LBB16_40
# %bb.22:                               # %next.2385
    lbu	a1, 297(s2)
    lbu	a2, 296(s2)
    lbu	a3, 301(s2)
    lbu	a4, 302(s2)
    lbu	a5, 303(s2)
    lbu	a6, 300(s2)
    lbu	a7, 298(s2)
    lbu	t0, 299(s2)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    beqz	a1, .LBB16_40
# %bb.23:                               # %next.2389
.Lpcrel_hi92:
    auipc	a0, %got_pcrel_hi(frame_ir_kill_result)
.Lpcrel_hi93:
    auipc	a1, %got_pcrel_hi(frame_x29)
    ld	a2, %pcrel_lo(.Lpcrel_hi92)(a0)
    ld	a4, %pcrel_lo(.Lpcrel_hi93)(a1)
    mv	a0, s1
    mv	a1, s0
    li	a3, 0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_write
.LBB16_24:                              # %bb.after_bracket
    .cfi_restore_state
    .cfi_remember_state
    li	a1, 8
    beq	s6, a1, .LBB16_30
# %bb.25:                               # %bb.after_bracket
    li	a1, 10
    bne	s6, a1, .LBB16_40
# %bb.26:                               # %next.2521
    lbu	a1, 65(s3)
    lbu	a2, 64(s3)
    lbu	a3, 69(s3)
    lbu	a4, 70(s3)
    lbu	a5, 71(s3)
    lbu	a6, 68(s3)
    lbu	a7, 66(s3)
    lbu	t0, 67(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB16_40
# %bb.27:                               # %next.2529
    lbu	a0, 73(s3)
    lbu	a1, 72(s3)
    lbu	a2, 77(s3)
    lbu	a3, 78(s3)
    lbu	a4, 79(s3)
    lbu	a5, 76(s3)
    lbu	a6, 74(s3)
    lbu	a7, 75(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a1, a1, -35
    seqz	a1, a1
    add	a0, a0, a1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB16_39
# %bb.28:                               # %next.2538
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a2, a2, a0
    li	a0, -1
    bltu	s5, a2, .LBB16_40
# %bb.29:                               # %next.2545
    li	a1, 0
    sub	s6, s5, a2
    j	.LBB16_31
.LBB16_30:
    li	a1, 0
    mv	s6, s5
.LBB16_31:                              # %bb.access
    or	a2, s5, s6
    andi	a2, a2, 15
    bnez	a2, .LBB16_40
# %bb.32:                               # %bb.access
    andi	a2, a1, 7
    bnez	a2, .LBB16_40
# %bb.33:                               # %bb.access
    bgeu	a1, s5, .LBB16_40
# %bb.34:                               # %next.2566
    sub	s7, s5, a1
    li	a1, 16
    bltu	s7, a1, .LBB16_40
# %bb.35:                               # %next.2573
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    li	a3, 2
    mv	a0, s1
    mv	a2, s7
    mv	a4, s2
    mv	a5, s0
    mv	a6, s4
    call	risc_frame_slot
    li	s8, 1
    bne	a0, s8, .LBB16_39
# %bb.36:                               # %next.2593
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    addi	a2, s7, -8
    or	a1, a1, a0
    li	a3, 2
    mv	a0, s1
    mv	a4, s2
    mv	a5, s0
    mv	a6, s4
    call	risc_frame_slot
    mv	a1, a0
    li	a0, -1
    bne	a1, s8, .LBB16_40
# %bb.37:                               # %next.2615
    bne	s5, s6, .LBB16_42
# %bb.38:
    li	a0, 1
    j	.LBB16_40
.LBB16_39:
    li	a0, -1
.LBB16_40:                              # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB16_41:
    .cfi_restore_state
    mv	s6, s5
    li	a0, -1
    j	.LBB16_31
.LBB16_42:                              # %next.2620
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    mv	a3, s5
    mv	a4, s6
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	frame_release
.Lfunc_end16:
    .size	arm_frame_special, .Lfunc_end16-arm_frame_special
    .cfi_endproc
                                        # -- End function
    .globl	arm_stack_offset                # -- Begin function arm_stack_offset
    .p2align	1
    .type	arm_stack_offset,@function
arm_stack_offset:                       # @arm_stack_offset
    .cfi_startproc
# %bb.0:                                # %entry
    lbu	a2, 0(a0)
    addi	a2, a2, -35
    seqz	a2, a2
    add	a0, a0, a2
    tail	asmx_literal
.Lfunc_end17:
    .size	arm_stack_offset, .Lfunc_end17-arm_stack_offset
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lift_stack                 # -- Begin function asmx_lift_stack
    .p2align	1
    .type	asmx_lift_stack,@function
asmx_lift_stack:                        # @asmx_lift_stack
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    mv	s0, a4
    li	s1, 1
    bne	a3, s1, .LBB18_3
# %bb.1:                                # %next.2661
    mv	a3, s0
    mv	a4, a5
    call	x86_frame_instruction
    bne	a0, s1, .LBB18_5
# %bb.2:                                # %next.2676
    sb	zero, 44(s0)
    sb	zero, 45(s0)
    sb	zero, 46(s0)
    sb	zero, 47(s0)
    sb	zero, 40(s0)
    sb	zero, 41(s0)
    sb	zero, 42(s0)
    sb	zero, 43(s0)
    j	.LBB18_4
.LBB18_3:                               # %bb.risc
    mv	a4, s0
    call	risc_frame_instruction
    bne	a0, s1, .LBB18_5
.LBB18_4:                               # %bb.used
    li	a0, 1
    sb	a0, 48(s0)
.LBB18_5:                               # %bb.done
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end18:
    .size	asmx_lift_stack, .Lfunc_end18-asmx_lift_stack
    .cfi_endproc
                                        # -- End function
    .type	frame_call,@object              # @frame_call
    .section	.rodata,"a",@progbits
    .globl	frame_call
frame_call:
    .asciz	"call"
    .size	frame_call, 5

    .type	frame_callq,@object             # @frame_callq
    .globl	frame_callq
frame_callq:
    .asciz	"callq"
    .size	frame_callq, 6

    .type	frame_bl,@object                # @frame_bl
    .globl	frame_bl
frame_bl:
    .asciz	"bl"
    .size	frame_bl, 3

    .type	frame_blr,@object               # @frame_blr
    .globl	frame_blr
frame_blr:
    .asciz	"blr"
    .size	frame_blr, 4

    .type	frame_jalr,@object              # @frame_jalr
    .globl	frame_jalr
frame_jalr:
    .asciz	"jalr"
    .size	frame_jalr, 5

    .type	frame_jmp,@object               # @frame_jmp
    .globl	frame_jmp
frame_jmp:
    .asciz	"jmp"
    .size	frame_jmp, 4

    .type	frame_jmpq,@object              # @frame_jmpq
    .globl	frame_jmpq
frame_jmpq:
    .asciz	"jmpq"
    .size	frame_jmpq, 5

    .type	frame_b,@object                 # @frame_b
    .globl	frame_b
frame_b:
    .asciz	"b"
    .size	frame_b, 2

    .type	frame_br,@object                # @frame_br
    .globl	frame_br
frame_br:
    .asciz	"br"
    .size	frame_br, 3

    .type	frame_j,@object                 # @frame_j
    .globl	frame_j
frame_j:
    .asciz	"j"
    .size	frame_j, 2

    .type	frame_jr,@object                # @frame_jr
    .globl	frame_jr
frame_jr:
    .asciz	"jr"
    .size	frame_jr, 3

    .type	frame_tail,@object              # @frame_tail
    .globl	frame_tail
frame_tail:
    .asciz	"tail"
    .size	frame_tail, 5

    .type	frame_push,@object              # @frame_push
    .globl	frame_push
frame_push:
    .asciz	"pushq"
    .size	frame_push, 6

    .type	frame_pop,@object               # @frame_pop
    .globl	frame_pop
frame_pop:
    .asciz	"popq"
    .size	frame_pop, 5

    .type	frame_subq,@object              # @frame_subq
    .globl	frame_subq
frame_subq:
    .asciz	"subq"
    .size	frame_subq, 5

    .type	frame_addq,@object              # @frame_addq
    .globl	frame_addq
frame_addq:
    .asciz	"addq"
    .size	frame_addq, 5

    .type	frame_movq,@object              # @frame_movq
    .globl	frame_movq
frame_movq:
    .asciz	"movq"
    .size	frame_movq, 5

    .type	frame_sub,@object               # @frame_sub
    .globl	frame_sub
frame_sub:
    .asciz	"sub"
    .size	frame_sub, 4

    .type	frame_add,@object               # @frame_add
    .globl	frame_add
frame_add:
    .asciz	"add"
    .size	frame_add, 4

    .type	frame_addi,@object              # @frame_addi
    .globl	frame_addi
frame_addi:
    .asciz	"addi"
    .size	frame_addi, 5

    .type	frame_str,@object               # @frame_str
    .globl	frame_str
frame_str:
    .asciz	"str"
    .size	frame_str, 4

    .type	frame_ldr,@object               # @frame_ldr
    .globl	frame_ldr
frame_ldr:
    .asciz	"ldr"
    .size	frame_ldr, 4

    .type	frame_stp,@object               # @frame_stp
    .globl	frame_stp
frame_stp:
    .asciz	"stp"
    .size	frame_stp, 4

    .type	frame_ldp,@object               # @frame_ldp
    .globl	frame_ldp
frame_ldp:
    .asciz	"ldp"
    .size	frame_ldp, 4

    .type	frame_mov,@object               # @frame_mov
    .globl	frame_mov
frame_mov:
    .asciz	"mov"
    .size	frame_mov, 4

    .type	frame_x29,@object               # @frame_x29
    .globl	frame_x29
frame_x29:
    .asciz	"x29"
    .size	frame_x29, 4

    .type	frame_sd,@object                # @frame_sd
    .globl	frame_sd
frame_sd:
    .asciz	"sd"
    .size	frame_sd, 3

    .type	frame_ld,@object                # @frame_ld
    .globl	frame_ld
frame_ld:
    .asciz	"ld"
    .size	frame_ld, 3

    .type	frame_rsp,@object               # @frame_rsp
    .globl	frame_rsp
frame_rsp:
    .asciz	"%rsp"
    .size	frame_rsp, 5

    .type	frame_sp,@object                # @frame_sp
    .globl	frame_sp
frame_sp:
    .asciz	"sp"
    .size	frame_sp, 3

    .type	frame_x2,@object                # @frame_x2
    .globl	frame_x2
frame_x2:
    .asciz	"x2"
    .size	frame_x2, 3

    .type	frame_ra,@object                # @frame_ra
    .globl	frame_ra
frame_ra:
    .asciz	"ra"
    .size	frame_ra, 3

    .type	frame_x1,@object                # @frame_x1
    .globl	frame_x1
frame_x1:
    .asciz	"x1"
    .size	frame_x1, 3

    .type	frame_x30,@object               # @frame_x30
    .globl	frame_x30
frame_x30:
    .asciz	"x30"
    .size	frame_x30, 4

    .type	frame_rax,@object               # @frame_rax
    .globl	frame_rax
frame_rax:
    .asciz	"rax"
    .size	frame_rax, 4

    .type	frame_ir_call,@object           # @frame_ir_call
    .globl	frame_ir_call
frame_ir_call:
    .asciz	"    call #b, #s"
    .size	frame_ir_call, 16

    .type	frame_ir_call_void,@object      # @frame_ir_call_void
    .globl	frame_ir_call_void
frame_ir_call_void:
    .asciz	"    call_void #s"
    .size	frame_ir_call_void, 17

    .type	frame_ir_icall,@object          # @frame_ir_icall
    .globl	frame_ir_icall
frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"
    .size	frame_ir_icall, 27

    .type	frame_ir_icall_void,@object     # @frame_ir_icall_void
    .globl	frame_ir_icall_void
frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"
    .size	frame_ir_icall_void, 28

    .type	frame_ir_tail_return,@object    # @frame_ir_tail_return
    .globl	frame_ir_tail_return
frame_ir_tail_return:
    .asciz	"\n    ret #s\n"
    .size	frame_ir_tail_return, 13

    .type	frame_ir_tail_void,@object      # @frame_ir_tail_void
    .globl	frame_ir_tail_void
frame_ir_tail_void:
    .asciz	"\n    ret\n"
    .size	frame_ir_tail_void, 10

    .type	frame_ir_parameter,@object      # @frame_ir_parameter
    .globl	frame_ir_parameter
frame_ir_parameter:
    .asciz	", #s"
    .size	frame_ir_parameter, 5

    .type	frame_ir_store,@object          # @frame_ir_store
    .globl	frame_ir_store
frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"
    .size	frame_ir_store, 29

    .type	frame_ir_load,@object           # @frame_ir_load
    .globl	frame_ir_load
frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"
    .size	frame_ir_load, 29

    .type	frame_ir_push,@object           # @frame_ir_push
    .globl	frame_ir_push
frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"
    .size	frame_ir_push, 42

    .type	frame_ir_pop,@object            # @frame_ir_pop
    .globl	frame_ir_pop
frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"
    .size	frame_ir_pop, 42

    .type	frame_ir_kill,@object           # @frame_ir_kill
    .globl	frame_ir_kill
frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"
    .size	frame_ir_kill, 32

    .type	frame_ir_kill_result,@object    # @frame_ir_kill_result
    .globl	frame_ir_kill_result
frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"
    .size	frame_ir_kill_result, 19

    .type	frame_ir_signed,@object         # @frame_ir_signed
    .globl	frame_ir_signed
frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"
    .size	frame_ir_signed, 19

    .type	frame_ir_fp_copy,@object        # @frame_ir_fp_copy
    .globl	frame_ir_fp_copy
frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"
    .size	frame_ir_fp_copy, 32

    .type	frame_ir_fp_temp,@object        # @frame_ir_fp_temp
    .globl	frame_ir_fp_temp
frame_ir_fp_temp:
    .asciz	"__asmx_call_result"
    .size	frame_ir_fp_temp, 19

    .type	frame_ir_vector_temp,@object    # @frame_ir_vector_temp
    .globl	frame_ir_vector_temp
frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"
    .size	frame_ir_vector_temp, 19

    .type	frame_ir_vector_copy,@object    # @frame_ir_vector_copy
    .globl	frame_ir_vector_copy
frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"
    .size	frame_ir_vector_copy, 56

    .type	frame_arm_fp_upper,@object      # @frame_arm_fp_upper
    .globl	frame_arm_fp_upper
frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"
    .size	frame_arm_fp_upper, 30

    .type	frame_ir_rv_unbox,@object       # @frame_ir_rv_unbox
    .globl	frame_ir_rv_unbox
frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"
    .size	frame_ir_rv_unbox, 152

    .type	frame_ir_rv_argument,@object    # @frame_ir_rv_argument
    .globl	frame_ir_rv_argument
frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"
    .size	frame_ir_rv_argument, 20

    .type	frame_x86_fp_clobbers,@object   # @frame_x86_fp_clobbers
    .globl	frame_x86_fp_clobbers
frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"
    .size	frame_x86_fp_clobbers, 153

    .type	frame_arm_fp_clobbers,@object   # @frame_arm_fp_clobbers
    .globl	frame_arm_fp_clobbers
frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"
    .size	frame_arm_fp_clobbers, 449

    .type	frame_rv_fp_clobbers,@object    # @frame_rv_fp_clobbers
    .globl	frame_rv_fp_clobbers
frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"
    .size	frame_rv_fp_clobbers, 433

    .type	frame_x86_clobbers,@object      # @frame_x86_clobbers
    .globl	frame_x86_clobbers
frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"
    .size	frame_x86_clobbers, 152

    .type	frame_arm_clobbers,@object      # @frame_arm_clobbers
    .globl	frame_arm_clobbers
frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"
    .size	frame_arm_clobbers, 429

    .type	frame_rv_clobbers,@object       # @frame_rv_clobbers
    .globl	frame_rv_clobbers
frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"
    .size	frame_rv_clobbers, 265

    .section	".note.GNU-stack","",@progbits
