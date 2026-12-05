"""Compare PowerPC64 and s390x fixed-point multiply and divide against original execution."""

import argparse
from hashlib import sha256
from pathlib import Path
import resource
import signal
from subprocess import CalledProcessError
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from a64_muldiv_check import PAIRS, llvm_function, signed_bits, vectors
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from rv_muldiv_check import divrem, high_product
from x64_muldiv_check import division_vectors
from x86_packed_convert_check import Cases


POWER = ("powerpc64", "powerpc64le")
U64 = (1 << 64) - 1
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/")


def execute(work, arch, asm, suite, targets=TARGETS):
    body = "typedef __UINT32_TYPE__ u32;\n" + suite.harness()
    power = arch in POWER
    cpu = "pwr9" if power else "z15"
    runner = ("qemu-ppc64" if arch == "powerpc64" else "qemu-ppc64le", "-cpu", "power9") if power else None
    executable(work, arch, asm.stem + "-original", body, asm, f"-mcpu={cpu}" if power else f"-march={cpu}", runner=runner)
    flags = [arg for name, sig in suite.signatures.items() for arg in ("--signature", f"{name}={sig}")]
    for target in targets:
        obj = work / f"{asm.stem}-{target}.o"
        source_cpu = ("--source-march", cpu)
        run(TOOL, asm, "--from", arch, *source_cpu, *flags, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj)


def emit(rows, name, body):
    rows.extend((f".globl {name}", f"{name}:", *body))


def power_source(work, arch):
    suite, rows = Cases(), [".text", ".abiversion 2"]
    for width, suffix in ((32, "w"), (64, "d")):
        mask = (1 << width) - 1
        tail = ["clrldi 3,3,32", "blr"] if width == 32 else ["blr"]
        for op in ("mulh", "mulhu", "mull"):
            suffix_u = "u" if op.endswith("u") else ""
            mnemonic = op.rstrip("u") + suffix + suffix_u
            name = f"case_{mnemonic}"
            emit(rows, name, [f"{mnemonic} 3,3,4", *tail])
            vectors(suite, name, 2, lambda a,b: (a*b)&mask if op=="mull" else high_product(op,width,a,b), 1)
        for op, reference in (("div","div"), ("divu","divu"), ("mods","rem"), ("modu","remu")):
            mnemonic = op.rstrip("u") + suffix + ("u" if op == "divu" else "")
            if op == "modu":
                mnemonic = "modu" + suffix
            name = f"case_{mnemonic}"
            emit(rows, name, [f"{mnemonic} 4,3,4", "mr 3,4", *tail])
            valid = [(a,b) for a,b in PAIRS if b&mask and
                     (reference.endswith("u") or not (a&mask==1<<(width-1) and b&mask==mask))]
            vectors(suite, name, 2, lambda a,b: divrem(reference,width,a,b), 2, pairs=valid)

    for op, reference in (("mulhd",lambda a,b: high_product("mulh",64,a,b)),
                          ("divd",lambda a,b: divrem("div",64,a,b)),
                          ("divdu",lambda a,b: divrem("divu",64,a,b))):
        name = f"record_{op}"
        label = f".Lneg_{op}"
        emit(rows, name, [f"{op}. 3,3,4", f"blt {label}", "li 3,0", "blr", f"{label}:", "li 3,1", "blr"])
        valid = [(a,b) for a,b in PAIRS if op=="mulhd" or b and (op=="divdu" or (a,b)!=(1<<63,U64))]
        vectors(suite, name, 2, lambda a,b: reference(a,b)>>63, 3, pairs=valid)

    asm = work / f"{arch}-muldiv.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, arch, asm, suite)


def s390_source(work):
    suite, rows = Cases(), [".text"]
    for op, width, signed in (("dr",32,True), ("dlr",32,False), ("dlgr",64,False)):
        mask = (1 << width) - 1
        prefix = 0xa563_19ea_0000_0000 if width == 32 else 0
        for take_quotient in (True, False):
            name = f"case_{op}_{'quot' if take_quotient else 'rem'}"
            emit(rows, name, [f"{op} %r2,%r4", *(["lgr %r2,%r3"] if take_quotient else []), "br %r14"])
            cases = []
            for q, d, r in division_vectors(width, signed):
                dividend = q*d+r
                hi = prefix | ((dividend>>width)&mask)
                lo = prefix | (dividend&mask)
                result = prefix | ((q if take_quotient else r)&mask)
                cases.append("{"+",".join(f"0x{x:x}ULL" for x in (hi,lo,d&mask,result))+"}")
            suite.add(name, "u64", ("u64",)*3, """
    static const u64 inputs[][4]={""" + ",\n".join(cases) + """};
    for(unsigned i=0;i<sizeof(inputs)/sizeof(*inputs);i++){
        const u64 *t=inputs[i];
        if(FUNCTION(t[0],t[1],t[2])!=t[3]) return 4;
    }
""")
    for op in ("dsgr", "dsgfr"):
        name = "case_" + op
        emit(rows, name, ["lgr %r0,%r2", "lgr %r3,%r0", f"{op} %r2,%r4", "lgr %r2,%r3", "br %r14"])
        ds_width = 32 if op.endswith("fr") else 64
        good = [(a,b) for a,b in PAIRS if b&((1<<ds_width)-1) and
                not (a==1<<63 and b&((1<<ds_width)-1)==(1<<ds_width)-1)]
        # Keep the divisor in r4 while testing that the incoming even register is irrelevant.
        vectors(suite, name, 3, lambda a,c,b: divrem("div",64,a,
                signed_bits(b&0xffffffff,32)&U64 if ds_width==32 else b), 5,
                pairs=[(a,b) for a,b in good if (a^(b<<1))&((1<<ds_width)-1)
                       and not (a==1<<63 and (a^(b<<1))&((1<<ds_width)-1)==(1<<ds_width)-1)])

    for op, width, sign in (("mr",32,True), ("mlr",32,False), ("mlgr",64,False), ("mgrk",64,True)):
        name = "case_" + op
        pre = ["lgr %r0,%r2", "lgr %r1,%r2"]
        instruction = "mgrk %r0,%r3,%r2" if op=="mgrk" else f"{op} %r0,%r3"
        emit(rows, name, [*pre, instruction, "lgr %r2,%r0", "br %r14"])
        mask = (1<<width)-1
        vectors(suite, name, 2, lambda a,b: (a&~mask)|high_product("mulh" if sign else "mulhu",width,a,b), 6)

    memory_check = """
    unsigned char divisor[WIDTH]={ [WIDTH - 1] = 9 };
    if(FUNCTION((u64)-43,divisor)!=(u64)-7 || FUNCTION(43,divisor)!=7) return 7;
"""
    emit(rows, "dsgf_mem", ["lgr %r1,%r2", "dsgf %r0,0(%r3)", "lgr %r2,%r0", "br %r14"])
    suite.add("dsgf_mem", "u64", ("u64","ptr"), memory_check.replace("WIDTH", "4"))
    emit(rows, "record_product", ["msgrkc %r2,%r2,%r3", "ipm %r2", "srlg %r2,%r2,28", "nilf %r2,3",
                                  "llgfr %r2,%r2", "br %r14"])

    def record(a,b):
        product = signed_bits(a,64)*signed_bits(b,64)
        if not -(1<<63)<=product<1<<63:
            return 3
        return 1 if product < 0 else 2 if product > 0 else 0

    vectors(suite, "record_product", 2, record, 8)
    asm = work / "s390x-muldiv.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, "s390x", asm, suite)

    # The native access-boundary contract can require a wide atomic load runtime on 32-bit systems.
    wide_suite, wide_rows = Cases(), [".text"]
    emit(wide_rows, "dsg_mem", ["lgr %r1,%r2", "dsg %r0,0(%r3)", "lgr %r2,%r0", "br %r14"])
    wide_suite.add("dsg_mem", "u64", ("u64","ptr"), memory_check.replace("WIDTH", "8"))
    asm = work / "s390x-muldiv-memory.s"
    asm.write_text("\n".join(wide_rows) + "\n")
    execute(work, "s390x", asm, wide_suite,
            targets=tuple(target for target in TARGETS if target not in {"riscv32", "i386", "armv7", "thumbv7"}))


def faults(work):
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    cases = (("divide_zero", "dsgr %r2,%r3", "lghi %r3,0"),
             ("divide_overflow", "dlgr %r2,%r4", "lghi %r4,1"))
    for name, instruction, prep in cases:
        asm = work / (name + ".s")
        asm.write_text(f".text\n.globl {name}\n{name}:\nlghi %r2,1\nlghi %r3,7\n{prep}\n{instruction}\nbr %r14\n")
        body = f"u64 {name}(void); static int check(void){{{name}();return 0;}}"
        obj = asm.with_suffix(".o")
        run(TOOL, asm, "--from", "s390x", "--signature", f"{name}=u64()", "--target", "x86_64", "--emit", "obj", "-o", obj)
        for arch, source, expected in (("s390x", asm, -signal.SIGFPE), ("x86_64", obj, -signal.SIGILL)):
            try:
                executable(work, arch, name + "-" + arch, body, source)
            except CalledProcessError as error:
                if error.returncode != expected:
                    raise
            else:
                raise AssertionError(f"{name} returned on {arch}")


def llvm_source(filename, digest):
    with urlopen(UPSTREAM + filename, timeout=30) as response:
        data = response.read()
    if sha256(data).hexdigest() != digest:
        raise ValueError(f"unexpected digest for LLVM's {filename}")
    return data.decode()


def upstream(work):
    source = llvm_source("PowerPC/mul-high.ll", "b55a610f6e27a6d8a010224a48a1111a7c5c37d0e38d9b2ead6ce17181287773")
    suite, ir = Cases(), []
    for width, operation, stem, suffix in ((32,"mulh","mulhw","signext"), (32,"mulhu","mulhu","zeroext"),
                                           (64,"mulh","mulhd","signext"), (64,"mulhu","mulhdu","zeroext")):
        for name in (f"test_{stem}", f"test_{stem}_{suffix}"):
            # Use the unsigned C ABI for the test entry points and preserve the product.
            body = llvm_function(source, name)
            if width == 32 and suffix == "signext":
                body = body.replace("define signext ", "define zeroext ", 1)
            ir.append(body)
            kind = f"u{width}"
            vectors(suite, name, 2, lambda a,b: high_product(operation,width,a,b), 20,
                    arguments=(kind,kind), result=kind)
    fixture = work / "power-llvm-high.ll"
    fixture.write_text("\n".join(ir) + "\n")
    for arch in POWER:
        asm = work / f"{arch}-llvm-high.s"
        clang(arch, "-O2", "-mcpu=pwr9", "-S", "-Wno-override-module", fixture, "-o", asm)
        execute(work, arch, asm, suite)

    suite, ir = Cases(), []
    for index, (width, divisor_width, signed, digest) in enumerate((
        (32,32,True,"853cb4524d32612662fec2be74e8f7e9de88a443f7596b1d588efef6b39bb6f9"),
        (32,32,False,"d645988deb89e3a4e70ff29ac3341295a228d07232a79662ee99ce4d27946afa"),
        (64,32,True,"014737406d3b5477ae384eee215f17b2d27f0f316b80aec4bfbc03deefeaaa52"),
        (64,64,True,"b221837885296299d8fe82146fcc90ee058f7c0493b8118793e5b50edfbbad38"),
    ), 1):
        source = llvm_source(f"SystemZ/int-div-{index:02}.ll", digest)
        name = f"divrem{index}"
        header, body = llvm_function(source, "f3").split("\n", 1)
        # Make the extension at the fixture boundary match the unsigned C ABI.
        header = header.replace("@f3(", f"@{name}(").replace("define i32", "define zeroext i32")
        ir.append(header.replace("i32 %", "i32 zeroext %") + "\n" + body)
        divisor_mask, mask = (1 << divisor_width)-1, (1 << width)-1

        def reference(dummy, dividend, divisor):
            x = signed_bits(divisor&divisor_mask, divisor_width)&mask if signed else divisor
            q = divrem("div" if signed else "divu", width, dividend, x)
            r = divrem("rem" if signed else "remu", width, dividend, x)
            return r|q

        # The generator derives argument 3 from the first two values.
        valid = [(a,b) for a,b in PAIRS if (a^(b<<1))&divisor_mask and
                 (not signed or not (b&mask==1<<(width-1) and (a^(b<<1))&divisor_mask==divisor_mask))]
        kind = f"u{width}"
        vectors(suite, name, 3, reference, 21 + index, pairs=valid,
                arguments=(kind,kind,f"u{divisor_width}"), result=kind)
    fixture = work / "s390x-llvm-divrem.ll"
    fixture.write_text("\n".join(ir) + "\n")
    asm = fixture.with_suffix(".s")
    clang("s390x", "-O2", "-march=z15", "-S", "-Wno-override-module", fixture, "-o", asm)
    execute(work, "s390x", asm, suite)
    print(f"Passed twelve pinned LLVM PowerPC and SystemZ multiply and divide fixtures across {len(TARGETS)} targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM PowerPC and SystemZ fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-powerz-muldiv-") as temp:
        work = Path(temp)
        for arch in POWER:
            power_source(work, arch)
        s390_source(work)
        faults(work)
        print(f"Passed PowerPC64 and s390x fixed-point multiply and divide across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
