"""Execute compiler and hand-written LASX code before and after translation."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from loong_float_check import compare
from loong_lsx_check import upstream

FIXTURES = {
    "intrinsic-add.ll": "6fbe882277446f8c5713c8bec567d1835517b819798a4e3767a0ad08b05cbff8",
    "intrinsic-sadd.ll": "4a794ab8ea5ef50d4a33740b148d0f7e554ead405c927ffa387eb207ed422846",
    "intrinsic-shuf.ll": "3e6e15e03702c70036102b9d612555bf6ab9e07c5125693b34a1b08a6a2b50f8",
}

BYTE_IO = """
typedef unsigned char B;
static void put(B *p,unsigned n,u64 value) {
    for (unsigned i=0;i<n;i++) p[i]=(B)(value>>(8*i));
}
static u64 get(const B *p,unsigned n) {
    u64 value=0;
    for (unsigned i=0;i<n;i++) value|=(u64)p[i]<<(8*i);
    return value;
}
"""


def compiler_module(work):
    source = work / "lasx.c"
    source.write_text("""
typedef unsigned W __attribute__((vector_size(32)));
typedef float F __attribute__((vector_size(32)));
void vector_alu(W *d,const W *a,const W *b) {*d=((*a+*b)^*b)*(*a>>3);}
void vector_fma(F *d,const F *a,const F *b,const F *c) {*d=(*a)*(*b)+(*c);}
void shuffle(W *d,const W *a,const W *b) {*d=__builtin_shufflevector(*a,*b,8,0,3,2,15,5,6,9);}
void reverse(W *d,const W *a) {*d=__builtin_shufflevector(*a,*a,7,6,5,4,3,2,1,0);}
void broadcast(W *d,unsigned x) {*d=(W){x,x,x,x,x,x,x,x};}
void convert(F *d,const W *a) {*d=__builtin_convertvector(*a,F);}
extern void inspect(W *);
void private_spill(W *d,const W *a,const W *b) {
    W held=*a;
    inspect(d);
    *d=held+*b;
}
""")
    asm = work / "compiler-lasx.s"
    clang("loongarch64", "-march=la664", "-O2", "-S", source, "-o", asm)
    text = asm.read_text()
    for required in ("xvadd.w", "xvfmadd.s", "xvpermi.q", "xvpermi.d", "xvshuf4i.w", "xvreplgr2vr.w", "xvffint.s.wu"):
        assert required in text, required
    assert re.search(r"(?m)^\s*xvst\s+\$xr\d+,\s*\$sp,", text)
    options = ("--source-march", "la664", "--signature", "vector_alu=void(u64,u64,u64)",
               "--signature", "vector_fma=void(u64,u64,u64,u64)", "--signature", "shuffle=void(u64,u64,u64)",
               "--signature", "reverse=void(u64,u64)", "--signature", "broadcast=void(u64,u64)",
               "--signature", "private_spill=void(u64,u64,u64)", "--signature", "convert=void(u64,u64)",
               "--extern", "inspect=void(u64)")
    compare(work, asm, options, BYTE_IO + """
void vector_alu(B*,const B*,const B*), vector_fma(B*,const B*,const B*,const B*);
void shuffle(B*,const B*,const B*), reverse(B*,const B*), broadcast(B*,u64), convert(B*,const B*);
void private_spill(B*,const B*,const B*);
static volatile unsigned calls;
void inspect(B *p) { p[0]=0xff; calls++; }
static unsigned bits(float x) { union {float f; unsigned u;} v={.f=x}; return v.u; }
static int check(void) {
    _Alignas(32) B x[32],y[32],z[32],out[32];
    unsigned a[8],b[8];
    for (unsigned i=0;i<8;i++) {
        a[i]=0x89abcdefu+i*0xeeeef013u;
        b[i]=0x76543211u+i*0x11223345u;
        put(x+4*i,4,a[i]); put(y+4*i,4,b[i]);
    }
    vector_alu(out,x,y);
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=(((a[i]+b[i])^b[i])*(a[i]>>3))) return 1;
    shuffle(out,x,y);
    unsigned shuffled[]={b[0],a[0],a[3],a[2],b[7],a[5],a[6],b[1]};
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=shuffled[i]) return 2;
    reverse(out,x);
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=a[7-i]) return 3;
    broadcast(out,0xdefe6801);
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=0xdefe6801) return 4;
    private_spill(out,x,y);
    if (calls!=1) return 5;
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=a[i]+b[i]) return 6;
    convert(out,x);
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=bits((float)a[i])) return 7;
    for (unsigned i=0;i<8;i++) {
        put(x+4*i,4,bits(i%4==0?0x1.002p0f:(float)i));
        put(y+4*i,4,bits(i%4==0?0x1.ffcp-1f:3.0f));
        put(z+4*i,4,bits(-1.0f));
    }
    vector_fma(out,x,y,z);
    for (unsigned i=0;i<8;i++) if (get(out+4*i,4)!=bits(i%4==0?-0x1p-22f:i*3.0f-1.0f)) return 8;
    return 0;
}
""", fma=True)


def hand_module(work):
    asm = work / "hand-lasx.s"
    asm.write_text("""
.text
.globl dyn_perm
dyn_perm:
    xvldx $xr0,$a1,$a3
    xvld $xr1,$a2,0
    xvperm.w $xr1,$xr0,$xr1
    xvstx $xr1,$a0,$a3
    ret
.globl lane_shuffle
lane_shuffle:
    xvld $xr0,$a1,0
    xvld $xr1,$a2,0
    xvld $xr2,$a3,0
    xvshuf.b $xr0,$xr0,$xr1,$xr2
    xvbsll.v $xr0,$xr0,19
    xvst $xr0,$a0,0
    ret
.globl aliases
aliases:
    xvld $xr0,$a1,0
    vld $vr0,$a2,0
    vinsgr2vr.d $vr0,$a3,1
    movgr2fr.d $fa0,$a4
    xvst $xr0,$a0,0
    ret
.globl splat_parts
splat_parts:
    xvld $xr0,$a1,0
    xvrepl128vei.w $xr0,$xr0,2
    xvreplve0.q $xr1,$xr0
    xvpickve.w $xr2,$xr0,6
    xvinsve0.w $xr1,$xr2,5
    xvpickve.w $xr2,$xr1,5
    xvextrins.w $xr2,$xr0,32
    xvst $xr2,$a0,0
    ret
.globl reduce
reduce:
    xvld $xr0,$a0,0
    xvsetanyeqz.w $fcc0,$xr0
    bcnez $fcc0,.Lany
    xvsetnez.v $fcc1,$xr0
    movcf2gr $a0,$fcc1
    ret
.Lany:
    addi.d $a0,$zero,7
    ret
.globl carries
carries:
    xvld $xr0,$a1,0
    xvld $xr1,$a2,0
    xvadd.q $xr0,$xr0,$xr1
    xvst $xr0,$a0,0
    ret
""")
    options = ("--source-march", "la664", "--signature", "dyn_perm=void(u64,u64,u64,u64)",
               "--signature", "lane_shuffle=void(u64,u64,u64,u64)", "--signature", "aliases=void(u64,u64,u64,u64,u64)",
               "--signature", "splat_parts=void(u64,u64)", "--signature", "reduce=1",
               "--signature", "carries=void(u64,u64,u64)")
    compare(work, asm, options, BYTE_IO + """
void dyn_perm(B*,B*,B*,u64), lane_shuffle(B*,B*,B*,B*), aliases(B*,B*,B*,u64,u64),
     splat_parts(B*,B*), carries(B*,B*,B*);
u64 reduce(B*);
static int check(void) {
    _Alignas(32) B x[64],y[32],z[32],out[64]={0};
    for (unsigned i=0;i<64;i++) x[i]=(B)(i*7+5);
    for (unsigned i=0;i<8;i++) put(y+4*i,4,15-i*3);
    dyn_perm(out,x,y,32);
    for (unsigned i=0;i<8;i++) if (get(out+32+4*i,4)!=get(x+32+4*((15-i*3)&7),4)) return 1;
    for (unsigned i=0;i<32;i++) z[i]=(B)(i*13+9);
    lane_shuffle(out,x,y,z);
    for (unsigned i=0;i<32;i++) {
        B expected=0;
        if (i%16>=3) {
            unsigned from=z[i-3]&31;
            expected=(from<16?y:x)[(i&16)+(from&15)];
        }
        if (out[i]!=expected) return 2;
    }
    aliases(out,x,y,0x0011223344556677ULL,0xfedcba9876543210ULL);
    if (get(out,8)!=0xfedcba9876543210ULL || get(out+8,8)!=0x0011223344556677ULL) return 3;
    for (unsigned i=16;i<32;i++) if (out[i]!=x[i]) return 4;
    splat_parts(out,x);
    for (unsigned i=0;i<8;i++) {
        u64 expected=i==0 || i==6?get(x+24,4):i==2?get(x+8,4):0;
        if (get(out+i*4,4)!=expected) return 5;
    }
    if (reduce(x)!=1) return 6;
    put(x+20,4,0);
    if (reduce(x)!=7) return 7;
    for (unsigned i=0;i<4;i++) {put(x+8*i,8,i%2?2+i:~0ULL);put(y+8*i,8,i+1);}
    carries(out,x,y);
    if (get(out,8)!=0 || get(out+8,8)!=6 || get(out+16,8)!=2 || get(out+24,8)!=10) return 8;
    return 0;
}
""")


def rejected(work):
    asm = work / "invalid-lasx.s"
    for body, expected in (
        ("vldi $vr0,1\nxvpickve2gr.d $a0,$xr0,3", "undefined register"),
        ("xvpickve2gr.d $a0,$xr0,4", "lane index outside"),
        ("xvldi $xr24,0", "modified callee-saved"),
    ):
        asm.write_text(f".text\n.globl f\nf:\n{body}\nret\n")
        result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--signature", "f=1",
                                 "--source-march", "la664", "--emit", "ir"), text=True, capture_output=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


def upper_preservation(work):
    # QEMU zeroes the upper half for these LSX ALU instructions. The published
    # hardware behavior preserves it. Check the translated code against that rule.
    asm = work / "upper-preservation.s"
    asm.write_text("""
.text
.globl upper
upper:
    xvldi $xr0,1
    vldi $vr0,0
    vadd.d $vr0,$vr0,$vr0
    vshuf4i.w $vr0,$vr0,27
    xvpickve2gr.d $a0,$xr0,3
    ret
""")
    for target in ("x86_64", "aarch64", "loongarch64"):
        artifact = work / f"preservation-{target}.o"
        run(TOOL, asm, "--from", "loongarch64", "--source-march", "la664", "--signature", "upper=0",
            "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, """
u64 upper(void);
static int check(void) { return upper()!=0x0101010101010101ULL; }
""", artifact)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download and run the pinned LLVM LASX fixtures")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-lasx-") as temporary:
        work = Path(temporary)
        compiler_module(work)
        hand_module(work)
        rejected(work)
        upper_preservation(work)
        if options.llvm_upstream:
            upstream(work, "lasx", FIXTURES)
    print("Passed 13 LASX functions across seven targets, 3 rejection checks, and the upper-half preservation check.")
