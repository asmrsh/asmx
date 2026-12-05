"""Symbolic ELF TLS values shared by native frontends."""

from dataclasses import replace

TLS_BOUNDARY = "tls_boundary"
TLS_BOUNDARY_ARM_DESC = "tls_boundary_arm_desc"
TLS_BOUNDARY_ALT_LINK = "tls_boundary_alt_link"
PREFIX = "tls_"
TP = PREFIX + "tp"
OFFSET = PREFIX + "offset"
GD = PREFIX + "gd"
LD = PREFIX + "ld"
DESC = PREFIX + "desc"
MODULE = PREFIX + "module"
MODULE_TPOFF = PREFIX + "module_tpoff"
MODULE_OFFSET = PREFIX + "module_offset"
DIRECT = PREFIX + "direct"
INDEXED = PREFIX + "indexed"
OPAQUE = {TP, OFFSET, GD, LD, DESC, MODULE, MODULE_TPOFF, MODULE_OFFSET}
OFFSET_BASES = {OFFSET: TP, MODULE_OFFSET: MODULE}


def materialized_sum(left, right):
    if not left or not right:
        return None
    if right.kind == MODULE_TPOFF:
        left, right = right, left
    if left.kind == MODULE_TPOFF:
        if right.kind == MODULE_OFFSET:
            return replace(right, kind=OFFSET)
        if right.kind == TP:
            return replace(left, kind=MODULE)
    if left.kind in OFFSET_BASES:
        left, right = right, left
    if OFFSET_BASES.get(right.kind) == left.kind:
        return replace(right, kind=DIRECT)
    return None
