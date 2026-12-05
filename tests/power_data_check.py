"""Run ELFv2 TOC and GOT data accesses across both source byte orders."""

from pathlib import Path
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from power_check import POWER, TARGETS

ENDIAN_HELPERS = """
static void put_word(unsigned char *bytes, u64 value) {
    for (unsigned i=0;i<8;++i) {
#ifdef SOURCE_BIG
        bytes[7-i] = value >> (8*i);
#else
        bytes[i] = value >> (8*i);
#endif
    }
}
static u64 word(const unsigned char *bytes) {
    u64 value=0;
    for (unsigned i=0;i<8;++i) {
#ifdef SOURCE_BIG
        value=(value<<8)|bytes[i];
#else
        value|=(u64)bytes[i]<<(8*i);
#endif
    }
    return value;
}
"""


def execute(work, arch, source, harness, options, targets=TARGETS):
    if arch == "powerpc64":
        harness = "#define SOURCE_BIG\n" + harness
    executable(work, arch, source.stem + "-original", harness, source)
    for target in targets:
        obj = work / f"{source.stem}-{target}.o"
        run(TOOL, source, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, target, f"{source.stem}-{target}", harness, obj)


def compiler_globals(work, arch):
    source = work / "power-toc.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
static const U table[]={0x1122334455667788ULL,0xee11224455667788ULL,13,0x8080808080808080ULL};
U count=0x8899aabbccddeeffULL;
U zero;
extern U ext;
extern U helper(U);
const U *address(void){return table;}
U scan(U n){return table[n&3]+count+ext+zero;}
U update(U v){count+=v;zero=count;return count;}
U call_global(U x){return helper(x)+ext+count;}
""")
    asm = work / f"{arch}-compiler-toc.s"
    clang(arch, "-O2", "-S", source, "-o", asm)
    harness = ENDIAN_HELPERS + """
const unsigned char *address(void);
u64 scan(u64), update(u64), call_global(u64);
extern unsigned char count[8], zero[8];
_Alignas(8) unsigned char ext[8];
u64 helper(u64 n) {return 7*n+3;}
static int check(void) {
    const u64 table[]={0x1122334455667788ULL,0xee11224455667788ULL,13,0x8080808080808080ULL};
    u64 state=0x8899aabbccddeeffULL, last=0;
    if (word(zero)!=0 || word(count)!=state) return 1;
    for (unsigned i=0;i<4;++i)
        if (word(address()+8*i)!=table[i]) return 2;
    for (unsigned i=0;i<COUNT;++i) {
        u64 x=vectors[i], other=vectors[(i+7)%COUNT];
        put_word(ext,other);
        if (scan(i)!=(table[i&3]+state+other+last)) return 3;
        if (call_global(x)!=(helper(x)+other+state)) return 4;
        state+=x;
        last=state;
        if (update(x)!=state || word(count)!=state || word(zero)!=last) return 5;
    }
    return 0;
}
"""
    options = (
        "--signature", "address=0", "--signature", "scan=1", "--signature", "update=1",
        "--signature", "call_global=1", "--extern", "helper=1", "--extern-data", "ext",
    )
    execute(work, arch, asm, harness, options)
    link_other_formats(work, asm, arch, options)


def link_other_formats(work, source, arch, options):
    provider = work / "provider.c"
    provider.write_text("__UINT64_TYPE__ ext;\n__UINT64_TYPE__ helper(__UINT64_TYPE__ v) { return v+5; }\n")
    for target in ("x86_64-windows-msvc", "arm64-apple-macosx11.0"):
        tag = f"{arch}-{target}"
        obj, ext = work / f"{tag}.o", work / f"{tag}-provider.o"
        run(TOOL, source, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        run("clang", "--no-default-config", f"--target={target}", "-c", provider, "-o", ext)
        if target.startswith("x86_64"):
            library = work / f"{tag}.dll"
            run("lld-link", "/dll", "/noentry", "/nodefaultlib", f"/out:{library}",
                "/export:scan", "/export:count,DATA", obj, ext)
            symbols = subprocess.check_output(["llvm-readobj", "--coff-exports", library], text=True)
            expected = ("Name: scan", "Name: count")
        else:
            library = work / f"{tag}.dylib"
            run("ld64.lld", "-dylib", "-arch", "arm64", "-platform_version", "macos", "11.0", "11.0",
                "-o", library, obj, ext)
            symbols = subprocess.check_output(["llvm-nm", "-P", "--defined-only", "--extern-only", library], text=True)
            expected = ("_scan T", "_count D")
        if not all(name in symbols for name in expected):
            raise RuntimeError(f"{tag}: linked library is missing function or data exports")


def toc_operands(work, arch):
    asm = work / f"{arch}-toc-operands.s"
    asm.write_text("""
.abiversion 2
.text
.globl sum
.type sum,@function
sum:
.Lgep:
    addis 2,12,.TOC.-.Lgep@ha
    addi 2,2,.TOC.-.Lgep@l
.Llep:
.localentry sum,.Llep-.Lgep
    addis 4,2,ext@got@ha
    ld 4,ext@got@l(4)
    ld 4,0(4)
    ld 5,.Lptr@toc(2)
    ld 5,0(5)
    add 4,4,5
    ld 5,ext@got(2)
    ld 5,0(5)
    add 4,4,5
    addis 5,2,record@toc@ha+4
    lwa 5,record+4@toc@l(5)
    add 4,4,5
    addis 6,2,record@toc@ha
    lhz 5,record@toc@l(6)
    add 3,4,5
    blr
.size sum,.-sum
.section .sdata,"aw",@progbits
.p2align 3
record:
    .short 0xFE91
    .short 0
    .long -19
    .quad 0xB000000000001337
.section .toc,"aw",@progbits
.Lptr:
    .quad record+8
""")
    harness = ENDIAN_HELPERS + """
u64 sum(void);
_Alignas(8) unsigned char ext[8];
static int check(void) {
    for (unsigned i=0;i<COUNT;++i) {
        u64 x=vectors[i];
        put_word(ext,x);
        if (sum()!=x+x+0xB000000000001337ULL-19+0xFE91) return 1;
    }
    return 0;
}
"""
    execute(work, arch, asm, harness, ("--args", "0", "--extern-data", "ext"))


def data_pointer(work, arch):
    asm = work / f"{arch}-address-in-data.s"
    asm.write_text("""
.abiversion 2
.text
.globl get_value
.type get_value,@function
get_value:
.Lgep:
    addis 2,12,.TOC.-.Lgep@ha
    addi 2,2,.TOC.-.Lgep@l
.Llep:
.localentry get_value,.Llep-.Lgep
    addis 3,2,ptr@toc@ha
    ld 3,ptr@toc@l(3)
    ld 3,0(3)
    blr
.size get_value,.-get_value
.data
.p2align 3
target:
    .quad 0xFEDCBA9876543210
.section .data.rel.ro,"aw",@progbits
.p2align 3
ptr:
    .quad target
""")
    harness = """
u64 get_value(void);
static int check(void) { return get_value()!=0xFEDCBA9876543210ULL; }
"""
    targets = ("powerpc64", "s390x") if arch == "powerpc64" else ("powerpc64le", "x86_64", "aarch64", "riscv64")
    execute(work, arch, asm, harness, ("--args", "0"), targets)
    opposite = "x86_64" if arch == "powerpc64" else "s390x"
    result = subprocess.run([TOOL, asm, "--from", arch, "--args", "0", "--target", opposite, "--emit", "obj"],
                            capture_output=True, text=True)
    order = "big" if arch == "powerpc64" else "little"
    if result.returncode != 1 or f"require a 64-bit {order}-endian target" not in result.stderr:
        raise RuntimeError(f"expected cross-endian pointer initializer rejection, got {result.stderr!r}")


def rejected_relocations(work):
    source = work / "bad-power-toc.s"
    cases = (
        ("addis 4,2,a@toc@ha\nld 3,b@toc@l(4)", "no matching high part"),
        ("addis 4,2,a@toc@ha\nli 4,0\nld 3,a@toc@l(4)", "no matching high part"),
        ("cmpdi 3,0\nbeq .Ljoin\naddis 4,2,a@toc@ha\n.Ljoin:\nld 3,a@toc@l(4)", "no matching high part"),
        ("addis 4,2,a@toc@ha\nld 3,a+8@toc@l(4)", "no matching high part"),
        ("ld 3,.LC0@toc@l(2)", "unsupported PowerPC64 TOC or GOT base"),
        ("addis 4,2,.LC0@toc@ha\nld 3,.LC1@toc@l(4)", "no matching high part"),
        ("addi 3,2,.LC0@toc", "require a full pointer load"),
        ("ld 3,.LCraw@toc(2)", "must address a single relocated pointer"),
    )
    for body, expected in cases:
        source.write_text(f""".abiversion 2
f:
{body}
blr
.data
.p2align 3
a:
.quad 1,2
b:
.quad 3
.section .toc,"aw",@progbits
.LC0:
.quad a
.LC1:
.quad a
.LCraw:
.quad 5
""")
        result = subprocess.run([TOOL, source, "--from", "powerpc64le", "--args", "1", "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or expected not in result.stderr:
            raise RuntimeError(f"expected {expected!r} for {body!r}, got {result.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-power-data-") as temporary:
        work = Path(temporary)
        for architecture in POWER:
            compiler_globals(work, architecture)
            toc_operands(work, architecture)
            data_pointer(work, architecture)
        rejected_relocations(work)
    print("Passed 30 PowerPC64 data translations and 10 relocation rejection checks.")
    print("Linked Windows and macOS libraries from both PowerPC64 source byte orders.")
