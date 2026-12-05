"""Execute s390x interlocked instructions and their translated equivalents."""

import argparse
from pathlib import Path
import subprocess
import tempfile

from a64_atomic_check import HARNESS, SIGNATURES, SOURCE, THREADS
from check import TOOL, clang, executable, run
from power_atomic_check import WIDE_CPUS, byte_order
from rv_atomic_check import BYTES
from x64_atomic_check import llvm_atomic_fixtures

ARCH = "s390x"
MARCH = "z196"
TARGETS = (ARCH, "x86_64", "aarch64", "riscv64", "powerpc64", "powerpc64le", "loongarch64")
WIDE_TARGETS = (ARCH, "x86_64", "aarch64", "powerpc64", "powerpc64le")
QUAD_SOURCE = """
typedef unsigned __int128 Q __attribute__((aligned(16)));
typedef __UINT64_TYPE__ U;
unsigned quad_cas(void *p,void *e,U low,U high){
    return __atomic_compare_exchange_n((Q*)p,(Q*)e,((Q)high<<64)|low,0,__ATOMIC_SEQ_CST,__ATOMIC_SEQ_CST);
}
U quad_load(void *p){
    Q value=__atomic_load_n((Q*)p,__ATOMIC_ACQUIRE);
    return (U)value ^ (U)(value>>64);
}
void quad_store(void *p,U low,U high){
    __atomic_store_n((Q*)p,((Q)high<<64)|low,__ATOMIC_SEQ_CST);
}
"""
QUAD_HARNESS = BYTES + """
unsigned quad_cas(void*,void*,u64,u64);
u64 quad_load(void*);
void quad_store(void*,u64,u64);
static int check(void){
    _Alignas(16) byte p[16], e[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i],b=vectors[COUNT-1-i],c=a^13,d=b^29;
        quad_store(p,b,a);
        if(decode(p,8)!=a || decode(p+8,8)!=b || quad_load(p)!=(a^b)) return 4;
        encode(e,8,a); encode(e+8,8,b^1);
        if(quad_cas(p,e,d,c) || decode(e,8)!=a || decode(e+8,8)!=b) return 1;
        if(decode(p,8)!=a || decode(p+8,8)!=b) return 2;
        if(!quad_cas(p,e,d,c) || decode(p,8)!=c || decode(p+8,8)!=d) return 3;
    }
    return 0;
}
"""
QUAD_THREADS = """
#include <pthread.h>
#include <stdint.h>
uint64_t quad_load(void*);
void quad_store(void*,uint64_t,uint64_t);
static _Alignas(16) unsigned char pair[16];
static const uint64_t mask=0x11ff22ee33dd44ccULL;
enum { iterations=100000 };
static void *write_pair(void *arg){
    uint64_t base=(uintptr_t)arg<<48;
    for(unsigned i=0;i<iterations;i++){
        uint64_t value=base+i;
        quad_store(pair,value,value^mask);
    }
    return 0;
}
int main(void){
    pthread_t first, second;
    quad_store(pair,0,mask);
    if(pthread_create(&first,0,write_pair,(void*)(uintptr_t)1)) return 1;
    if(pthread_create(&second,0,write_pair,(void*)(uintptr_t)2)) return 2;
    for(unsigned i=0;i<iterations;i++) if(quad_load(pair)!=mask) return 3;
    if(pthread_join(first,0)||pthread_join(second,0)) return 4;
    return quad_load(pair)!=mask;
}
"""
HANDWRITTEN = """
.text
.globl signed_flags
signed_flags:
    laa %r0,%r3,4(%r2)
    ipm %r4
    lgr %r2,%r4
    br %r14
.globl logical_flags
logical_flags:
    laalg %r0,%r3,8(%r2)
    ipm %r4
    lgr %r2,%r4
    br %r14
.globl test_set
test_set:
    ts 3(%r2)
    ipm %r3
    lgr %r2,%r3
    br %r14
.globl word_pair
word_pair:
    l %r0,0(%r3)
    l %r1,4(%r3)
    cdsy %r0,%r4,8(%r2)
    st %r0,0(%r3)
    st %r1,4(%r3)
    lghi %r2,0
    ipm %r2
    br %r14
.globl stack_word
stack_word:
    lg %r2,160(%r15)
    br %r14
"""
HAND_HARNESS = BYTES + """
u64 signed_flags(void*,unsigned,u64),logical_flags(void*,u64,u64),test_set(void*,u64);
u64 word_pair(void*,void*,unsigned,unsigned);
u64 stack_word(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
static int check(void){
    const u64 pattern=0x12345678efabcdefULL, cleared=0x1234567800abcdefULL, bit=0x10000000ULL;
    _Alignas(16) byte p[16]={0},e[8];
    const unsigned before32[]={0xffffffff,0x80000000,0,0x7fffffff};
    const unsigned after32[]={0,0x80000001,1,0x80000000};
    const u64 before64[]={0,0,~0ULL,~0ULL}, change64[]={0,1,1,2};
    for(unsigned i=0;i<4;i++){
        encode(p+4,4,before32[i]);
        if(signed_flags(p,1,pattern)!=(cleared|(i*bit)) || decode(p+4,4)!=after32[i]) return 1;
        encode(p+8,8,before64[i]);
        if(logical_flags(p,change64[i],pattern)!=(cleared|(i*bit))) return 2;
        if(decode(p+8,8)!=before64[i]+change64[i]) return 3;
    }
    p[3]=0x7f;
    if(test_set(p,pattern)!=cleared || p[3]!=255) return 4;
    if(test_set(p,pattern)!=(cleared|bit) || p[3]!=255) return 5;
    encode(p+8,4,0x89abcdef); encode(p+12,4,0x12345789);
    encode(e,4,0x89abcdef); encode(e+4,4,0x12345678);
    if(word_pair(p,e,7,13)!=bit || decode(e,4)!=0x89abcdef || decode(e+4,4)!=0x12345789) return 6;
    if(word_pair(p,e,7,13) || decode(p+8,4)!=7 || decode(p+12,4)!=13) return 7;
    if(stack_word(1,2,3,4,5,0xf2345678)!=0xf2345678ULL) return 8;
    return 0;
}
"""


def options(signatures):
    return ["--from", ARCH, "--source-march", MARCH, *(item for name, contract in signatures.items()
                                                     for item in ("--signature", f"{name}={contract}"))]


def matrix(work, asm, signatures, harness, targets=TARGETS, wide=False):
    harness = byte_order("powerpc64", harness)
    executable(work, ARCH, asm.stem + "-original", harness, f"-march={MARCH}", asm)
    for target in targets:
        flags = ("--march", WIDE_CPUS[target]) if wide and target in WIDE_CPUS else ()
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *options(signatures), "--target", target, *flags, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, harness, obj)


def compiler_sequences(work):
    source = work / "atomics.c"
    source.write_text(SOURCE)
    quad = work / "quad.c"
    quad.write_text(QUAD_SOURCE)
    threads = work / "threads.c"
    threads.write_text(THREADS)
    harness = HARNESS.replace("add_byte(p,2)", "add_byte(p+3,2)").replace("swap_half(p+2,", "swap_half(p,")
    for opt in ("-O0", "-O2"):
        asm = work / f"atomics{opt}.s"
        clang(ARCH, f"-march={MARCH}", "-fno-stack-protector", opt, "-S", source, "-o", asm)
        matrix(work, asm, SIGNATURES, harness)
        ir = subprocess.check_output([TOOL, asm, *options(SIGNATURES), "--emit", "ir"], text=True)
        for expected in ("cmpxchg ptr", "load atomic i32", "store atomic i32", "fence seq_cst", "@llvm.trap"):
            if expected not in ir:
                raise AssertionError(f"{asm.name} IR missing {expected}")
        binary = work / f"threads{opt}"
        clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)
    contracts = {"quad_cas": "u32(ptr,ptr,u64,u64)", "quad_load": "u64(ptr)", "quad_store": "void(ptr,u64,u64)"}
    for opt in ("-O0", "-O2"):
        asm = work / f"quad{opt}.s"
        clang(ARCH, f"-march={MARCH}", "-fno-stack-protector", opt, "-S", quad, "-o", asm)
        for op in ("cdsg", "lpq", "stpq"):
            if f"\t{op}\t" not in asm.read_text():
                raise AssertionError(f"{asm.name} did not exercise {op.upper()}")
        matrix(work, asm, contracts, QUAD_HARNESS, WIDE_TARGETS, wide=True)
    threads.write_text(QUAD_THREADS)
    binary = work / "quad-threads"
    clang("x86_64", "-O2", "-pthread", threads, work / "quad-O2-x86_64.o", "-o", binary)
    subprocess.run([binary], check=True, timeout=30)


def handwritten(work):
    asm = work / "interlocked.s"
    asm.write_text(HANDWRITTEN)
    signatures = {"signed_flags": "u64(ptr,u32,u64)", "logical_flags": "u64(ptr,u64,u64)",
                  "test_set": "u64(ptr,u64)", "word_pair": "u64(ptr,ptr,u32,u32)",
                  "stack_word": "u64(u32,u32,u32,u32,u32,u32)"}
    matrix(work, asm, signatures, HAND_HARNESS)


def upstream(work):
    for name, source, signatures, harness, count in llvm_atomic_fixtures(work):
        for opt in ("-O0", "-O2"):
            asm = source.with_name(f"{source.stem}{opt}.s")
            clang(ARCH, f"-march={MARCH}", "-Wno-override-module", opt, "-S", source, "-o", asm)
            matrix(work, asm, signatures, harness, (ARCH, "x86_64", "aarch64", "riscv64", "powerpc64"))
        print(f"Passed {count} pinned LLVM {name} functions compiled for s390x at -O0 and -O2.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="compare pinned LLVM RMW and CAS fixtures")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-s390-atomic-check-") as tmp:
        work = Path(tmp)
        compiler_sequences(work)
        handwritten(work)
        print("Passed s390x scalar and paired atomics, condition codes, and three threaded runs.", flush=True)
        if args.llvm_upstream:
            upstream(work)
