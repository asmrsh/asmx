    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	host_align;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	host_align                      // -- Begin function host_align
    .p2align	2
host_align:                             // @host_align
// %bb.0:                               // %entry
    add	x8, x0, #15
    and	x0, x8, #0xfffffffffffffff0
    ret
                                        // -- End function
    .def	main;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
main:                                   // @main
.seh_proc main
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x30, [sp, #96]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 96
    stp	d8, d9, [sp, #112]              // 16-byte Folded Spill
    .seh_save_fregp	d8, 112
    str	d10, [sp, #128]                 // 8-byte Spill
    .seh_save_freg	d10, 128
    .seh_endprologue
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
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x8, :lo12:.LCPI1_3]
    str	q1, [sp, #48]                   // 16-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x22
    str	q2, [sp, #32]                   // 16-byte Spill
    ushl	v2.2d, v0.2d, v2.2d
    mov	w1, #8                          // =0x8
    str	q3, [sp, #16]                   // 16-byte Spill
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w2, #8                          // =0x8
    mov	x3, x21
    str	q4, [sp]                        // 16-byte Spill
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v9.8b, v0.8h
    bl	asmx_elf_word
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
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
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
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
    adrp	x9, host_register_state
    add	x9, x9, :lo12:host_register_state
    adrp	x12, host_scanner_state+15
    add	x12, x12, :lo12:host_scanner_state+15
    dup	v0.2d, x9
    dup	v7.2d, x0
    and	w10, w12, #0xfffffff0
    ldp	q26, q27, [sp]                  // 32-byte Folded Reload
    fmov	s1, w10
    lsr	x11, x12, #8
    dup	v2.2d, x12
    lsr	x13, x12, #16
    lsr	x14, x12, #24
    adrp	x12, host_vector_config
    add	x12, x12, :lo12:host_vector_config
    ushl	v3.2d, v0.2d, v26.2d
    ushl	v0.2d, v0.2d, v27.2d
    mov	v1.b[1], w11
    adrp	x11, host_signature_header
    add	x11, x11, :lo12:host_signature_header
    ushl	v4.2d, v2.2d, v26.2d
    dup	v5.2d, x12
    ushl	v21.2d, v7.2d, v27.2d
    xtn	v6.2s, v3.2d
    dup	v3.2d, x11
    xtn	v22.2s, v0.2d
    ushl	v0.2d, v2.2d, v27.2d
    adrp	x5, host_copy_buffer
    add	x5, x5, :lo12:host_copy_buffer
    mov	v1.b[2], w13
    xtn	v16.2s, v4.2d
    ldr	q4, [sp, #48]                   // 16-byte Reload
    ushl	v17.2d, v3.2d, v26.2d
    ushl	v18.2d, v5.2d, v26.2d
    ushl	v3.2d, v3.2d, v27.2d
    ushl	v19.2d, v7.2d, v4.2d
    ldr	q4, [sp, #32]                   // 16-byte Reload
    mov	w13, v6.s[1]
    adrp	x8, host_os_state
    add	x8, x8, :lo12:host_os_state
    adrp	x10, host_abi_config
    add	x10, x10, :lo12:host_abi_config
    mov	v1.b[3], w14
    ushl	v20.2d, v7.2d, v4.2d
    xtn	v4.2s, v17.2d
    xtn	v2.2s, v18.2d
    ushl	v7.2d, v7.2d, v26.2d
    mov	v6.b[1], w13
    mov	w13, v16.s[1]
    xtn	v3.2s, v3.2d
    uzp1	v17.4s, v20.4s, v19.4s
    mov	w14, v22.s[1]
    xtn	v18.2s, v0.2d
    mov	v1.b[4], v16.b[0]
    uzp1	v7.4s, v7.4s, v21.4s
    ushl	v0.2d, v5.2d, v27.2d
    mov	w15, v4.s[1]
    fmov	d5, x11
    fmov	d19, x9
    mov	v6.b[2], v22.b[0]
    stp	d9, d10, [x8, #24]
    adrp	x9, host_compiler_context
    add	x9, x9, :lo12:host_compiler_context
    mov	w11, v18.s[1]
    xtn	v0.2s, v0.2d
    mov	v1.b[5], w13
    mov	w13, v2.s[1]
    uzp1	v17.8h, v17.8h, v7.8h
    mov	v4.b[1], w15
    dup	v7.2d, x5
    strb	w21, [x8, #40]
    mov	v6.b[3], w14
    strb	w23, [x10, #16]
    dup	v20.2d, x8
    mov	w14, v0.s[1]
    strb	w21, [x10, #17]
    mov	w2, #8                          // =0x8
    mov	v2.b[1], w13
    mov	w13, v3.s[1]
    mov	v1.b[6], v18.b[0]
    mov	v4.b[2], v3.b[0]
    xtn	v17.8b, v17.8h
    fmov	d18, x12
    zip1	v6.2s, v19.2s, v6.2s
    ushl	v19.2d, v7.2d, v26.2d
    adrp	x12, host_register_buffer
    add	x12, x12, :lo12:host_register_buffer
    ushl	v7.2d, v7.2d, v27.2d
    mov	x3, x21
    mov	v1.b[7], w11
    mov	v2.b[2], v0.b[0]
    adrp	x11, host_vector_buffer
    add	x11, x11, :lo12:host_vector_buffer
    mov	v4.b[3], w13
    adrp	x13, host_compiler_buffer+15
    add	x13, x13, :lo12:host_compiler_buffer+15
    stp	d8, d17, [x10]
    dup	v17.2d, x11
    and	w15, w13, #0xfffffff0
    lsr	x16, x13, #8
    ldr	w10, [x22, #32]
    fmov	s3, w15
    stp	d6, d1, [x9]
    dup	v6.2d, x13
    mov	v2.b[3], w14
    lsr	x14, x13, #16
    xtn	v1.2s, v19.2d
    zip1	v4.2s, v5.2s, v4.2s
    ushl	v5.2d, v17.2d, v26.2d
    dup	v16.2d, x12
    mov	v3.b[1], w16
    ushl	v19.2d, v6.2d, v26.2d
    lsr	x13, x13, #24
    ushl	v24.2d, v17.2d, v27.2d
    xtn	v7.2s, v7.2d
    mov	w15, v1.s[1]
    xtn	v5.2s, v5.2d
    zip1	v18.2s, v18.2s, v2.2s
    ushl	v21.2d, v16.2d, v26.2d
    xtn	v2.2s, v19.2d
    ushl	v19.2d, v20.2d, v26.2d
    mov	v3.b[2], w14
    adrp	x14, host_float_features
    add	x14, x14, :lo12:host_float_features
    dup	v22.2d, x14
    ushl	v16.2d, v16.2d, v27.2d
    mov	v1.b[1], w15
    mov	w15, v5.s[1]
    xtn	v17.2s, v21.2d
    xtn	v19.2s, v19.2d
    mov	w16, v2.s[1]
    stp	d4, d18, [x9, #16]
    mov	v3.b[3], w13
    ushl	v23.2d, v22.2d, v26.2d
    adrp	x13, host_vector_features
    add	x13, x13, :lo12:host_vector_features
    ushl	v22.2d, v22.2d, v27.2d
    dup	v25.2d, x13
    mov	v5.b[1], w15
    mov	w17, v17.s[1]
    xtn	v21.2s, v23.2d
    ushl	v23.2d, v6.2d, v27.2d
    xtn	v6.2s, v24.2d
    mov	v3.b[4], v2.b[0]
    mov	w0, v19.s[1]
    mov	v1.b[2], v7.b[0]
    ushl	v24.2d, v25.2d, v26.2d
    mov	w15, v7.s[1]
    ushl	v26.2d, v20.2d, v27.2d
    xtn	v23.2s, v23.2d
    mov	v17.b[1], w17
    mov	v5.b[2], v6.b[0]
    mov	w1, v21.s[1]
    mov	v3.b[5], w16
    xtn	v20.2s, v24.2d
    mov	w16, v6.s[1]
    xtn	v24.2s, v16.2d
    xtn	v26.2s, v26.2d
    mov	v19.b[1], w0
    mov	v1.b[3], w15
    mov	w15, v23.s[1]
    xtn	v16.2s, v22.2d
    ushl	v22.2d, v25.2d, v27.2d
    fmov	d25, x5
    mov	v21.b[1], w1
    mov	v3.b[6], v23.b[0]
    mov	w17, v20.s[1]
    mov	v5.b[3], w16
    mov	v17.b[2], v24.b[0]
    mov	w16, v24.s[1]
    mov	v19.b[2], v26.b[0]
    mov	w0, v26.s[1]
    zip1	v0.2s, v25.2s, v1.2s
    xtn	v22.2s, v22.2d
    fmov	d1, x11
    mov	v21.b[2], v16.b[0]
    mov	w1, v16.s[1]
    mov	v3.b[7], w15
    mov	v20.b[1], w17
    mov	v17.b[3], w16
    mov	v19.b[3], w0
    mov	w0, w20
    mov	w11, v22.s[1]
    zip1	v1.2s, v1.2s, v5.2s
    mov	v21.b[3], w1
    mov	x1, x19
    stp	d0, d3, [x9, #32]
    fmov	d0, x12
    fmov	d3, x8
    adrp	x8, host_stat_layout
    add	x8, x8, :lo12:host_stat_layout
    mov	v20.b[2], v22.b[0]
    str	w10, [x8]
    str	d1, [x9, #48]
    zip1	v0.2s, v0.2s, v17.2s
    zip1	v3.2s, v3.2s, v19.2s
    strb	w21, [x8, #4]
    adrp	x8, host_cli_state+15
    add	x8, x8, :lo12:host_cli_state+15
    and	x4, x8, #0xfffffffffffffff0
    mov	v20.b[3], w11
    fmov	d1, x14
    stp	d0, d3, [x9, #56]
    fmov	d0, x13
    zip1	v1.2s, v1.2s, v21.2s
    zip1	v0.2s, v0.2s, v20.2s
    str	d1, [x9, #72]
    str	d0, [x9, #88]
    .seh_startepilogue
    ldr	d10, [sp, #128]                 // 8-byte Reload
    .seh_save_freg	d10, 128
    ldp	d8, d9, [sp, #112]              // 16-byte Folded Reload
    .seh_save_fregp	d8, 112
    ldp	x23, x30, [sp, #96]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    b	asmx_host_main
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_native_signature_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_signature_cli       // -- Begin function asmx_native_signature_cli
    .p2align	2
asmx_native_signature_cli:              // @asmx_native_signature_cli
// %bb.0:                               // %entry
    adrp	x2, host_native_state
    add	x2, x2, :lo12:host_native_state
    adrp	x3, host_native_word
    add	x3, x3, :lo12:host_native_word
    b	asmx_register_native_signature
                                        // -- End function
    .def	asmx_native_external_data_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_external_data_cli   // -- Begin function asmx_native_external_data_cli
    .p2align	2
asmx_native_external_data_cli:          // @asmx_native_external_data_cli
// %bb.0:                               // %entry
    adrp	x1, host_native_state
    add	x1, x1, :lo12:host_native_state
    b	asmx_register_native_external_data
                                        // -- End function
    .def	asmx_native_indirect_cli;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_indirect_cli        // -- Begin function asmx_native_indirect_cli
    .p2align	2
asmx_native_indirect_cli:               // @asmx_native_indirect_cli
// %bb.0:                               // %entry
    adrp	x1, host_native_state
    add	x1, x1, :lo12:host_native_state
    adrp	x2, host_copy_buffer
    add	x2, x2, :lo12:host_copy_buffer
    b	asmx_register_native_indirect
                                        // -- End function
    .def	asmx_native_option_flags;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_option_flags        // -- Begin function asmx_native_option_flags
    .p2align	2
asmx_native_option_flags:               // @asmx_native_option_flags
// %bb.0:                               // %entry
    adrp	x8, host_native_state+8
    add	x8, x8, :lo12:host_native_state+8
    ldp	x10, x9, [x8]
    ldr	x8, [x8, #48]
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
                                        // -- End function
    .def	asmx_set_system_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_set_system_os:                     // @asmx_set_system_os
.seh_proc asmx_set_system_os
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x8, host_cli_state+15
    add	x8, x8, :lo12:host_cli_state+15
    adrp	x9, host_abi_config
    add	x9, x9, :lo12:host_abi_config
    and	x8, x8, #0xfffffffffffffff0
    adrp	x19, host_os_state+8
    add	x19, x19, :lo12:host_os_state+8
    ldr	x0, [x8, #8]
    ldr	x1, [x9]
    ldr	x2, [x19, #24]
    ldrb	w3, [x9, #17]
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
    str	d0, [x19]
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_path_status;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_path_status           // -- Begin function asmx_host_path_status
    .p2align	2
asmx_host_path_status:                  // @asmx_host_path_status
// %bb.0:                               // %entry
    adrp	x8, host_stat_buffer+15
    add	x8, x8, :lo12:host_stat_buffer+15
    adrp	x3, host_stat_layout
    add	x3, x3, :lo12:host_stat_layout
    and	x2, x8, #0xfffffffffffffff0
    b	asmx_host_stat_paths
                                        // -- End function
    .def	asmx_host_compile_diagnostic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_host_compile_diagnostic:           // @asmx_host_compile_diagnostic
.seh_proc asmx_host_compile_diagnostic
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x8, host_os_state+112
    ldr	x1, [x8, :lo12:host_os_state+112]
    cbz	x1, .LBB8_2
// %bb.1:                               // %next.256
    adrp	x8, host_os_state+104
    add	x8, x8, :lo12:host_os_state+104
    adrp	x10, .LCPI8_0
    add	x9, x8, #16
    adrp	x11, .LCPI8_1
    ldr	q1, [x10, :lo12:.LCPI8_0]
    ld1r	{ v0.2d }, [x9]
    adrp	x9, .LCPI8_2
    adrp	x10, .LCPI8_3
    ldr	q2, [x11, :lo12:.LCPI8_1]
    ldr	q3, [x9, :lo12:.LCPI8_2]
    ldr	q4, [x10, :lo12:.LCPI8_3]
    ldr	x3, [x8]
    adrp	x8, host_compiler_buffer+15
    add	x8, x8, :lo12:host_compiler_buffer+15
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    and	x19, x8, #0xfffffffffffffff0
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8200]
    bl	asmx_render
    b	.LBB8_3
.LBB8_2:                                // %bb.absent
    adrp	x8, host_register_state+152
    add	x8, x8, :lo12:host_register_state+152
    ldr	x19, [x8]
.LBB8_3:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_compile_source;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_compile_source        // -- Begin function asmx_host_compile_source
    .p2align	2
asmx_host_compile_source:               // @asmx_host_compile_source
.seh_proc asmx_host_compile_source
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    adrp	x8, host_abi_config+16
    add	x8, x8, :lo12:host_abi_config+16
    adrp	x2, host_compiler_context
    add	x2, x2, :lo12:host_compiler_context
    ldrb	w19, [x8]
    ldrb	w20, [x8, #1]
    adrp	x8, host_cli_state+15
    add	x8, x8, :lo12:host_cli_state+15
    adrp	x3, host_native_state
    add	x3, x3, :lo12:host_native_state
    and	x21, x8, #0xfffffffffffffff0
    mov	x4, x19
    mov	x1, x21
    mov	x5, x20
    bl	asmx_compile_source
    cbz	x0, .LBB9_4
// %bb.1:                               // %next.312
    adrp	x8, host_register_state+160
    ldrb	w8, [x8, :lo12:host_register_state+160]
    strb	w8, [x21, #105]
    adrp	x8, host_os_state+8
    ldr	x8, [x8, :lo12:host_os_state+8]
    cbz	x8, .LBB9_4
// %bb.2:                               // %next.323
    adrp	x8, host_os_state
    ldr	x8, [x8, :lo12:host_os_state]
    ands	x3, x8, #0x3ffe000
    b.eq	.LBB9_4
// %bb.3:                               // %next.329
    adrp	x9, host_abi_config+8
    adrp	x8, host_compiler_buffer+15
    add	x8, x8, :lo12:host_compiler_buffer+15
    ldr	x4, [x9, :lo12:host_abi_config+8]
    adrp	x2, host_register_state
    add	x2, x2, :lo12:host_register_state
    and	x5, x8, #0xfffffffffffffff0
    mov	x1, x21
    mov	x6, x19
    mov	x7, x20
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_link_sdk
.LBB9_4:                                // %bb.done
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .bss
    .globl	host_cli_state                  // @host_cli_state
host_cli_state:
    .zero	575

    .globl	host_native_state               // @host_native_state
host_native_state:
    .zero	312

    .globl	host_native_word                // @host_native_word
host_native_word:
    .zero	8

    .globl	host_compiler_context           // @host_compiler_context
    .p2align	3, 0x0
host_compiler_context:
    .zero	96

    .globl	host_os_state                   // @host_os_state
    .p2align	3, 0x0
host_os_state:
    .zero	128

    .globl	host_register_state             // @host_register_state
host_register_state:
    .zero	176

    .globl	host_scanner_state              // @host_scanner_state
host_scanner_state:
    .zero	9207

    .globl	host_signature_header           // @host_signature_header
host_signature_header:
    .zero	800

    .globl	host_vector_config              // @host_vector_config
host_vector_config:
    .zero	4

    .globl	host_vector_features            // @host_vector_features
host_vector_features:
    .zero	2

    .globl	host_float_features             // @host_float_features
host_float_features:
    .zero	8

    .globl	host_copy_buffer                // @host_copy_buffer
host_copy_buffer:
    .zero	8192

    .globl	host_compiler_buffer            // @host_compiler_buffer
host_compiler_buffer:
    .zero	20527

    .globl	host_vector_buffer              // @host_vector_buffer
host_vector_buffer:
    .zero	65536

    .globl	host_register_buffer            // @host_register_buffer
host_register_buffer:
    .zero	8224

    .globl	host_stat_buffer                // @host_stat_buffer
host_stat_buffer:
    .zero	271

    .globl	host_stat_layout                // @host_stat_layout
    .p2align	2, 0x0
host_stat_layout:
    .zero	5

    .globl	host_abi_config                 // @host_abi_config
    .p2align	3, 0x0
host_abi_config:
    .zero	24

