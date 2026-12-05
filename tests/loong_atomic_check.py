"""Compare LoongArch64 AMO, LL/SC, memory ordering, and register pairs."""

import argparse
from pathlib import Path
import subprocess
import tempfile

from a64_atomic_check import HARNESS, SIGNATURES, SOURCE, THREADS
from check import TOOL, clang, executable, run
from rv_atomic_check import BYTES
from x64_atomic_check import llvm_atomic_fixtures

ARCH = "loongarch64"
CPU_MODELS = ("la464", "la664")
TARGETS = (ARCH, "x86_64", "aarch64", "riscv64", "s390x", "powerpc64", "mips64")
RUNNER = ["qemu-loongarch64", "-cpu", "max"]
WIDE_CPUS = {"x86_64": "x86-64-v2", "powerpc64": "pwr8"}
WIDE_TARGETS = ("x86_64", "aarch64", "s390x", "powerpc64")


def options(march, signatures):
    return ["--from", ARCH, "--source-march", march, *(item for name, contract in signatures.items()
                                                      for item in ("--signature", f"{name}={contract}"))]


def matrix(work, asm, march, signatures, harness, targets=TARGETS, cpus=None):
    original = asm.with_suffix(".native.o")
    clang(ARCH, f"-march={march}", "-c", asm, "-o", original)
    executable(work, ARCH, asm.stem + "-original", harness, original, runner=RUNNER)
    for target in targets:
        flags = ("--march", cpus[target]) if cpus and target in cpus else ()
        artifact = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *options(march, signatures), "--target", target, *flags, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def compiler_sequences(work):
    source, threads = work / "atomics.c", work / "threads.c"
    source.write_text(SOURCE)
    threads.write_text(THREADS)
    for march in CPU_MODELS:
        for opt in ("-O0", "-O2"):
            asm = work / f"atomics-{march}{opt}.s"
            clang(ARCH, f"-march={march}", opt, "-S", source, "-o", asm)
            matrix(work, asm, march, SIGNATURES, HARNESS)
            ir = subprocess.check_output([TOOL, asm, *options(march, SIGNATURES), "--emit", "ir"], text=True)
            cmp = "cmpxchg ptr" if march == "la664" else "cmpxchg weak ptr"
            for expected in ("atomicrmw add", "atomicrmw and", cmp, "load atomic i32",
                             "fence acquire", "fence seq_cst", "seq_cst seq_cst"):
                if expected not in ir:
                    raise AssertionError(f"{asm.name} IR missing {expected}")
            binary = work / f"{asm.stem}-threads"
            clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
            subprocess.run([binary], check=True, timeout=30)


def handwritten(work):
    asm = work / "loong-atomic-edges.s"
    asm.write_text("""
.text
.globl replace_at
replace_at:
.Lretry:
    ll.w $a3,$a0,-4
    move $a4,$a1
    sc.w $a4,$a0,-4
    beqz $a4,.Lretry
    move $a0,$a3
    ret
.globl acqrel
acqrel:
.Lreload:
    llacq.d $a2,$a0
    add.d $a3,$a2,$a1
    screl.d $a3,$a0
    beqz $a3,.Lreload
    move $a0,$a2
    ret
.globl old_byte
old_byte:
    amadd.b $a2,$a1,$a0
    move $a0,$a2
    ret
.globl old_half
old_half:
    amcas_db.h $a1,$a2,$a0
    move $a0,$a1
    ret
.globl store_word
store_word:
    dbar 0x12
    st.w $a1,$a0,0
    ret
.globl read_word
read_word:
    ld.w $a0,$a0,0
    dbar 0x14
    ret
.globl clear_word
clear_word:
    amswap_db.w $zero,$zero,$a0
    ret
.globl ninth_word
ninth_word:
    ld.d $a0,$sp,0
    ret
""")
    signatures = dict(replace_at="u64(ptr,u32)", acqrel="u64(ptr,u64)", old_byte="u64(ptr,u32)",
                      old_half="u64(ptr,u32,u32)", store_word="void(ptr,u32)", read_word="u32(ptr)", clear_word="void(ptr)",
                      ninth_word="u64(" + ",".join(["u32"] * 9) + ")")
    harness = BYTES + """
u64 replace_at(void*,unsigned),acqrel(void*,u64),old_byte(void*,unsigned),old_half(void*,unsigned,unsigned);
void store_word(void*,unsigned);
void clear_word(void*);
unsigned read_word(void*);
u64 ninth_word(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
static int check(void){
    _Alignas(8) byte p[8];
    encode(p,4,0x80000000); encode(p+4,4,0x12345678);
    if(replace_at(p+4,0xabcdef01)!=(u64)-2147483648LL || decode(p,8)!=0x12345678abcdef01ULL) return 1;
    if(acqrel(p,7)!=0x12345678abcdef01ULL || decode(p,8)!=0x12345678abcdef08ULL) return 2;
    if(old_byte(p+1,0x40)!=(u64)-17 || decode(p,4)!=0xabcd2f08) return 3;
    if(old_half(p+2,0x1234,0x7788)!=(u64)(short)0xabcd || decode(p,4)!=0xabcd2f08) return 4;
    if(old_half(p+2,0xabcd,0x7788)!=(u64)(short)0xabcd || decode(p,4)!=0x77882f08) return 5;
    store_word(p,0xaabbccdd);
    if(read_word(p)!=0xaabbccdd || decode(p+4,4)!=0x12345678) return 6;
    if(ninth_word(0,0,0,0,0,0,0,0,0x81234567U)!=(u64)(int)0x81234567U) return 7;
    clear_word(p);
    if(read_word(p)!=0 || decode(p+4,4)!=0x12345678) return 8;
    return 0;
}
"""
    matrix(work, asm, "la664", signatures, harness)
    ir = subprocess.check_output([TOOL, asm, *options("la664", signatures), "--emit", "ir"], text=True)
    if "fence release" not in ir:
        raise AssertionError("DBAR release ordering was lost")


def pairs(work):
    source = work / "quad.c"
    source.write_text("""
typedef unsigned __int128 Q;
typedef __UINT64_TYPE__ D;
unsigned quad_cas(void *p,void *expected,D lo,D hi){
    return __atomic_compare_exchange_n((Q*)p,(Q*)expected,((Q)hi<<64)|lo,0,__ATOMIC_SEQ_CST,__ATOMIC_SEQ_CST);
}
""")
    harness = BYTES + """
unsigned quad_cas(void*,void*,u64,u64);
static int check(void){
    _Alignas(16) byte p[16], e[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i], b=vectors[COUNT-1-i], c=a^17, d=b^53;
        encode(p,8,a); encode(p+8,8,b);
        encode(e,8,a); encode(e+8,8,b^1);
        if(quad_cas(p,e,c,d) || decode(e,8)!=a || decode(e+8,8)!=b) return 1;
        if(decode(p,8)!=a || decode(p+8,8)!=b) return 2;
        if(!quad_cas(p,e,c,d) || decode(p,8)!=c || decode(p+8,8)!=d) return 3;
    }
    return 0;
}
"""
    for opt in ("-O0", "-O2"):
        asm = work / f"quad{opt}.s"
        clang(ARCH, "-march=la664", opt, "-Wno-atomic-alignment", "-S", source, "-o", asm)
        if "sc.q" not in asm.read_text():
            raise AssertionError(f"{asm.name} did not exercise SC.Q")
        matrix(work, asm, "la664", {"quad_cas": "u32(ptr,ptr,u64,u64)"}, harness, WIDE_TARGETS, WIDE_CPUS)


def rejected(work):
    asm = work / "bad-atomic.s"
    for body, expected in (
        ("amadd.w $a0,$a1,$a0", "overlapping LoongArch AMO registers"),
        ("amadd.d $a1,$a1,$a0", "overlapping LoongArch AMO registers"),
        ("dbar 0x7fff", "unsupported LoongArch DBAR hint"),
        ("ibar 0", "instruction-cache barriers are unsupported"),
        ("sc.w $a1,$a0,0", "requires one dominating exclusive load"),
        ("ll.w $a2,$a0,0\nsc.w $a1,$a0,4", "address or width differs"),
        ("ll.w $a2,$a0,0\naddi.d $a0,$a0,4\nsc.w $a1,$a0,0", "requires one dominating exclusive load"),
        ("ll.d $a2,$a0,0\nld.d $a3,$a0,4\nsc.q $a1,$a3,$a0", "requires one dominating exclusive load"),
        ("beqz $a1,.Lsc\nll.d $a2,$a0,0\n.Lsc:\nsc.d $a1,$a0,0", "requires one dominating exclusive load"),
    ):
        asm.write_text(f".text\n.globl bad\nbad:\n{body}\nret\n")
        result = subprocess.run([TOOL, asm, *options("la664", {"bad": "void(ptr,u64)"}), "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


def upstream(work):
    for name, source, signatures, harness, count in llvm_atomic_fixtures(work):
        for march in CPU_MODELS:
            asm = source.with_name(f"{source.stem}-{march}.s")
            clang(ARCH, f"-march={march}", "-Wno-override-module", "-O2", "-S", source, "-o", asm)
            matrix(work, asm, march, signatures, harness, ("x86_64", "aarch64", "s390x", "powerpc64"))
            print(f"Passed {count} pinned LLVM {name} functions compiled for {march}.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="compare pinned LLVM RMW and CAS fixtures")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-loong-atomic-check-") as tmp:
        work = Path(tmp)
        compiler_sequences(work)
        handwritten(work)
        pairs(work)
        rejected(work)
        print("Passed LoongArch64 scalar atomics, SC.Q, four threaded runs, and nine invalid sequences.", flush=True)
        if args.llvm_upstream:
            upstream(work)
