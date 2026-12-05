"""Exercise SPARC V9 GOT13 and GOTDATA_OP across executable and shared-library boundaries."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import resource
import subprocess
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from check import EXIT, TOOL, clang, executable, run
from sparc_check import SPARC, TARGETS


LLVM_REV = "724ef34d73668a0836af6652679ee3641dc06492"
LLVM_FILE = "llvm/test/MC/Sparc/Relocations/gotdata-op-local.s"
LLVM_SHA = "b150a06d1f9608b7bd66b797e38bc0d0b5778b591f279152443e23c587626841"
COMPILER = """
typedef unsigned long U;
extern U external;
extern U helper(U);
U counter=19;
__attribute__((visibility("hidden"))) U internal=29;
static U bss;
U data(U a) { bss+=a; counter+=a; internal+=a+1; return counter+external+bss*3+internal; }
U on_stack(U a,U b) { volatile U *p=&counter,*q=&external; return (*p+=a)+(*q+=b)+internal; }
U *external_ptr(void) { return &external; }
U *counter_ptr(void) { return &counter; }
U (*function_ptr(void))(U) { return helper; }
U call_symbol(U a) { return helper(a)+counter; }
double constant(void) { return 3.25; }
"""
CONTRACTS = {
    "data": "1", "on_stack": "2", "external_ptr": "ptr()", "counter_ptr": "ptr()",
    "function_ptr": "ptr()", "call_symbol": "1", "constant": "f64()",
}
DATA_SYMBOLS = ("external",)
SOURCE_CALLS = ("helper=1",)
PROVIDER = """
_Alignas(8) unsigned char external[8]={0,0,0,0,0,0,0,7};
#if INTERPOSE
_Alignas(8) unsigned char counter[8]={0,0,0,0,0,0,0,73};
#else
extern unsigned char counter[8];
#endif
u64 helper(u64 x) { return x*5+2; }
"""
CHECK = """
static u64 word(const unsigned char *p) {
    u64 n=0;
    for(unsigned i=0;i<8;i++) n=(n<<8)|p[i];
    return n;
}
static int check(void) {
    if(external_ptr()!=external || counter_ptr()!=counter || function_ptr()!=helper) return 1;
    u64 c=INTERPOSE ? 73 : 19, bss=0, hidden=29, ext=7;
    if(word(counter)!=c || constant()!=3.25) return 2;
    for(unsigned i=0;i<5;i++) {
        c+=i; bss+=i; hidden+=i+1;
        if(data(i)!=c+ext+3*bss+hidden) return 3;
        c+=i+2; ext+=i+3;
        if(on_stack(i+2,i+3)!=c+ext+hidden || word(counter)!=c || word(external)!=ext) return 4;
        if(call_symbol(i)!=helper(i)+c || function_ptr()(i)!=helper(i)) return 5;
    }
    return 0;
}
"""
DECLARE = """
u64 data(u64),on_stack(u64,u64),call_symbol(u64);
unsigned char *external_ptr(void),*counter_ptr(void);
u64 (*function_ptr(void))(u64);
double constant(void);
"""
DLOPEN = """
#include <dlfcn.h>
typedef __UINT64_TYPE__ u64;
#define INTERPOSE 1
""" + PROVIDER + """
static u64 (*data)(u64),(*on_stack)(u64,u64),(*call_symbol)(u64);
static unsigned char *(*external_ptr)(void),*(*counter_ptr)(void);
static u64 (*(*function_ptr)(void))(u64);
static double (*constant)(void);
""" + CHECK + """
int main(int argc,char **argv) {
    if(argc!=2) return 6;
    void *module=dlopen(argv[1],RTLD_NOW);
    if(!module) return 7;
#define LOAD(name) do { name=dlsym(module,#name); if(!name) return 8; } while(0)
    LOAD(data); LOAD(on_stack); LOAD(external_ptr); LOAD(counter_ptr);
    LOAD(function_ptr); LOAD(call_symbol); LOAD(constant);
    int status=check();
    if(dlclose(module)) return 9;
    return status;
}
"""
REF_CHECK = """
unsigned load_local(void);
static int check(void) { return load_local()!=0x12345678; }
"""
REF_GOT = """
.text
.globl load_local
load_local:
    save %sp, -144, %sp
.Lread:
    rd %pc, %o7
.Lhi:
    sethi %hi(_GLOBAL_OFFSET_TABLE_+(.Lhi-.Lread)), %l7
.Llo:
    or %l7, %lo(_GLOBAL_OFFSET_TABLE_+(.Llo-.Lread)), %l7
    add %l7, %o7, %l7
    stx %l7, [%sp+2183]
    mov %g0, %l7
    ldx [%sp+2183], %l7
{sequence}
    ld [%l2], %i0
    ret
    restore
.section .rodata
.p2align 2
.word 0
local:
    .word 0x12345678
"""
REF_SEQUENCE = """
    sethi %gdop_hix22(local), %l1
    xor %l1, %gdop_lox10(local), %l1
    ldx [%l7+%l1], %l2, %gdop(local)
"""


def options(contracts, data=(), calls=()):
    specs = [arg for name, contract in contracts.items() for arg in ("--signature", f"{name}={contract}")]
    externs = [arg for value in data for arg in ("--extern-data", value)]
    externs += [arg for value in calls for arg in ("--extern", value)]
    return ["--from", SPARC, *specs, *externs]


def matrix(work, asm, contracts, body, linker, gas=None, data=(), calls=()):
    if linker:
        native = asm.with_suffix(".o")
        if gas:
            run(gas, "-64", "-KPIC", asm, "-o", native)
        else:
            clang(SPARC, "-fPIC", "-c", asm, "-o", native)
        executable(work, SPARC, f"{asm.stem}-original", body, native, linker=linker)
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *options(contracts, data, calls), "--target", target, "--emit", "obj", "-o", obj)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target == "armv7" else None
        executable(work, target, obj.stem, body, obj, runner=runner, mips_pic=target in {"mips64", "mips64el"})


def no_text_relocations(shared):
    table = subprocess.check_output(["llvm-readelf", "-d", shared], text=True)
    if "TEXTREL" in table:
        raise ValueError(f"{shared.name} has text relocations")


def shared_check(work, asm, linker, sysroot):
    host_shared = work / "translated.so"
    clang("x86_64", "-shared", work / f"{asm.stem}-x86_64.o", "-o", host_shared)
    no_text_relocations(host_shared)
    host, program = work / "dlopen.c", work / "dlopen.run"
    host.write_text(DLOPEN)
    clang("x86_64", "-Wl,--export-dynamic", host, "-ldl", "-o", program)
    run(program, host_shared)

    if not linker:
        return
    for artifact in (asm.with_suffix(".o"), work / f"{asm.stem}-sparcv9.o"):
        library = work / f"{artifact.stem}.so"
        run(linker, "-shared", "-soname", library.name, artifact, "-o", library)
        no_text_relocations(library)
        if not sysroot:
            continue
        source, binary = work / "dynamic.c", work / "dynamic.run"
        source.write_text("typedef __UINT64_TYPE__ u64;\n#define INTERPOSE 1\n" + PROVIDER + DECLARE + CHECK
                          + "\n_Noreturn void _start(void){u64 code=check();"
                          + EXIT[SPARC] + "__builtin_unreachable();}\n")
        clang(SPARC, f"--ld-path={linker}", "-fno-pic", "-fno-pie", "-no-pie", "-O2", "-nostdlib", "-ffreestanding",
              "-Wl,-e,_start", "-Wl,--export-dynamic", "-Wl,--dynamic-linker,/lib64/ld-linux.so.2",
              "-Wl,-rpath,$ORIGIN", source, library, "-o", binary)
        run("qemu-sparc64", "-L", sysroot, binary)


def gcc(work, compiler, linker, gas, sysroot):
    source = work / "gcc.c"
    source.write_text(COMPILER)
    for opt in ("-O0", "-O2"):
        for model in ("pic", "PIC"):
            asm = work / f"gcc-{opt[1:]}-{model}.s"
            run(compiler, opt, f"-f{model}", "-S", source, "-o", asm)
            text = asm.read_text()
            if ("%gdop_hix22(" in text) != (model == "PIC"):
                raise ValueError(f"GCC did not emit the expected {model} data model")
            matrix(work, asm, CONTRACTS, "#define INTERPOSE 0\n" + PROVIDER + DECLARE + CHECK,
                   linker, gas, DATA_SYMBOLS, SOURCE_CALLS)
            if opt == "-O2" and model == "PIC":
                shared_check(work, asm, linker, sysroot)


def local_sequence(work, linker, gas, upstream):
    sequence = REF_SEQUENCE
    if upstream:
        url = f"https://raw.githubusercontent.com/llvm/llvm-project/{LLVM_REV}/{LLVM_FILE}"
        with urlopen(url, timeout=30) as response:
            fixture = response.read()
        if sha256(fixture).hexdigest() != LLVM_SHA:
            raise ValueError("unexpected LLVM GOTDATA_OP fixture digest")
        lines = fixture.decode().splitlines()
        sequence = "\n".join(line for line in lines if re.fullmatch(r"\s*(?:sethi|xor|ldx).*%gdop.*", line))
        if len(sequence.splitlines()) != 3:
            raise ValueError("missing LLVM GOTDATA_OP sequence")
    asm = work / "local.s"
    text = REF_GOT.format(sequence=sequence)
    asm.write_text(text)
    options_ = options({"load_local": "u32()"})
    matrix(work, asm, {"load_local": "u32()"}, REF_CHECK, linker, gas)
    for mutation, diagnostic in (
        (text.replace("%gdop(local)", "%gdop(mismatch)"), "no matching GOT base and offset"),
        (text.replace("[%l7+%l1]", "[%l6+%l1]").replace("[%l7 + %l1]", "[%l6 + %l1]"),
         "no matching GOT base and offset"),
        (text.replace("%gdop_lox10(local)", "%gdop_lox10(mismatch)"), "no matching high part"),
    ):
        bad = work / "bad.s"
        bad.write_text(mutation)
        result = subprocess.run([TOOL, bad, *options_, "--emit", "ir"], capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise ValueError(f"expected {diagnostic!r}, got {result.stderr.strip()!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gcc", help="SPARC64 GNU C compiler")
    parser.add_argument("--gas", help="SPARC64 GNU assembler for differential execution")
    parser.add_argument("--sparc-linker", help="SPARC64 GNU linker with GOTDATA_OP support")
    parser.add_argument("--sparc-sysroot", help="SPARC64 Linux sysroot containing lib64/ld-linux.so.2")
    parser.add_argument("--llvm-upstream", action="store_true")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-gotdata-") as directory:
        work = Path(directory)
        local_sequence(work, args.sparc_linker, args.gas, args.llvm_upstream)
        if args.gcc:
            gcc(work, args.gcc, args.sparc_linker, args.gas, args.sparc_sysroot)
    print("SPARC V9 GOT data execution passed on " + ", ".join(TARGETS))


if __name__ == "__main__":
    main()
