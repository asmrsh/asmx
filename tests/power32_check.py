"""Execute original and translated PPC32 Linux functions on the Linux target matrix."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function, vectors
from check import TOOL, clang, executable, run
from power_s390_muldiv_check import llvm_source
from rv_muldiv_check import high_product
from sparc_check import TARGETS as SPARC_TARGETS
from x86_packed_convert_check import Cases


POWER = "powerpc"
TARGETS = (*SPARC_TARGETS, "riscv32", "mips", "mipsel", POWER)
SOURCE = """
typedef __UINT32_TYPE__ U;
typedef __UINT64_TYPE__ Q;
extern U target(U,U,U,U,U,U,U,U,U,U);
extern Q wide(U,Q,U,U,Q,Q,U);
U blob[3]={23,59,137};
U array(const U *p,U n){U r=0; for(U i=0;i<n;i++) r+=p[i]; return r;}
U data(U n){return blob[n];}
U ten(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return a+i+g*j;}
U invoke(U a,U b){volatile U v=a+b; return target(v,b,a,b,a,b,v+2,v+7,a,b)+v;}
U callback(U (*fn)(U),U n){return fn(n)+1;}
Q pair(U a,Q b,U c){return b+a+c;}
U atomic_add(U *p,U n){return __atomic_fetch_add(p,n,__ATOMIC_SEQ_CST);}
U atomic_cas(U *p,U old,U next){
    return __atomic_compare_exchange_n(p,&old,next,0,__ATOMIC_ACQ_REL,__ATOMIC_ACQUIRE);
}
double fp(float a,double b){return a+b;}
Q invoke_wide(U a,Q b,Q c){return wide(a,b,a+1,a+2,c,b+c,a+3)+1;}
float fp_stack(double a,float b,double c,float d,double e,float f,double g,float h,float i,double j){
    return i+(float)j+b+(float)g;
}
"""
HARNESS = """
typedef __UINT32_TYPE__ U;
U array(const void*,U),data(U),ten(U,U,U,U,U,U,U,U,U,U),invoke(U,U);
U callback(U (*)(U),U),atomic_add(void*,U),atomic_cas(void*,U,U);
u64 pair(U,u64,U);
double fp(float,double);
u64 invoke_wide(U,u64,u64);
float fp_stack(double,float,double,float,double,float,double,float,float,double);
u64 wide(U a,u64 b,U c,U d,u64 e,u64 f,U g){return (a+b+c+d+e)^(f+g);}
U target(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){
    return (a*b+c*d)^(e*f+g*h+i*j);
}
U square(U x){return x*x;}
static int check(void){
    _Alignas(4) unsigned char memory[16]={128,0,0,5, 0,0,0,23, 0,1,2,3, 255,0,0,0};
    if(array(memory,0)!=0 || array(memory,1)!=0x80000005 ||
       array(memory,4)!=(U)(0x80000005U+23U+0x010203U+0xff000000U)) return 1;
    if(atomic_add(memory,0x80000012U)!=0x80000005U || array(memory,1)!=23) return 10;
    if(atomic_cas(memory,45,97) || !atomic_cas(memory,23,119) || array(memory,1)!=119) return 11;
    if(data(0)!=23 || data(1)!=59 || data(2)!=137) return 2;
    for(unsigned i=0;i<COUNT;i++){
        U a=vectors[i], b=vectors[(i+5)%COUNT], v=a+b;
        if(ten(a,1,2,3,4,5,b,6,7,11)!=a+7+b*11) return 3;
        if(invoke(a,b)!=target(v,b,a,b,a,b,v+2,v+7,a,b)+v) return 4;
        if(callback(square,a)!=a*a+1) return 5;
        if(pair(a,vectors[i],b)!=vectors[i]+a+b) return 6;
        u64 x=vectors[i], y=vectors[(i+5)%COUNT];
        if(invoke_wide(a,x,y)!=wide(a,x,a+1,a+2,y,x+y,a+3)+1) return 8;
    }
    if(fp(2.5f,-0.75)!=1.75 || fp(-1024.25f,5.125)!=-1019.125) return 7;
    if(fp_stack(1,2,3,4,5,6,7,8,9.5f,10.25)!=28.75f) return 9;
    return 0;
}
"""
SIGNATURES = {
    "array": "u32(ptr,u32)", "data": "1", "ten": "10", "invoke": "2",
    "callback": "u32(ptr,u32)", "pair": "u64(u32,u64,u32)", "fp": "f64(f32,f64)",
    "atomic_add": "u32(ptr,u32)", "atomic_cas": "u32(ptr,u32,u32)",
    "invoke_wide": "u64(u32,u64,u64)", "fp_stack": "f32(f64,f32,f64,f32,f64,f32,f64,f32,f32,f64)",
}


def callback_options(asm):
    [line] = [i for i, row in enumerate(asm.read_text().splitlines(), 1)
              if re.match(r"\s*bctrl\b", row)]
    return ("--extern", "target=10", "--extern", "wide=u64(u32,u64,u32,u32,u64,u64,u32)", "--indirect", f"{line}=1")


def arguments(asm, signatures, extra):
    flags = tuple(arg for name, sig in signatures.items() for arg in ("--signature", f"{name}={sig}"))
    return (TOOL, asm, "--from", POWER, *flags, *extra)


def compare(work, asm, signatures, harness, targets, extra=()):
    executable(work, POWER, asm.stem + "-original", harness, asm, "-fno-pic")
    for target in targets:
        obj = work / f"{asm.stem}-{target}.o"
        run(*arguments(asm, signatures, extra), "--target", target, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, harness, obj)


def compiler(work, level):
    c = work / f"power32-{level}.c"
    c.write_text(SOURCE)
    asm = c.with_suffix(".s")
    clang(POWER, f"-{level}", "-fno-pic", "-S", c, "-o", asm)
    compare(work, asm, SIGNATURES, HARNESS, TARGETS, callback_options(asm))
    if level == "O2":
        emitted = asm.with_stem(asm.stem + "-roundtrip")
        run(*arguments(asm, SIGNATURES, callback_options(asm)), "--target", POWER, "-o", emitted)
        compare(work, emitted, SIGNATURES, HARNESS, ("x86_64", "aarch64", POWER), callback_options(emitted))


def upstream(work):
    source = llvm_source("PowerPC/mul-high.ll", "b55a610f6e27a6d8a010224a48a1111a7c5c37d0e38d9b2ead6ce17181287773")
    suite = Cases()
    names = ("test_mulhw", "test_mulhu")
    fixture = work / "power32-llvm-high.ll"
    fixture.write_text("\n".join(llvm_function(source, name) for name in names) + "\n")
    for name, operation in zip(names, ("mulh", "mulhu"), strict=True):
        vectors(suite, name, 2, lambda a, b: high_product(operation, 32, a, b), 8,
                arguments=("u32", "u32"), result="u32")
    asm = fixture.with_suffix(".s")
    clang(POWER, "-O2", "-fno-pic", "-S", "-Wno-override-module", fixture, "-o", asm)
    compare(work, asm, suite.signatures, "typedef __UINT32_TYPE__ u32;\n" + suite.harness(), TARGETS)


def reject_unmatched_relocation(work):
    asm = work / "unmatched-power32-reloc.s"
    asm.write_text(""".text
.globl mismatch
mismatch:
    lis 4,first@ha
    lwz 3,second@l(4)
    blr
""")
    result = subprocess.run(
        (*arguments(asm, {"mismatch": "0"}, ("--extern-data", "first", "--extern-data", "second")),
         "--emit", "ir"),
        capture_output=True, text=True, timeout=20,
    )
    if result.returncode != 1 or "low relocation has no matching high part" not in result.stderr:
        raise RuntimeError(f"expected PPC32 relocation mismatch, got {result.stderr!r}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-power32-") as directory:
        work = Path(directory)
        reject_unmatched_relocation(work)
        for level in ("O0", "O2"):
            compiler(work, level)
        if options.llvm_upstream:
            upstream(work)
    print(f"PowerPC32 executed successfully across {len(TARGETS)} Linux targets")


if __name__ == "__main__":
    main()
