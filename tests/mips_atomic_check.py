"""Exercise MIPS64 LL/SC, cross-endian atomic memory, and contended updates."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from mips_check import MIPS, TARGETS

SOURCE = """
typedef __UINT64_TYPE__ U;
typedef __UINT32_TYPE__ W;
U fetch_add(U *p,U a){return __atomic_fetch_add(p,a,__ATOMIC_RELAXED);}
U fetch_sub(U *p,U a){return __atomic_fetch_sub(p,a,__ATOMIC_SEQ_CST);}
U swap(U *p,U a){return __atomic_exchange_n(p,a,__ATOMIC_ACQ_REL);}
U cas(U *p,U *expected,U x){return __atomic_compare_exchange_n(p,expected,x,0,__ATOMIC_ACQ_REL,__ATOMIC_ACQUIRE);}
U weak_cas(U *p,U *expected,U x){return __atomic_compare_exchange_n(p,expected,x,1,__ATOMIC_RELAXED,__ATOMIC_RELAXED);}
U read_value(U *p){return __atomic_load_n(p,__ATOMIC_ACQUIRE);}
void write_value(U *p,U x){__atomic_store_n(p,x,__ATOMIC_RELEASE);}
void barrier(void){__atomic_thread_fence(__ATOMIC_SEQ_CST);}
U fetch_and(U *p,U a){return __atomic_fetch_and(p,a,__ATOMIC_RELAXED);}
U fetch_or(U *p,U a){return __atomic_fetch_or(p,a,__ATOMIC_RELAXED);}
U fetch_xor(U *p,U a){return __atomic_fetch_xor(p,a,__ATOMIC_RELAXED);}
U add_word(W *p,U a){return __atomic_fetch_add(p,(W)a,__ATOMIC_ACQ_REL);}
U cas_word(W *p,W *expected,U x){return __atomic_compare_exchange_n(p,expected,(W)x,0,__ATOMIC_SEQ_CST,__ATOMIC_RELAXED);}
U add_byte(unsigned char *p,U x){return __atomic_fetch_add(p,(unsigned char)x,__ATOMIC_RELAXED);}
U swap_half(unsigned short *p,U x){return __atomic_exchange_n(p,(unsigned short)x,__ATOMIC_RELAXED);}
U cas_half(unsigned short *p,unsigned short *e,U x){return __atomic_compare_exchange_n(p,e,(unsigned short)x,0,__ATOMIC_ACQ_REL,__ATOMIC_ACQUIRE);}
"""

SIGNATURES = dict(fetch_add="2", fetch_sub="2", swap="2", cas="3", weak_cas="3", read_value="1",
                  write_value="void(u64,u64)", barrier="void()", fetch_and="2", fetch_or="2", fetch_xor="2",
                  add_word="2", cas_word="3", add_byte="2", swap_half="2", cas_half="3")
OPTIONS = tuple(token for name, contract in SIGNATURES.items() for token in ("--signature", f"{name}={contract}"))

HARNESS = """
u64 fetch_add(u64,u64),fetch_sub(u64,u64),swap(u64,u64),cas(u64,u64,u64),weak_cas(u64,u64,u64);
u64 read_value(u64),fetch_and(u64,u64),fetch_or(u64,u64),fetch_xor(u64,u64),add_word(u64,u64);
u64 cas_word(u64,u64,u64);
u64 add_byte(u64,u64),swap_half(u64,u64),cas_half(u64,u64,u64);
void write_value(u64,u64),barrier(void);
static void encode(unsigned char *p,unsigned size,u64 value) {
    for(unsigned i=0;i<size;i++) p[i]=(unsigned char)(value>>(8*(SOURCE_BIG?size-1-i:i)));
}
static u64 decode(const unsigned char *p,unsigned size) {
    u64 value=0;
    for(unsigned i=0;i<size;i++) value|=(u64)p[i]<<(8*(SOURCE_BIG?size-1-i:i));
    return value;
}
static int check(void){
    _Alignas(8) unsigned char object[8], expected[8];
    u64 address=(__UINTPTR_TYPE__)object, expected_address=(__UINTPTR_TYPE__)expected;
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i], b=vectors[COUNT-1-i], c=0x123456789abcdef0ULL;
        encode(object,8,a);
        if(fetch_add(address,b)!=a || read_value(address)!=a+b) return 1;
        if(fetch_sub(address,b)!=a+b || decode(object,8)!=a) return 2;
        if(fetch_and(address,b)!=a || fetch_or(address,c)!=(a&b)
           || fetch_xor(address,a)!=((a&b)|c) || decode(object,8)!=(((a&b)|c)^a)) return 3;
        write_value(address,b);
        barrier();
        if(decode(object,8)!=b || swap(address,c)!=b || decode(object,8)!=c) return 4;
        encode(expected,8,c+1);
        if(cas(address,expected_address,b)!=0 || decode(object,8)!=c || decode(expected,8)!=c) return 5;
        if(cas(address,expected_address,a)!=1 || decode(object,8)!=a || decode(expected,8)!=c) return 6;
        encode(expected,8,a+1);
        if(weak_cas(address,expected_address,b)!=0 || decode(expected,8)!=a) return 7;
        while(!weak_cas(address,expected_address,c)) if(decode(expected,8)!=a) return 8;
        if(decode(object,8)!=c) return 9;
        encode(object,4,a);
        if(add_word(address,b)!=(a&0xffffffffULL) || decode(object,4)!=((a+b)&0xffffffffULL)) return 10;
        encode(expected,4,a+b-1);
        if(cas_word(address,expected_address,c)!=0 || decode(expected,4)!=((a+b)&0xffffffffULL)) return 11;
        if(cas_word(address,expected_address,c)!=1 || decode(object,4)!=(c&0xffffffffULL)) return 12;
        encode(object,4,0x11223344);
        unsigned lane=(unsigned)i&3, half=(i&1)*2;
        unsigned char old=object[lane], neighbor=object[lane^1];
        if(add_byte(address+lane,b)!=old || object[lane]!=(unsigned char)(old+b)
           || object[lane^1]!=neighbor) return 13;
        u64 original_half=decode(object+half,2), other_half=decode(object+(half^2),2);
        if(swap_half(address+half,b)!=original_half || decode(object+half,2)!=(b&0xffff)
           || decode(object+(half^2),2)!=other_half) return 14;
        encode(expected,2,b+1);
        if(cas_half(address+half,expected_address,a)!=0 || decode(expected,2)!=(b&0xffff)) return 15;
        if(cas_half(address+half,expected_address,a)!=1 || decode(object+half,2)!=(a&0xffff)
           || decode(object+(half^2),2)!=other_half) return 16;
    }
    return 0;
}
"""

THREADS = """
#include <pthread.h>
#include <stdint.h>
static _Alignas(8) unsigned char object[8];
static _Alignas(4) unsigned char word[4];
static _Alignas(4) unsigned char lanes[4];
static _Alignas(8) unsigned char flag[8];
static uint64_t payload;
extern uint64_t fetch_add(void*,uint64_t), read_value(void*), add_word(void*,uint64_t), add_byte(void*,uint64_t);
extern void write_value(void*,uint64_t);
enum { workers=6, increments=100000 };
static void *increment(void *argument){
    unsigned lane=(uintptr_t)argument%4;
    for(int i=0;i<increments;i++){fetch_add(object,1);add_word(word,3);add_byte(lanes+lane,1);}
    return argument;
}
static void *producer(void *unused){
    for(uint64_t n=1;n<=10000;n++){
        while(read_value(flag)!=0){}
        payload=n*17;
        write_value(flag,n);
    }
    return unused;
}
int main(void){
    pthread_t threads[workers];
    for(int i=0;i<workers;i++) if(pthread_create(&threads[i],0,increment,(void*)(uintptr_t)i)) return 1;
    for(int i=0;i<workers;i++) if(pthread_join(threads[i],0)) return 2;
    if(read_value(object)!=workers*increments) return 3;
    if(add_word(word,0)!=3*workers*increments) return 4;
    for(unsigned lane=0;lane<4;lane++)
        if(lanes[lane]!=(unsigned char)(increments*(lane<2?2:1))) return 7;
    if(pthread_create(&threads[0],0,producer,0)) return 5;
    for(uint64_t n=1;n<=10000;n++){
        while(read_value(flag)!=n){}
        if(payload!=n*17) return 6;
        write_value(flag,0);
    }
    return pthread_join(threads[0],0)!=0;
}
"""


def check_source(work, arch, pic):
    mode = "pic" if pic else "abs"
    source, assembly = work / "atomics.c", work / f"atomics-{arch}-{mode}.s"
    source.write_text(SOURCE)
    clang(arch, "-O2", "-S", source, "-o", assembly, mips_pic=pic)
    code = assembly.read_text()
    for mnemonic in ("ll", "lld", "sc", "scd", "sync"):
        if not re.search(rf"^\s+{mnemonic}\b", code, re.MULTILINE):
            raise AssertionError(f"Clang did not emit {mnemonic}")
    harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + HARNESS
    executable(work, arch, assembly.stem + "-original", harness, assembly, mips_pic=pic)
    for target in (*TARGETS, "armv7"):
        artifact = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, mips_pic=pic and target in MIPS)
        if target == "x86_64":
            threads = work / "threads.c"
            threads.write_text(THREADS)
            process = artifact.with_suffix(".threads")
            clang(target, "-O2", "-pthread", threads, artifact, "-o", process)
            run(process)


def rejected(work):
    assembly = work / "bad-atomic.s"
    loops = (
        ".Lagain:\nlld $2,0($4)\ndaddu $3,$2,$5\nscd $3,8($4)\nbeqz $3,.Lagain\nnop",
        ".Lagain:\nlld $2,0($4)\ndaddiu $4,$4,8\nscd $2,0($4)\nbeqz $2,.Lagain\nnop",
        ".Lagain:\nlld $2,0($4)\ndaddu $5,$5,$2\nscd $5,0($4)\nbeqz $5,.Lagain\nnop",
        ".Lagain:\nlld $2,0($4)\nsd $2,0($5)\nscd $2,0($4)\nbeqz $2,.Lagain\nnop",
        ".Lagain:\nlld $2,0($4)\nscd $2,0($4)\nbeqz $2,.Lagain\ndaddiu $5,$5,1",
    )
    cases = [(body, "requires a guarded retry loop") for body in loops]
    cases += [("scd $2,0($4)\njr $ra\nnop", "has no verified load-linked"),
              ("sync 1", "unsupported MIPS instruction sync")]
    for body, expected in cases:
        assembly.write_text(f".text\n.set noreorder\n.globl test\ntest:\n{body}\njr $ra\nnop\n")
        proc = subprocess.run((TOOL, assembly, "--from", "mips64el", "--signature", "test=2", "--emit", "ir"),
                              capture_output=True, text=True)
        if proc.returncode == 0 or expected not in proc.stderr:
            raise AssertionError(proc.stderr)


def upstream(work):
    url = UPSTREAM.split("/llvm/test/", 1)[0] + "/llvm/test/CodeGen/Mips/atomic-min-max-64.ll"
    with urlopen(url, timeout=20) as response:
        data = response.read()
    if sha256(data).hexdigest() != "e274fe2e10f298f3eb093e20eadeab519f36e531a16750441d717c8c919aa916":
        raise AssertionError("unexpected LLVM MIPS atomic fixture hash")
    source = work / "atomic-min-max-64.ll"
    source.write_bytes(data)
    opts = tuple(arg for name in ("max", "min", "umax", "umin") for arg in ("--signature", f"test_{name}=2"))
    for arch in MIPS:
        asm = work / f"llvm-atomic-{arch}.s"
        clang(arch, "-Wno-override-module", "-O0", "-S", source, "-o", asm)
        harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
typedef __INT64_TYPE__ i64;
u64 test_max(u64,u64),test_min(u64,u64),test_umax(u64,u64),test_umin(u64,u64);
static u64 (*const operation[])(u64,u64)={test_max,test_min,test_umax,test_umin};
static int check(void){
    _Alignas(8) unsigned char bytes[8];
    for(unsigned op=0;op<4;op++) for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i],b=vectors[COUNT-1-i];
        for(unsigned j=0;j<8;j++) bytes[j]=(unsigned char)(a>>(8*(SOURCE_BIG?7-j:j)));
        int less=op<2?(i64)a<(i64)b:a<b;
        u64 result=less==(op%2==0)?b:a;
        if(operation[op]((__UINTPTR_TYPE__)bytes,b)!=a) return 1;
        for(unsigned j=0;j<8;j++) if(bytes[j]!=(unsigned char)(result>>(8*(SOURCE_BIG?7-j:j)))) return 2;
    }
    return 0;
}
"""
        executable(work, arch, asm.stem + "-original", harness, asm)
        for target in (*TARGETS, "armv7"):
            artifact = work / f"{asm.stem}-{target}.o"
            run(TOOL, asm, "--from", arch, *opts, "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, artifact.stem, harness, artifact)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM atomic min/max fixture")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-atomic-") as tmp:
        for arch in MIPS:
            for pic in (False, True):
                check_source(Path(tmp), arch, pic)
        rejected(Path(tmp))
        if opts.llvm_upstream:
            upstream(Path(tmp))
            print("Passed four pinned LLVM signed and unsigned atomic min/max functions per byte order on ten targets.")
    print("Passed 16 MIPS64 atomic functions, both byte orders and PIC modes, on ten targets.")
    print("Passed four x86-64 contention and publication tests and seven rejection checks.")
