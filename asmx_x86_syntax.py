"""Use Clang's integrated assembler to normalize GNU x86 assembly dialects."""

from collections import defaultdict
from dataclasses import dataclass
import re
import subprocess

from asmx_data import SYMBOL_NAME, clean_line
from asmx_types import Signature


INTEL_DIRECTIVE = re.compile(r"(?m)(?:^|;)[ \t]*\.intel_syntax\b")
INDIRECT = re.compile(r"(?:call[ql]?|jmp[ql]?)\s+\*")
I386_GOT = re.compile(
    rf"(\s*)add\s+(e(?:[abcd]x|[sd]i|bp))\s*,\s*offset\s+"
    rf"(_GLOBAL_OFFSET_TABLE_\s*\+\s*\(\s*{SYMBOL_NAME}\s*-\s*{SYMBOL_NAME}\s*\))"
    rf"(\s*(?:#.*)?)", re.IGNORECASE)


@dataclass(frozen=True)
class NormalizedAssembly:
    source: str
    lines: tuple[int, ...]
    indirect: dict[int, Signature]

    def diagnostic(self, message):
        def origin(token):
            index = int(token)
            return str(self.lines[index]) if 0 < index < len(self.lines) and self.lines[index] else token

        message = re.sub(r"(\bline |--indirect |<stdin>:)(\d+)", lambda match: match[1] + origin(match[2]), message)
        return re.sub(r"line\(s\) (\d+(?:, \d+)*)",
                      lambda match: "line(s) " + ", ".join(map(origin, match[1].split(", "))), message)


def needs_normalization(source, syntax):
    return syntax == "intel" or INTEL_DIRECTIVE.search(source) is not None


def i386_got_line(line):
    if match := I386_GOT.fullmatch(line):
        indent, register, expression, comment = match.groups()
        # Clang prints this PIC expression in Intel syntax but rejects it on reassembly.
        # Keep the immediate expression in AT&T syntax so it retains the GOTPC relocation.
        return (".att_syntax prefix", f"{indent}addl\t${expression}, %{register}{comment}", ".intel_syntax noprefix")
    return (line,)


def reassemblable_i386_intel(source):
    return "\n".join(part for line in source.splitlines() for part in i386_got_line(line)) + "\n"


def marked_source(source, prefix, syntax, i386):
    text = []
    input_lines = [0]

    def emit(line, origin):
        text.append(line)
        input_lines.append(origin)

    if syntax == "intel":
        emit(".intel_syntax noprefix", 0)
    start = 0
    for index, line in enumerate(source.splitlines(), 1):
        if not start:
            start = index
            emit(f"# {prefix}begin {start}", index)
        for part in i386_got_line(line) if i386 else (line,):
            emit(part, index)
        code = clean_line(line, "x86_64").rstrip()
        if not code.endswith("\\"):
            emit(f"# {prefix}end {start}", index)
            start = 0
    return "\n".join(text) + "\n", input_lines


def shape_transliterated(output, prefix, contracts):
    marker = re.compile(rf"\s*#\s*{prefix}(begin|end) (\d+)\s*")
    raw = output.splitlines()
    events = {}
    starts = defaultdict(list)
    matched = {}
    # The assembler repeats body markers when expanding a macro. Pair both ends
    # so an instruction can retain the invocation line as well as its body line.
    for index, line in enumerate(raw):
        if match := marker.fullmatch(line):
            action, origin = match[1], int(match[2])
            events[index] = action, origin
            if action == "begin":
                starts[origin].append(index)
            elif starts[origin]:
                start = starts[origin].pop()
                matched[start] = index
                matched[index] = start
    lines = [0]
    code = []
    active = {}
    by_origin = defaultdict(set)
    previous = 0
    for index, line in enumerate(raw):
        if index in events:
            action, origin = events[index]
            if index in matched:
                if action == "begin":
                    active[index] = origin
                else:
                    del active[matched[index]]
            continue
        previous = next(reversed(active.values()), previous)
        lines.append(previous)
        code.append(line)
        if contracts and INDIRECT.match(clean_line(line, "x86_64")):
            for origin in set(active.values()) & contracts.keys():
                by_origin[origin].add(len(code))
    indirect = {}
    for origin, signature in contracts.items():
        candidates = by_origin[origin]
        if len(candidates) != 1:
            message = ("matches multiple indirect instructions" if candidates
                       else "does not match an indirect call or jump")
            raise ValueError(f"--indirect on line {origin} {message}")
        target, = candidates
        if target in indirect:
            raise ValueError(f"multiple --indirect contracts match the instruction on line {origin}")
        indirect[target] = signature
    return NormalizedAssembly("\n".join(code) + "\n", tuple(lines), indirect)


def normalize(source, clang, triple, syntax, indirect):
    prefix = "__asmx_origin_"
    while prefix in source:
        prefix = "_" + prefix
    marked, input_lines = marked_source(source, prefix, syntax, triple.startswith("i386-"))
    command = [clang, "-cc1as", "-triple", triple, "-filetype", "asm", "--output-asm-variant=0",
               "-massembler-fatal-warnings", "-o", "-", "-"]
    process = subprocess.run(command, input=marked, capture_output=True, text=True)
    if process.returncode:
        def original(match):
            index = int(match[1])
            return f"line {input_lines[index]}:" if 0 < index < len(input_lines) and input_lines[index] else match[0]

        diagnostic = re.sub(r"<stdin>:(\d+):", original, process.stderr)
        diagnostic = "\n".join(line for line in diagnostic.splitlines() if not line.lstrip().startswith(f"# {prefix}"))
        raise ValueError(diagnostic.strip() or "Clang failed to normalize x86 assembly")
    return shape_transliterated(process.stdout, prefix, indirect)
