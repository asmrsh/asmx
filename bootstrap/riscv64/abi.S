    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_llvm_type                  # -- Begin function asmx_llvm_type
    .p2align	1
    .type	asmx_llvm_type,@function
asmx_llvm_type:                         # @asmx_llvm_type
# %bb.0:                                # %entry
    li	a1, 17
    addi	a0, a0, -1
    bltu	a1, a0, .LBB0_2
# %bb.1:                                # %switch.lookup
.Lpcrel_hi0:
    auipc	a1, %pcrel_hi(.Lswitch.table.asmx_llvm_type)
    slli	a0, a0, 3
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi0)
    add	a0, a0, a1
    ld	a0, 0(a0)
    ret
.LBB0_2:
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_llvm_type, .Lfunc_end0-asmx_llvm_type
                                        # -- End function
    .globl	asmx_llvm_contract              # -- Begin function asmx_llvm_contract
    .p2align	1
    .type	asmx_llvm_contract,@function
asmx_llvm_contract:                     # @asmx_llvm_contract
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    li	a5, 6
    bgeu	a5, a0, .LBB1_7
# %bb.1:                                # %bb.vector_type
    li	a2, 3
    beq	a1, a2, .LBB1_16
# %bb.2:                                # %bb.vector_type
    li	a2, 1
    bne	a1, a2, .LBB1_4
# %bb.3:                                # %next.119
    li	a1, 13
    bltu	a0, a1, .LBB1_18
.LBB1_4:                                # %bb.plain_vector
    addi	a0, a0, -7
    li	a1, 11
    bltu	a1, a0, .LBB1_17
# %bb.5:                                # %bb.plain_vector
.Lpcrel_hi22:
    auipc	a1, %pcrel_hi(.LJTI1_1)
    slli	a0, a0, 2
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi22)
    add	a0, a0, a1
.Lpcrel_hi20:
    auipc	a2, %got_pcrel_hi(abi_none)
    lw	a3, 0(a0)
    ld	s0, %pcrel_lo(.Lpcrel_hi20)(a2)
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(abi_i8x16)
    ld	a0, %pcrel_lo(.Lpcrel_hi21)(a0)
    add	a3, a3, a1
    mv	a1, s0
    jr	a3
.LBB1_6:                                # %bb.i16x8.i26
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(abi_i16x8)
    ld	a0, %pcrel_lo(.Lpcrel_hi23)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_7:                                # %next.67
    addi	a0, a0, -1
    li	a1, 5
    bltu	a1, a0, .LBB1_17
# %bb.8:                                # %next.67
.Lpcrel_hi3:
    auipc	a1, %pcrel_hi(.LJTI1_0)
    slli	a0, a0, 2
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi3)
    add	a0, a0, a1
.Lpcrel_hi1:
    auipc	a5, %got_pcrel_hi(abi_none)
    lw	a6, 0(a0)
    ld	s0, %pcrel_lo(.Lpcrel_hi1)(a5)
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(abi_i64)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    add	a6, a6, a1
    mv	a1, s0
    jr	a6
.LBB1_9:                                # %asmx_llvm_type.exit
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(abi_i32)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    beqz	a3, .LBB1_23
# %bb.10:                               # %next.76
    li	a1, 1
    beq	a2, a1, .LBB1_36
# %bb.11:                               # %next.76
    mv	s1, a0
    mv	s2, a4
    li	a0, 2
    beq	a2, a0, .LBB1_24
# %bb.12:                               # %next.84
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(abi_riscv64)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    li	a2, 8
    mv	a0, a3
    mv	s3, a3
    call	strncmp
    beqz	a0, .LBB1_24
# %bb.13:                               # %next.93
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(abi_loongarch64)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    li	a2, 12
    mv	a0, s3
    call	strncmp
    beqz	a0, .LBB1_24
# %bb.14:                               # %next.102
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(abi_s390x)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    li	a2, 6
    mv	a0, s3
    call	strncmp
    beqz	a0, .LBB1_24
# %bb.15:
    mv	a1, s0
    j	.LBB1_25
.LBB1_16:
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(abi_inreg_prefix)
.Lpcrel_hi16:
    auipc	a2, %got_pcrel_hi(abi_none)
.Lpcrel_hi17:
    auipc	a3, %got_pcrel_hi(abi_pair)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    ld	s0, %pcrel_lo(.Lpcrel_hi16)(a2)
    ld	a0, %pcrel_lo(.Lpcrel_hi17)(a3)
    j	.LBB1_37
.LBB1_17:                               # %bb.invalid.i
    li	a0, 0
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(abi_none)
    ld	s0, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	a1, s0
    j	.LBB1_37
.LBB1_18:
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(abi_none)
    ld	s0, %pcrel_lo(.Lpcrel_hi18)(a0)
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(abi_i128)
    ld	a0, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_19:                               # %bb.double.i
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(abi_double)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_20:                               # %bb.pointer.i
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(abi_pointer)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_21:                               # %bb.float.i
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(abi_float)
    ld	a0, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_22:                               # %bb.void.i
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(abi_void)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
.LBB1_23:
    mv	a1, s0
    j	.LBB1_37
.LBB1_24:                               # %bb.signed
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(abi_signed_prefix)
.Lpcrel_hi35:
    auipc	a2, %got_pcrel_hi(abi_signed_suffix)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    ld	s0, %pcrel_lo(.Lpcrel_hi35)(a2)
.LBB1_25:                               # %bb.done
    mv	a4, s2
    mv	a0, s1
    j	.LBB1_37
.LBB1_26:                               # %bb.f64x4.i15
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(abi_f64x4)
    ld	a0, %pcrel_lo(.Lpcrel_hi33)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_27:                               # %bb.f32x4.i23
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(abi_f32x4)
    ld	a0, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_28:                               # %bb.i64x4.i18
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(abi_i64x4)
    ld	a0, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_29:                               # %bb.i32x4.i25
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(abi_i32x4)
    ld	a0, %pcrel_lo(.Lpcrel_hi24)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_30:                               # %bb.i64x2.i24
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(abi_i64x2)
    ld	a0, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_31:                               # %bb.i16x16.i20
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(abi_i16x16)
    ld	a0, %pcrel_lo(.Lpcrel_hi29)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_32:                               # %bb.f64x2.i22
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(abi_f64x2)
    ld	a0, %pcrel_lo(.Lpcrel_hi27)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_33:                               # %bb.i8x32.i21
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(abi_i8x32)
    ld	a0, %pcrel_lo(.Lpcrel_hi28)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_34:                               # %bb.f32x8.i17
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(abi_f32x8)
    ld	a0, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_35:                               # %bb.i32x8.i19
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(abi_i32x8)
    ld	a0, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a1, s0
    j	.LBB1_37
.LBB1_36:
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(abi_zero_prefix)
.Lpcrel_hi11:
    auipc	a2, %got_pcrel_hi(abi_zero_suffix)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    ld	s0, %pcrel_lo(.Lpcrel_hi11)(a2)
.LBB1_37:                               # %bb.done
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 4(a4)
    sb	a7, 5(a4)
    sb	t0, 6(a4)
    sb	t1, 7(a4)
    sb	a1, 0(a4)
    sb	a2, 1(a4)
    sb	a3, 2(a4)
    sb	a5, 3(a4)
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a5, s0, 32
    srli	a6, s0, 40
    srli	a7, s0, 48
    srli	t0, s0, 56
    sb	a5, 12(a4)
    sb	a6, 13(a4)
    sb	a7, 14(a4)
    sb	t0, 15(a4)
    sb	s0, 8(a4)
    sb	a1, 9(a4)
    sb	a2, 10(a4)
    sb	a3, 11(a4)
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_llvm_contract, .Lfunc_end1-asmx_llvm_contract
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .word	.LBB1_37-.LJTI1_0
    .word	.LBB1_9-.LJTI1_0
    .word	.LBB1_20-.LJTI1_0
    .word	.LBB1_21-.LJTI1_0
    .word	.LBB1_19-.LJTI1_0
    .word	.LBB1_22-.LJTI1_0
.LJTI1_1:
    .word	.LBB1_37-.LJTI1_1
    .word	.LBB1_6-.LJTI1_1
    .word	.LBB1_29-.LJTI1_1
    .word	.LBB1_30-.LJTI1_1
    .word	.LBB1_27-.LJTI1_1
    .word	.LBB1_32-.LJTI1_1
    .word	.LBB1_33-.LJTI1_1
    .word	.LBB1_31-.LJTI1_1
    .word	.LBB1_35-.LJTI1_1
    .word	.LBB1_28-.LJTI1_1
    .word	.LBB1_34-.LJTI1_1
    .word	.LBB1_26-.LJTI1_1
                                        # -- End function
    .type	abi_i64,@object                 # @abi_i64
    .globl	abi_i64
abi_i64:
    .asciz	"i64"
    .size	abi_i64, 4

    .type	abi_i32,@object                 # @abi_i32
    .globl	abi_i32
abi_i32:
    .asciz	"i32"
    .size	abi_i32, 4

    .type	abi_i128,@object                # @abi_i128
    .globl	abi_i128
abi_i128:
    .asciz	"i128"
    .size	abi_i128, 5

    .type	abi_pointer,@object             # @abi_pointer
    .globl	abi_pointer
abi_pointer:
    .asciz	"ptr"
    .size	abi_pointer, 4

    .type	abi_float,@object               # @abi_float
    .globl	abi_float
abi_float:
    .asciz	"float"
    .size	abi_float, 6

    .type	abi_double,@object              # @abi_double
    .globl	abi_double
abi_double:
    .asciz	"double"
    .size	abi_double, 7

    .type	abi_void,@object                # @abi_void
    .globl	abi_void
abi_void:
    .asciz	"void"
    .size	abi_void, 5

    .type	abi_i8x16,@object               # @abi_i8x16
    .globl	abi_i8x16
abi_i8x16:
    .asciz	"<16 x i8>"
    .size	abi_i8x16, 10

    .type	abi_i16x8,@object               # @abi_i16x8
    .globl	abi_i16x8
abi_i16x8:
    .asciz	"<8 x i16>"
    .size	abi_i16x8, 10

    .type	abi_i32x4,@object               # @abi_i32x4
    .globl	abi_i32x4
abi_i32x4:
    .asciz	"<4 x i32>"
    .size	abi_i32x4, 10

    .type	abi_i64x2,@object               # @abi_i64x2
    .globl	abi_i64x2
abi_i64x2:
    .asciz	"<2 x i64>"
    .size	abi_i64x2, 10

    .type	abi_f32x4,@object               # @abi_f32x4
    .globl	abi_f32x4
abi_f32x4:
    .asciz	"<4 x float>"
    .size	abi_f32x4, 12

    .type	abi_f64x2,@object               # @abi_f64x2
    .globl	abi_f64x2
abi_f64x2:
    .asciz	"<2 x double>"
    .size	abi_f64x2, 13

    .type	abi_i8x32,@object               # @abi_i8x32
    .globl	abi_i8x32
abi_i8x32:
    .asciz	"<32 x i8>"
    .size	abi_i8x32, 10

    .type	abi_i16x16,@object              # @abi_i16x16
    .globl	abi_i16x16
abi_i16x16:
    .asciz	"<16 x i16>"
    .size	abi_i16x16, 11

    .type	abi_i32x8,@object               # @abi_i32x8
    .globl	abi_i32x8
abi_i32x8:
    .asciz	"<8 x i32>"
    .size	abi_i32x8, 10

    .type	abi_i64x4,@object               # @abi_i64x4
    .globl	abi_i64x4
abi_i64x4:
    .asciz	"<4 x i64>"
    .size	abi_i64x4, 10

    .type	abi_f32x8,@object               # @abi_f32x8
    .globl	abi_f32x8
abi_f32x8:
    .asciz	"<8 x float>"
    .size	abi_f32x8, 12

    .type	abi_f64x4,@object               # @abi_f64x4
    .globl	abi_f64x4
abi_f64x4:
    .asciz	"<4 x double>"
    .size	abi_f64x4, 13

    .type	abi_pair,@object                # @abi_pair
    .globl	abi_pair
abi_pair:
    .asciz	"{ i64, i64 }"
    .size	abi_pair, 13

    .type	abi_none,@object                # @abi_none
    .globl	abi_none
abi_none:
    .zero	1
    .size	abi_none, 1

    .type	abi_inreg_prefix,@object        # @abi_inreg_prefix
    .globl	abi_inreg_prefix
abi_inreg_prefix:
    .asciz	"inreg "
    .size	abi_inreg_prefix, 7

    .type	abi_signed_prefix,@object       # @abi_signed_prefix
    .globl	abi_signed_prefix
abi_signed_prefix:
    .asciz	"signext "
    .size	abi_signed_prefix, 9

    .type	abi_signed_suffix,@object       # @abi_signed_suffix
    .globl	abi_signed_suffix
abi_signed_suffix:
    .asciz	" signext"
    .size	abi_signed_suffix, 9

    .type	abi_zero_prefix,@object         # @abi_zero_prefix
    .globl	abi_zero_prefix
abi_zero_prefix:
    .asciz	"zeroext "
    .size	abi_zero_prefix, 9

    .type	abi_zero_suffix,@object         # @abi_zero_suffix
    .globl	abi_zero_suffix
abi_zero_suffix:
    .asciz	" zeroext"
    .size	abi_zero_suffix, 9

    .type	abi_riscv64,@object             # @abi_riscv64
    .globl	abi_riscv64
abi_riscv64:
    .asciz	"riscv64-"
    .size	abi_riscv64, 9

    .type	abi_loongarch64,@object         # @abi_loongarch64
    .globl	abi_loongarch64
abi_loongarch64:
    .asciz	"loongarch64-"
    .size	abi_loongarch64, 13

    .type	abi_s390x,@object               # @abi_s390x
    .globl	abi_s390x
abi_s390x:
    .asciz	"s390x-"
    .size	abi_s390x, 7

    .type	.Lswitch.table.asmx_llvm_type,@object # @switch.table.asmx_llvm_type
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_llvm_type:
    .quad	abi_i64
    .quad	abi_i32
    .quad	abi_pointer
    .quad	abi_float
    .quad	abi_double
    .quad	abi_void
    .quad	abi_i8x16
    .quad	abi_i16x8
    .quad	abi_i32x4
    .quad	abi_i64x2
    .quad	abi_f32x4
    .quad	abi_f64x2
    .quad	abi_i8x32
    .quad	abi_i16x16
    .quad	abi_i32x8
    .quad	abi_i64x4
    .quad	abi_f32x8
    .quad	abi_f64x4
    .size	.Lswitch.table.asmx_llvm_type, 144

    .section	".note.GNU-stack","",@progbits
