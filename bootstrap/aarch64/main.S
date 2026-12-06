    .file	"<stdin>"
    .text
    .globl	host_align                      // -- Begin function host_align
    .p2align	2
    .type	host_align,@function
host_align:                             // @host_align
// %bb.0:                               // %entry
    add	x8, x0, #15
    and	x0, x8, #0xfffffffffffffff0
    ret
.Lfunc_end0:
    .size	host_align, .Lfunc_end0-host_align
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function main
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	main
    .p2align	2
    .type	main,@function
main:                                   // @main
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #144
    str	d10, [sp, #64]                  // 8-byte Spill
    stp	d9, d8, [sp, #80]               // 16-byte Folded Spill
    stp	x30, x23, [sp, #96]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 144
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    .cfi_offset b8, -56
    .cfi_offset b9, -64
    .cfi_offset b10, -80
    mov	x19, x1
    mov	w20, w0
    bl	asmx_host_assets
    mov	x22, x0
    mov	w0, #1                          // =0x1
    bl	htonl
    cmp	w0, #1
    mov	x0, x22
    mov	x1, xzr
    cset	w21, eq
    mov	w2, #8                          // =0x8
    mov	w23, #8                         // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x0
    adrp	x10, .LCPI1_2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    ldr	q3, [x9, :lo12:.LCPI1_1]
    ldr	q4, [x10, :lo12:.LCPI1_2]
    ldr	q5, [x8, :lo12:.LCPI1_3]
    str	q1, [sp, #16]                   // 16-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x22
    str	q3, [sp, #48]                   // 16-byte Spill
    ushl	v2.2d, v0.2d, v3.2d
    ushl	v3.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    mov	w1, #8                          // =0x8
    mov	w2, #8                          // =0x8
    mov	x3, x21
    str	q4, [sp, #32]                   // 16-byte Spill
    uzp1	v1.4s, v2.4s, v1.4s
    str	q5, [sp]                        // 16-byte Spill
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v9.8b, v0.8h
    bl	asmx_elf_word
    dup	v0.2d, x0
    ldp	q1, q3, [sp, #16]               // 32-byte Folded Reload
    ldr	q2, [sp, #48]                   // 16-byte Reload
    ldr	q4, [sp]                        // 16-byte Reload
    mov	x0, x22
    mov	w1, #16                         // =0x10
    mov	w2, #8                          // =0x8
    mov	x3, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v10.8b, v0.8h
    bl	asmx_elf_word
    dup	v0.2d, x0
    ldp	q1, q3, [sp, #16]               // 32-byte Folded Reload
    ldr	q2, [sp, #48]                   // 16-byte Reload
    ldr	q4, [sp]                        // 16-byte Reload
    mov	x0, x22
    mov	w1, #24                         // =0x18
    mov	w2, #8                          // =0x8
    mov	x3, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    bl	asmx_elf_word
    adrp	x8, :got:host_os_state
    adrp	x9, :got:host_scanner_state
    adrp	x11, :got:host_register_state
    ldr	x8, [x8, :got_lo12:host_os_state]
    ldr	x9, [x9, :got_lo12:host_scanner_state]
    ldr	x11, [x11, :got_lo12:host_register_state]
    adrp	x10, :got:host_abi_config
    adrp	x13, :got:host_signature_header
    dup	v3.2d, x0
    add	x9, x9, #15
    dup	v2.2d, x11
    ldr	x10, [x10, :got_lo12:host_abi_config]
    and	w12, w9, #0xfffffff0
    lsr	x14, x9, #8
    ldr	x13, [x13, :got_lo12:host_signature_header]
    fmov	s4, w12
    ldr	q27, [sp]                       // 16-byte Reload
    lsr	x12, x9, #16
    dup	v7.2d, x13
    dup	v5.2d, x9
    ldr	q1, [sp, #48]                   // 16-byte Reload
    ushl	v0.2d, v2.2d, v27.2d
    lsr	x9, x9, #24
    ushl	v19.2d, v3.2d, v27.2d
    mov	v4.b[1], w14
    ushl	v1.2d, v3.2d, v1.2d
    stp	d9, d10, [x8, #24]
    ushl	v16.2d, v7.2d, v27.2d
    ushl	v18.2d, v5.2d, v27.2d
    strb	w21, [x8, #40]
    xtn	v6.2s, v0.2d
    ldp	q0, q29, [sp, #16]              // 32-byte Folded Reload
    strb	w23, [x10, #16]
    fmov	d22, x11
    adrp	x5, :got:host_copy_buffer
    mov	v4.b[2], w12
    strb	w21, [x10, #17]
    adrp	x12, :got:host_vector_config
    ushl	v0.2d, v3.2d, v0.2d
    ushl	v17.2d, v3.2d, v29.2d
    ushl	v3.2d, v5.2d, v29.2d
    mov	w14, v6.s[1]
    xtn	v5.2s, v16.2d
    xtn	v16.2s, v18.2d
    ushl	v20.2d, v2.2d, v29.2d
    ushl	v18.2d, v7.2d, v29.2d
    ldr	x12, [x12, :got_lo12:host_vector_config]
    mov	v4.b[3], w9
    uzp1	v2.4s, v19.4s, v17.4s
    uzp1	v1.4s, v1.4s, v0.4s
    adrp	x9, :got:host_compiler_context
    ldr	x5, [x5, :got_lo12:host_copy_buffer]
    fmov	d17, x13
    xtn	v19.2s, v20.2d
    mov	v6.b[1], w14
    mov	w14, v16.s[1]
    mov	w15, v5.s[1]
    dup	v20.2d, x12
    xtn	v0.2s, v18.2d
    mov	v4.b[4], v16.b[0]
    xtn	v18.2s, v3.2d
    uzp1	v23.8h, v1.8h, v2.8h
    ldr	x9, [x9, :got_lo12:host_compiler_context]
    dup	v7.2d, x5
    fmov	d28, x5
    mov	w16, v19.s[1]
    mov	v6.b[2], v19.b[0]
    ushl	v3.2d, v20.2d, v27.2d
    mov	v5.b[1], w15
    ushl	v20.2d, v20.2d, v29.2d
    mov	w0, w20
    mov	v4.b[5], w14
    mov	w11, v18.s[1]
    adrp	x14, :got:host_compiler_buffer
    xtn	v3.2s, v3.2d
    ldr	x14, [x14, :got_lo12:host_compiler_buffer]
    str	d8, [x10]
    mov	v6.b[3], w16
    mov	w16, v0.s[1]
    ushl	v21.2d, v7.2d, v27.2d
    mov	v5.b[2], v0.b[0]
    add	x14, x14, #15
    xtn	v1.2s, v20.2d
    mov	v4.b[6], v18.b[0]
    xtn	v18.8b, v23.8h
    lsr	x17, x14, #16
    mov	w13, v3.s[1]
    xtn	v2.2s, v21.2d
    fmov	d20, x12
    zip1	v6.2s, v22.2s, v6.2s
    adrp	x12, :got:host_float_features
    dup	v21.2d, x8
    mov	v5.b[3], w16
    and	w16, w14, #0xfffffff0
    mov	x1, x19
    mov	v4.b[7], w11
    adrp	x11, :got:host_vector_buffer
    mov	x3, x21
    ldr	x11, [x11, :got_lo12:host_vector_buffer]
    str	d18, [x10, #8]
    mov	v3.b[1], w13
    ldr	w10, [x22, #32]
    lsr	x13, x14, #8
    mov	w15, v2.s[1]
    dup	v16.2d, x11
    ushl	v23.2d, v21.2d, v27.2d
    ushl	v21.2d, v21.2d, v29.2d
    stp	d6, d4, [x9]
    fmov	s4, w16
    zip1	v6.2s, v17.2s, v5.2s
    ushl	v5.2d, v7.2d, v29.2d
    dup	v17.2d, x14
    lsr	x14, x14, #24
    ushl	v7.2d, v16.2d, v27.2d
    mov	v3.b[2], v1.b[0]
    mov	w16, v1.s[1]
    mov	v4.b[1], w13
    adrp	x13, :got:host_register_buffer
    mov	v2.b[1], w15
    ldr	x13, [x13, :got_lo12:host_register_buffer]
    ldr	x12, [x12, :got_lo12:host_float_features]
    xtn	v5.2s, v5.2d
    xtn	v7.2s, v7.2d
    ushl	v18.2d, v17.2d, v27.2d
    xtn	v23.2s, v23.2d
    dup	v19.2d, x13
    dup	v25.2d, x12
    mov	v3.b[3], w16
    mov	v4.b[2], w17
    ushl	v17.2d, v17.2d, v29.2d
    ushl	v16.2d, v16.2d, v29.2d
    mov	v2.b[2], v5.b[0]
    xtn	v18.2s, v18.2d
    mov	w16, v5.s[1]
    ushl	v22.2d, v19.2d, v27.2d
    mov	w15, v7.s[1]
    ushl	v24.2d, v25.2d, v27.2d
    ushl	v19.2d, v19.2d, v29.2d
    zip1	v20.2s, v20.2s, v3.2s
    xtn	v17.2s, v17.2d
    mov	v4.b[3], w14
    adrp	x14, :got:host_vector_features
    xtn	v16.2s, v16.2d
    ldr	x14, [x14, :got_lo12:host_vector_features]
    xtn	v22.2s, v22.2d
    xtn	v24.2s, v24.2d
    mov	v7.b[1], w15
    mov	w17, v18.s[1]
    mov	v2.b[3], w16
    dup	v26.2d, x14
    mov	w16, v23.s[1]
    xtn	v19.2s, v19.2d
    mov	v4.b[4], v18.b[0]
    ushl	v25.2d, v25.2d, v29.2d
    stp	d6, d20, [x9, #16]
    mov	w15, v22.s[1]
    mov	w18, v16.s[1]
    mov	w2, #8                          // =0x8
    ushl	v27.2d, v26.2d, v27.2d
    ushl	v26.2d, v26.2d, v29.2d
    mov	v7.b[2], v16.b[0]
    mov	v23.b[1], w16
    xtn	v21.2s, v21.2d
    zip1	v6.2s, v28.2s, v2.2s
    mov	v4.b[5], w17
    mov	w17, v17.s[1]
    xtn	v2.2s, v25.2d
    xtn	v3.2s, v27.2d
    mov	v22.b[1], w15
    mov	w15, v24.s[1]
    xtn	v20.2s, v26.2d
    fmov	d0, x13
    mov	v7.b[3], w18
    mov	v23.b[2], v21.b[0]
    fmov	d25, x11
    fmov	d1, x8
    adrp	x8, :got:host_cli_state
    mov	v4.b[6], v17.b[0]
    mov	w11, v2.s[1]
    mov	w16, v3.s[1]
    mov	v24.b[1], w15
    mov	v22.b[2], v19.b[0]
    mov	w15, v19.s[1]
    mov	w13, v20.s[1]
    mov	v4.b[7], w17
    mov	v3.b[1], w16
    mov	w16, v21.s[1]
    mov	v24.b[2], v2.b[0]
    mov	v22.b[3], w15
    adrp	x15, :got:host_stat_layout
    stp	d6, d4, [x9, #32]
    zip1	v6.2s, v25.2s, v7.2s
    fmov	d4, x12
    ldr	x15, [x15, :got_lo12:host_stat_layout]
    mov	v3.b[2], v20.b[0]
    mov	v23.b[3], w16
    zip1	v0.2s, v0.2s, v22.2s
    mov	v24.b[3], w11
    str	w10, [x15]
    str	d6, [x9, #48]
    mov	v3.b[3], w13
    zip1	v1.2s, v1.2s, v23.2s
    strb	w21, [x15, #4]
    str	d0, [x9, #56]
    fmov	d0, x14
    zip1	v4.2s, v4.2s, v24.2s
    ldr	x8, [x8, :got_lo12:host_cli_state]
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldr	d10, [sp, #64]                  // 8-byte Reload
    zip1	v0.2s, v0.2s, v3.2s
    ldp	x30, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	d9, d8, [sp, #80]               // 16-byte Folded Reload
    add	x8, x8, #15
    stp	d1, d4, [x9, #64]
    and	x4, x8, #0xfffffffffffffff0
    str	d0, [x9, #88]
    add	sp, sp, #144
    b	asmx_host_main
.Lfunc_end1:
    .size	main, .Lfunc_end1-main
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_signature_cli       // -- Begin function asmx_native_signature_cli
    .p2align	2
    .type	asmx_native_signature_cli,@function
asmx_native_signature_cli:              // @asmx_native_signature_cli
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x2, :got:host_native_state
    adrp	x3, :got:host_native_word
    ldr	x2, [x2, :got_lo12:host_native_state]
    ldr	x3, [x3, :got_lo12:host_native_word]
    b	asmx_register_native_signature
.Lfunc_end2:
    .size	asmx_native_signature_cli, .Lfunc_end2-asmx_native_signature_cli
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_external_data_cli   // -- Begin function asmx_native_external_data_cli
    .p2align	2
    .type	asmx_native_external_data_cli,@function
asmx_native_external_data_cli:          // @asmx_native_external_data_cli
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x1, :got:host_native_state
    ldr	x1, [x1, :got_lo12:host_native_state]
    b	asmx_register_native_external_data
.Lfunc_end3:
    .size	asmx_native_external_data_cli, .Lfunc_end3-asmx_native_external_data_cli
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_indirect_cli        // -- Begin function asmx_native_indirect_cli
    .p2align	2
    .type	asmx_native_indirect_cli,@function
asmx_native_indirect_cli:               // @asmx_native_indirect_cli
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x1, :got:host_native_state
    adrp	x2, :got:host_copy_buffer
    ldr	x1, [x1, :got_lo12:host_native_state]
    ldr	x2, [x2, :got_lo12:host_copy_buffer]
    b	asmx_register_native_indirect
.Lfunc_end4:
    .size	asmx_native_indirect_cli, .Lfunc_end4-asmx_native_indirect_cli
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_option_flags        // -- Begin function asmx_native_option_flags
    .p2align	2
    .type	asmx_native_option_flags,@function
asmx_native_option_flags:               // @asmx_native_option_flags
// %bb.0:                               // %entry
    adrp	x8, :got:host_native_state
    ldr	x8, [x8, :got_lo12:host_native_state]
    ldp	x10, x9, [x8, #8]
    ldr	x8, [x8, #56]
    cmp	x9, #0
    mov	w9, #2                          // =0x2
    csel	w9, wzr, w9, eq
    cmp	x10, #0
    cinc	w9, w9, ne
    cmp	x8, #0
    mov	w8, #4                          // =0x4
    csel	w8, wzr, w8, eq
    orr	w0, w9, w8
    ret
.Lfunc_end5:
    .size	asmx_native_option_flags, .Lfunc_end5-asmx_native_option_flags
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_set_system_os
.LCPI6_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI6_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI6_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_set_system_os
    .p2align	2
    .type	asmx_set_system_os,@function
asmx_set_system_os:                     // @asmx_set_system_os
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    adrp	x8, :got:host_cli_state
    adrp	x9, :got:host_abi_config
    adrp	x19, :got:host_os_state
    ldr	x8, [x8, :got_lo12:host_cli_state]
    ldr	x9, [x9, :got_lo12:host_abi_config]
    ldr	x19, [x19, :got_lo12:host_os_state]
    add	x8, x8, #15
    ldr	x1, [x9]
    ldr	x2, [x19, #32]
    and	x8, x8, #0xfffffffffffffff0
    ldrb	w3, [x9, #17]
    ldr	x0, [x8, #8]
    bl	asmx_choose_os_pack
    adrp	x8, .LCPI6_0
    adrp	x9, .LCPI6_1
    dup	v0.2d, x0
    adrp	x10, .LCPI6_2
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_3
    ldr	q2, [x9, :lo12:.LCPI6_1]
    ldr	q3, [x10, :lo12:.LCPI6_2]
    ldr	q4, [x8, :lo12:.LCPI6_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end6:
    .size	asmx_set_system_os, .Lfunc_end6-asmx_set_system_os
    .cfi_endproc
                                        // -- End function
    .globl	asmx_host_path_status           // -- Begin function asmx_host_path_status
    .p2align	2
    .type	asmx_host_path_status,@function
asmx_host_path_status:                  // @asmx_host_path_status
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x8, :got:host_stat_buffer
    adrp	x3, :got:host_stat_layout
    ldr	x8, [x8, :got_lo12:host_stat_buffer]
    ldr	x3, [x3, :got_lo12:host_stat_layout]
    add	x8, x8, #15
    and	x2, x8, #0xfffffffffffffff0
    b	asmx_host_stat_paths
.Lfunc_end7:
    .size	asmx_host_path_status, .Lfunc_end7-asmx_host_path_status
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_host_compile_diagnostic
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_host_compile_diagnostic
    .p2align	2
    .type	asmx_host_compile_diagnostic,@function
asmx_host_compile_diagnostic:           // @asmx_host_compile_diagnostic
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    adrp	x8, :got:host_os_state
    ldr	x8, [x8, :got_lo12:host_os_state]
    ldr	x1, [x8, #112]
    cbz	x1, .LBB8_2
// %bb.1:                               // %next.256
    add	x9, x8, #120
    adrp	x10, .LCPI8_0
    adrp	x11, .LCPI8_1
    ld1r	{ v0.2d }, [x9]
    adrp	x9, .LCPI8_2
    ldr	q1, [x10, :lo12:.LCPI8_0]
    adrp	x10, .LCPI8_3
    ldr	q2, [x11, :lo12:.LCPI8_1]
    ldr	q3, [x9, :lo12:.LCPI8_2]
    ldr	q4, [x10, :lo12:.LCPI8_3]
    adrp	x9, :got:host_compiler_buffer
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x9, [x9, :got_lo12:host_compiler_buffer]
    ldr	x3, [x8, #104]
    uzp1	v1.4s, v2.4s, v1.4s
    add	x9, x9, #15
    uzp1	v0.4s, v0.4s, v3.4s
    and	x19, x9, #0xfffffffffffffff0
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8200]
    bl	asmx_render
    b	.LBB8_3
.LBB8_2:                                // %bb.absent
    adrp	x8, :got:host_register_state
    ldr	x8, [x8, :got_lo12:host_register_state]
    ldr	x19, [x8, #152]
.LBB8_3:                                // %common.ret
    mov	x0, x19
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end8:
    .size	asmx_host_compile_diagnostic, .Lfunc_end8-asmx_host_compile_diagnostic
    .cfi_endproc
                                        // -- End function
    .globl	asmx_host_compile_source        // -- Begin function asmx_host_compile_source
    .p2align	2
    .type	asmx_host_compile_source,@function
asmx_host_compile_source:               // @asmx_host_compile_source
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp	x8, :got:host_cli_state
    adrp	x22, :got:host_abi_config
    adrp	x2, :got:host_compiler_context
    ldr	x8, [x8, :got_lo12:host_cli_state]
    ldr	x22, [x22, :got_lo12:host_abi_config]
    adrp	x3, :got:host_native_state
    add	x8, x8, #15
    ldrb	w19, [x22, #16]
    ldrb	w20, [x22, #17]
    and	x21, x8, #0xfffffffffffffff0
    ldr	x2, [x2, :got_lo12:host_compiler_context]
    ldr	x3, [x3, :got_lo12:host_native_state]
    mov	x1, x21
    mov	x4, x19
    mov	x5, x20
    bl	asmx_compile_source
    cbz	x0, .LBB9_4
// %bb.1:                               // %next.312
    adrp	x8, :got:host_register_state
    ldr	x8, [x8, :got_lo12:host_register_state]
    ldrb	w9, [x8, #160]
    adrp	x8, :got:host_os_state
    ldr	x8, [x8, :got_lo12:host_os_state]
    strb	w9, [x21, #105]
    ldr	x9, [x8, #8]
    cbz	x9, .LBB9_4
// %bb.2:                               // %next.323
    ldr	x8, [x8]
    ands	x3, x8, #0x3ffe000
    b.eq	.LBB9_4
// %bb.3:                               // %next.329
    adrp	x8, :got:host_compiler_buffer
    adrp	x2, :got:host_register_state
    mov	x1, x21
    ldr	x8, [x8, :got_lo12:host_compiler_buffer]
    ldr	x2, [x2, :got_lo12:host_register_state]
    ldr	x4, [x22, #8]
    mov	x6, x19
    mov	x7, x20
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    add	x8, x8, #15
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    and	x5, x8, #0xfffffffffffffff0
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    b	asmx_link_sdk
.LBB9_4:                                // %bb.done
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end9:
    .size	asmx_host_compile_source, .Lfunc_end9-asmx_host_compile_source
    .cfi_endproc
                                        // -- End function
    .type	host_cli_state,@object          // @host_cli_state
    .bss
    .globl	host_cli_state
host_cli_state:
    .zero	575
    .size	host_cli_state, 575

    .type	host_native_state,@object       // @host_native_state
    .globl	host_native_state
host_native_state:
    .zero	312
    .size	host_native_state, 312

    .type	host_native_word,@object        // @host_native_word
    .globl	host_native_word
host_native_word:
    .zero	8
    .size	host_native_word, 8

    .type	host_compiler_context,@object   // @host_compiler_context
    .globl	host_compiler_context
host_compiler_context:
    .zero	96
    .size	host_compiler_context, 96

    .type	host_os_state,@object           // @host_os_state
    .globl	host_os_state
host_os_state:
    .zero	128
    .size	host_os_state, 128

    .type	host_register_state,@object     // @host_register_state
    .globl	host_register_state
host_register_state:
    .zero	176
    .size	host_register_state, 176

    .type	host_scanner_state,@object      // @host_scanner_state
    .globl	host_scanner_state
host_scanner_state:
    .zero	9207
    .size	host_scanner_state, 9207

    .type	host_signature_header,@object   // @host_signature_header
    .globl	host_signature_header
host_signature_header:
    .zero	800
    .size	host_signature_header, 800

    .type	host_vector_config,@object      // @host_vector_config
    .globl	host_vector_config
host_vector_config:
    .zero	4
    .size	host_vector_config, 4

    .type	host_vector_features,@object    // @host_vector_features
    .globl	host_vector_features
host_vector_features:
    .zero	2
    .size	host_vector_features, 2

    .type	host_float_features,@object     // @host_float_features
    .globl	host_float_features
host_float_features:
    .zero	8
    .size	host_float_features, 8

    .type	host_copy_buffer,@object        // @host_copy_buffer
    .globl	host_copy_buffer
host_copy_buffer:
    .zero	8192
    .size	host_copy_buffer, 8192

    .type	host_compiler_buffer,@object    // @host_compiler_buffer
    .globl	host_compiler_buffer
host_compiler_buffer:
    .zero	20527
    .size	host_compiler_buffer, 20527

    .type	host_vector_buffer,@object      // @host_vector_buffer
    .globl	host_vector_buffer
host_vector_buffer:
    .zero	65536
    .size	host_vector_buffer, 65536

    .type	host_register_buffer,@object    // @host_register_buffer
    .globl	host_register_buffer
host_register_buffer:
    .zero	8224
    .size	host_register_buffer, 8224

    .type	host_stat_buffer,@object        // @host_stat_buffer
    .globl	host_stat_buffer
host_stat_buffer:
    .zero	271
    .size	host_stat_buffer, 271

    .type	host_stat_layout,@object        // @host_stat_layout
    .globl	host_stat_layout
host_stat_layout:
    .zero	5
    .size	host_stat_layout, 5

    .type	host_abi_config,@object         // @host_abi_config
    .globl	host_abi_config
host_abi_config:
    .zero	24
    .size	host_abi_config, 24

    .section	".note.GNU-stack","",@progbits
