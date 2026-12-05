"""Recover guarded SPARC V9 dispatches over local ELF jump tables."""

import re

from asmx_data import clean_line
from asmx_jump import LOCAL, table_candidates

SPARC = "sparcv9"
REGISTER = re.compile(r"%(?:[oi][0-5]|l[0-7]|g[1-4])")
THUNK = r"__sparc_get_pc_thunk\.(l[0-7])"
THUNK_SECTION = re.compile(rf'\.section\s+"?\.text\.({THUNK})"?\s*,.*')
GOT_PART = re.compile(r"%(hi|lo)\(_GLOBAL_OFFSET_TABLE_([+-]\d+)\)")
DELTA_PART = re.compile(rf"%(hi|lo)\(_GLOBAL_OFFSET_TABLE_-\(\s*({LOCAL})\s*-\s*\.\s*\)\)")
PART = re.compile(rf"%(hi|lo|h44|m44|l44|hh|hm|lm)\(({LOCAL})\)")
ADDRESS = re.compile(r"\[(%\w+)(?:\+(%\w+))?\]")
STACK = re.compile(r"\[\s*%(?:fp|sp|i6|o6)\s*\+\s*(?:\d+|0[xX][0-9a-fA-F]+)\s*\]")
SUBSECTION = re.compile(r"\.subsection\s+-1")
TABLE_WORDS = re.compile(r"\.(?:word|long|xword|quad|4byte|8byte)\s+(.+)")
TABLE_META = re.compile(rf"(?:{LOCAL}:|\.(?:p2align|align|balign)\s+\d+)")


def prepare(source):
    """Keep GCC tables in their ELF section but remove them from the instruction stream."""
    raw = source.splitlines()
    code = raw.copy()
    verified = raw.copy()
    embedded = []
    thunks = {}
    site_prefix = "asmx_sparc_jump_site_"
    while site_prefix in source:
        site_prefix = "_" + site_prefix
    sites = {}
    i = 0
    while i < len(raw):
        text = clean_line(raw[i], SPARC)
        if SUBSECTION.fullmatch(text):
            end = i + 1
            while end < len(raw) and clean_line(raw[end], SPARC) != ".previous":
                end += 1
            if end == len(raw):
                raise ValueError("SPARC GCC jump tables require a terminating .previous")
            entries = [(j + 1, clean_line(raw[j], SPARC)) for j in range(i + 1, end)]
            words = table_candidates(entries, SPARC)
            lines = [line for _, line in entries if line]
            word_count = sum(len(match[1].split(",")) for line in lines if (match := TABLE_WORDS.fullmatch(line)))
            if (not words or word_count != sum(len(table.labels) for table in words.values())
                    or any(not (TABLE_META.fullmatch(line) or TABLE_WORDS.fullmatch(line)) for line in lines)):
                raise ValueError("unsupported SPARC GCC jump table subsection")
            # LLVM requires a nonnegative subsection. The table stays in the same ELF section.
            verified[i] = "\t.subsection 2147483647"
            code[i:end + 1] = [""] * (end + 1 - i)
            embedded.extend(entries)
            i = end + 1
            continue
        if thunk := THUNK_SECTION.fullmatch(text):
            end = i + 1
            while end < len(raw) and not clean_line(raw[end], SPARC).startswith(".section"):
                end += 1
            name, register = thunk.groups()
            tail = (clean_line(line, SPARC) for line in raw[i + 1:end])
            body = [re.sub(r"\s+", "", line) for line in tail if line and not line.startswith(".")]
            add = f"add%o7,%{register},%{register}"
            if (name in thunks or body not in ([name + ":", "jmp%o7+8", add], [name + ":", add, "jmp%o7+8", "nop"])):
                raise ValueError("unexpected SPARC GCC PC thunk")
            thunks[name] = register
            code[i:end] = [""] * (end - i)
            i = end
            continue
        if re.search(r"%[hl][io]\(_GLOBAL_OFFSET_TABLE_(?:[+-]\d|\s*-\()", text) or re.match(rf"call\s+{THUNK}", text):
            site = sites[i + 1] = site_prefix + str(i + 1)
            verified[i] = f"{site}:\n{raw[i]}"
        i += 1
    return "\n".join(code), "\n".join(verified) + "\n", embedded, thunks, sites


def thunk_setup(rows, start, thunks):
    if start + 2 >= len(rows):
        return None
    setup = rows[start:start + 3]
    high, first, last = setup
    line, op, args = high
    if op != "sethi" or len(args) != 2:
        return None
    dest = args[1]
    hi = GOT_PART.fullmatch(args[0])
    if not hi or hi[1] != "hi":
        return None
    call, low = (first, last) if first[1] == "call" else (last, first)
    if call[1] != "call" or len(call[2]) != 1 or thunks.get(call[2][0]) is None or "%" + thunks[call[2][0]] != dest:
        return None
    if low[1] not in {"add", "or"} or len(low[2]) != 3 or low[2][0] != dest or low[2][2] != dest:
        return None
    lo = GOT_PART.fullmatch(low[2][1])
    expected = ("-4", "+4") if call == first else ("-8", "-4")
    if not lo or lo[1] != "lo" or (hi[2], lo[2]) != expected:
        return None
    return dest, {line: (17, call[0]), low[0]: (16, call[0]), call[0]: (18, call[2][0])}


def pair(left, right, first, second):
    if left and right and (left[0], right[0]) == (first, second):
        return left, right
    if left and right and (right[0], left[0]) == (first, second):
        return right, left
    return None


def lookup_address(regs, args):
    if not (match := ADDRESS.fullmatch(re.sub(r"\s+", "", args[0]))):
        return None
    left, right = map(regs.get, match.groups())
    if right is None and not match[2] and left and left[0] == "indexed":
        return left[1:]
    if found := pair(left, right, "table", "scale"):
        address, scale = found
        return address[1], scale[1], scale[2]
    return None


def decode(rows, start, end, regs, tables, spill):
    """Interpret only the address calculation and the validated selector path."""
    skipped = {}
    pc = {}
    for line, op, args in rows[start:end]:
        if op == "nop" and not args:
            continue
        if not args or not REGISTER.fullmatch(args[-1]):
            return None
        dst = args[-1]
        inp = args[:-1]
        left = regs.get(inp[0]) if inp else None
        right = regs.get(inp[1]) if len(inp) == 2 else None
        value = None
        keep = False
        if op in {"ld", "lduw"} and inp == [spill]:
            value, keep = ("index",), True
        elif op in {"ld", "lduw", "ldsw", "ldx"} and len(inp) == 1:
            found = lookup_address(regs, inp)
            if found:
                table, scale_line, shift = found
                entry = tables[table]
                if (1 << shift) == entry.width:
                    absolute = {"ldx"} if entry.width == 8 else {"ld", "lduw"}
                    if entry.base is None and op in absolute:
                        value = "target", table, scale_line
                    elif entry.base == table and entry.width == 4 and op in {"ld", "lduw", "ldsw"}:
                        value = ("delta" if op == "ldsw" else "unsigned_delta", table, scale_line)
        elif op == "srl" and len(inp) == 2 and inp[1] == "0" and left == ("index",):
            value, keep = left, True
        elif op == "sra" and len(inp) == 2 and inp[1] == "0" and left and left[0] == "unsigned_delta":
            value = "delta", *left[1:]
        elif op == "sllx" and len(inp) == 2:
            shift = inp[1]
            if left == ("index",) and shift in {"2", "3"}:
                value, keep = ("scale", line, int(shift)), True
            elif left and (left[0], shift) in {("m44", "12"), ("hm", "32")}:
                value = left[0] + "_shift", left[1]
        elif op == "sethi" and len(inp) == 1:
            part = PART.fullmatch(inp[0])
            delta = DELTA_PART.fullmatch(inp[0])
            if part and part[2] in tables and part[1] in {"hi", "h44", "hh", "lm"}:
                value = part[1], part[2]
            elif delta and delta[1] == "hi" and delta[2] in tables:
                value = "delta_hi", delta[2]
                pc[line] = 17, delta[2]
        elif op in {"add", "or", "sub"} and len(inp) == 2:
            part = PART.fullmatch(inp[1])
            delta = DELTA_PART.fullmatch(inp[1])
            if op in {"or", "add"} and part:
                before = {"lo": {"hi", "wide"}, "m44": {"h44"}, "l44": {"m44_shift"}, "hm": {"hh"}}
                output = {"lo": "table", "m44": "m44", "l44": "table", "hm": "hm"}
                if left and left[0] in before.get(part[1], ()) and left[1] == part[2]:
                    value = output[part[1]], part[2]
            elif op == "or" and delta and delta[1] == "lo" and left == ("delta_hi", delta[2]):
                value = "got_delta", delta[2]
                pc[line] = 16, delta[2]
            elif op == "sub" and left == ("got",) and right and right[0] == "got_delta":
                value = "table", right[1]
            elif op in {"add", "or"} and (found := pair(left, right, "hm_shift", "lm")):
                if found[0][1] == found[1][1] and op == "add":
                    value = "wide", found[0][1]
            elif op == "add" and (found := pair(left, right, "table", "scale")):
                value = "indexed", found[0][1], *found[1][1:]
            elif op == "add" and (found := pair(left, right, "table", "delta")) and found[0][1] == found[1][1]:
                value = "target", *found[1][1:]
        if value is None:
            return None
        regs[dst] = value
        if not keep:
            skipped[line] = dst
    return skipped, pc


def recover(rows, tables, thunks, split, controls):
    if not tables:
        return rows, {}, {}, {}
    parsed = [(line, *split(text)) for line, text in rows]
    replacements, dispatches, selected, pcrel = {}, {}, {}, {}
    labels = {text[:-1] for _, text in rows if text.endswith(":")}
    statements = dict(rows)
    for start, (_, op, args) in enumerate(parsed):
        if op != "cmp" or len(args) != 2 or not REGISTER.fullmatch(args[0]) or not args[1].isdigit():
            continue
        branch = start + 1
        setup = thunk_setup(parsed, branch, thunks)
        thunk_start = branch
        if setup:
            branch += 3
        if branch + 2 >= len(rows):
            continue
        _, op, operands = parsed[branch]
        conditions = op.split(",")
        if (conditions[0] != "bgu"
                or "a" in conditions or len(operands) != 2 or operands[0] not in {"%icc", "%xcc"}
                or operands[1] not in labels):
            continue
        regs = {args[0]: ("index",)}
        if setup:
            regs[setup[0]] = ("got",)
        elif thunks:
            # GCC -O0 initializes the PC thunk before the selector spill and comparison.
            for earlier in range(start):
                candidate = thunk_setup(parsed, earlier, thunks)
                if not candidate:
                    continue
                got = candidate[0]
                following = parsed[earlier + 3:start]
                if any(verb not in {"mov", "stx", "st", "ld", "lduw", "nop"}
                       for _, verb, _ in following):
                    continue
                names = {got}
                for _, verb, inputs in following:
                    if verb == "nop" or verb.startswith("st"):
                        continue
                    copied = verb == "mov" and inputs[0] in names
                    names.discard(inputs[-1])
                    if copied:
                        names.add(inputs[-1])
                for name in names - {args[0]}:
                    regs[name] = ("got",)
                setup = candidate
                thunk_start = earlier
                break
        spill = None
        if start:
            _, prior, load = parsed[start - 1]
            if prior in {"ld", "lduw"} and len(load) == 2 and load[1] == args[0] and STACK.fullmatch(load[0]):
                spill = load[0]
        jump = branch + 1
        while jump < len(rows) and not rows[jump][1].endswith(":") and parsed[jump][1].split(",")[0] not in controls:
            jump += 1
        if jump + 1 >= len(rows):
            continue
        line, op, target = parsed[jump]
        if op not in {"jmp", "jmpl"} or len(target) != (1 if op == "jmp" else 2) or target[1:] not in ([], ["%g0"]):
            continue
        if not (decoded := decode(parsed, branch + 1, jump, regs, tables, spill)):
            continue
        skipped, pc = decoded
        parts = re.sub(r"\s+", "", target[0]).split("+")
        value = regs.get(parts[0])
        if len(parts) == 2 and (found := pair(value, regs.get(parts[1]), "table", "delta")) and found[0][1] == found[1][1]:
            value = "target", *found[1][1:]
        elif len(parts) != 1:
            continue
        if not value or value[0] != "target":
            continue
        _, name, shift = value
        table = tables[name]
        if len(table.labels) != int(args[1]) + 1 or any(label not in labels for label in table.labels):
            raise ValueError(f"line {line}: SPARC jump table requires a matching bound and local targets")
        if setup and pc:
            for site, check in setup[1].items():
                pcrel[site] = check
            origin = thunk_start
            for site, insn, inputs in parsed[origin:origin + 3]:
                replacements[site] = "asmx_jump_link" if insn == "call" else f"asmx_jump_kill {inputs[-1]}"
            if origin != start + 1:
                # The copied GOT values are symbolic and cannot escape the PC-relative dispatch.
                for site, instr, inputs in parsed[origin + 3:start]:
                    if instr == "mov" and inputs[0] == setup[0]:
                        replacements[site] = f"asmx_jump_kill {inputs[-1]}"
        pcrel.update(pc)
        replacements.update({site: f"asmx_jump_kill {reg}" for site, reg in skipped.items()})
        replacements[shift] = statements[shift].replace("sllx", "asmx_jump_scale", 1) + f", $sparc_jump_{line}"
        dispatches[line] = table.labels
        selected[name] = table
    return [(line, replacements.get(line, text)) for line, text in rows], dispatches, selected, pcrel
