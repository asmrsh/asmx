"""Run big- and little-endian MIPS O32 functions before and after translation."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from check import ROOT, TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


ARCHES = ("mips", "mipsel")
DESTINATIONS = (*TARGETS, *ARCHES)
SOURCE = """
typedef __UINT32_TYPE__ U;
typedef __UINT64_TYPE__ W;
typedef unsigned char C;
typedef U (*cb)(U,U,U,U,U,U);
extern U ext(U,U,U,U,U,U);
extern W ext_wide(U,W,W);
U arithmetic(U a,U b,U c,U d,U e){return (a+b+c+d)%e;}
U invoke(U a,U b,U c,U d,U e){return ext(a,b,c,d,e,99)+7;}
W wide(U a,W b,W c){return a+b+c;}
W call_wide(U a,W b,W c){return ext_wide(a,b,c)+0x100000003ULL;}
U signed_compare(int a,int b){return a<b;}
U callback(cb f,U x){return f(x,x+1,x+2,x+3,x+4,x+5)^91;}
U loop(const U *p, U count){
    U sum=1;
    for(U i=0;i<count;++i) sum=(sum<<1)^p[i];
    return sum;
}
U byte_order(const C *p){
    return (U)p[0]+((U)p[1]<<8)+((U)p[2]<<16)+((U)p[3]<<24);
}
U increment(U *p,U n){return __atomic_fetch_add(p,n,__ATOMIC_SEQ_CST);}
"""
HARNESS = """
typedef __UINT32_TYPE__ U;
typedef U (*cb)(U,U,U,U,U,U);
U arithmetic(U,U,U,U,U),invoke(U,U,U,U,U),signed_compare(int,int);
U callback(cb,U),loop(const U *,U),byte_order(const unsigned char *),increment(U *,U);
u64 wide(U,u64,u64),call_wide(U,u64,u64);
u64 ext_wide(U a,u64 b,u64 c){return (a+b)^c;}
U ext(U a,U b,U c,U d,U e,U f){return (a^b^c)+(d^e^f);}
static U sum(U a,U b,U c,U d,U e,U f){return a+b+c+d+e+f;}
static int check(void){
    unsigned char data[]={0x19,0x41,0xfa,0x8a};
    U native_words[]={0x87651234U,0xaaccbb54U,0x107188f3U,0x11223344};
    _Alignas(4) unsigned char packed[sizeof(native_words)];
    for(unsigned i=0;i<4;++i) for(unsigned j=0;j<4;++j)
        packed[4*i+j]=(unsigned char)(native_words[i]>>(BIG ? 24-8*j : 8*j));
    if(byte_order(data)!=0x8afa4119U) return 1;
    U total=1;
    for(unsigned i=0;i<4;++i) total=(total<<1)^native_words[i];
    if(loop((const U *)packed,4)!=total || loop((const U *)packed,0)!=1) return 2;
    for(unsigned i=0;i<COUNT;++i){
        U x=(U)vectors[i],y=(U)(vectors[(i+5)%COUNT]>>3),d=y|1;
        if(arithmetic(x,y,x+3,y+11,d)!=(U)(x+y+x+3+y+11)%d) return 3;
        if(invoke(x,y,x+3,y+11,y)!=ext(x,y,x+3,y+11,y,99)+7) return 4;
        if(wide(x,vectors[i],vectors[(i+9)%COUNT])!=x+vectors[i]+vectors[(i+9)%COUNT]) return 5;
        if(signed_compare((int)x,(int)y)!=((int)x<(int)y)) return 6;
        if(callback(sum,x)!=((6*x+15)^91)) return 7;
        if(call_wide(x,vectors[i],vectors[(i+9)%COUNT])
           !=ext_wide(x,vectors[i],vectors[(i+9)%COUNT])+0x100000003ULL) return 9;
    }
    _Alignas(4) unsigned char counter[4];
    for(unsigned i=0;i<4;++i) counter[i]=(unsigned char)(0x8000000aU>>(BIG ? 24-8*i : 8*i));
    if(increment((U *)counter,5)!=0x8000000aU || increment((U *)counter,7)!=0x8000000fU) return 8;
    return 0;
}
"""


def execute(work, arch, asm, options, body):
    executable(work, arch, asm.stem + "-original", body, asm)
    for target in DESTINATIONS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        if target in {"armv7", "thumbv7"}:
            executable(work, "armv7", obj.stem, body, obj, "-march=armv7ve",
                       runner=("qemu-arm", "-cpu", "cortex-a15"))
        else:
            executable(work, target, obj.stem, body, obj)


def generated(work, arch, opt):
    source = work / f"{arch}-{opt}.c"
    source.write_text(SOURCE)
    asm = source.with_suffix(".s")
    clang(arch, "-" + opt, "-S", source, "-o", asm)
    [call] = [i for i, line in enumerate(asm.read_text().splitlines(), 1) if re.match(r"\s*jalr\s", line)]
    declarations = ("arithmetic=5", "invoke=5", "wide=u64(u32,u64,u64)", "signed_compare=2",
                    "call_wide=u64(u32,u64,u64)", "callback=u32(ptr,u32)", "loop=u32(ptr,u32)", "byte_order=u32(ptr)", "increment=u32(ptr,u32)")
    options = [arg for sig in declarations for arg in ("--signature", sig)]
    options.extend(("--extern", "ext=6", "--extern", "ext_wide=u64(u32,u64,u64)", "--indirect", f"{call}=6"))
    execute(work, arch, asm, options, f"#define BIG {int(arch == 'mips')}\n" + HARNESS)


def upstream(work, arch, source):
    names = ("sdiv1", "srem1", "udiv1", "urem1", "sdivrem1", "udivrem1")
    fixture = work / f"{arch}-llvm-divrem.ll"
    fixture.write_text("\n".join(llvm_function(source, name) for name in names) + "\n")
    asm = fixture.with_suffix(".s")
    clang(arch, "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
    options = [arg for name in names
               for arg in ("--signature", f"{name}=u32(u32,u32{',ptr' if 'divrem' in name else ''})")]
    body = f"#define BIG {int(arch == 'mips')}\n" + """
typedef __UINT32_TYPE__ U;
U sdiv1(U,U),srem1(U,U),udiv1(U,U),urem1(U,U),sdivrem1(U,U,void *),udivrem1(U,U,void *);
static U word(const unsigned char *data) {
    U result=0;
    for(unsigned i=0;i<4;++i) result|=(U)data[i]<<(BIG?24-8*i:8*i);
    return result;
}
static int check(void) {
    _Alignas(4) unsigned char rem[4];
    for(unsigned i=0;i<COUNT;++i) for(unsigned j=0;j<COUNT;++j) {
        U a=(U)vectors[i], b=(U)vectors[j];
        if(!b || (a==0x80000000U && b==0xffffffffU)) continue;
        U sq=(U)((int)a/(int)b), sr=(U)((int)a%(int)b);
        if(sdiv1(a,b)!=sq || srem1(a,b)!=sr || udiv1(a,b)!=a/b || urem1(a,b)!=a%b) return 1;
        if(sdivrem1(a,b,rem)!=sq || word(rem)!=sr) return 2;
        if(udivrem1(a,b,rem)!=a/b || word(rem)!=a%b) return 3;
    }
    return 0;
}
"""
    execute(work, arch, asm, options, body)


def roundtrip(work, arch):
    asm = work / f"portable-{arch}.s"
    body = """
u64 mix(u64,u64);
static int check(void) {
    return mix(0x100000007ULL,3)!=((0x100000007ULL*3)^0x100000007ULL);
}
"""
    run(TOOL, ROOT / "examples/mix.pa", "--target", arch, "--emit", "asm", "-o", asm)
    executable(work, arch, asm.stem, body, asm)
    obj = work / f"{asm.stem}-roundtrip.o"
    run(TOOL, asm, "--from", arch, "--signature", "mix=u64(u64,u64)", "--target", "x86_64", "--emit", "obj", "-o", obj)
    executable(work, "x86_64", obj.stem, body, obj)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM MIPS division fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-o32-check-") as temp:
        work = Path(temp)
        for arch in ARCHES:
            for opt in ("O2", "O0"):
                generated(work, arch, opt)
            roundtrip(work, arch)
        print(f"Passed big- and little-endian MIPS O32 across {len(DESTINATIONS)} Linux targets, plus two portable assembly round-trips.")
        if options.llvm_upstream:
            source = llvm_source("Mips/divrem.ll", "6d15aaf7f41fd54036fd92e5ef080bb975dba53b1727213f561b6c4209e89933")
            for arch in ARCHES:
                upstream(work, arch, source)
            print(f"Passed six pinned LLVM O32 division fixtures in both byte orders across {len(DESTINATIONS)} targets.")
