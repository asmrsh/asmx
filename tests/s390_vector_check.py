"""Compare packed s390x vector code with original QEMU executions."""

from pathlib import Path
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from power_check import TARGETS


def compare(work, asm, declarations, harness, fma=False):
    original = work / f"{asm.stem}-original.o"
    clang("s390x", "-march=z15", "-c", asm, "-o", original)
    executable(work, "s390x", original.stem, harness, original)
    for target in TARGETS:
        artifact = work / f"{asm.stem}-{target}.o"
        x86_fma = fma and target == "x86_64"
        signatures = [part for declaration in declarations for part in ("--signature", declaration)]
        run(TOOL, asm, "--from", "s390x", "--source-march", "z15", *signatures, "--target", target,
            "--emit", "obj", "-o", artifact, *(("--march", "haswell") if x86_fma else ()))
        runner = ("qemu-x86_64", "-cpu", "max") if x86_fma else None
        executable(work, target, artifact.stem, harness, artifact, runner=runner)


def compiler(work):
    source = work / "packed.c"
    source.write_text("""
typedef unsigned char B __attribute__((vector_size(16)));
typedef unsigned W __attribute__((vector_size(16)));
typedef unsigned long long D __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
typedef double G __attribute__((vector_size(16)));
void words(W*o,const W*a,const W*b){*o=(*a+*b)^(*a<<5);}
void doubles(D*o,const D*a,const D*b){*o=(*a+*b)^(*a>>7);}
void products(W*o,const W*a,const W*b){*o=(*a**b)-*a;}
void mask(W*o,const W*a,const W*b){*o=*a>*b;}
void fused(F*o,const F*a,const F*b,const F*c){*o=*a**b+*c;}
void divd(G*o,const G*a,const G*b){*o=*a / *b;}
void shuffle(B*o,const B*a,const B*b){
    *o=__builtin_shufflevector(*a,*b,1,6,11,17,3,8,13,19,5,10,15,21,7,12,16,23);
}
void splat(W*o,unsigned n){*o=(W){n,n,n,n};}
void insert(W*o,const W*a,unsigned n){W v=*a;v[1]=n;*o=v;}
""")
    asm = work / "compiler.s"
    clang("s390x", "-march=z15", "-O2", "-ffp-contract=fast", "-S", source, "-o", asm)
    declarations = [f"{name}=void(u64,u64,u64)" for name in
                    ("words", "doubles", "products", "mask", "divd", "shuffle", "insert")]
    declarations += ["splat=void(u64,u64)", "fused=void(u64,u64,u64,u64)"]
    compare(work, asm, declarations, ENDIAN + """
void words(void*,const void*,const void*), doubles(void*,const void*,const void*);
void products(void*,const void*,const void*), mask(void*,const void*,const void*);
void fused(void*,const void*,const void*,const void*), divd(void*,const void*,const void*);
void shuffle(void*,const void*,const void*), splat(void*,u64), insert(void*,const void*,u64);
static int check(void) {
    _Alignas(16) unsigned char a[16], b[16], c[16], o[16];
    const unsigned char pattern[]={1,6,11,17,3,8,13,19,5,10,15,21,7,12,16,23};
    for (unsigned n=0;n<COUNT;n++) {
        for (unsigned i=0;i<2;i++) {
            put(a+8*i,8,vectors[(n+7*i)%COUNT]);
            put(b+8*i,8,vectors[(n+3+5*i)%COUNT]);
        }
        doubles(o,a,b);
        for (unsigned i=0;i<2;i++) {
            u64 x=get(a+8*i,8), y=get(b+8*i,8);
            if (get(o+8*i,8)!=((x+y)^(x>>7))) return 1;
        }
        words(o,a,b);
        for (unsigned i=0;i<4;i++) {
            unsigned x=get(a+4*i,4), y=get(b+4*i,4);
            if (get(o+4*i,4)!=((x+y)^(x<<5))) return 2;
        }
        products(o,a,b);
        for (unsigned i=0;i<4;i++) {
            unsigned x=get(a+4*i,4), y=get(b+4*i,4);
            if (get(o+4*i,4)!=x*y-x) return 3;
        }
        mask(o,a,b);
        for (unsigned i=0;i<4;i++)
            if (get(o+4*i,4)!=(get(a+4*i,4)>get(b+4*i,4)?0xffffffff:0)) return 4;
        shuffle(o,a,b);
        for (unsigned i=0;i<16;i++)
            if (o[i]!=(pattern[i]<16?a[pattern[i]]:b[pattern[i]-16])) return 5;
        splat(o,0x89abcdef);
        for (unsigned i=0;i<4;i++) if (get(o+4*i,4)!=0x89abcdef) return 6;
        insert(o,a,0x2468ace0);
        for (unsigned i=0;i<4;i++)
            if (get(o+4*i,4)!=(i==1?0x2468ace0:get(a+4*i,4))) return 7;
    }
    const float xs[]={0x1.0008p0f,3.5f,-2.0f,1.5f};
    const float ys[]={0x1.fffp-1f,-2.0f,5.25f,-0.5f};
    const float zs[]={-1.0f,2.0f,0.5f,6.0f};
    const float expected[]={-0x1p-26f,-5.0f,-10.0f,5.25f};
    for (unsigned i=0;i<4;i++) {
        put(a+4*i,4,fbits(xs[i])); put(b+4*i,4,fbits(ys[i])); put(c+4*i,4,fbits(zs[i]));
    }
    fused(o,a,b,c);
    for (unsigned i=0;i<4;i++) if (get(o+4*i,4)!=fbits(expected[i])) return 8;
    put(a,8,dbits(8.0)); put(a+8,8,dbits(-3.5));
    put(b,8,dbits(4.0)); put(b+8,8,dbits(2.0));
    divd(o,a,b);
    if (get(o,8)!=dbits(2.0) || get(o+8,8)!=dbits(-1.75)) return 9;
    return 0;
}
""", fma=True)


ENDIAN = """
static void put(unsigned char *out,unsigned width,u64 value) {
    for(unsigned i=0;i<width;i++) out[width-1-i]=(unsigned char)(value>>(8*i));
}
static u64 get(const unsigned char *in,unsigned width) {
    u64 value=0;
    for(unsigned i=0;i<width;i++) value=(value<<8)|in[i];
    return value;
}
static unsigned fbits(float x) { union {float f;unsigned i;} a={.f=x}; return a.i; }
static u64 dbits(double x) { union {double f;u64 i;} a={.f=x}; return a.i; }
"""


def explicit(work):
    asm = work / "explicit.s"
    asm.write_text("""
.text
.globl copy_pair
copy_pair:
    vlm %v16,%v17,0(%r3)
    vstm %v16,%v17,0(%r2)
    br %r14
.globl aliases
aliases:
    vl %v0,0(%r3)
    vlvgf %v0,%r4,1
    std %f0,0(%r2)
    vst %v0,8(%r2)
    br %r14
.globl compare_masks
compare_masks:
    vl %v0,0(%r2)
    vl %v1,0(%r3)
    vceq %v2,%v0,%v1,2,1
    je .Lall
    jl .Lmixed
    lghi %r2,3
    br %r14
.Lall:
    lghi %r2,0
    br %r14
.Lmixed:
    lghi %r2,1
    br %r14
.globl selection
selection:
    vlm %v24,%v25,0(%r3)
    vl %v26,0(%r4)
    vsel %v27,%v24,%v25,%v26
    vpdi %v27,%v25,%v27,5
    vst %v27,0(%r2)
    br %r14
.globl lane_shift
lane_shift:
    vlm %v16,%v17,0(%r3)
    vesrlv %v18,%v16,%v17,0
    vst %v18,0(%r2)
    br %r14
.globl dynamic_lane
dynamic_lane:
    vl %v24,0(%r3)
    vlvg %v24,%r5,2(%r4),2
    vst %v24,0(%r2)
    vlgv %r2,%v24,1(%r4),2
    br %r14
.globl stack_spill
stack_spill:
    aghi %r15,-16
    vl %v31,0(%r3)
    vst %v31,0(%r15)
    vl %v30,0(%r15)
    vst %v30,0(%r2)
    aghi %r15,16
    br %r14
""")
    compare(work, asm, ["copy_pair=void(u64,u64)", "aliases=void(u64,u64,u64)", "compare_masks=2",
                        "selection=void(u64,u64,u64)", "lane_shift=void(u64,u64)", "stack_spill=void(u64,u64)",
                        "dynamic_lane=4"],
            ENDIAN + """
void copy_pair(void*,const void*), aliases(void*,const void*,u64), selection(void*,const void*,const void*);
void lane_shift(void*,const void*), stack_spill(void*,const void*);
u64 compare_masks(const void*,const void*);
u64 dynamic_lane(void*,const void*,u64,u64);
static int check(void) {
    _Alignas(16) unsigned char p[32], o[32], m[16];
    for (unsigned i=0;i<32;i++) p[i]=(unsigned char)(i*19+31);
    for (unsigned i=0;i<16;i++) m[i]=(unsigned char)(i*7+11);
    copy_pair(o,p);
    for(unsigned i=0;i<32;i++) if(o[i]!=p[i]) return 1;
    aliases(o,p,0x12345678);
    if(get(o,4)!=get(p,4) || get(o+4,4)!=0x12345678 || get(o+8,8)!=get(o,8)
            || get(o+16,8)!=get(p+8,8)) return 2;
    if(compare_masks(p,p)!=0 || compare_masks(p,p+16)!=3) return 3;
    put(p+16,4,get(p,4));
    if(compare_masks(p,p+16)!=1) return 4;
    selection(o,p,m);
    for(unsigned i=0;i<8;i++) {
        if(o[i]!=p[24+i]) return 5;
        if(o[8+i]!=(unsigned char)((p[8+i]&m[8+i])|(p[24+i]&~m[8+i]))) return 6;
    }
    lane_shift(o,p);
    for(unsigned i=0;i<16;i++) if(o[i]!=(p[i]>>(p[i+16]&7))) return 7;
    for (unsigned i=0;i<8;i++) {
        if(dynamic_lane(o,p,i,0x13572468)!=get(p+4*((i+1)&3),4)) return 9;
        for(unsigned lane=0;lane<4;lane++)
            if(get(o+4*lane,4)!=(lane==((i+2)&3)?0x13572468:get(p+4*lane,4))) return 10;
    }
    stack_spill(o,p);
    for(unsigned i=0;i<16;i++) if(o[i]!=p[i]) return 8;
    return 0;
}
""")


def rejected(work):
    asm = work / "invalid.s"
    cases = (
        ("vl %v0,0(%r2)\nldgr %f0,%r3\nvst %v0,0(%r2)", "v0_tail"),
        ("vl %v16,0(%r2)\nvst %v17,0(%r2)", "v17"),
        ("vlvgf %v8,%r2,1", "modified callee-saved registers"),
    )
    for body, diagnostic in cases:
        asm.write_text(f".globl f\nf:\n{body}\nbr %r14\n")
        result = subprocess.run((TOOL, asm, "--from", "s390x", "--source-march", "z15",
                                 "--signature", "f=void(u64,u64)", "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-s390-vector-") as temp:
        work = Path(temp)
        compiler(work)
        explicit(work)
        rejected(work)
    print("Passed 12 s390x vector translations, original QEMU executions, and 3 rejection cases.")
