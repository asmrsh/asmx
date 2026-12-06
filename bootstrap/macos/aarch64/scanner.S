    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_scan_line                 ; -- Begin function asmx_scan_line
    .p2align	2
_asmx_scan_line:                        ; @asmx_scan_line
; %bb.0:                                ; %entry
    mov	x4, #0                          ; =0x0
    b	_asmx_scan_mode
                                        ; -- End function
    .section	__TEXT,__literal8,8byte_literals
    .p2align	3, 0x0                          ; -- Begin function asmx_scan_mode
lCPI1_0:
    .short	40                              ; 0x28
    .short	91                              ; 0x5b
    .short	93                              ; 0x5d
    .short	41                              ; 0x29
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_scan_mode
    .p2align	2
_asmx_scan_mode:                        ; @asmx_scan_mode
; %bb.0:                                ; %entry
    cmp	x1, #4000
    b.ls	LBB1_2
; %bb.1:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB1_2:                                 ; %bb.scan.preheader
    cbz	x1, LBB1_42
; %bb.3:                                ; %next.29.lr.ph
    stp	x22, x21, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    mov	x8, x0
    mov	x12, #0                         ; =0x0
    mov	x0, #0                          ; =0x0
    mov	x6, #0                          ; =0x0
    mov	x7, #0                          ; =0x0
    mov	x17, #0                         ; =0x0
    mov	x5, #0                          ; =0x0
    add	x9, x3, #1
    neg	x10, x1
    mov	w11, #1                         ; =0x1
Lloh0:
    adrp	x13, lCPI1_0@PAGE
Lloh1:
    ldr	d0, [x13, lCPI1_0@PAGEOFF]
    mov	w13, #58                        ; =0x3a
    mov	x14, #19                        ; =0x13
    movk	x14, #4, lsl #16
    movk	x14, #40, lsl #48
    mov	x15, #4865                      ; =0x1301
    movk	x15, #1024, lsl #16
    movk	x15, #10240, lsl #48
    mov	w16, #64                        ; =0x40
    b	LBB1_6
LBB1_4:                                 ; %bb.string_open
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	w19, #0                         ; =0x0
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	w7, #1                          ; =0x1
    mov	w6, #1                          ; =0x1
LBB1_5:                                 ; %bb.advance
                                        ;   in Loop: Header=BB1_6 Depth=1
    add	x8, x8, #1
    add	x11, x11, #1
    add	x20, x10, x11
    cmp	x20, #1
    b.eq	LBB1_43
LBB1_6:                                 ; %next.29
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w20, [x8]
    cbz	w20, LBB1_46
; %bb.7:                                ; %next.34
                                        ;   in Loop: Header=BB1_6 Depth=1
    fmov	s1, w20
    cbz	x7, LBB1_11
; %bb.8:                                ; %bb.string_byte
                                        ;   in Loop: Header=BB1_6 Depth=1
    str	b1, [x12, x2]
    add	x21, x12, #1
    cbz	x17, LBB1_20
LBB1_9:                                 ;   in Loop: Header=BB1_6 Depth=1
    mov	x17, #0                         ; =0x0
    mov	w19, #0                         ; =0x0
LBB1_10:                                ; %bb.advance
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	w7, #1                          ; =0x1
    mov	x12, x21
    b	LBB1_5
LBB1_11:                                ; %next.36
                                        ;   in Loop: Header=BB1_6 Depth=1
    cbz	x4, LBB1_23
; %bb.12:                               ; %bb.slash_comment
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	x4, #2
    ccmp	w20, w16, #0, eq
    cset	w7, eq
    cmp	w20, #33
    ccmp	x4, #3, #0, eq
    b.eq	LBB1_44
; %bb.13:                               ; %bb.slash_comment
                                        ;   in Loop: Header=BB1_6 Depth=1
    tbnz	w7, #0, LBB1_44
; %bb.14:                               ; %next.60
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #34
    b.eq	LBB1_33
; %bb.15:                               ; %next.60
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #47
    b.ne	LBB1_25
; %bb.16:                               ; %next.64
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	x11, x1
    b.hs	LBB1_18
; %bb.17:                               ; %next.71
                                        ;   in Loop: Header=BB1_6 Depth=1
    ldrb	w5, [x8, #1]
    cmp	w5, #47
    b.eq	LBB1_44
LBB1_18:                                ;   in Loop: Header=BB1_6 Depth=1
    mov	w5, #0                          ; =0x0
LBB1_19:                                ; %next.125
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	w5, w5
    cbnz	x6, LBB1_37
    b	LBB1_35
LBB1_20:                                ; %next.178
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #92
    b.eq	LBB1_39
; %bb.21:                               ; %next.178
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #34
    b.ne	LBB1_9
; %bb.22:                               ; %next.186
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x17, #0                         ; =0x0
    mov	x7, #0                          ; =0x0
    mov	x6, #0                          ; =0x0
    strb	wzr, [x21, x2]
    add	x12, x12, #2
    mov	w19, #1                         ; =0x1
    b	LBB1_5
LBB1_23:                                ; %next.38
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #34
    b.eq	LBB1_33
; %bb.24:                               ; %next.38
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w20, #35
    b.eq	LBB1_44
LBB1_25:                                ; %next.84
                                        ;   in Loop: Header=BB1_6 Depth=1
    umov.b	w5, v1[0]
    dup.4h	v2, w5
    bic.4h	v2, #255, lsl #8
    cmp	w20, #44
    cmeq.4h	v2, v2, v0
    fmov	x5, d2
    ccmp	w20, w13, #4, ne
    ccmp	x5, #0, #0, ne
    cset	w5, ne
    sub	w7, w20, #32
    cmp	w7, #61
    b.hi	LBB1_27
; %bb.26:                               ; %next.84
                                        ;   in Loop: Header=BB1_6 Depth=1
    lsr	x7, x15, x7
    tbnz	w7, #0, LBB1_28
LBB1_27:                                ; %next.84
                                        ;   in Loop: Header=BB1_6 Depth=1
    sub	w7, w20, #9
    cmp	w7, #5
    b.hs	LBB1_19
LBB1_28:                                ; %bb.delimiter
                                        ;   in Loop: Header=BB1_6 Depth=1
    cbz	x6, LBB1_30
; %bb.29:                               ; %next.193
                                        ;   in Loop: Header=BB1_6 Depth=1
    strb	wzr, [x12, x2]
    add	x12, x12, #1
LBB1_30:                                ; %bb.delimiter_ready
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x5, #0                          ; =0x0
    mov	w19, #1                         ; =0x1
    sub	w6, w20, #40
    cmp	w6, #53
    b.hi	LBB1_41
; %bb.31:                               ; %bb.delimiter_ready
                                        ;   in Loop: Header=BB1_6 Depth=1
    lsr	x6, x14, x6
    tbz	w6, #0, LBB1_41
; %bb.32:                               ;   in Loop: Header=BB1_6 Depth=1
    mov	w6, #0                          ; =0x0
    mov	w5, #1                          ; =0x1
    b	LBB1_35
LBB1_33:                                ; %bb.string_start
                                        ;   in Loop: Header=BB1_6 Depth=1
    cbnz	x6, LBB1_46
; %bb.34:                               ;   in Loop: Header=BB1_6 Depth=1
    mov	w6, #1                          ; =0x1
LBB1_35:                                ; %bb.start_token
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	x0, #95
    b.hi	LBB1_46
; %bb.36:                               ; %next.131
                                        ;   in Loop: Header=BB1_6 Depth=1
    lsl	x7, x0, #1
    strb	w12, [x7, x3]
    lsr	w19, w12, #8
    strb	w19, [x9, x7]
    add	x0, x0, #1
    tbnz	w6, #0, LBB1_4
LBB1_37:                                ;   in Loop: Header=BB1_6 Depth=1
    mov	x19, x12
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	x7, #0                          ; =0x0
    cbz	x5, LBB1_40
; %bb.38:                               ; %next.157
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x6, #0                          ; =0x0
    strb	wzr, [x12, x2]
    add	x12, x19, #2
    mov	w5, #1                          ; =0x1
    mov	x19, x5
    b	LBB1_5
LBB1_39:                                ; %bb.string_escape
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	w19, #0                         ; =0x0
    mov	w17, #1                         ; =0x1
    b	LBB1_10
LBB1_40:                                ;   in Loop: Header=BB1_6 Depth=1
    mov	w6, #1                          ; =0x1
    mov	x19, x6
    b	LBB1_5
LBB1_41:                                ;   in Loop: Header=BB1_6 Depth=1
    mov	x7, x5
    mov	x6, x5
    b	LBB1_5
LBB1_42:
    mov	x0, #0                          ; =0x0
    ret
LBB1_43:                                ; %bb.finish
    cbz	w19, LBB1_46
LBB1_44:                                ; %next.204
    cbz	x6, LBB1_47
; %bb.45:                               ; %next.206
    strb	wzr, [x12, x2]
    b	LBB1_47
LBB1_46:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB1_47:
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh0, Lloh1
                                        ; -- End function
.subsections_via_symbols
