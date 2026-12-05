"""Translate LA64 atomic memory instructions on cache-coherent RAM."""

import re

AMO = re.compile(r"am(swap|add|and|or|xor|max|min|cas)(_db)?\.(b|h|w|d|wu|du)")
EXCLUSIVE = re.compile(r"(ll|llacq|sc|screl)\.([wd])")
WIDTH = {"b": 1, "h": 2, "w": 4, "d": 8, "wu": 4, "du": 8}
OPERATIONS = {"swap": "xchg", "add": "add", "and": "and", "or": "or", "xor": "xor",
              "max": "max", "min": "min", "cas": "cas"}


def instruction(lift, op, args, operand, integer):
    if op == "dbar":
        if len(args) != 1:
            raise ValueError("LoongArch DBAR requires a hint")
        hint = integer(args[0])
        if hint not in range(32) and hint != 0x700:
            raise ValueError("unsupported LoongArch DBAR hint")
        # These directional hints are used by the C acquire/release mappings.
        # Use a full fence for the remaining supported coherent-memory hints.
        lift.emit("fence", ordering={0x14: "acquire", 0x12: "release"}.get(hint, "seq_cst"))
    elif op == "ibar":
        raise ValueError("LoongArch instruction-cache barriers are unsupported")
    elif match := AMO.fullmatch(op):
        action, barrier, size = match.groups()
        if (len(args) != 3 or size in {"b", "h"} and action not in {"add", "swap", "cas"}
                or size.endswith("u") and action not in {"min", "max"}):
            raise ValueError(f"unsupported LoongArch atomic form {op}")
        output, update, base = (operand(arg) for arg in args)
        # Legacy word and doubleword RMW instructions prohibit RD == RJ.
        # The CAS and subword forms allow it. RD == RK is indeterminate.
        legacy_rmw = size in {"w", "wu", "d", "du"} and action != "cas"
        if (output and output == update) or (legacy_rmw and output == base):
            raise ValueError("overlapping LoongArch AMO registers")
        operation = ("u" if size.endswith("u") else "") + OPERATIONS[action]
        values = (base, output, update) if action == "cas" else (base, update)
        lift.emit("atomic_rmw_" + operation, output or f"$loong_amo_discard_{lift.line}", *values,
                  alignment=WIDTH[size], ordering="seq_cst" if barrier else "monotonic")
    elif match := EXCLUSIVE.fullmatch(op):
        action, size = match.groups()
        with_offset = action in {"ll", "sc"}
        if len(args) != (3 if with_offset else 2):
            raise ValueError(f"invalid LoongArch exclusive operands for {op}")
        dest, base = map(operand, args[:2])
        if dest and dest == base and action.startswith("ll"):
            raise ValueError("LoongArch exclusive load overwrites its address register")
        offset = integer(args[2]) if with_offset else 0
        if offset % 4 or not -(1 << 15) <= offset < (1 << 15):
            raise ValueError("LoongArch exclusive displacement must be a scaled signed 14-bit immediate")
        load = action.startswith("ll")
        values = (base,) if load else (base, dest)
        # Older CPUs can give LL/SC implicit barrier semantics. Keep the
        # ordering used by baseline compiler compare-exchange sequences.
        lift.emit("exclusive_load" if load else "exclusive_store",
                  dest or f"$loong_exclusive_discard_{lift.line}", *values,
                  alignment=WIDTH[size], atomic_offset=offset,
                  ordering="acquire" if load else "release" if action == "screl" else "seq_cst")
    elif op == "sc.q":
        if len(args) != 3:
            raise ValueError("LoongArch SC.Q requires two value registers and an address")
        low, high, base = map(operand, args)
        lift.emit("exclusive_store", low or f"$loong_exclusive_discard_{lift.line}", base, low, high,
                  alignment=16, ordering="seq_cst")
    else:
        return False
    return True
