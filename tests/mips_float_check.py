"""Compare scalar MIPS64 floating-point translation with original execution."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from mips_check import MIPS, TARGETS, compare

SOURCE = """
typedef __UINT64_TYPE__ U;
typedef __INT64_TYPE__ I;
double mix(double a,I b,float c){return a*c+b;}
float pick(float a,float b){return a>=b ? a : b;}
double absdiff(double a,double b){return a<b ? b-a : a-b;}
float narrow(double a){return a;}
I truncate_double(double a){return (I)a;}
double load_store(double *p,double v){double x=*p;*p=v;return x;}
float after_eight(U a,U b,U c,U d,U e,U f,U g,U h,float x,double y){return x+y;}
extern double helper(double,float,U,U,U,U,U,U,float,double);
double forward(double a,float b,U x,float c,double d){return helper(a,b,1,2,3,4,5,x,c,d)+a+b;}
double callback(double (*fn)(float,double),float a,double b){return fn(a,b)+b;}
double root(double x){return __builtin_sqrt(x);}
static const float table[]={1.25f,7.5f,-9.0f};
float lookup(U i){return table[i];}
"""

SIGNATURES = dict(mix="f64(f64,u64,f32)", pick="f32(f32,f32)", absdiff="f64(f64,f64)", narrow="f32(f64)",
                  truncate_double="u64(f64)", load_store="f64(u64,f64)",
                  after_eight="f32(u64,u64,u64,u64,u64,u64,u64,u64,f32,f64)",
                  forward="f64(f64,f32,u64,f32,f64)", callback="f64(u64,f32,f64)",
                  root="f64(f64)", lookup="f32(u64)")
HELPER = "helper=f64(f64,f32,u64,u64,u64,u64,u64,u64,f32,f64)"

HARNESS = """
typedef __INT64_TYPE__ i64;
double mix(double,i64,float),absdiff(double,double),root(double);
float pick(float,float),narrow(double),lookup(u64);
i64 truncate_double(double);
double load_store(void*,double);
float after_eight(u64,u64,u64,u64,u64,u64,u64,u64,float,double);
double forward(double,float,u64,float,double);
double callback(double(*)(float,double),float,double);
double helper(double a,float b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,float i,double j) {
    return a+b+c+d+e+f+g+h+i+j;
}
static double cb(float a,double b){return a-b*2;}
static int check(void){
    static const double doubles[]={-23.0,-3.25,-0.0,0.0,0.25,7.75,22.0,127.75};
    for(unsigned i=0;i<8;i++){
        double x=doubles[i], y=doubles[7-i];
        float f=(float)x,g=(float)y;
        if(mix(x,-15,g)!=x*g-15 || pick(f,g)!=(f>=g ? f:g)) return 1;
        if(absdiff(x,y)!=(x<y ? y-x:x-y) || narrow(x)!=f || truncate_double(x)!=(i64)x) return 2;
        if(after_eight(0,1,2,3,4,5,6,7,f,y)!=(float)(f+y)) return 3;
        if(forward(x,g,27,f,y)!=helper(x,g,1,2,3,4,5,27,f,y)+x+g) return 4;
        if(callback(cb,f,y)!=cb(f,y)+y || root(x*x)!=(x<0?-x:x)) return 5;
    }
    if(lookup(0)!=1.25f || lookup(1)!=7.5f || lookup(2)!=-9.0f) return 6;
    union {double d;u64 u;} legacy_nan={.u=0x7ff4000000000000ULL};
    if(truncate_double(-0x1p70)!=__INT64_MAX__ || truncate_double(0x1p70)!=__INT64_MAX__
       || truncate_double(legacy_nan.d)!=__INT64_MAX__ || truncate_double(-0x1p63)!=(-__INT64_MAX__-1)) return 9;
    _Alignas(8) unsigned char field[8];
    union {double d; u64 u;} original={.d=-2.5}, updated={.d=5.0};
    for(unsigned i=0;i<8;i++) field[i]=(unsigned char)(original.u>>(8*(SOURCE_BIG?7-i:i)));
    if(load_store(field,5.0)!=original.d) return 7;
    for(unsigned i=0;i<8;i++) if(field[i]!=(unsigned char)(updated.u>>(8*(SOURCE_BIG?7-i:i)))) return 8;
    return 0;
}
"""


def check_source(work, arch, pic):
    mode = "pic" if pic else "absolute"
    source, assembly = work / "float.c", work / f"float-{arch}-{mode}.s"
    source.write_text(SOURCE)
    clang(arch, "-O2", "-ffp-contract=off", "-fno-math-errno", "-S", source, "-o", assembly, mips_pic=pic)
    lines = assembly.read_text().splitlines()
    entry = next(i for i, row in enumerate(lines) if row.startswith("callback:"))
    call = next(i for i, row in enumerate(lines[entry:], entry + 1) if re.match(r"\s*jalr\s+\$25", row))
    options = [arg for name, contract in SIGNATURES.items() for arg in ("--signature", f"{name}={contract}")]
    options += ["--extern", HELPER, "--indirect", f"{call}=f64(f32,f64)"]
    harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + HARNESS
    executable(work, arch, f"{assembly.stem}-original", harness, assembly, mips_pic=pic)
    for target in TARGETS:
        artifact = work / f"{assembly.stem}-to-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, mips_pic=pic and target in MIPS)


def check_instructions(work, arch):
    assembly = work / f"cop1-{arch}.s"
    assembly.write_text("""
.text
.set noreorder
.set nomacro
.globl maybe_load
maybe_load:
    c.olt.d $fcc3,$f12,$f13
    bc1tl $fcc3,.Lloaded
    ldc1 $f0,0($6)
    jr $ra
    mov.d $f0,$f13
.Lloaded:
    jr $ra
    nop
.globl sampled_cc
sampled_cc:
    c.olt.d $fcc3,$f12,$f13
    bc1t $fcc3,.Lsampled
    c.olt.d $fcc3,$f13,$f12
    jr $ra
    daddiu $2,$zero,3
.Lsampled:
    jr $ra
    daddiu $2,$zero,7
.globl to_word
to_word:
    trunc.w.d $f0,$f12
    jr $ra
    mfc1 $2,$f0
.globl round_modes
round_modes:
    round.w.d $f0,$f12
    floor.w.d $f1,$f12
    ceil.w.d $f2,$f12
    mfc1 $2,$f0
    mfc1 $3,$f1
    mfc1 $4,$f2
    dsll $2,$2,16
    dsll $3,$3,8
    daddu $2,$2,$3
    jr $ra
    daddu $2,$2,$4
.globl bit_halves
bit_halves:
    mtc1 $4,$f0
    mthc1 $5,$f0
    jr $ra
    dmfc1 $2,$f0
.globl indexed_copy
indexed_copy:
    lwxc1 $f0,$5($4)
    jr $ra
    swxc1 $f0,$6($4)
.globl accumulate
accumulate:
    jr $ra
    madd.d $f0,$f12,$f13,$f14
""")
    signatures = dict(maybe_load="f64(f64,f64,u64)", sampled_cc="u64(f64,f64)", to_word="u64(f64)",
                      round_modes="u64(f64)", bit_halves="u64(u64,u64)", indexed_copy="void(u64,u64,u64)",
                      accumulate="f64(f64,f64,f64)")
    options = tuple(arg for name, contract in signatures.items() for arg in ("--signature", f"{name}={contract}"))
    compare(work, arch, assembly, options, f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
typedef __INT64_TYPE__ i64;
double maybe_load(double,double,const void*);
double accumulate(double,double,double);
u64 sampled_cc(double,double),bit_halves(u64,u64);
i64 to_word(double),round_modes(double);
void indexed_copy(void*,u64,u64);
static int check(void){
    _Alignas(8) unsigned char field[16]={0};
    field[SOURCE_BIG?0:7]=0x40;
    field[SOURCE_BIG?1:6]=0x08;
    if(maybe_load(1.0,2.0,field)!=3.0 || maybe_load(5.0,2.0,(void*)0)!=2.0) return 1;
    if(sampled_cc(1.0,2.0)!=7 || sampled_cc(2.0,1.0)!=3) return 2;
    if(to_word(-2147483648.75)!=-2147483648LL || to_word(-2147483649.0)!=2147483647
       || to_word(2147483648.0)!=2147483647) return 3;
    if(round_modes(2.5)!=2*65536+2*256+3 || round_modes(-3.5)!=-4*65536-4*256-3
       || round_modes(1.5)!=2*65536+256+2 || round_modes(-0.0)!=0) return 4;
    if(bit_halves(0x12345678DEADBEEFULL,0x876543210BADCAFEULL)!=0x0BADCAFEDEADBEEFULL) return 5;
    field[0]=0x80;field[1]=0x01;field[2]=0x0f;field[3]=0x33;
    indexed_copy(field,0,12);
    for(unsigned i=0;i<4;i++) if(field[i]!=field[12+i]) return 6;
    if(accumulate(5.0,7.0,3.0)!=26.0 || accumulate(-1.0,1.0+0x1p-27,1.0-0x1p-27)!=0.0) return 7;
    return 0;
}
""")


def rejected(work):
    source = work / "invalid-fpr.s"
    for body, diagnostic in (
        ("mov.s $f0,$f12\njr $ra\ndmfc1 $2,$f0", "undefined register freg0_hi"),
        ("mthc1 $zero,$f24\njr $ra\naddiu $2,$zero,0", "modified callee-saved registers: freg24_lo"),
        ("bc1t .Ltake\nnop\n.Ltake:\njr $ra\naddiu $2,$zero,0", "undefined register fcc0"),
    ):
        source.write_text(f".text\n.set noreorder\n.globl test\ntest:\n{body}\n")
        result = subprocess.run((TOOL, source, "--from", "mips64el", "--signature", "test=u64(f32)", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


def upstream(work, arches=MIPS, targets=TARGETS):
    url = UPSTREAM.split("/llvm/test/", 1)[0] + "/llvm/test/CodeGen/Mips/llvm-ir/arith-fp.ll"
    with urlopen(url, timeout=20) as response:
        raw = response.read()
    if sha256(raw).hexdigest() != "9c02f1e3877abeaaad6d56104a17bfb538469cd427eb7182e6b17f7e06b06aa1":
        raise AssertionError("unexpected LLVM MIPS floating-point fixture hash")
    source = work / "arith-fp.ll"
    source.write_bytes(raw)
    options = tuple(arg for name in ("add_d", "sub_d", "mul_d", "div_d", "fneg")
                    for arg in ("--signature", f"{name}=f64(f64{',f64' if name != 'fneg' else ''})"))
    for arch in arches:
        assembly = work / f"arith-fp-{arch}.s"
        clang(arch, "-Wno-override-module", "-O2", "-S", source, "-o", assembly)
        compare(work, arch, assembly, options, """
double add_d(double,double),sub_d(double,double),mul_d(double,double),div_d(double,double),fneg(double);
static u64 bits(double d){union {double d;u64 u;} value={.d=d};return value.u;}
static int check(void){
    static const double inputs[]={-10.0,0.0,-0.0,1.25,7.5,-0.75,0x1p-60,0x1p30};
    for(unsigned i=0;i<8;i++) for(unsigned j=0;j<8;j++){
        double a=inputs[i],b=inputs[j];
        if(bits(add_d(a,b))!=bits(a+b) || bits(sub_d(a,b))!=bits(a-b)) return 1;
        if(bits(mul_d(a,b))!=bits(a*b) || (b!=0.0 && bits(div_d(a,b))!=bits(a/b))) return 2;
        if(bits(fneg(a))!=(bits(a)^(1ULL<<63))) return 3;
    }
    return 0;
}
""", targets)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM floating-point fixture")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-float-") as tmp:
        for arch in MIPS:
            for pic in (False, True):
                check_source(Path(tmp), arch, pic)
            check_instructions(Path(tmp), arch)
        rejected(Path(tmp))
        if options.llvm_upstream:
            upstream(Path(tmp))
            print("Passed five pinned LLVM MIPS floating-point functions per byte order on nine targets.")
    print("Passed 11 scalar floating-point functions, both byte orders and PIC modes, on nine targets.")
    print("Passed seven hand-written COP1 functions per byte order on nine targets and three rejection checks.")
