"""Power ISA reservation instructions, RAM fences, and CR bit operations."""

from asmx_ir import Instruction

LOAD_RESERVED = {52: 1, 116: 2, 20: 4, 84: 8, 276: 16}
STORE_CONDITIONAL = {694: 1, 726: 2, 150: 4, 214: 8, 182: 16}
CR_LOGIC = {257: ("and", False), 129: ("and", True), 289: ("xor", True),
            225: ("and", True), 33: ("or", True), 449: ("or", False),
            417: ("or", True), 193: ("xor", False)}


def condition_bit(number):
    return f"cr{number // 4}", 3 - number % 4


def cr_logic(line, xo, fields):
    dest, left, right = fields
    output, shift = condition_bit(dest)
    temps = [f"$power_cr_bit_{line}_{side}" for side in ("left", "right")]
    result = f"$power_cr_result_{line}"
    # CRSET, CRCLR, and CRMOVE are aliases of binary operations.
    if left == right and xo in {193, 289}:
        return [Instruction(line, "write_part", output, (int(xo == 289),), register_slice=(shift, 1))]
    prep = [Instruction(line, "read_part", temp, (reg,), register_slice=(offset, 1))
            for temp, number in zip(temps, (left, right), strict=True)
            for reg, offset in (condition_bit(number),)]
    operation, invert = CR_LOGIC[xo]
    if xo in {129, 417}:
        prep.append(Instruction(line, "xor", temps[1], (temps[1], 1)))
        invert = False
    prep.append(Instruction(line, operation, result, tuple(temps)))
    if invert:
        prep.append(Instruction(line, "xor", result, (result, 1)))
    return [*prep, Instruction(line, "write_part", output, (result,), register_slice=(shift, 1))]


def cr_transfer(word):
    if word >> 26 != 31 or not word & (1 << 20):
        return None
    xo, mask = (word >> 1) & 1023, (word >> 12) & 255
    if xo not in {19, 144} or not mask or mask & (mask - 1):
        return None
    number = mask.bit_length() - 1
    return xo, f"r{(word >> 21) & 31}", f"cr{7 - number}", 4 * number


def mfcr_bit(line, words, registers):
    """Extract a defined CR bit without reading other CR fields."""
    mfcr = words[0]
    reg = f"r{(mfcr >> 21) & 31}"
    if mfcr & ~(31 << 21) != (31 << 26) | (19 << 1) or reg not in registers:
        return None
    source_shift = 0
    source_start, source_end = 0, 31
    for count, rotate in enumerate(words[1:], 2):
        if (rotate >> 26 != 21 or rotate & 1
                or f"r{(rotate >> 16) & 31}" != reg or f"r{(rotate >> 21) & 31}" != reg):
            return None
        start, end, shift = (rotate >> 6) & 31, (rotate >> 1) & 31, (rotate >> 11) & 31
        if start == end:
            output_bit = 31 - start
            input_bit = (output_bit - shift) & 31
            if not source_start <= 31 - input_bit <= source_end:
                return None
            field, bit = condition_bit(31 - ((input_bit - source_shift) & 31))
            operations = [Instruction(line, "read_part", reg, (field,), register_slice=(bit, 1))]
            if output_bit:
                operations.append(Instruction(line, "shl", reg, (reg, output_bit)))
            return count, operations
        if count == 2 and start < end:
            source_start, source_end, source_shift = start, end, shift
    return None


def cr_bit_sequence(line, words, registers):
    """Recognize compiler moves of a single CR bit through a GPR."""
    if extracted := mfcr_bit(line, words, registers):
        return extracted
    transfer = cr_transfer(words[0])
    if transfer is None or transfer[0] != 19 or len(words) < 2:
        return None
    _, reg, field, cr_shift = transfer
    rotate = words[1]
    primary, mb, me = rotate >> 26, (rotate >> 6) & 31, (rotate >> 1) & 31
    ra, rs, amount = f"r{(rotate >> 16) & 31}", f"r{(rotate >> 21) & 31}", (rotate >> 11) & 31
    if rotate & 1 or mb != me or ra != reg or reg not in registers or rs not in registers:
        return None
    destination_bit = 31 - mb
    source_bit = (destination_bit - amount) & 31
    scratch = f"$power_cr_copy_{line}"
    if primary == 20 and len(words) >= 3 and cr_transfer(words[2]) == (144, reg, field, cr_shift):
        local = destination_bit - cr_shift
        if 0 <= local < 4:
            return 3, [Instruction(line, "lshr", scratch, (rs, source_bit)),
                       Instruction(line, "write_part", field, (scratch,), register_slice=(local, 1)),
                       Instruction(line, "undef", reg)]
    if primary == 21 and rs == reg and 0 <= source_bit - cr_shift < 4:
        return 2, [Instruction(line, "read_part", scratch, (field,), register_slice=(source_bit - cr_shift, 1)),
                   Instruction(line, "shl", reg, (scratch, destination_bit))]
    return None


def instruction(word, line, registers):
    primary = word >> 26
    xo = (word >> 1) & 1023
    fields = tuple((word >> shift) & 31 for shift in (21, 16, 11))
    if primary == 19 and xo in CR_LOGIC:
        return cr_logic(line, xo, fields)
    if primary == 19 and xo == 150 and not (word & 1):
        return [Instruction(line, "fence", "", ordering="acquire")]
    if primary != 31:
        return []
    if transfer := cr_transfer(word):
        direction, reg, field, shift = transfer
        if reg not in registers:
            raise ValueError(f"line {line}: unsupported PowerPC64 CR transfer register")
        if direction == 19:
            return [Instruction(line, "shl", reg, (field, shift))]
        tmp = f"$power_cr_transfer_{line}"
        return [Instruction(line, "lshr", tmp, (reg, shift)),
                Instruction(line, "and", field, (tmp, 15))]
    if xo == 598:
        if fields == (0, 0, 0):
            return [Instruction(line, "fence", "", ordering="seq_cst")]
        if fields == (1, 0, 0):
            return [Instruction(line, "fence", "", ordering="acq_rel")]
        raise ValueError(f"line {line}: unsupported PowerPC64 SYNC scope")
    if xo in LOAD_RESERVED:
        width, load = LOAD_RESERVED[xo], True
    elif xo in STORE_CONDITIONAL and word & 1:
        width, load = STORE_CONDITIONAL[xo], False
    else:
        return []
    reg, ra, rb = fields
    address = (f"r{ra}" if ra else 0, f"r{rb}")
    if any(value and value not in registers for value in address):
        raise ValueError(f"line {line}: unsupported PowerPC64 reservation address register")
    if width == 16 and reg % 2:
        raise ValueError(f"line {line}: PowerPC64 quadword atomics require an even register pair")
    # Quadword atomics use the even register for the numerically high half
    # in both byte orders. The shared IR passes the low half first.
    values = (f"r{reg + 1}", f"r{reg}") if width == 16 else (f"r{reg}",)
    if any(value not in registers for value in values):
        raise ValueError(f"line {line}: unsupported PowerPC64 atomic data register")
    if load:
        return [Instruction(line, "exclusive_load", values[0], address, upper=values[1] if width == 16 else None,
                            alignment=width, ordering="monotonic", atomic_indexed=True)]
    status = f"$power_sc_{line}"
    return [Instruction(line, "exclusive_store", status, (*address, *values), alignment=width,
                        ordering="monotonic", atomic_indexed=True),
            Instruction(line, "shl", "cr0", (status, 1))]
