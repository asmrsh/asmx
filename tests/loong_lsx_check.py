"""Compare Clang-generated and hand-written LSX with translations on seven targets."""

import argparse
import hashlib
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, clang
from loong_float_check import compare

UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/LoongArch/")
FIXTURES = {
    "intrinsic-add.ll": "65d5a953bedb638ae8b8c844dcb5c47fc3f5768dfd0380ec7f715bd6d6ae7d4e",
    "intrinsic-sadd.ll": "1dce5e513341b09da8187cca5da1050789c4f34aa8a62633a2aefd787eaef815",
    "intrinsic-shuf.ll": "d9e1ce2b800dcbe3f3d82b7eda9d05d5d2bde75c95d7867b9290f646d14ead0e",
}


def compiler_module(work):
    source = work / "lsx.c"
    source.write_text("""
typedef int I __attribute__((vector_size(16)));
typedef unsigned char B __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
typedef __UINT64_TYPE__ U;
typedef unsigned W __attribute__((vector_size(16)));
void intvec(I *r,const I *a,const I *b) { I x=*a, y=*b; *r=((x+y)^y)*(x>>3); }
void fvec(F *r,const F *a,const F *b,const F *c) { *r=(*a)*(*b)+(*c); }
void cmp(I *r,const I *a,const I *b) { *r=*a<*b; }
void shuffle(B *r,const B *a,const B *b) {
    *r=__builtin_shufflevector(*a,*b,4,3,2,1,9,10,11,12,30,19,17,20,6,15,13,8);
}
U to_unsigned(double x) {return x;}
double from_unsigned(U x) {return x;}
void fill(I *r,int i) {*r=(I){i,i,i,i};}
void convert(F *r,const W *a) {*r=__builtin_convertvector(*a,F);}
""")
    asm = work / "compiler-lsx.s"
    clang("loongarch64", "-O2", "-mlsx", "-mno-lasx", "-S", source, "-o", asm)
    text = asm.read_text()
    for required in ("vshuf.b", "vinsgr2vr.d", "vftintrz.lu.d", "vfmadd.s", "vadd.w", "vffint.s.wu"):
        assert required in text, required
    options = ("--signature", "intvec=void(u64,u64,u64)", "--signature", "fvec=void(u64,u64,u64,u64)",
               "--signature", "cmp=void(u64,u64,u64)", "--signature", "shuffle=void(u64,u64,u64)",
               "--signature", "to_unsigned=u64(f64)", "--signature", "from_unsigned=f64(u64)",
               "--signature", "fill=void(u64,u64)", "--signature", "convert=void(u64,u64)")
    compare(work, asm, options, """
typedef unsigned char B;
void intvec(B*,const B*,const B*), fvec(B*,const B*,const B*,const B*),
     cmp(B*,const B*,const B*), shuffle(B*,const B*,const B*), fill(B*,u64), convert(B*,const B*);
u64 to_unsigned(double);
double from_unsigned(u64);
static void store(B *p,unsigned value) {
    for (unsigned i=0;i<4;i++) p[i]=(B)(value>>(8*i));
}
static unsigned load(const B *p) {
    return p[0]|(unsigned)p[1]<<8|(unsigned)p[2]<<16|(unsigned)p[3]<<24;
}
static unsigned bits(float x) { union {float f; unsigned u;} v={.f=x};return v.u; }
static int check(void) {
    _Alignas(16) B x[16],y[16],z[16],out[16];
    const int xs[]={8,-16,24,-32},ys[]={5,9,-2,-33};
    for (unsigned i=0;i<4;i++) { store(x+4*i,xs[i]); store(y+4*i,ys[i]); }
    intvec(out,x,y);
    for (unsigned i=0;i<4;i++) if (load(out+4*i)!=(unsigned)(((xs[i]+ys[i])^ys[i])*(xs[i]>>3))) return 1;
    cmp(out,x,y);
    for (unsigned i=0;i<4;i++) if (load(out+4*i)!=(xs[i]<ys[i] ? ~0u:0)) return 2;
    for (unsigned i=0;i<4;i++) {
        store(x+4*i,bits(i==0?0x1.002p0f:(float)i));
        store(y+4*i,bits(i==0?0x1.ffcp-1f:3.0f));
        store(z+4*i,bits(-1.0f));
    }
    fvec(out,x,y,z);
    if (load(out)!=bits(-0x1p-22f)) return 3;
    for (unsigned i=1;i<4;i++) if (load(out+4*i)!=bits(i*3.0f-1.0f)) return 4;
    for (unsigned i=0;i<16;i++) {x[i]=(B)i; y[i]=(B)(16+i);}
    shuffle(out,x,y);
    const B shuffled[]={4,3,2,1,9,10,11,12,30,19,17,20,6,15,13,8};
    for (unsigned i=0;i<16;i++) if (out[i]!=shuffled[i]) return 5;
    if (to_unsigned(0x1.001p63)!=0x8008000000000000ULL || to_unsigned(-1.0)!=0 ||
        to_unsigned(0x1p64)!=~0ULL || to_unsigned(__builtin_nan(""))!=0) return 6;
    if (from_unsigned(~0ULL)!=0x1p64 || from_unsigned(0x8008000000000000ULL)!=0x1.001p63) return 7;
    fill(out,0x89abcdef);
    for (unsigned i=0;i<4;i++) if (load(out+4*i)!=0x89abcdef) return 8;
    for (unsigned i=0;i<4;i++) store(x+4*i,0xffffffffu-i*0x101u);
    convert(out,x);
    for (unsigned i=0;i<4;i++) if (load(out+4*i)!=bits((float)(0xffffffffu-i*0x101u))) return 9;
    return 0;
}
""", fma=True)


def hand_module(work):
    asm = work / "hand-lsx.s"
    asm.write_text("""
.text
.globl lanes
lanes:
    vldi $vr0,0
    vinsgr2vr.w $vr0,$a0,0
    vinsgr2vr.w $vr0,$a1,1
    vshuf4i.w $vr1,$vr0,1
    vpickve2gr.w $a0,$vr1,0
    vpickve2gr.wu $a1,$vr1,1
    xor $a0,$a0,$a1
    ret
.globl mix
mix:
    vldx $vr0,$a1,$a3
    vld $vr1,$a2,0
    vilvl.h $vr2,$vr0,$vr1
    vpickod.h $vr3,$vr0,$vr1
    vldi $vr4,-2748
    vbitsel.v $vr5,$vr2,$vr3,$vr4
    vandn.v $vr5,$vr0,$vr5
    vnor.v $vr5,$vr5,$vr4
    vstx $vr5,$a0,$a3
    ret
.globl saturation
saturation:
    vld $vr0,$a1,0
    vld $vr1,$a2,0
    vsadd.bu $vr2,$vr0,$vr1
    vmin.bu $vr3,$vr0,$vr1
    vssub.bu $vr2,$vr2,$vr3
    vst $vr2,$a0,0
    ret
.globl replicate
replicate:
    vldrepl.d $vr0,$a1,8
    vstelm.d $vr0,$a0,8,1
    vldi $vr1,-1536
    vstelm.w $vr1,$a0,4,2
    ret
.globl fpr_alias
fpr_alias:
    vldi $vr0,1
    movgr2fr.d $fa0,$a0
    vpickve2gr.d $a0,$vr0,0
    vpickve2gr.d $a1,$vr0,1
    or $a0,$a0,$a1
    ret
""")
    opts = ("--signature", "lanes=2", "--signature", "mix=void(u64,u64,u64,u64)",
            "--signature", "saturation=void(u64,u64,u64)", "--signature", "replicate=void(u64,u64)",
            "--signature", "fpr_alias=1")
    compare(work, asm, opts, """
typedef unsigned char B;
u64 lanes(u64,u64), fpr_alias(u64);
void mix(B*,B*,B*,u64), saturation(B*,B*,B*), replicate(B*,B*);
static int check(void) {
    if (lanes(0x80000000,0xf0000000)!=0xffffffff70000000ULL) return 1;
    if (fpr_alias(0x123446688aacceeULL)!=0x0123456789abcdefULL) return 2;
    _Alignas(16) B x[32], y[16], out[32]={};
    for (unsigned i=0;i<32;i++) x[i]=(B)(i*7);
    for (unsigned i=0;i<16;i++) y[i]=(B)(i*3+200);
    mix(out,x,y,16);
    for (unsigned i=0;i<16;i++) {
        unsigned lane=i/2, byte=i%2;
        B a=lane%2?x[16+2*(lane/2)+byte]:y[2*(lane/2)+byte];
        B b=lane>=4?x[16+4*(lane%4)+2+byte]:y[4*lane+2+byte];
        B mask=i%2 ? 0x44:0;
        B selected=(a&~mask)|(b&mask);
        if (out[i] || out[16+i]!=(B)~((selected&~x[16+i])|mask)) return 3;
    }
    saturation(out,x,y);
    for (unsigned i=0;i<16;i++) {
        unsigned a=x[i], b=y[i], sum=a+b;
        if (out[i]!=(sum>255?255:sum)-(a<b?a:b)) return 4;
    }
    replicate(out,x);
    for (unsigned i=0;i<8;i++) if (out[8+i]!=x[8+i]) return 5;
    if (out[4] || out[5] || out[6] || out[7]!=0x40) return 6;
    return 0;
}
""")


def rejected(work):
    asm = work / "invalid-lsx.s"
    for body, error in (
        ("vinsgr2vr.d $vr0,$a0,0\nvffint.d.lu $vr0,$vr0\nvpickve2gr.d $a0,$vr0,1", "undefined register"),
        ("vpickve2gr.w $a0,$vr0,4", "lane index outside"),
        ("vldi $vr0,-256", "reserved LSX vldi"),
        ("vldi $vr24,0", "modified callee-saved"),
    ):
        asm.write_text(f".text\n.globl f\nf:\n{body}\nret\n")
        result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--signature", "f=1", "--emit", "ir"),
                                text=True, capture_output=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


def upstream(work, family="lsx", fixtures=FIXTURES):
    pieces = []
    options = []
    declarations = []
    calls = []
    align = 32 if family == "lasx" else 16
    for filename, digest in fixtures.items():
        with urlopen(f"{UPSTREAM}{family}/{filename}", timeout=20) as response:
            raw = response.read()
        if hashlib.sha256(raw).hexdigest() != digest:
            raise ValueError(f"LLVM {family.upper()} fixture hash mismatch for {filename}")
        ir = raw.decode()
        pieces.append(ir.replace("define ", "define internal "))
        for layout, count, width, name in re.findall(rf"^define (<(\d+) x i(\d+)>) @({family}_\w+)\(", ir, re.M):
            wrapper = "check_" + name
            arity = 3 if "shuf" in name else 2
            pointers = ", ".join(f"ptr %p{i}" for i in range(arity + 1))
            values = ", ".join(f"{layout} %v{i}" for i in range(arity))
            loads = "\n".join(f"  %v{i} = load {layout}, ptr %p{i+1}, align {align}" for i in range(arity))
            pieces.append(f"define void @{wrapper}({pointers}) {{\n{loads}\n"
                          f"  %r = call {layout} @{name}({values})\n"
                          f"  store {layout} %r, ptr %p0, align {align}\n  ret void\n}}\n")
            options.extend(("--signature", f"{wrapper}=void({','.join(['u64'] * (arity+1))})"))
            declarations.append(f"void {wrapper}({','.join(['B*'] * (arity+1))});")
            mode = 3 if arity == 3 else 2 if name.endswith("u") else 1 if "sadd" in name else 0
            if name.endswith("_q"):
                count, width = align // 16, 128
            invoke = f"{wrapper}(out,x,y{',z' if arity == 3 else ''});"
            calls.append(f"prepare(x,y,z,{width},{count},seed); {invoke} "
                         f"if (!verify(out,x,y,z,{width},{count},{mode})) return {len(calls)+1};")
    source, asm = work / f"llvm-{family}.ll", work / f"llvm-{family}.s"
    source.write_text("\n".join(pieces))
    mode_flags = ("-march=la664",) if align == 32 else ("-mlsx", "-mno-lasx")
    if align == 32:
        options += ["--source-march", "la664"]
    clang("loongarch64", "-O2", "-Wno-override-module", *mode_flags, "-S", source, "-o", asm)
    pattern = r"^\s+xv(?:add|sadd|shuf)\." if align == 32 else r"^\s+v(?:add|sadd|shuf)\."
    assert len(calls) == 17 and len(re.findall(pattern, asm.read_text(), re.M)) == len(calls)
    compare(work, asm, options, "typedef unsigned char B;\n" + "\n".join(declarations) + """
static void write(B *p,unsigned n,u64 x) {
    for (unsigned i=0;i<n;i++) p[i]=(B)(x>>(8*i));
}
static u64 read(const B *p,unsigned n) {
    u64 x=0;
    for (unsigned i=0;i<n;i++) x|=(u64)p[i]<<(8*i);
    return x;
}
static void prepare(B*x,B*y,B*z,unsigned width,unsigned count,unsigned seed) {
    if (width==128) {
        for (unsigned i=0;i<count;i++) {
            unsigned n=seed+i;
            write(x+16*i,8,n%2?~0ULL:n);
            write(y+16*i,8,n+1);
            write(x+16*i+8,8,99*n);
            write(y+16*i+8,8,~0ULL-n);
        }
        return;
    }
    u64 high=1ULL<<(width-1);
    for (unsigned i=0;i<count;i++) {
        unsigned lane=i+seed;
        write(x+i*(width/8),width/8,lane%2 ? high+lane : high-1-lane);
        write(y+i*(width/8),width/8,lane%3 ? ~0ULL-lane : high-1);
        write(z+i*(width/8),width/8,(lane*13+seed*9+32)^(lane<<11));
    }
}
static int verify(B*out,B*x,B*y,B*z,unsigned width,unsigned count,unsigned mode) {
    if (width==128) {
        for (unsigned i=0;i<count;i++) {
            unsigned off=16*i;
            u64 a=read(x+off,8), b=read(y+off,8), low=a+b;
            if (read(out+off,8)!=low || read(out+off+8,8)!=read(x+off+8,8)+read(y+off+8,8)+(low<a)) return 0;
        }
        return 1;
    }
    unsigned size=width/8;
    u64 top=1ULL<<(width-1), mask=top|(top-1);
    for (unsigned i=0;i<count;i++) {
        u64 a=read(x+i*size,size), b=read(y+i*size,size), expected;
        if (mode==3) {
            const B *control=width==8?z:x, *low=width==8?y:z, *high=width==8?x:y;
            unsigned half=128/width, first=i/half*half;
            unsigned index=read(control+i*size,size)&(2*half-1);
            expected=read((index<half?low:high)+(first+index%half)*size,size);
        } else if (mode==2) {
            expected=a>mask-b?mask:a+b;
        } else {
            expected=(a+b)&mask;
            if (mode==1 && !((a^b)&top) && ((expected^a)&top)) expected=(a&top)?top:top-1;
        }
        if (read(out+i*size,size)!=expected) return 0;
    }
    return 1;
}
static int check(void) {
    _Alignas(32) B x[32],y[32],z[32],out[32];
    for (unsigned seed=0;seed<17;seed++) {
""" + "\n".join(calls) + """
    }
    return 0;
}
""")
    print(f"Passed 17 pinned LLVM {family.upper()} functions on seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download and run the pinned LLVM LSX fixtures")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-lsx-") as temporary:
        work = Path(temporary)
        compiler_module(work)
        hand_module(work)
        rejected(work)
        if opts.llvm_upstream:
            upstream(work)
    print("Passed 13 LSX functions on seven targets and 4 rejection cases.")
