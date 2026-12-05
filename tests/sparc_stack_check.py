"""Compare SPARC V9 dynamic stack objects with cross-architecture execution."""

import argparse
from pathlib import Path
import resource
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from power_s390_muldiv_check import llvm_source
from sparc_check import SPARC, TARGETS, translate


SOURCE = """
typedef unsigned long U;
extern U use(volatile unsigned char *,U);
extern U many(U,U,U,U,U,U,U,U);
extern U seven(U,U,U,U,U,U,U);
U simple(U n,U x){
    volatile unsigned char *p=__builtin_alloca(n+1);
    p[0]=x; p[n]=(unsigned char)(x^5);
    U result=use(p,n);
    return result+p[0]+p[n];
}
U scopes(U n,U x){
    U out=x;
    for(U i=0;i<3;i++){
        volatile unsigned char a[n+i+1];
        a[0]=(unsigned char)(out+1);
        a[n]=(unsigned char)i;
        out=use(a,n)+out;
    }
    return out;
}
U calls(U n,U x){
    volatile unsigned char a[n+1];
    a[n]=(unsigned char)x;
    U k=many(x,n,2,3,4,5,x+9,n+7);
    U last=a[n];
    return k+last+use(a+n,0);
}
U aligned(U n,U x){
    volatile unsigned char *p=__builtin_alloca_with_align(n+1,512);
    p[0]=(unsigned char)x; p[n]=(unsigned char)(x+3);
    return use(p,n)+((U)p&63);
}
U nested(U n,U x){
    volatile unsigned char outside[n+1];
    outside[0]=(unsigned char)x; outside[n]=(unsigned char)(x+1);
    U observed;
    {
        volatile unsigned char inside[n+2];
        inside[0]=(unsigned char)(x+2); inside[n+1]=(unsigned char)(x+3);
        observed=use(inside,n+1)+use(outside,n);
    }
    return observed+outside[0]+outside[n];
}
U conditional(U n,U x,volatile unsigned char *p){
    if(n&1) p=__builtin_alloca(n+1);
    p[0]=(unsigned char)x; p[n]=(unsigned char)(x+7);
    return use(p,n);
}
U leaf(U n,U x){
    volatile unsigned char a[n+1];
    a[0]=(unsigned char)x;
    a[n]=(unsigned char)(x+4);
    return a[0]+a[n];
}
U odd_count(U n,U x){
    volatile unsigned char a[n+1];
    a[0]=(unsigned char)x; a[n]=(unsigned char)(x+5);
    return seven(x,n,2,3,4,5,x+9)+a[0]+a[n];
}
U repeated(U n,U rounds){
    U total=0;
    for(U i=0;i<rounds;i++){
        volatile unsigned char a[n+1];
        a[0]=13; a[n]=17;
        total+=use(a,n);
    }
    return total;
}
"""
SIGNATURES = dict(simple="2", scopes="2", calls="2", aligned="2", nested="2", conditional="u64(u64,u64,ptr)",
                  leaf="2", odd_count="2", repeated="2")
EXTERNALS = ("--extern", "use=u64(ptr,u64)", "--extern", "many=8", "--extern", "seven=7")
HARNESS = """
typedef unsigned char B;
u64 simple(u64,u64),scopes(u64,u64),calls(u64,u64),aligned(u64,u64),nested(u64,u64);
u64 conditional(u64,u64,void*),leaf(u64,u64),odd_count(u64,u64),repeated(u64,u64);
static u64 expected_use(u64 n,B a,B b) { return n+3*a+5*b; }
u64 use(volatile B *p,u64 n){
    B first=p[0], last=p[n];
    p[0]=(B)(first^19);
    return expected_use(n,first,last);
}
u64 many(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h){
    return (a^b)+(c+d)*(e+f)+g*7+h*11;
}
u64 seven(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g) {
    return a+b+c+d+e+f+g*13;
}
static int check(void){
    static B shared[8194];
    const unsigned sizes[]={0,1,2,15,16,17,31,32,127,512,4095,8193};
    for(unsigned nidx=0;nidx<sizeof(sizes)/sizeof(*sizes);nidx++){
        u64 n=sizes[nidx];
        for(unsigned i=0;i<COUNT;i++){
            u64 x=vectors[i];
            B first=n?(B)x:(B)(x^5), last=(B)(x^5);
            if(simple(n,x)!=expected_use(n,first,last)+(B)(first^19)+(n?last:(B)(first^19))) return 1;
            u64 expected=x;
            for(unsigned j=0;j<3;j++) expected+=expected_use(n,n?(B)(expected+1):(B)j,(B)j);
            if(scopes(n,x)!=expected) return 2;
            if(calls(n,x)!=many(x,n,2,3,4,5,x+9,n+7)+(B)x+expected_use(0,(B)x,(B)x)) return 3;
            if(aligned(n,x)!=expected_use(n,n?(B)x:(B)(x+3),(B)(x+3))) return 4;
            B a=n?(B)x:(B)(x+1), b=(B)(x+1);
            expected=expected_use(n+1,(B)(x+2),(B)(x+3))+expected_use(n,a,b)
                     +(B)(a^19)+(n?b:(B)(a^19));
            if(nested(n,x)!=expected) return 5;
            shared[0]=0x45;
            if(conditional(n,x,shared)!=expected_use(n,n?(B)x:(B)(x+7),(B)(x+7))) return 6;
            if(shared[0]!=(n&1?0x45:(B)((n?x:x+7)^19))) return 7;
            if(leaf(n,x)!=(u64)(n?(B)x:(B)(x+4))+(B)(x+4)) return 8;
            if(odd_count(n,x)!=seven(x,n,2,3,4,5,x+9)+(n?(B)x:(B)(x+5))+(B)(x+5)) return 9;
        }
    }
    return repeated(16383,1024)!=1024*(16383+3*13+5*17);
}
"""
FIXTURES = {
    "alloca-align.ll": "0eb8edfd2567336023a2f50cbd6e4cdc8afbe0e80d0253633a08e2aec667d8b8",
    "2013-05-17-CallFrame.ll": "333032443722ae5a8baeeb394e4540ce8afabfc34d4bfc3b979a813a6a421fc3",
}


def compiler(work, gcc=None):
    source = work / ("gcc-stack.c" if gcc else "stack.c")
    source.write_text(SOURCE)
    options = ["--from", SPARC, *EXTERNALS]
    options += [part for name, sig in SIGNATURES.items() for part in ("--signature", f"{name}={sig}")]
    for opt in ("-O0", "-O2"):
        asm = source.with_stem(source.stem + f"-{opt[1:]}").with_suffix(".s")
        flags = ("-fno-stack-protector", opt, "-S", source, "-o", asm)
        if gcc:
            run(gcc, *flags)
        else:
            clang(SPARC, *flags)
        translate(work, asm, SIGNATURES, HARNESS, EXTERNALS)
        if opt == "-O0":
            ir = subprocess.check_output([TOOL, asm, *options, "--emit", "ir"], text=True)
            markers = ("alloca i8, i64", "@llvm.stacksave.p0", "@llvm.stackrestore.p0")
            if not gcc:
                markers += ("align 64",)
            for marker in markers:
                if marker not in ir:
                    raise ValueError(f"missing dynamic stack operation {marker}")
        elif not gcc:
            roundtrip = asm.with_stem("roundtrip")
            run(TOOL, asm, *options, "--target", SPARC, "--emit", "asm", "-o", roundtrip)
            translate(work, roundtrip, SIGNATURES, HARNESS, EXTERNALS, targets=("x86_64", SPARC))


def upstream(work, arch=SPARC, execute=translate):
    for filename, digest in FIXTURES.items():
        source = work / filename
        source.write_text(llvm_source(f"SPARC/{filename}", digest))
        asm = source.with_suffix(".s")
        clang(arch, "-Wno-override-module", "-S", source, "-o", asm)
        if filename == "alloca-align.ll":
            signatures = {name: "void(u32)" for name in
                          ("variable_alloca_with_overalignment", "variable_alloca_with_overalignment_2")}
            signature = "void(ptr,ptr)"
            harness = """
void variable_alloca_with_overalignment(unsigned),variable_alloca_with_overalignment_2(unsigned);
static unsigned failed, size;
void foo(unsigned char *first,unsigned char *second){
    unsigned char *aligned=first?first:second;
    if((__UINTPTR_TYPE__)aligned&63) failed=1;
    for(unsigned i=0;i<size;i++) ((volatile unsigned char*)second)[i]=(unsigned char)i;
    if(first) ((volatile unsigned char*)first)[3]=71;
}
static int check(void){
    for(size=1;size<=256;size+=15){
        variable_alloca_with_overalignment(size);
        variable_alloca_with_overalignment_2(size);
    }
    return failed;
}
"""
        else:
            signatures = {"variable_alloca_with_adj_call_stack": "void(u32)"}
            signature = "void(" + ",".join(["ptr"]*10) + ")"
            harness = """
void variable_alloca_with_adj_call_stack(unsigned);
static unsigned failed, size;
void foo(volatile unsigned char *a,void *b,void *c,void *d,void *e,void *f,void *g,void *h,void *i,void *j){
    if(a!=b||a!=c||a!=d||a!=e||a!=f||a!=g||a!=h||a!=i||a!=j) failed=1;
    for(unsigned k=0;k<size;k++) a[k]=(unsigned char)k;
}
static int check(void){
    for(size=1;size<512;size+=13) variable_alloca_with_adj_call_stack(size);
    return failed;
}
"""
        execute(work, asm, signatures, harness, ("--extern", f"foo={signature}"))


def rejected(work):
    path = work / "bad.s"
    body = """
.text
.globl odd
odd:
    save %sp,-176,%sp
    mov %sp,%i2
    and %i0,-16,%i0
    sub %sp,%i0,%i1
    add %i1,2175,%o0
    mov %i1,%sp
    {change}
    ret
    restore
"""
    for edit, message in (
        ("mov %i0,%sp", "requires one live saved SP"),
        ("or %i2,1,%i2", "saved SP used as ordinary data"),
        ("mov %sp,%i3\n    mov %i2,%sp\n    mov %i3,%sp", "requires one live saved SP"),
        ("stx %i2,[%fp+2039]\n    ld [%fp+2039],%i0", "partial read of a saved SP"),
        ("stx %i2,[%fp+2039]\n    stb %g0,[%fp+2039]\n    ldx [%fp+2039],%i3\n    mov %i3,%sp",
         "requires one live saved SP"),
        ("ldx [%sp+2191],%i0", "escapes the outgoing area"),
        ("call helper\n    nop", "call area overlaps a dynamic allocation"),
    ):
        path.write_text(body.format(change=edit))
        result = subprocess.run([TOOL, path, "--from", SPARC, "--signature", "odd=void(u64)",
                                 "--extern", "helper=void()", "--emit", "ir"], capture_output=True, text=True)
        if result.returncode == 0 or message not in result.stderr:
            raise ValueError(f"expected {message!r}, got {result.stderr.strip()!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true")
    parser.add_argument("--gcc", help="optional SPARC64 GNU compiler for the direct SP allocation layout")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-stack-") as directory:
        work = Path(directory)
        compiler(work)
        if args.gcc:
            compiler(work, args.gcc)
        rejected(work)
        if args.llvm_upstream:
            upstream(work)
    print("SPARC V9 dynamic stack execution passed on " + ", ".join(TARGETS))


if __name__ == "__main__":
    main()
