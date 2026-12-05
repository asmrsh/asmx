"""Compare AArch64 LSE and ordered RAM accesses with cross-compiled output."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from rv_atomic_check import BYTES, llvm_harness

ARCH = "aarch64"
MARCH = "armv8.3-a"
TARGETS = ("aarch64", "x86_64", "riscv64", "s390x", "powerpc64", "mips64", "loongarch64")
SOURCE = """
typedef unsigned W;
typedef __UINT64_TYPE__ D;
W add_word(void *p,W v){return __atomic_fetch_add((W*)p,v,__ATOMIC_ACQ_REL);}
W sub_word(void *p,W v){return __atomic_fetch_sub((W*)p,v,__ATOMIC_SEQ_CST);}
W and_word(void *p,W v){return __atomic_fetch_and((W*)p,v,__ATOMIC_RELAXED);}
W cas_word(void *p,void *e,W v){return __atomic_compare_exchange_n((W*)p,(W*)e,v,0,__ATOMIC_ACQ_REL,__ATOMIC_ACQUIRE);}
W add_byte(void *p,W v){return __atomic_fetch_add((unsigned char*)p,(unsigned char)v,__ATOMIC_SEQ_CST);}
W swap_half(void *p,W v){return __atomic_exchange_n((unsigned short*)p,(unsigned short)v,__ATOMIC_RELAXED);}
W read_word(void *p){return __atomic_load_n((W*)p,__ATOMIC_ACQUIRE);}
W read_seq(void *p){return __atomic_load_n((W*)p,__ATOMIC_SEQ_CST);}
void write_word(void *p,W v){__atomic_store_n((W*)p,v,__ATOMIC_RELEASE);}
void barrier(void){__atomic_thread_fence(__ATOMIC_SEQ_CST);}
D add_double(void *p,D v){return __atomic_fetch_add((D*)p,v,__ATOMIC_RELAXED);}
"""
SIGNATURES = dict(add_word="u32(ptr,u32)", sub_word="u32(ptr,u32)", and_word="u32(ptr,u32)",
                  cas_word="u32(ptr,ptr,u32)", add_byte="u32(ptr,u32)", swap_half="u32(ptr,u32)",
                  read_word="u32(ptr)", read_seq="u32(ptr)", write_word="void(ptr,u32)",
                  barrier="void()", add_double="u64(ptr,u64)")
DECLARATIONS = """
typedef unsigned W;
W add_word(void*,W),sub_word(void*,W),and_word(void*,W),cas_word(void*,void*,W);
W add_byte(void*,W),swap_half(void*,W),read_word(void*),read_seq(void*);
void write_word(void*,W),barrier(void);
"""
HARNESS = BYTES + DECLARATIONS + """
u64 add_double(void*,u64);
static int check(void){
    _Alignas(8) byte p[8],e[4];
    encode(p,4,0x80000003); encode(e,4,7);
    if(add_word(p,1)!=0x80000003 || sub_word(p,2)!=0x80000004 || decode(p,4)!=0x80000002) return 1;
    if(and_word(p,0x80000001)!=0x80000002 || decode(p,4)!=0x80000000) return 2;
    if(cas_word(p,e,9) || decode(e,4)!=0x80000000 || !cas_word(p,e,9) || decode(p,4)!=9) return 3;
    write_word(p,0x1234ffff); barrier();
    if(read_word(p)!=0x1234ffff || read_seq(p)!=0x1234ffff) return 4;
    if(add_byte(p,2)!=255 || decode(p,4)!=0x1234ff01) return 5;
    if(swap_half(p+2,0x8765)!=0x1234 || decode(p,4)!=0x8765ff01) return 6;
    encode(p,8,0x8000000000000003ULL);
    if(add_double(p,7)!=0x8000000000000003ULL || decode(p,8)!=0x800000000000000aULL) return 7;
    return 0;
}
"""
THREADS = '#include <pthread.h>\n#include <stdint.h>\n' + DECLARATIONS + """
static _Alignas(4) unsigned char counter[4], lanes[4], flag[4];
static W payload;
enum { workers=6, iterations=20000 };
static void *increment(void *arg){
    unsigned lane=(uintptr_t)arg%4;
    for(unsigned i=0;i<iterations;i++){
        add_word(counter,1);
        add_byte(lanes+lane,1);
    }
    return 0;
}
static void *produce(void *arg){
    for(W n=1;n<=iterations;n++){
        while(read_word(flag)){}
        payload=n*17;
        write_word(flag,n);
    }
    return 0;
}
int main(void){
    pthread_t threads[workers];
    for(unsigned i=0;i<workers;i++) if(pthread_create(threads+i,0,increment,(void*)(uintptr_t)i)) return 1;
    for(unsigned i=0;i<workers;i++) if(pthread_join(threads[i],0)) return 2;
    if(read_word(counter)!=workers*iterations) return 3;
    for(unsigned i=0;i<4;i++) if(lanes[i]!=(unsigned char)((i<2?2:1)*iterations)) return 4;
    if(pthread_create(threads,0,produce,0)) return 5;
    for(W n=1;n<=iterations;n++){
        while(read_seq(flag)!=n){}
        if(payload!=n*17) return 6;
        write_word(flag,0);
    }
    return pthread_join(threads[0],0)!=0;
}
"""


def options(signatures):
    return ["--from", ARCH, "--source-march", MARCH, *(arg for name, contract in signatures.items()
                                                     for arg in ("--signature", f"{name}={contract}"))]


def run_matrix(work, asm, signatures, harness, targets):
    native = asm.with_suffix(".native.o")
    clang(ARCH, f"-march={MARCH}", "-c", asm, "-o", native)
    executable(work, ARCH, f"{asm.stem}-original", harness, native, runner=["qemu-aarch64", "-cpu", "max"])
    opts = options(signatures)
    for target in targets:
        artifact = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *opts, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def compiler_sequences(work):
    source = work / "a64.c"
    source.write_text(SOURCE)
    for optimization in ("-O0", "-O2"):
        asm = work / f"a64{optimization}.s"
        clang(ARCH, f"-march={MARCH}", optimization, "-S", source, "-o", asm)
        run_matrix(work, asm, SIGNATURES, HARNESS, TARGETS)
        ir = subprocess.check_output([TOOL, asm, *options(SIGNATURES), "--emit", "ir"], text=True)
        for expected in ("atomicrmw add", "atomicrmw and", "cmpxchg ptr", "load atomic i32", "store atomic i32",
                         "fence seq_cst", "acq_rel acquire", "seq_cst, align 4"):
            if expected not in ir:
                raise AssertionError(f"{asm.name} IR missing {expected}")
        threads = work / "threads.c"
        threads.write_text(THREADS)
        binary = work / (asm.stem + "-threads")
        clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)


def source_edges(work):
    asm = work / "a64-edges.s"
    asm.write_text("""
.text
.global drop
drop:
    ldaddal w1,wzr,[x0]
    swpa w1,wzr,[x0]
    casal wzr,w1,[x0]
    stclrlb w1,[x0]
    dmb ishld
    dmb ishst
    ret
.global zero
zero:
    stlr wzr,[x0]
    ldar wzr,[x0]
    ret
.global flags
flags:
    subs w0,w0,w1
    cset w3,mi
    cset w4,vs
    lsl w4,w4,1
    orr w0,w3,w4
    ret
""")
    signatures = {"drop": "void(ptr,u32)", "zero": "void(ptr)", "flags": "u32(u32,u32)"}
    harness = BYTES + """
void drop(void*,unsigned),zero(void*);
unsigned flags(unsigned,unsigned);
static int check(void){
    _Alignas(4) byte p[4];
    encode(p,4,0x1234);
    drop(p,0x1aa);
    if(decode(p,4)!=0x100) return 1;
    zero(p);
    if(decode(p,4)!=0) return 2;
    if(flags(0x80000000U,1)!=2 || flags(0x7fffffffU,0xffffffffU)!=3 || flags(0,1)!=1) return 3;
    return 0;
}
"""
    run_matrix(work, asm, signatures, harness, TARGETS)
    ir = subprocess.check_output([TOOL, asm, *options(signatures), "--emit", "ir"], text=True)
    for order in ("fence acquire", "fence release", "release monotonic, align 4"):
        if order not in ir:
            raise AssertionError(order)
    for line, message in [
        ("ldadd x1,x2,[sp]", "require a register address"),
        ("ldar w1,[x0,#4]", "zero displacement"),
        ("ldaddb x1,x2,[x0]", "register width"),
        ("dmb invalid", "unsupported AArch64 DMB operand"),
        ("caspa x0,x1,x2,x3,[x4]", "unsupported AArch64 instruction"),
    ]:
        asm.write_text(f".text\n.globl bad\nbad:\n{line}\nret\n")
        result = subprocess.run([TOOL, asm, *options({"bad": "void(ptr,u32)"}), "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode == 0 or message not in result.stderr:
            raise AssertionError(result.stderr)


def fixture(name, digest):
    base = UPSTREAM.split("/llvm/test/", 1)[0]
    with urlopen(f"{base}/llvm/test/CodeGen/AArch64/{name}.ll", timeout=20) as response:
        data = response.read()
    if sha256(data).hexdigest() != digest:
        raise AssertionError(f"unexpected LLVM fixture hash for {name}")
    return data.decode()


def upstream(work):
    text = fixture("atomic-ops-lse", "71edc46c210e33b2a14ecb825002e89febfccea4e28c6dee77f44c7b66c29575")
    definition = re.compile(r"^define dso_local (\w+) @(\w+)\(i(8|16|32|64) %offset\) nounwind \{.*?^}", re.M | re.S)
    operation = re.compile(r"atomicrmw (add|sub|and|or|xor|min|max|umin|umax|xchg) ptr @(var(?:8|16|32|64)),")
    source, entries, signatures = [], [], {}
    for match in definition.finditer(text):
        result, name, width = match.groups()
        rmw = operation.search(match[0])
        if not rmw:
            continue
        # Use the upstream operation and memory ordering unchanged. Expose the
        # object address directly so the same driver can run on any target.
        source.append(match[0].replace(f"(i{width} %offset)", f"(ptr %p, i{width} %offset)")
                      .replace("ptr @" + rmw[2], "ptr %p"))
        kind = "u64" if width == "64" else "u32"
        signatures[name] = f"{'void' if result == 'void' else kind}(ptr,{kind})"
        action = rmw[1]
        if f"%neg = sub i{width} 0, %offset" in match[0]:
            action = "add"
        if f"%inv = xor i{width} %offset, -1" in match[0]:
            action = "clear"
        entries.append((name, result, int(width), 2, action))
    if not source:
        raise AssertionError("no upstream LSE atomic operations selected")
    test = work / "llvm-a64-lse.ll"
    test.write_text("\n\n".join(source) + "\n")
    asm = test.with_suffix(".s")
    clang(ARCH, f"-march={MARCH}", "-Wno-override-module", "-O2", "-S", test, "-o", asm)
    run_matrix(work, asm, signatures, llvm_harness(entries), ("x86_64", "riscv64", "s390x", "powerpc64"))
    print(f"Passed {len(entries)} pinned LLVM LSE atomics on four translation targets.", flush=True)

    text = fixture("atomic-ops-ldapr", "c69b5fdcc902f7b474fa01731fd6eeb25a13f605afe49c8ef64c8f7bdee07203")
    test = work / "llvm-a64-ldapr.ll"
    test.write_text(text)
    asm = test.with_suffix(".s")
    clang(ARCH, f"-march={MARCH}", "-Wno-override-module", "-O2", "-S", test, "-o", asm)
    signatures, declarations, checks = {}, [], []
    for width in (8, 16, 32, 64):
        for order in ("acq", "csc"):
            name = f"test_load_{width}_{order}"
            kind, ctype = ("u64", "u64") if width == 64 else ("u32", "unsigned")
            mask = (1 << width) - 1
            signatures[name] = f"{kind}(ptr)"
            declarations.append(f"{ctype} {name}(void*);")
            checks.append(f"if(({name}(p)&{mask}ULL)!=(value&{mask}ULL)) return 1;")
    body = BYTES + "\n".join(declarations) + """
static int check(void){
    _Alignas(8) byte p[8];
    for(unsigned i=0;i<COUNT;i++){
        u64 value=vectors[i];
        encode(p,8,value);
        """ + "\n".join(checks) + "\n    }\n    return 0;\n}\n"
    run_matrix(work, asm, signatures, body, ("x86_64", "riscv64", "s390x", "powerpc64"))
    print("Passed eight pinned LLVM LDAPR and LDAR functions on four translation targets.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM LSE and LDAPR cases")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-a64-atomic-check-") as temporary:
        work = Path(temporary)
        compiler_sequences(work)
        source_edges(work)
        print("Passed AArch64 scalar atomics on seven targets, two threaded runs, and five negative cases.", flush=True)
        if opts.llvm_upstream:
            upstream(work)
