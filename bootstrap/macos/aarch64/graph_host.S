    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_graph_block
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_host_graph_block
    .p2align	2
_asmx_host_graph_block:                 ; @asmx_host_graph_block
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
    mov	w0, #1                          ; =0x1
    mov	w1, #56                         ; =0x38
    bl	_calloc
    cbz	x0, LBB0_2
; %bb.1:                                ; %next.5
    add	x8, x19, #16
    ld1r.2d	{ v0 }, [x8]
Lloh0:
    adrp	x8, lCPI0_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh2:
    adrp	x8, lCPI0_1@PAGE
Lloh3:
    ldr	q3, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh4:
    adrp	x8, lCPI0_2@PAGE
Lloh5:
    ldr	q5, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh6:
    adrp	x8, lCPI0_3@PAGE
Lloh7:
    ldr	q7, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    ldr	x8, [x19, #8]
    str	d0, [x0]
    dup.2d	v0, x8
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    add	x8, x8, #1
    dup.2d	v2, x8
    ushl.2d	v4, v2, v1
    ushl.2d	v6, v2, v3
    ushl.2d	v16, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v16
    uzp1.4s	v4, v6, v4
    uzp1.8h	v2, v4, v2
    xtn.8b	v2, v2
    str	d0, [x0, #8]
    str	d2, [x19, #8]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
LBB0_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_graph_item
lCPI1_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI1_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI1_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI1_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_host_graph_item
    .p2align	2
_asmx_host_graph_item:                  ; @asmx_host_graph_item
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
    mov	w0, #16                         ; =0x10
    bl	_malloc
    cbz	x0, LBB1_2
; %bb.1:                                ; %next.32
    ldr	x8, [x21, #32]
    add	x9, x8, x19
    ld1r.2d	{ v0 }, [x9]
Lloh8:
    adrp	x9, lCPI1_0@PAGE
Lloh9:
    ldr	q1, [x9, lCPI1_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh10:
    adrp	x9, lCPI1_1@PAGE
Lloh11:
    ldr	q3, [x9, lCPI1_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh12:
    adrp	x9, lCPI1_2@PAGE
Lloh13:
    ldr	q5, [x9, lCPI1_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh14:
    adrp	x9, lCPI1_3@PAGE
Lloh15:
    ldr	q7, [x9, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0]
    dup.2d	v0, x20
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0, #8]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, x19]
LBB1_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_graph_read
lCPI2_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI2_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI2_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI2_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_host_graph_read
    .p2align	2
_asmx_host_graph_read:                  ; @asmx_host_graph_read
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
    mov	w0, #24                         ; =0x18
    bl	_malloc
    cbz	x0, LBB2_2
; %bb.1:                                ; %next.56
    ldr	x8, [x21, #32]
    add	x9, x8, #32
    ld1r.2d	{ v0 }, [x9]
Lloh16:
    adrp	x9, lCPI2_0@PAGE
Lloh17:
    ldr	q1, [x9, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh18:
    adrp	x9, lCPI2_1@PAGE
Lloh19:
    ldr	q3, [x9, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh20:
    adrp	x9, lCPI2_2@PAGE
Lloh21:
    ldr	q5, [x9, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh22:
    adrp	x9, lCPI2_3@PAGE
Lloh23:
    ldr	q7, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0]
    dup.2d	v0, x20
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x19
    ushl.2d	v4, v2, v1
    ushl.2d	v6, v2, v3
    ushl.2d	v16, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v16
    uzp1.4s	v4, v6, v4
    uzp1.8h	v2, v4, v2
    xtn.8b	v2, v2
    str	d0, [x0, #8]
    str	d2, [x0, #16]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #32]
LBB2_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_graph_effect
lCPI3_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI3_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI3_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI3_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_host_graph_effect
    .p2align	2
_asmx_host_graph_effect:                ; @asmx_host_graph_effect
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
    mov	w0, #24                         ; =0x18
    bl	_malloc
    cbz	x0, LBB3_2
; %bb.1:                                ; %next.81
    ldr	x8, [x21, #32]
    add	x9, x8, #24
    ld1r.2d	{ v0 }, [x9]
Lloh24:
    adrp	x9, lCPI3_0@PAGE
Lloh25:
    ldr	q1, [x9, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh26:
    adrp	x9, lCPI3_1@PAGE
Lloh27:
    ldr	q3, [x9, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh28:
    adrp	x9, lCPI3_2@PAGE
Lloh29:
    ldr	q5, [x9, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh30:
    adrp	x9, lCPI3_3@PAGE
Lloh31:
    ldr	q7, [x9, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0]
    dup.2d	v0, x20
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x19
    ushl.2d	v4, v2, v1
    ushl.2d	v6, v2, v3
    ushl.2d	v16, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v16
    uzp1.4s	v4, v6, v4
    uzp1.8h	v2, v4, v2
    xtn.8b	v2, v2
    str	d0, [x0, #8]
    str	d2, [x0, #16]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #24]
LBB3_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_graph_validate       ; -- Begin function asmx_host_graph_validate
    .p2align	2
_asmx_host_graph_validate:              ; @asmx_host_graph_validate
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    mov	x19, x0
    ldp	x8, x0, [x0]
    add	x8, x8, #63
    lsr	x8, x8, #6
    cmp	x8, #1
    csinc	x20, x8, xzr, hi
    lsl	x1, x20, #5
    bl	_calloc
    cbz	x0, LBB4_2
; %bb.1:                                ; %next.122
    mov	x21, x0
    ldp	x1, x0, [x19, #16]
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_graph_validate
    mov	x19, x0
    mov	x0, x21
    bl	_free
    mov	x0, x19
LBB4_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_graph_free_list      ; -- Begin function asmx_host_graph_free_list
    .p2align	2
_asmx_host_graph_free_list:             ; @asmx_host_graph_free_list
; %bb.0:                                ; %entry
    cbz	x0, LBB5_4
; %bb.1:                                ; %next.143.preheader
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
LBB5_2:                                 ; %next.143
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x19, [x0]
    bl	_free
    mov	x0, x19
    cbnz	x19, LBB5_2
; %bb.3:
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
LBB5_4:                                 ; %bb.done
    ret
                                        ; -- End function
    .globl	_asmx_host_graph_discard        ; -- Begin function asmx_host_graph_discard
    .p2align	2
_asmx_host_graph_discard:               ; @asmx_host_graph_discard
; %bb.0:                                ; %entry
    stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
    mov	x19, x0
    ldr	x20, [x0, #16]
    cbnz	x20, LBB6_3
LBB6_1:                                 ; %bb.done
    movi.2d	v0, #0000000000000000
    movi.2d	v1, #0000000000000000
    stp	q0, q0, [x19]
    str	d1, [x19, #32]
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB6_2:                                 ; %asmx_host_graph_free_list.exit36
                                        ;   in Loop: Header=BB6_3 Depth=1
    mov	x0, x20
    bl	_free
    mov	x20, x21
    cbz	x21, LBB6_1
LBB6_3:                                 ; %next.153
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_4 Depth 2
                                        ;     Child Loop BB6_7 Depth 2
                                        ;     Child Loop BB6_10 Depth 2
    ldr	x21, [x20]
    ldp	x0, x23, [x20, #16]
    ldr	x22, [x20, #32]
    cbz	x0, LBB6_5
LBB6_4:                                 ; %next.143.i
                                        ;   Parent Loop BB6_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x24, [x0]
    bl	_free
    mov	x0, x24
    cbnz	x24, LBB6_4
LBB6_5:                                 ; %asmx_host_graph_free_list.exit
                                        ;   in Loop: Header=BB6_3 Depth=1
    cbz	x23, LBB6_8
; %bb.6:                                ; %next.143.i23.preheader
                                        ;   in Loop: Header=BB6_3 Depth=1
    mov	x0, x23
LBB6_7:                                 ; %next.143.i23
                                        ;   Parent Loop BB6_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x23, [x0]
    bl	_free
    mov	x0, x23
    cbnz	x23, LBB6_7
LBB6_8:                                 ; %asmx_host_graph_free_list.exit28
                                        ;   in Loop: Header=BB6_3 Depth=1
    cbz	x22, LBB6_2
; %bb.9:                                ; %next.143.i31.preheader
                                        ;   in Loop: Header=BB6_3 Depth=1
    mov	x0, x22
LBB6_10:                                ; %next.143.i31
                                        ;   Parent Loop BB6_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x22, [x0]
    bl	_free
    mov	x0, x22
    cbnz	x22, LBB6_10
    b	LBB6_2
                                        ; -- End function
.subsections_via_symbols
