"""Execute LoongArch64 and MIPS64 multiply and division before and after translation."""

import argparse
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from a64_muldiv_check import DESTINATIONS, PAIRS, llvm_function, signed_bits, vectors
from check import TOOL, clang, executable, run
from rv_muldiv_check import divrem, high_product
from x86_packed_convert_check import Cases


ARCHES = ("loongarch64", "mips64", "mips64el")
TARGETS = tuple(dict.fromkeys((*DESTINATIONS, *ARCHES)))
U64 = (1 << 64) - 1
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/Mips/divrem.ll")
SHA256 = "6d15aaf7f41fd54036fd92e5ef080bb975dba53b1727213f561b6c4209e89933"


def execute(work, arch, asm, suite):
    body = suite.harness()
    executable(work, arch, asm.stem + "-original", body, asm)
    options = [part for name, sig in suite.signatures.items() for part in ("--signature", f"{name}={sig}")]
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj)


def emit(rows, name, code):
    rows.extend((f".globl {name}", f"{name}:", *code))


def loongarch(work):
    rows, suite = [".text"], Cases()
    for width, suffix in ((32, "w"), (64, "d")):
        case_mask = (1 << width) - 1
        for action, reference in (("div", "div"), ("divu", "divu"), ("mod", "rem"), ("modu", "remu")):
            op = action.rstrip("u") + "." + suffix + ("u" if action.endswith("u") else "")
            name = op.replace(".", "_")
            emit(rows, name, [f"{op} $a0,$a0,$a1", "jirl $zero,$ra,0"])
            # The architecture leaves the zero-divisor result unspecified.
            pairs = [(a,b) for a,b in PAIRS if b & case_mask]
            vectors(suite, name, 2, lambda a,b: signed_bits(divrem(reference,width,a,b),width), 1, pairs=pairs)
        for operation, model in (("mulh", "mulh"), ("mulhu", "mulhu")):
            op = "mulh." + suffix + ("u" if operation.endswith("u") else "")
            name = op.replace(".", "_")
            emit(rows, name, [f"{op} $a1,$a0,$a1", "or $a0,$a1,$zero", "jirl $zero,$ra,0"])
            vectors(suite, name, 2, lambda a,b: signed_bits(high_product(model,width,a,b),width), 2)
    for op, signed in (("mulw.d.w", True), ("mulw.d.wu", False)):
        name = op.replace(".", "_")
        emit(rows, name, [f"{op} $a0,$a0,$a1", "jirl $zero,$ra,0"])

        def ref(a, b):
            a, b = a & 0xffffffff, b & 0xffffffff
            return signed_bits(a,32)*signed_bits(b,32) if signed else a*b

        vectors(suite, name, 2, ref, 3)
    asm = work / "loongarch64-muldiv.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, "loongarch64", asm, suite)


def mips(work, arch):
    rows, suite = [".text", ".set noreorder"], Cases()
    for width, prefix in ((32, ""), (64, "d")):
        case_mask = (1 << width) - 1
        word_inputs = ["sll $4,$4,0", "sll $5,$5,0"] if width == 32 else []
        for signed in (False, True):
            op = prefix + ("div" if signed else "divu")
            valid = [(a,b) for a,b in PAIRS if b&case_mask and
                     (not signed or not (a&case_mask==1<<(width-1) and b&case_mask==case_mask))]
            for action, output in (("div","lo"), ("rem","hi")):
                name = f"case_{op}_{output}"
                emit(rows, name, [*word_inputs, f"{op} $zero,$4,$5", f"mf{output} $2", "jr $ra", "nop"])
                root = action if signed else action + "u"
                vectors(suite, name, 2, lambda a,b: signed_bits(divrem(root,width,a,b),width), 4, pairs=valid)
            name = f"case_{op}_both"
            emit(rows, name, [*word_inputs, f"{op} $zero,$4,$5", "mfhi $2", "mflo $3", "xor $2,$2,$3",
                              "jr $ra", "nop"])

            def paired(a, b):
                q = divrem("div" if signed else "divu", width, a, b)
                r = divrem("rem" if signed else "remu", width, a, b)
                return signed_bits(q, width) ^ signed_bits(r, width)

            vectors(suite, name, 2, paired, 5, pairs=valid)

    emit(rows, "delayed_div", ["beq $4,$5,.Lequal", "ddivu $zero,$4,$5", "mfhi $2", "jr $ra", "nop",
                              ".Lequal:", "mflo $2", "jr $ra", "nop"])
    vectors(suite, "delayed_div", 2, lambda a,b: 1 if a==b else a%b, 6, pairs=[(a,b) for a,b in PAIRS if b])
    asm = work / f"{arch}-muldiv.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, arch, asm, suite)


def compiler(work, arch):
    fixture = work / f"{arch}-clang.c"
    fixture.write_text("""
typedef unsigned long U;
typedef long S;
U calc_u(U a,U b){ return (a/b) ^ (a%b); }
U calc_s(S a,S b){ return (U)(a/b) ^ (U)(a%b); }
U mul_high_u(U a,U b){ return (unsigned __int128)a*b>>64; }
U mul_high_s(S a,S b){ return (__int128)a*b>>64; }
""")
    suite = Cases()
    vectors(suite, "calc_u", 2, lambda a,b: (a//b)^(a%b), 10, pairs=[(a,b) for a,b in PAIRS if b])
    vectors(suite, "calc_s", 2, lambda a,b: divrem("div",64,a,b)^divrem("rem",64,a,b), 11,
            pairs=[(a,b) for a,b in PAIRS if b and (a,b)!=(1<<63,U64)])
    vectors(suite, "mul_high_u", 2, lambda a,b: high_product("mulhu",64,a,b), 12)
    vectors(suite, "mul_high_s", 2, lambda a,b: high_product("mulh",64,a,b), 13)
    asm = work / f"{arch}-clang.s"
    clang(arch, "-O2", "-ffreestanding", "-S", fixture, "-o", asm)
    execute(work, arch, asm, suite)


def upstream(work):
    with urlopen(UPSTREAM, timeout=30) as response:
        data = response.read()
    if sha256(data).hexdigest() != SHA256:
        raise ValueError("unexpected digest for LLVM MIPS division fixtures")
    source = data.decode()
    ir, suite = [], Cases()
    for width, suffix in ((32, "1"), (64, "2")):
        kind, mask = f"i{width}", (1 << width) - 1
        for prefix in ("s", "u"):
            for action in ("div", "rem", "divrem"):
                name = prefix + action + suffix
                body = llvm_function(source, name)
                header, rest = body.split("\n", 1)
                header = header.replace("define ", "define internal ", 1).replace(" {", " alwaysinline {", 1)
                ir.append(header + "\n" + rest)
                wrapper = [f"define i64 @fixture_{name}(i64 %a, i64 %b) {{"]
                left, right = "%a", "%b"
                if width == 32:
                    wrapper.extend(("  %a32 = trunc i64 %a to i32", "  %b32 = trunc i64 %b to i32"))
                    left, right = "%a32", "%b32"
                args = f"{kind} {left}, {kind} {right}"
                if action == "divrem":
                    wrapper.append(f"  %remainder = alloca {kind}")
                    args += ", ptr %remainder"
                wrapper.append(f"  %value = call {kind} @{name}({args})")
                output = "%value"
                if action == "divrem":
                    wrapper.extend((f"  %r = load {kind}, ptr %remainder", f"  %combined = xor {kind} %value, %r"))
                    output = "%combined"
                if width == 32:
                    wrapper.append(f"  %out = sext i32 {output} to i64")
                    output = "%out"
                wrapper.extend((f"  ret i64 {output}", "}"))
                ir.append("\n".join(wrapper))

                def reference(a, b):
                    q = divrem("div" if prefix == "s" else "divu", width, a, b)
                    r = divrem("rem" if prefix == "s" else "remu", width, a, b)
                    result = q if action == "div" else r if action == "rem" else q ^ r
                    return signed_bits(result, width)

                valid = [(a, b) for a, b in PAIRS if b & mask and
                         (prefix == "u" or not (a & mask == 1 << (width - 1) and b & mask == mask))]
                vectors(suite, f"fixture_{name}", 2, reference, 20, pairs=valid)
    fixture = work / "upstream-divrem.ll"
    fixture.write_text("\n".join(ir) + "\n")
    for arch in ARCHES:
        asm = work / f"{arch}-llvm-divrem.s"
        clang(arch, "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
        execute(work, arch, asm, suite)
    print(f"Passed {len(suite.signatures)} pinned LLVM division fixtures per source across {len(TARGETS)} targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM division and remainder fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-loong-mips-muldiv-") as temp:
        work = Path(temp)
        loongarch(work)
        for arch in ARCHES[1:]:
            mips(work, arch)
        for arch in ARCHES:
            compiler(work, arch)
        print(f"Passed LoongArch64 and both MIPS64 byte orders across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
