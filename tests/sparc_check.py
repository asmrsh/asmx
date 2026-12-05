"""Compare SPARC V9 source execution with cross-architecture translation."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from check import ROOT, TOOL, clang, executable, run
from power_s390_muldiv_check import llvm_source


SPARC = "sparcv9"
TARGETS = ("x86_64", "aarch64", "riscv64", "mips64", "mips64el", "s390x", "powerpc64", "powerpc64le",
           "loongarch64", "i386", "armv7", SPARC)
COMPILER = """
typedef unsigned long U;
typedef unsigned W;
extern U ext(U,U,U,U,U,U,U,U);
U mix(U a,U b){ return (a*b) ^ (a+b); }
U find(const U *p,U n,U v){ for(U i=0;i<n;i++) if(p[i]>=v) return i; return n; }
U index_word(const U *p,U n){return p[n];}
U quotient(U a,U b){return a/b;}
U mod(U a,U b){return a%b;}
U select_word(U a,U b){return a>b?a:b;}
W select32(W a,W b){return a>b?a:b;}
U eight(U a,U b,U c,U d,U e,U f,U g,U h){return a+g*h;}
U invoke(U a,U b) {
    volatile U k=a+b;
    return ext(k,b,a,b,a,b,k+1,k+2)+k;
}
U callback(U (*fn)(U),U n){return fn(n)+1;}
"""
HARNESS = """
typedef __UINT32_TYPE__ W;
u64 mix(u64,u64),find(const void*,u64,u64),index_word(const void*,u64);
u64 quotient(u64,u64),mod(u64,u64),select_word(u64,u64);
W select32(W,W);
u64 eight(u64,u64,u64,u64,u64,u64,u64,u64),invoke(u64,u64),callback(u64 (*)(u64),u64);
u64 ext(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h){return (a*b+c*d)^(e*f+g*h);}
u64 square(u64 n) {return n*n;}
static u64 reference_quotient(u64 a, u64 b) {
    u64 q=0;
    for (int bit=63;bit>=0;--bit) {
        if (b<=(a>>bit)) {a-=b<<bit; q|=1ULL<<bit;}
    }
    return q;
}
static int check(void) {
    _Alignas(8) unsigned char memory[32]={0,0,0,0,0,0,0,12, 0,0,0,0,0,1,2,3,
                                          128,0,0,0,0,0,0,5, 255,0,0,0,0,0,0,0};
    if(find(memory,0,1)!=0 || find(memory,4,70000)!=2 || find(memory,4,~(u64)0)!=4) return 1;
    if(index_word(memory,0)!=12 || index_word(memory,1)!=0x10203 || index_word(memory,2)!=0x8000000000000005ULL)
        return 2;
    for(unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[(i+5)%COUNT]|1, k=a+b;
        u64 q=reference_quotient(a,b);
        if(mix(a,b)!=((a*b)^(a+b)) || quotient(a,b)!=q || mod(a,b)!=a-q*b) return 3;
        if(select_word(a,b)!=(a>b?a:b) || select32(a,b)!=((W)a>(W)b?(W)a:(W)b)) return 4;
        if(eight(a,1,2,3,4,5,b,13)!=a+b*13 || invoke(a,b)!=ext(k,b,a,b,a,b,k+1,k+2)+k) return 5;
        if(callback(square,a)!=a*a+1) return 6;
    }
    return 0;
}
"""

SIGNATURES = {
    "mix": "2", "find": "u64(ptr,u64,u64)", "index_word": "u64(ptr,u64)",
    "quotient": "2", "mod": "2", "select_word": "2", "select32": "u32(u32,u32)",
    "eight": "8", "invoke": "2", "callback": "u64(ptr,u64)",
}


def translate(work, asm, signatures, harness, extra=(), targets=TARGETS, target_artifacts=None, original=None,
              target_cpus=None):
    executable(work, SPARC, asm.stem + "-original", harness, original or asm)
    options = tuple(arg for name, signature in signatures.items() for arg in ("--signature", f"{name}={signature}"))
    for target in targets:
        obj = work / f"{asm.stem}-{target}.o"
        cpu = ("--march", target_cpus[target]) if target_cpus and target in target_cpus else ()
        run(TOOL, asm, "--from", SPARC, *options, *extra, "--target", target, *cpu, "--emit", "obj", "-o", obj)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target == "armv7" else None
        artifacts = target_artifacts.get(target, ()) if target_artifacts else ()
        executable(work, target, obj.stem, harness, obj, *artifacts, runner=runner)


def compiler(work, level):
    c = work / f"sparc-clang-{level}.c"
    asm = c.with_suffix(".s")
    c.write_text(COMPILER)
    clang(SPARC, f"-{level}", "-S", c, "-o", asm)
    def declarations(assembly):
        [line] = [i for i, text in enumerate(assembly.read_text().splitlines(), 1) if re.match(r"\s*call\s+%", text)]
        return "--extern", "ext=8", "--indirect", f"{line}=1"

    translate(work, asm, SIGNATURES, HARNESS, declarations(asm))
    if level == "O2":
        emitted = asm.with_stem(asm.stem + "-roundtrip")
        options = [arg for name, signature in SIGNATURES.items() for arg in ("--signature", f"{name}={signature}")]
        run(TOOL, asm, "--from", SPARC, *options, *declarations(asm), "--target", SPARC, "-o", emitted)
        translate(work, emitted, SIGNATURES, HARNESS, declarations(emitted), targets=("x86_64", "aarch64", SPARC))


def handwritten(work):
    asm = work / "sparc-delay.s"
    asm.write_text("""
.text
.globl sampled
sampled:
    cmp %o0,%o1
    be %xcc,.Lequal
    cmp %o0,%o0
    retl
    mov 2,%o0
.Lequal:
    retl
    mov 3,%o0
.globl annulled
annulled:
    brnz,a,pt %o0,.Ltaken
    mov 5,%o0
    retl
    nop
.Ltaken:
    retl
    nop
.globl width
width:
    cmp %o0,%o1
    mov 0,%o0
    move %icc,1,%o0
    move %xcc,2,%o0
    retl
    nop
.globl signed_flags
signed_flags:
    addcc %o0,%o1,%g0
    mov 0,%o0
    movvs %icc,1,%o0
    movvs %xcc,2,%o0
    retl
    nop
.globl carried
carried:
    addcc %o0,%o1,%g0
    mov 0,%o0
    movcs %icc,1,%o0
    movcs %xcc,2,%o0
    retl
    nop
""")
    translate(work, asm, {"sampled": "2", "annulled": "1", "width": "2", "signed_flags": "2", "carried": "2"}, """
u64 sampled(u64,u64),annulled(u64),width(u64,u64),signed_flags(u64,u64),carried(u64,u64);
static int check(void){
    return sampled(5,6)!=2 || sampled(7,7)!=3 || annulled(0)!=0 || annulled(4)!=5
        || width(0x100000013ULL,19)!=1 || width(4,5)!=0 || width(7,7)!=2
        || signed_flags(0x7fffffff,1)!=1 || signed_flags(0x7fffffffffffffffULL,1)!=2
        || carried(0xffffffff,1)!=1 || carried(~(u64)0,1)!=2 || carried(3,4)!=0;
}
""")


def round_trip(work):
    asm = work / "sparc-portable.s"
    run(TOOL, ROOT / "examples/mix.pa", "--target", SPARC, "-o", asm)
    translate(work, asm, {"mix": "2"}, """
u64 mix(u64,u64);
static int check(void){
    for(unsigned i=0;i<COUNT;i++) if(mix(vectors[i],77)!=((vectors[i]*77)^vectors[i])) return 1;
    return 0;
}
""")


def rejects(work):
    asm = work / "sparc-rejected.s"
    for body, reason in (
        ("call ext\nnop\nretl\nnop", "owned register window"),
        ("save %sp,-128,%sp\nretl\nnop", "does not match the register window"),
        ("save %sp,-176,%sp\nret\nnop", "requires a supported restore"),
        ("retl\n.Lslot:\nnop", "explicit delay instruction"),
        ("retl\n.p2align 4\nnop", "explicit delay instruction"),
        ("save %sp,-176,%sp\nldx [%sp+2047],%i0\nret\nrestore", "register-window spill area"),
        ("save %sp,-128,%sp\ncall ext\nnop\nret\nrestore", "exceed the private frame"),
    ):
        asm.write_text(".text\n.globl bad\nbad:\n" + body + "\n")
        result = subprocess.run((TOOL, asm, "--from", SPARC, "--signature", "bad=0", "--extern", "ext=0",
                                 "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or reason not in result.stderr:
            raise AssertionError(result.stderr)


def llvm_abi_function(name):
    source = llvm_source("SPARC/64abi.ll", "fbad227bc2e21d993785b68771a540b11bfc0d34c780fa781be94166ee3b74d9")
    kernel = re.search(rf"^define [^\n]+ @{name}\(.*?^}}", source, re.MULTILINE | re.DOTALL)
    if not kernel:
        raise ValueError(f"missing LLVM SPARC V9 function {name}")
    return kernel[0]


def upstream(work):
    fixture = work / "sparc-llvm-intarg.ll"
    kernel = llvm_abi_function("intarg")
    # Keep the LLVM argument locations and let the harness observe the seventh
    # argument independently of the final pointer store.
    source = kernel.replace("  store volatile i32 %a6, ptr %p32",
                            "  %seventh = getelementptr i8, ptr %a4, i64 8\n"
                            "  store volatile i32 %a6, ptr %seventh")
    if source == kernel:
        raise ValueError("missing seventh argument store in LLVM fixture")
    fixture.write_text(source + "\n")
    asm = fixture.with_suffix(".s")
    clang(SPARC, "-O2", "-Wno-override-module", "-S", fixture, "-o", asm)
    translate(work, asm, {"intarg": "void(u64,u64,u64,u64,ptr,u64,u32,ptr)"}, """
typedef __UINT32_TYPE__ W;
void intarg(u64,u64,u64,u64,void*,u64,W,void*);
static int check(void) {
    static _Alignas(8) unsigned char out[16], other[8];
    intarg(0x51,0x42,0x9876,0x01020304,out,0x7744,0x81234567U,other);
    u64 pointer = 0;
    for (unsigned i=0;i<8;i++) pointer=(pointer<<8)|out[i];
    return pointer!=(__UINTPTR_TYPE__)other || out[8]!=0x81 || out[9]!=0x23 || out[10]!=0x45 || out[11]!=0x67;
}
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run an integer ABI fixture from LLVM")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-sparc-") as directory:
        work = Path(directory)
        compiler(work, "O2")
        compiler(work, "O0")
        handwritten(work)
        round_trip(work)
        rejects(work)
        print(f"Passed Clang, hand-written and portable SPARC code across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
            print("Passed the LLVM SPARC V9 integer ABI fixture.")
