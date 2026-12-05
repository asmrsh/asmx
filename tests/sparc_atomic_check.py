"""Compare native and translated SPARC V9 atomic operations."""

import argparse
from pathlib import Path
import re
import resource
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from power_s390_muldiv_check import llvm_source
from rv_atomic_check import BYTES, HARNESS, SIGNATURES, SOURCE, THREADS, WIDE, options
from sparc_check import SPARC, TARGETS, translate


BIG_ENDIAN = "#define GUEST_BIG_ENDIAN 1\n"
TARGET_CPUS = {"aarch64": "armv8.1-a+lse"}
COMPILER = SOURCE + """
unsigned long local_atomic(unsigned long input){
    volatile _Atomic unsigned long value=17;
    return __c11_atomic_fetch_add(&value,input,__ATOMIC_ACQ_REL);
}
"""
LOCAL_CHECK = HARNESS.replace("static int check(void)", "static int check_shared(void)") + """
u64 local_atomic(u64);
static int check(void) {
    if(local_atomic(5)!=17 || local_atomic(19)!=17) return 11;
    return check_shared();
}
"""
ASM = """
.text
.globl cas_le32
cas_le32:
    casa [%o0] #ASI_P_L, %o1, %o2
    retl
    mov %o2, %o0
.globl cas_le64
cas_le64:
    retl
    casxl [%o1], %o2, %o0
.globl swap_le
swap_le:
    swapa [%o0+%o1] 0x88, %o2
    retl
    mov %o2, %o0
.globl stub
stub:
    ldstuba [%o0+%o1] 0x80, %o2
    stbar
    membar 15
    retl
    mov %o2, %o0
.globl stub_discard
stub_discard:
    retl
    ldstub [%o0+1], %g0
.globl frame_swap
frame_swap:
    save %sp, -144, %sp
    st %i0, [%fp+2043]
    swap [%fp+2043], %i1
    ld [%fp+2043], %i0
    ret
    restore %i0, %i1, %o0
.globl signed_le16
signed_le16:
    retl
    ldsha [%o0] 0x88, %o0
.globl signed_le32
signed_le32:
    retl
    ldswa [%o0] 0x88, %o0
.globl absolute_swap
absolute_swap:
    sethi %hi(atomic_word), %o1
    retl
    swap [%o1+%lo(atomic_word)], %o0
.data
.p2align 2
atomic_word:
    .word 3
    .size atomic_word, 4
"""
ASM_CHECK = """
u64 cas_le32(void*,u64,u64), cas_le64(u64,void*,u64), swap_le(void*,u64,u64);
u64 stub(void*,u64), frame_swap(u64,u64), absolute_swap(u64);
void stub_discard(void*);
u64 signed_le16(void*), signed_le32(void*);
static int check(void) {
    _Alignas(8) unsigned char p[8]={0x11,0x22,0x33,0x84,0x66,0x77,0x88,0xf9};
    if(cas_le32(p,0,0xffffffffULL)!=0x84332211 || p[0]!=0x11) return 1;
    if(cas_le32(p,0x84332211,0x84838281)!=0x84332211 || p[0]!=0x81 || p[3]!=0x84) return 2;
    if(cas_le64(0xaabbccdd11223344ULL,p,0xf988776684838281ULL)!=0xf988776684838281ULL
       || p[0]!=0x44 || p[7]!=0xaa) return 3;
    if(swap_le(p,4,0x01028304)!=0xaabbccdd || p[4]!=4 || p[7]!=1) return 4;
    if(stub(p,5)!=0x83 || p[5]!=255 || p[4]!=4 || p[6]!=2) return 5;
    stub_discard(p);
    if(p[1]!=255 || p[0]!=0x44 || p[2]!=0x22) return 6;
    if(frame_swap(0x80000001,13)!=0x8000000e) return 7;
    if(absolute_swap(9)!=3 || absolute_swap(15)!=9) return 8;
    if(signed_le16(p)!=0xffffffffffffff44ULL) return 9;
    p[3]=0x94;
    if(signed_le32(p)!=0xffffffff9422ff44ULL) return 10;
    return 0;
}
"""
FIXTURES = {
    "atomics": "9bafa793a254afd4abc240a03815434fa5b37ad9ee3bc503c8d340b9741ba731",
    "atomics-ordering": "941518c30b8fbc31bdcf15f35a44b456b850654e2c0751dfd2ac3db6c227da45",
}


SUBWORD_CHECK = r"""
#define CHECK_WIDTH(bits, width, mask) do {     unsigned a=(unsigned)x & (mask), b=(unsigned)y & (mask);     encode(p,width,a); encode(q,width,b);     if((test_atomic_i##bits(p,q,r)&(mask))!=((a+b)&(mask)) || decode(r,width)!=((a+b)&(mask))) return 1;     if((test_cmpxchg_i##bits(a^1,p)&(mask))!=a || decode(p,width)!=a) return 2;     if((test_cmpxchg_i##bits(a,p)&(mask))!=a || decode(p,width)!=123) return 3;     if((test_swap_i##bits(b,p)&(mask))!=123 || decode(p,width)!=42) return 4; } while(0)
#define CHECK_RMW(function, width, mask, expression) do {     unsigned a=(unsigned)x & (mask), b=(unsigned)y & (mask);     encode(p,width,a);     if((function(p,b)&(mask))!=a || decode(p,width)!=((expression)&(mask))) return 5; } while(0)
static int check(void){
    _Alignas(4) byte p[4],q[4],r[4];
    for(unsigned i=0;i<COUNT;i++){
        u64 x=vectors[i], y=vectors[COUNT-1-i];
        CHECK_WIDTH(8,1,0xffU);
        CHECK_WIDTH(16,2,0xffffU);
        CHECK_WIDTH(32,4,0xffffffffU);
        CHECK_RMW(test_load_sub_i8,1,0xffU,a-b);
        CHECK_RMW(test_load_sub_i16,2,0xffffU,a-b);
        CHECK_RMW(test_load_add_i32,4,0xffffffffU,a+b);
        CHECK_RMW(test_load_xor_32,4,0xffffffffU,a^b);
        CHECK_RMW(test_load_and_32,4,0xffffffffU,a&b);
        CHECK_RMW(test_load_nand_32,4,0xffffffffU,~(a&b));
        CHECK_RMW(test_load_umin_32,4,0xffffffffU,(a<b?a:b));
    }
    return 0;
}
"""
ORDERING_CHECK = r"""
#define CHECK_RMW(order) do {     encode(p,4,a);     if(rmw_##order(p,b)!=a || decode(p,4)!=b) return 3;     if(cas_##order(p,b^1,a)!=b || decode(p,4)!=b) return 4;     if(cas_##order(p,b,a)!=b || decode(p,4)!=a) return 5; } while(0)
static int check(void){
    _Alignas(4) byte p[4];
    for(unsigned i=0;i<COUNT;i++){
        unsigned a=(unsigned)vectors[i], b=(unsigned)vectors[COUNT-1-i];
        store_rel(p,a);
        if(load_sc(p)!=a || decode(p,4)!=a) return 1;
        store_sc(p,b);
        if(load_acq(p)!=b || decode(p,4)!=b) return 2;
        CHECK_RMW(acq);
        CHECK_RMW(rel);
        CHECK_RMW(acq_rel);
        CHECK_RMW(sc);
    }
    return 0;
}
"""


def compiler(work):
    source = work / "atomic.c"
    source.write_text(COMPILER)
    contracts = SIGNATURES | WIDE | {"local_atomic": "1"}
    for optimization in ("-O0", "-O2"):
        asm = work / f"compiler{optimization}.s"
        clang(SPARC, optimization, "-DASMX_TEST_WIDE", "-S", source, "-o", asm)
        translate(work, asm, contracts, BIG_ENDIAN + "#define WIDE 1\n" + LOCAL_CHECK, target_cpus=TARGET_CPUS)
        threads, binary = work / "threads.c", work / "threads.run"
        threads.write_text(BIG_ENDIAN + THREADS)
        clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)


def handwritten(work):
    asm = work / "primary-asi.s"
    asm.write_text(ASM)
    contracts = {"cas_le32": "u64(ptr,u64,u64)", "cas_le64": "u64(u64,ptr,u64)", "swap_le": "u64(ptr,u64,u64)",
                 "stub": "u64(ptr,u64)", "stub_discard": "void(ptr)", "frame_swap": "2", "absolute_swap": "1",
                 "signed_le16": "u64(ptr)", "signed_le32": "u64(ptr)"}
    original = asm.with_suffix(".o")
    clang(SPARC, "-fno-pic", "-c", asm, "-o", original)
    translate(work, asm, contracts, ASM_CHECK, original=original, target_cpus=TARGET_CPUS)
    ir = subprocess.check_output([TOOL, asm, *options(SPARC, contracts), "--emit", "ir"], text=True)
    for fragment in ("cmpxchg ptr", "atomicrmw xchg", "seq_cst seq_cst", "fence release", "fence seq_cst", "call void @llvm.trap()"):
        if fragment not in ir:
            raise ValueError(f"missing SPARC atomic IR: {fragment}")
    roundtrip = asm.with_stem("roundtrip")
    run(TOOL, asm, *options(SPARC, contracts), "--target", SPARC, "--emit", "asm", "-o", roundtrip)
    clang(SPARC, "-fno-pic", "-c", roundtrip, "-o", original)
    translate(work, roundtrip, contracts, ASM_CHECK, targets=("x86_64", SPARC), original=original)
    asm.write_text(ASM.replace("#ASI_P_L", "0x81"))
    invalid = subprocess.run([TOOL, asm, *options(SPARC, contracts), "--emit", "ir"], text=True, capture_output=True)
    if invalid.returncode == 0 or "requires a primary user address space" not in invalid.stderr:
        raise ValueError("unsupported SPARC atomic address space was not rejected")


def upstream(work):
    for name, digest in FIXTURES.items():
        source, asm = work / f"{name}.ll", work / f"{name}.s"
        code = llvm_source(f"SPARC/{name}.ll", digest)
        source.write_text(code)
        clang(SPARC, "-Wno-override-module", "-O2", "-S", source, "-o", asm)

        def scalar(kind):
            return "u32" if kind in {"i8", "i16", "i32"} else kind

        signatures, declarations = {}, []
        for result, function, parameters in re.findall(r"^define (?:zeroext )?(\w+) @(\w+)\(([^)]*)\)", code, re.M):
            kinds = [scalar(param.split()[0]) for param in parameters.split(", ") if param]
            signatures[function] = f"{scalar(result)}({','.join(kinds)})"
            c_types = {"u32": "unsigned", "ptr": "void *", "void": "void"}
            declarations.append(f"{c_types[scalar(result)]} {function}({', '.join(c_types[k] for k in kinds)});")
        harness = BIG_ENDIAN + BYTES + "\n".join(declarations)
        harness += SUBWORD_CHECK if name == "atomics" else ORDERING_CHECK
        translate(work, asm, signatures, harness, target_cpus=TARGET_CPUS)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-atomic-") as directory:
        work = Path(directory)
        compiler(work)
        handwritten(work)
        if args.llvm_upstream:
            upstream(work)
    print("SPARC V9 atomic execution passed on " + ", ".join(TARGETS))


if __name__ == "__main__":
    main()
