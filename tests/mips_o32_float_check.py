"""Compare MIPS O32 floating-point ABI variants with their translations."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from mips_o32_check import ARCHES, DESTINATIONS
from mips_float_check import upstream


SOURCE = """
typedef double (*callback_t)(float,double,int,float,float);
extern double provider(double,float,int,double,float);
double mixed(double a,float b,int c,double d,float e) {
    return provider(a,b,c,d,e)+a+b+d+e;
}
double register_words(int x,double a,float b) { return x+a+b; }
float after_int(float a,int b,float c) { return a+b+c; }
double leading(float a,double b,double c) { return a+b+c; }
float ordered(float a,float b) { return a<b ? b-a : a+b; }
int convert(double a) { return (int)a; }
double exchange(double *p, double x) {
    double old=*p;
    *p=x;
    return old;
}
double invoke(callback_t callback,float a,double b,int c,float d,float e) {
    return callback(a,b,c,d,e)+b;
}
"""

BODY = """
typedef double (*callback_t)(float,double,int,float,float);
double mixed(double,float,int,double,float),register_words(int,double,float);
double leading(float,double,double),invoke(callback_t,float,double,int,float,float);
float after_int(float,int,float),ordered(float,float);
int convert(double);
double exchange(double*,double);
double provider(double a,float b,int c,double d,float e){return a-b+c-d+e;}
static double callback(float a,double b,int c,float d,float e){return a-b+c-d+e;}
static int check(void){
    for (int i=-8;i<=8;i++){
        double a=0.125*i, d=0.375*i;
        float b=0.5f*i, e=0.25f*i;
        if(mixed(a,b,i,d,e)!=2*a+i+2*e) return 1;
        if(register_words(i,a,b)!=i+a+b || after_int(b,i,e)!=b+i+e) return 2;
        if(leading(e,a,d)!=e+a+d || invoke(callback,b,a,i,e,b)!=2*b+i-e) return 3;
        if(ordered(b,e)!=(b<e?e-b:b+e) || convert(a-4.5)!=(int)(a-4.5)) return 4;
    }
    _Alignas(8) unsigned char bytes[8];
    union { double f; u64 bits; } before={.f=-7.25}, after={.f=1.125};
    for(unsigned i=0;i<8;i++) bytes[i]=(unsigned char)(before.bits>>(8*(BIG?7-i:i)));
    if (exchange((double*)bytes,after.f)!=before.f) return 5;
    for(unsigned i=0;i<8;i++) if(bytes[i]!=(unsigned char)(after.bits>>(8*(BIG?7-i:i)))) return 6;
    return 0;
}
"""

SIGNATURES = (
    "mixed=f64(f64,f32,u32,f64,f32)", "register_words=f64(u32,f64,f32)",
    "after_int=f32(f32,u32,f32)", "leading=f64(f32,f64,f64)", "ordered=f32(f32,f32)",
    "convert=u32(f64)", "invoke=f64(ptr,f32,f64,u32,f32,f32)", "exchange=f64(ptr,f64)",
)
CALLBACK = "f64(f32,f64,u32,f32,f32)"
FLAGS = {
    "fp32": ("-mfp32",), "fpxx": ("-mfpxx",), "fp64": ("-mfp64",),
    "fp64a": ("-mfp64", "-mno-odd-spreg"), "soft": ("-msoft-float",),
}
FP64_MODES = {"fp64", "fp64a"}


def callback_line(assembly):
    in_invoke = False
    for line, instruction in enumerate(assembly.read_text().splitlines(), 1):
        in_invoke |= instruction.startswith("invoke:")
        if in_invoke and re.match(r"\s*jalr\s", instruction):
            return line
    raise ValueError(f"{assembly}: no callback in Clang output")


def run_case(work, arch, mode, opt, pic):
    stem = f"{arch}-{mode}-{opt}-{'pic' if pic else 'absolute'}"
    source = work / f"{stem}.c"
    source.write_text(SOURCE)
    assembly = source.with_suffix(".s")
    clang(arch, f"-{opt}", *FLAGS[mode], "-S", source, "-o", assembly, mips_pic=pic)
    options = tuple(arg for signature in SIGNATURES for arg in ("--signature", signature))
    options += ("--extern", "provider=f64(f64,f32,u32,f64,f32)", "--indirect", f"{callback_line(assembly)}={CALLBACK}")
    compare_execution(work, arch, assembly, options, BODY, mode, pic)


def compare_execution(work, arch, assembly, options, body, mode, pic=False):
    harness = f"#define BIG {int(arch == 'mips')}\n" + body
    source_runner = (f"qemu-{arch}", "-cpu", "74Kf") if mode in FP64_MODES else None
    executable(work, arch, f"{assembly.stem}-original", harness, assembly, *FLAGS[mode], mips_pic=pic, runner=source_runner)
    variant_targets = tuple(f"{dest}-{mode}" for dest in ARCHES) if mode in FP64_MODES | {"soft"} else ()
    for target in (*DESTINATIONS, *variant_targets):
        obj = work / f"{assembly.stem}-to-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        link_flags = ()
        artifact_arch = "armv7" if target == "thumbv7" else target
        runner = ("qemu-arm", "-cpu", "cortex-a15") if artifact_arch == "armv7" else None
        if target in variant_targets:
            artifact_arch = target.split("-")[0]
            link_flags = FLAGS[mode]
            if mode in FP64_MODES:
                runner = (f"qemu-{artifact_arch}", "-cpu", "74Kf")
        executable(work, artifact_arch, obj.stem, harness, obj, *link_flags, runner=runner,
                   mips_pic=pic and artifact_arch in (*ARCHES, "mips64", "mips64el"))


def paired_registers(work, arch):
    assembly = work / f"{arch}-cop1-pairs.s"
    assembly.write_text("""
.text
.set noreorder
.globl replace_high
replace_high:
    mov.d $f0,$f12
    jr $ra
    mtc1 $6,$f1
.globl choose
choose:
    lw $8,16($sp)
    c.olt.d $fcc3,$f12,$f14
    bc1tl $fcc3,.Ltake
    ldc1 $f0,0($8)
    jr $ra
    mov.d $f0,$f14
.Ltake:
    jr $ra
    nop
""")
    body = """
double replace_high(double,__UINT32_TYPE__),choose(double,double,const void*);
static int check(void){
    union { double f; u64 bits; } input={.bits=0x3ff83cc76d21a906ULL};
    union { double f; u64 bits; } result={.f=replace_high(input.f,0x40041234)};
    if (result.bits!=0x400412346d21a906ULL) return 1;
    _Alignas(8) unsigned char data[8];
    for(unsigned i=0;i<8;i++) data[i]=(unsigned char)(input.bits>>(8*(BIG?7-i:i)));
    if(choose(3.0,2.0,0)!=2.0 || choose(1.0,2.0,data)!=input.f) return 2;
    return 0;
}
"""
    options = ("--signature", "replace_high=f64(f64,u32)", "--signature", "choose=f64(f64,f64,ptr)")
    compare_execution(work, arch, assembly, options, body, "fp32")


def fp64_independent_registers(work, arch):
    assembly = work / f"{arch}-fp64-registers.s"
    assembly.write_text("""
.module fp=64
.text
.set noreorder
.globl replace_high
replace_high:
    mov.d $f0,$f12
    mtc1 $6,$f1
    mtc1 $6,$f21
    jr $ra
    nop
.globl explicit_high
explicit_high:
    mov.d $f0,$f12
    jr $ra
    mthc1 $6,$f0
""")
    body = """
double replace_high(double,__UINT32_TYPE__),explicit_high(double,__UINT32_TYPE__);
static int check(void){
    union { double f; u64 bits; } input={.bits=0x3ff83cc76d21a906ULL};
    union { double f; u64 bits; } unchanged={.f=replace_high(input.f,0x40041234)};
    union { double f; u64 bits; } changed={.f=explicit_high(input.f,0x40041234)};
    return unchanged.bits != input.bits || changed.bits != 0x400412346d21a906ULL;
}
"""
    options = ("--signature", "replace_high=f64(f64,u32)", "--signature", "explicit_high=f64(f64,u32)")
    compare_execution(work, arch, assembly, options, body, "fp64")
    assembly.write_text(assembly.read_text().replace("mtc1 $6,$f21", "mthc1 $6,$f20"))
    result = subprocess.run([TOOL, assembly, "--from", arch, *options, "--emit", "ir"], capture_output=True)
    if result.returncode != 1 or b"modified callee-saved registers: freg20_hi" not in result.stderr:
        raise ValueError(f"{arch}: FP64 callee-save check failed: {result.stderr!r}")


def soft_case(work, arch, opt, pic):
    stem = f"{arch}-soft-{opt}-{'pic' if pic else 'absolute'}"
    source = work / f"{stem}.c"
    source.write_text("""
typedef double (*callback_t)(float,double,unsigned,double,float);
extern double provider(float,double,unsigned,double,float);
float select_single(unsigned which,float a,float b){return which?a:b;}
double select_double(float ignored,double a,unsigned which,double b,float other){return which?a:b;}
double forward(float a,double b,unsigned flag,double c,float d){return provider(a,b,flag,c,d);}
double invoke(callback_t cb,float a,double b,unsigned flag,double c,float d){return cb(a,b,flag,c,d);}
""")
    assembly = source.with_suffix(".s")
    clang(arch, f"-{opt}", "-msoft-float", "-fno-optimize-sibling-calls", "-S", source, "-o", assembly, mips_pic=pic)
    signatures = ("select_single=f32(u32,f32,f32)", "select_double=f64(f32,f64,u32,f64,f32)",
                  "forward=f64(f32,f64,u32,f64,f32)", "invoke=f64(ptr,f32,f64,u32,f64,f32)")
    options = tuple(arg for signature in signatures for arg in ("--signature", signature))
    options += ("--extern", "provider=f64(f32,f64,u32,f64,f32)", "--indirect", f"{callback_line(assembly)}=f64(f32,f64,u32,f64,f32)")
    body = """
typedef double (*callback_t)(float,double,unsigned,double,float);
float select_single(unsigned,float,float);
double select_double(float,double,unsigned,double,float),forward(float,double,unsigned,double,float);
double invoke(callback_t,float,double,unsigned,double,float);
double provider(float a,double b,unsigned flag,double c,float d){return flag ? b : c;}
static double callback(float a,double b,unsigned flag,double c,float d){return flag ? c : b;}
static u64 bits(double value){union {double f;u64 u;} v={.f=value};return v.u;}
static unsigned word(float value){union {float f;unsigned u;} v={.f=value};return v.u;}
static int check(void){
    union {float f;unsigned u;} a={.u=0x80000000U}, d={.u=0x3f812345U};
    union {double f;u64 u;} b={.u=0x4001412356789abcULL}, c={.u=0xc012149223445566ULL};
    for(unsigned flag=0;flag<2;flag++){
        if(word(select_single(flag,a.f,d.f))!=(flag?a.u:d.u)) return 1;
        if(bits(select_double(a.f,b.f,flag,c.f,d.f))!=(flag?b.u:c.u)) return 2;
        if(bits(forward(a.f,b.f,flag,c.f,d.f))!=(flag?b.u:c.u)) return 3;
        if(bits(invoke(callback,a.f,b.f,flag,c.f,d.f))!=(flag?c.u:b.u)) return 4;
    }
    return 0;
}
"""
    compare_execution(work, arch, assembly, options, body, "soft", pic)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM floating-point fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-o32-float-") as directory:
        for arch in ARCHES:
            work = Path(directory)
            for mode in ("fp32", "fpxx", "fp64", "fp64a"):
                for opt, pic in (("O0", False), ("O2", False), ("O0", True), ("O2", True)):
                    run_case(work, arch, mode, opt, pic)
            paired_registers(work, arch)
            fp64_independent_registers(work, arch)
            for opt, pic in (("O0", False), ("O2", False), ("O0", True), ("O2", True)):
                soft_case(work, arch, opt, pic)
        if options.llvm_upstream:
            upstream(work, ARCHES, tuple(target for target in DESTINATIONS if target != "thumbv7"))
            print("Passed five pinned LLVM floating-point functions through both O32 byte orders.")
    print(f"Passed O32 FP32, FPXX, FP64, FP64A and soft-float in both byte orders on {len(DESTINATIONS)} Linux targets and the new O32 ABI aliases.")
