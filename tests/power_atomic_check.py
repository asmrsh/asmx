"""Compare PowerPC64 ELFv2 reservation-based atomics in both byte orders."""

import argparse
from pathlib import Path
import resource
import signal
import subprocess
import tempfile

from a64_atomic_check import HARNESS, SIGNATURES, SOURCE, THREADS
from check import TOOL, clang, executable, run
from rv_atomic_check import BYTES
from x64_atomic_check import llvm_atomic_fixtures

SOURCES = ("powerpc64", "powerpc64le")
TARGETS = (*SOURCES, "x86_64", "aarch64", "riscv64", "s390x", "loongarch64")
WIDE_CPUS = dict(powerpc64="pwr8", powerpc64le="pwr8", x86_64="x86-64-v2")
WIDE_TARGETS = (*SOURCES, "x86_64", "aarch64", "s390x")


def options(arch, signatures):
    return ["--from", arch, "--source-march", "pwr8", *(item for name, contract in signatures.items()
                                                       for item in ("--signature", f"{name}={contract}"))]


def byte_order(arch, harness):
    if arch == "powerpc64":
        # The test buffers describe the byte order of the input program,
        # independently of the C harness's compilation target.
        harness = harness.replace(BYTES, BYTES.replace(">>(8*i)", ">>(8*(size-1-i))")
                                  .replace("<<(8*i)", "<<(8*(size-1-i))"))
    return harness


def matrix(work, asm, arch, signatures, harness, targets=TARGETS, cpus=None):
    executable(work, arch, asm.stem + "-original", harness, asm)
    for target in targets:
        flags = ("--march", cpus[target]) if cpus and target in cpus else ()
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *options(arch, signatures), "--target", target, *flags, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, harness, obj)


def compiler_sequences(work, arch):
    source = work / "power-atomics.c"
    source.write_text(SOURCE)
    harness = byte_order(arch, HARNESS)
    if arch == "powerpc64":
        # These functions deliberately address individual byte/halfword lanes.
        harness = harness.replace("add_byte(p,2)!=255 || decode(p,4)!=0x1234ff01",
                                  "add_byte(p+3,2)!=255 || decode(p,4)!=0x1234ff01")
        harness = harness.replace("swap_half(p+2,0x8765)", "swap_half(p,0x8765)")
    for opt in ("-O0", "-O2"):
        asm = work / f"compiler-{arch}{opt}.s"
        clang(arch, opt, "-S", source, "-o", asm)
        matrix(work, asm, arch, SIGNATURES, harness)
        ir = subprocess.check_output([TOOL, asm, *options(arch, SIGNATURES), "--emit", "ir"], text=True)
        for expected in ("cmpxchg weak ptr", "load atomic i32", "store atomic i32",
                         "fence seq_cst", "fence acq_rel", "fence acquire", "@llvm.trap"):
            if expected not in ir:
                raise AssertionError(f"{asm.name} IR missing {expected}")
        threads = work / "threads.c"
        threads.write_text(THREADS)
        binary = work / (asm.stem + "-threads")
        clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)


def pairs_and_indexed(work, arch):
    asm = work / f"power-pair-{arch}.s"
    asm.write_text("""
.abiversion 2
.text
.globl replace_pair
replace_pair:
.Lquad:
    lqarx 8,0,3
    stqcx. 4,0,3
    bne .Lquad
    xor 3,8,9
    blr
""")
    pair = """
u64 replace_pair(void*,u64,u64);
static int check(void){
    _Alignas(16) byte p[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i],b=vectors[COUNT-1-i],c=a^7,d=b^11;
        encode(p,8,a); encode(p+8,8,b);
        if(replace_pair(p,HIGH_FIRST?c:d,HIGH_FIRST?d:c)!=(a^b)) return 1;
        if(decode(p,8)!=c || decode(p+8,8)!=d) return 2;
    }
    return 0;
}
"""
    harness = f"#define HIGH_FIRST {int(arch == 'powerpc64')}\n" + byte_order(arch, BYTES + pair)
    matrix(work, asm, arch, {"replace_pair": "u64(ptr,u64,u64)"}, harness, WIDE_TARGETS, WIDE_CPUS)
    asm = work / f"power-indexed-{arch}.s"
    asm.write_text("""
.abiversion 2
.text
.globl add_at
add_at:
.Lagain:
    lwarx 6,3,4
    add 7,6,5
    stwcx. 7,3,4
    bne .Lagain
    mr 3,6
    blr
""")
    harness = byte_order(arch, BYTES + """
unsigned add_at(void*,u64,unsigned);
static int check(void){
    _Alignas(4) byte p[12];
    encode(p,4,1); encode(p+4,4,0xfffffffeU); encode(p+8,4,3);
    if(add_at(p,4,5)!=0xfffffffeU || decode(p+4,4)!=3) return 1;
    if(decode(p,4)!=1 || decode(p+8,4)!=3) return 2;
    return 0;
}
""")
    matrix(work, asm, arch, {"add_at": "u32(ptr,u64,u32)"}, harness)


def compiler_pairs(work, arch):
    source = work / "power-quad-cas.c"
    source.write_text("""
typedef unsigned __int128 Q;
typedef __UINT64_TYPE__ U;
unsigned quad_cas(void *p,void *e,U low,U high){
    return __atomic_compare_exchange_n((Q*)p,(Q*)e,((Q)high<<64)|low,0,__ATOMIC_SEQ_CST,__ATOMIC_SEQ_CST);
}
""")
    harness = byte_order(arch, BYTES + f"#define HIGH_FIRST {int(arch == 'powerpc64')}\n" + """
unsigned quad_cas(void*,void*,u64,u64);
static int check(void){
    _Alignas(16) byte p[16], e[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i],b=vectors[COUNT-1-i],c=a^13,d=b^29;
        u64 low=HIGH_FIRST?d:c,high=HIGH_FIRST?c:d;
        encode(p,8,a); encode(p+8,8,b);
        encode(e,8,a); encode(e+8,8,b^1);
        if(quad_cas(p,e,low,high) || decode(e,8)!=a || decode(e+8,8)!=b) return 1;
        if(decode(p,8)!=a || decode(p+8,8)!=b) return 2;
        if(!quad_cas(p,e,low,high) || decode(p,8)!=c || decode(p+8,8)!=d) return 3;
    }
    return 0;
}
""")
    for opt in ("-O0", "-O2"):
        asm = work / f"quad-{arch}{opt}.s"
        clang(arch, opt, "-S", source, "-o", asm)
        if "stqcx." not in asm.read_text():
            raise AssertionError(f"{asm.name} did not exercise STQCX.")
        matrix(work, asm, arch, {"quad_cas": "u32(ptr,ptr,u64,u64)"}, harness, WIDE_TARGETS, WIDE_CPUS)


def rejected(work):
    asm = work / "bad-power.s"
    for body, expected in (
        ("stwcx. 4,0,3", "requires a reaching exclusive load"),
        ("lwarx 5,0,3", "has no verified store"),
        ("lwarx 5,0,3\nstdcx. 4,0,3", "address or width differs"),
        ("lwarx 5,0,3\nstw 4,0(3)\nstwcx. 4,0,3", "requires a reaching exclusive load"),
        ("cmpdi 4,0\nbeq .Lstore\nlwarx 5,0,3\n.Lstore:\nstwcx. 4,0,3", "requires a reaching exclusive load"),
    ):
        asm.write_text(f".abiversion 2\n.text\n.globl bad\nbad:\n{body}\nblr\n")
        result = subprocess.run([TOOL, asm, *options("powerpc64le", {"bad": "void(ptr,u32)"}), "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)
    asm.write_text(".abiversion 2\n.text\n.globl bad\nbad:\nlwarx 5,0,3\nstwcx. 5,0,4\nblr\n")
    obj = work / "wrong-address.o"
    run(TOOL, asm, *options("powerpc64le", {"bad": "void(ptr,ptr)"}), "--emit", "obj", "--target", "x86_64", "-o", obj)
    harness = work / "wrong-address.c"
    harness.write_text("void bad(void*,void*); int main(void){unsigned x=1,y=2; bad(&x,&y); return 0;}\n")
    binary = work / "wrong-address"
    clang("x86_64", "-O2", harness, obj, "-o", binary)
    result = subprocess.run([binary], cwd=work,
                            preexec_fn=lambda: resource.setrlimit(resource.RLIMIT_CORE, (0, 0)))
    if result.returncode != -signal.SIGILL:
        raise AssertionError("mismatched PowerPC64 reservation address did not trap")


def upstream(work):
    for name, source, signatures, harness, count in llvm_atomic_fixtures(work):
        for arch in SOURCES:
            asm = source.with_name(f"{source.stem}-{arch}.s")
            clang(arch, "-Wno-override-module", "-O2", "-S", source, "-o", asm)
            matrix(work, asm, arch, signatures, byte_order(arch, harness), ("x86_64", "aarch64", "riscv64", "s390x"))
            print(f"Passed {count} pinned LLVM {name} functions compiled for {arch}.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="compare pinned LLVM RMW and CAS fixtures")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-power-atomic-check-") as tmp:
        work = Path(tmp)
        for arch in SOURCES:
            compiler_sequences(work, arch)
            pairs_and_indexed(work, arch)
            compiler_pairs(work, arch)
        rejected(work)
        print("Passed both PowerPC64 byte orders, four threaded runs, quadword pairs, and six invalid sequences.", flush=True)
        if args.llvm_upstream:
            upstream(work)
