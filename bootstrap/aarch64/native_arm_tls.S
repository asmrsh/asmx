    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_arm_tls_pointer
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_arm_tls_pointer
    .p2align	2
    .type	asmx_lower_arm_tls_pointer,@function
asmx_lower_arm_tls_pointer:             // @asmx_lower_arm_tls_pointer
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x25, [sp, #-64]!           // 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w30, -64
    ldr	x23, [x4, #160]
    ldr	x8, [x2]
    mov	x22, x2
    cbz	x23, .LBB0_16
// %bb.1:                               // %bb.add_offset
    cmp	x3, #9
    b.ne	.LBB0_24
// %bb.2:                               // %next.78
    mov	x20, x1
    adrp	x1, :got:arm_tls_add
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:arm_tls_add]
    mov	x0, x8
    mov	x21, x4
    bl	asmx_streq
    cbz	x0, .LBB0_24
// %bb.3:                               // %next.86
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_24
// %bb.4:                               // %next.94
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_24
// %bb.5:                               // %next.102
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB0_24
// %bb.6:                               // %next.110
    ldr	x8, [x22, #56]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB0_24
// %bb.7:                               // %next.118
    ldr	x0, [x22, #24]
    mov	w1, #120                        // =0x78
    mov	x2, x20
    bl	asmx_arm_register
    cmp	x0, x23
    b.ne	.LBB0_24
// %bb.8:                               // %next.131
    ldr	x0, [x22, #8]
    mov	w1, #120                        // =0x78
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB0_24
// %bb.9:                               // %next.141
    ldrb	w8, [x0]
    cmp	w8, #120
    b.ne	.LBB0_24
// %bb.10:                              // %next.147
    ldr	x24, [x22, #48]
    ldr	x22, [x22, #64]
    mov	x25, x0
    mov	x0, x22
    bl	asmx_is_data_name
    cbz	x0, .LBB0_24
// %bb.11:                              // %next.156
    mov	x0, x21
    mov	x1, x23
    bl	asmx_address_register
    cbz	x0, .LBB0_31
// %bb.12:                              // %bb.low_half
    adrp	x1, :got:arm_tls_low
    mov	x23, x0
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:arm_tls_low]
    bl	asmx_streq
    cbnz	x0, .LBB0_14
// %bb.13:                              // %next.203
    adrp	x1, :got:arm_tls_low_nc
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:arm_tls_low_nc]
    bl	asmx_streq
    cbz	x0, .LBB0_24
.LBB0_14:                               // %bb.match_symbol
    ldr	x8, [x23]
    mov	x0, x22
    ldr	x1, [x8, #16]
    bl	asmx_streq
    cbz	x0, .LBB0_24
// %bb.15:                              // %next.222
    mov	x0, x23
    bl	asmx_discard_address
    adrp	x8, .LCPI0_0
    dup	v0.2d, x25
    adrp	x9, .LCPI0_1
    adrp	x10, .LCPI0_2
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_3
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q3, [x10, :lo12:.LCPI0_2]
    ldr	q4, [x8, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:arm_tls_address
    mov	x0, x19
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x20
    mov	x3, x22
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    str	d1, [x21, #160]
    str	d0, [x20, #8]
    ldr	x1, [x1, :got_lo12:arm_tls_address]
    b	.LBB0_30
.LBB0_16:                               // %next.10
    cmp	x3, #4
    b.ne	.LBB0_25
// %bb.17:                              // %next.14
    mov	x20, x1
    adrp	x1, :got:arm_tls_mrs
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:arm_tls_mrs]
    mov	x0, x8
    mov	x21, x4
    bl	asmx_streq
    cbz	x0, .LBB0_26
// %bb.18:                              // %next.22
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_24
// %bb.19:                              // %next.30
    ldr	x8, [x22, #24]
    adrp	x9, :got:arm_tls_tpidr
    mov	w13, #116                       // =0x74
    ldr	x9, [x9, :got_lo12:arm_tls_tpidr]
    mov	w10, #223                       // =0xdf
    mov	x12, x21
    ldrb	w11, [x8], #1
    add	x9, x9, #1
.LBB0_20:                               // %next.39
                                        // =>This Inner Loop Header: Depth=1
    eor	w11, w13, w11
    tst	w11, w10
    b.ne	.LBB0_24
// %bb.21:                              // %next.48
                                        //   in Loop: Header=BB0_20 Depth=1
    ldrb	w13, [x9], #1
    ldrb	w11, [x8], #1
    cbnz	w13, .LBB0_20
// %bb.22:                              // %bb.started
    cbnz	w11, .LBB0_24
// %bb.23:                              // %next.54
    ldr	x8, [x12, #64]
    cbz	x8, .LBB0_27
.LBB0_24:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB0_26
.LBB0_25:
    mov	x0, xzr
.LBB0_26:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB0_27:                               // %next.58
    ldr	x0, [x22, #8]
    mov	w1, #120                        // =0x78
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB0_24
// %bb.28:                              // %next.68
    ldrb	w8, [x0]
    cmp	w8, #120
    b.ne	.LBB0_24
.LBB0_29:                               // %bb.defer
    adrp	x8, .LCPI0_0
    dup	v0.2d, x0
    adrp	x9, .LCPI0_1
    adrp	x10, .LCPI0_2
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_3
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q3, [x10, :lo12:.LCPI0_2]
    ldr	q4, [x8, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:arm_tls_kill
    mov	x3, x0
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x19
    mov	x2, x20
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #160]
    ldr	x1, [x1, :got_lo12:arm_tls_kill]
.LBB0_30:                               // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB0_26
.LBB0_31:                               // %next.163
    adrp	x1, :got:arm_tls_high
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:arm_tls_high]
    bl	asmx_streq
    cbz	x0, .LBB0_24
// %bb.32:                              // %next.171
    mov	x0, x21
    mov	x1, x25
    mov	x2, x22
    mov	w3, #4                          // =0x4
    bl	asmx_remember_address
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, .LBB0_29
    b	.LBB0_24
.Lfunc_end0:
    .size	asmx_lower_arm_tls_pointer, .Lfunc_end0-asmx_lower_arm_tls_pointer
    .cfi_endproc
                                        // -- End function
    .type	arm_tls_mrs,@object             // @arm_tls_mrs
    .section	.rodata,"a",@progbits
    .globl	arm_tls_mrs
arm_tls_mrs:
    .asciz	"mrs"
    .size	arm_tls_mrs, 4

    .type	arm_tls_tpidr,@object           // @arm_tls_tpidr
    .globl	arm_tls_tpidr
arm_tls_tpidr:
    .asciz	"tpidr_el0"
    .size	arm_tls_tpidr, 10

    .type	arm_tls_add,@object             // @arm_tls_add
    .globl	arm_tls_add
arm_tls_add:
    .asciz	"add"
    .size	arm_tls_add, 4

    .type	arm_tls_high,@object            // @arm_tls_high
    .globl	arm_tls_high
arm_tls_high:
    .asciz	"tprel_hi12"
    .size	arm_tls_high, 11

    .type	arm_tls_low,@object             // @arm_tls_low
    .globl	arm_tls_low
arm_tls_low:
    .asciz	"tprel_lo12"
    .size	arm_tls_low, 11

    .type	arm_tls_low_nc,@object          // @arm_tls_low_nc
    .globl	arm_tls_low_nc
arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"
    .size	arm_tls_low_nc, 14

    .type	arm_tls_kill,@object            // @arm_tls_kill
    .globl	arm_tls_kill
arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	arm_tls_kill, 19

    .type	arm_tls_address,@object         // @arm_tls_address
    .globl	arm_tls_address
arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	arm_tls_address, 27

    .section	".note.GNU-stack","",@progbits
