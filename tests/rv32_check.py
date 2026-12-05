"""Compare RV32 ILP32D input with native execution and other Linux targets."""

import argparse
import ctypes
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import ROOT, TOOL, clang, executable, run

TARGETS = ("riscv32", "x86_64", "aarch64", "riscv64", "s390x", "i386")
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu32.ll")
SHA256 = "72c46b51b3aa2f92f6037bd60fd47098ae7df2500e689a9d09ffe0dcd6543495"

SOURCE = """
typedef unsigned U;
typedef unsigned long long Q;
extern U ext;
U numeric(U a,U b){return (a/b) ^ (a%b) ^ (a << (b & 31));}
U loop(const U *a,U n){U sum=0;for(U j=0;j<n;j++)sum+=a[j];return sum+ext;}
Q pair(Q a,Q b){return a+b;}
__attribute__((noinline))
Q split(U a,U b,U c,U d,U e,U f,U g,Q h,U i){return h+a+b+c+d+e+f+g+i;}
Q forward_split(Q h,U n){return split(n,2,3,4,5,6,7,h,9)^h;}
double floating(double a,float b,U c){return a+b*c;}
float narrow(float a,float b){return a+b;}
__attribute__((noinline)) double float9(double a,double b,double c,double d,double e,double f,double g,double h,double i){return a+b+c+d+e+f+g+h+i;}
double forward_float9(double a,double z){return float9(a,1,2,3,4,5,6,7,z)+z;}
__attribute__((noinline))
U read9(U a,U b,U c,U d,U e,U f,U g,U h,const U *p){return *p+a+b+c+d+e+f+g+h;}
U forward9(const U *p,U n){return read9(n,2,3,4,5,6,7,8,p)^n;}
__attribute__((noinline)) static Q helper(Q a,Q b){return a-b;}
Q call(Q a,Q b){return helper(a,b)+a;}
U invoke(U (*fn)(U),U arg){return fn(arg)+2;}
"""

SIGNATURES = {
    "numeric": "2", "loop": "u32(ptr,u32)", "pair": "u64(u64,u64)",
    "split": "u64(u32,u32,u32,u32,u32,u32,u32,u64,u32)", "forward_split": "u64(u64,u32)",
    "floating": "f64(f64,f32,u32)", "narrow": "f32(f32,f32)",
    "float9": "f64(f64,f64,f64,f64,f64,f64,f64,f64,f64)", "forward_float9": "f64(f64,f64)",
    "read9": "u32(u32,u32,u32,u32,u32,u32,u32,u32,ptr)", "forward9": "u32(ptr,u32)",
    "helper": "u64(u64,u64)", "call": "u64(u64,u64)", "invoke": "u32(ptr,u32)",
}

HARNESS = """
typedef unsigned U;
typedef unsigned long long Q;
U numeric(U,U),loop(const U*,U),invoke(U(*)(U),U);
U read9(U,U,U,U,U,U,U,U,const U*),forward9(const U*,U);
Q pair(Q,Q),split(U,U,U,U,U,U,U,Q,U),forward_split(Q,U),call(Q,Q);
double floating(double,float,U),float9(double,double,double,double,double,double,double,double,double);
double forward_float9(double,double);
float narrow(float,float);
#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
#define GUEST_WORD(x) __builtin_bswap32(x)
#else
#define GUEST_WORD(x) (x)
#endif
U ext=GUEST_WORD(17);
static U increase(U n){return n+9;}
static int check(void){
    U a[]={GUEST_WORD(2),GUEST_WORD(3),GUEST_WORD(5)};
    if(numeric(10,3)!=(3^1^80)||loop(a,3)!=27||invoke(increase,4)!=15)return 1;
    if(read9(1,2,3,4,5,6,7,8,a+1)!=39||forward9(a+1,21)!=((21+35+3)^21))return 2;
    if(pair(0x1ffffffffULL,4)!=0x200000003ULL||split(1,2,3,4,5,6,7,0x300000005ULL,9)!=0x30000002aULL)return 3;
    if(call(0x100000005ULL,4)!=0x200000006ULL||forward_split(0x300000005ULL,1)!=(0x30000002aULL^0x300000005ULL))return 4;
    if(float9(1.25,0,0,0,0,0,0,0,3.5)!=4.75||floating(1.25,2.5f,3)!=8.75||narrow(3.5f,1.25f)!=4.75f||forward_float9(1.25,3.5)!=36.25)return 5;
    return 0;
}
"""


def signature_options(contracts):
    return tuple(flag for name, signature in contracts.items() for flag in ("--signature", f"{name}={signature}"))


def compiler_matrix(work):
    source = work / "kernels.c"
    source.write_text(SOURCE)
    for level in ("0", "2"):
        for pic in (False, True):
            name = "rv32-O" + level + ("-pic" if pic else "-abs")
            assembly = work / f"{name}.s"
            original = work / f"{name}-original.o"
            clang("riscv32", f"-O{level}", "-fPIC" if pic else "-fno-pic", "-S", source, "-o", assembly)
            clang("riscv32", "-c", assembly, "-o", original)
            executable(work, "riscv32", name + "-original", HARNESS, original)
            callbacks = [line for line, text in enumerate(assembly.read_text().splitlines(), 1)
                         if re.match(r"\s*jalr\s+[ast][0-9]+\s*(?:#|$)", text)]
            if len(callbacks) != 1:
                raise AssertionError(assembly.read_text())
            options = (*signature_options(SIGNATURES), "--extern-data", "ext", "--indirect", f"{callbacks[0]}=1")
            for target in TARGETS:
                output = work / f"{name}-{target}.o"
                run(TOOL, assembly, "--from", "riscv32", *options, "--target", target, "--emit", "obj", "-o", output)
                executable(work, target, f"{name}-{target}.run", HARNESS, output)
            if pic and level == "2":
                provider, library = work / "provider.c", work / "kernels.so"
                provider.write_text("unsigned ext=17;\n")
                run("clang", "-shared", "-fPIC", "-Wl,-z,defs", provider, work / f"{name}-x86_64.o", "-o", library)
                loop = ctypes.CDLL(str(library)).loop
                loop.argtypes = (ctypes.POINTER(ctypes.c_uint), ctypes.c_uint)
                loop.restype = ctypes.c_uint
                if loop((ctypes.c_uint * 3)(2, 3, 5), 3) != 27:
                    raise AssertionError("RV32 PIC data was not preserved in the shared library")
            target_asm, target_obj = work / f"{name}-assembly.s", work / f"{name}-assembly.o"
            run(TOOL, assembly, "--from", "riscv32", *options, "--target", "riscv64", "--emit", "asm", "-o", target_asm)
            clang("riscv64", "-c", target_asm, "-o", target_obj)
            executable(work, "riscv64", name + "-assembly", HARNESS, target_obj)



def instruction_edges(work):
    functions = {
        "signed_div": ("div", "signed_div(0x80000000U,0xffffffffU)!=0x80000000U || signed_div(1,0)!=0xffffffffU"),
        "signed_rem": ("rem", "signed_rem(0x80000000U,0xffffffffU)!=0 || signed_rem(0xfffffffeU,0)!=0xfffffffeU"),
        "unsigned_div": ("divu", "unsigned_div(0x80000000U,2)!=0x40000000U"),
        "unsigned_rem": ("remu", "unsigned_rem(0xffffffffU,0)!=0xffffffffU"),
        "high_signed": ("mulh", "high_signed(0x80000000U,0xffffffffU)!=0"),
        "high_unsigned": ("mulhu", "high_unsigned(0xffffffffU,0xffffffffU)!=0xfffffffeU"),
        "high_mixed": ("mulhsu", "high_mixed(0xfffffffeU,0xffffffffU)!=0xfffffffeU"),
        "shift_left": ("sll", "shift_left(2,33)!=4"),
        "shift_signed": ("sra", "shift_signed(0x80000000U,33)!=0xc0000000U"),
    }
    source = work / "integer-edges.s"
    source.write_text(".text\n" + "\n".join(f".globl {name}\n{name}:\n    {op} a0,a0,a1\n    ret"
                                                  for name, (op, _) in functions.items()) + "\n")
    declarations = "\n".join(f"unsigned {name}(unsigned,unsigned);" for name in functions)
    checks = "\n".join(f"    if({value})return {i};" for i, (_, value) in enumerate(functions.values(), 1))
    harness = f"{declarations}\nstatic int check(void){{\n{checks}\n    return 0;\n}}\n"
    executable(work, "riscv32", "integer-edges-source", harness, source)
    for target in TARGETS:
        artifact = work / f"integer-edges-{target}.o"
        options = signature_options(dict.fromkeys(functions, 2))
        run(TOOL, source, "--from", "riscv32", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, f"integer-edges-{target}.run", harness, artifact)


def switch_tables(work):
    source, provider, assembly = (work / name for name in ("switch.c", "cases.c", "switch.s"))
    names = tuple(f"case_{i}" for i in range(10))
    declarations = "\n".join(f"unsigned {name}(unsigned);" for name in names)
    cases = "\n".join(f"case {i}: return {name}(n);" for i, name in enumerate(names))
    source.write_text(declarations + "\nunsigned select_case(unsigned i,unsigned n){switch(i){\n"
                      + cases + "\ndefault: return n ^ 123;}}\n")
    provider.write_text("\n".join(f"unsigned {name}(unsigned n){{return n+{i*7};}}"
                                  for i, name in enumerate(names)))
    clang("riscv32", "-O2", "-fPIC", "-S", source, "-o", assembly)
    options = ("--signature", "select_case=2",
               *(arg for name in names for arg in ("--extern", f"{name}=1")))
    ir = subprocess.check_output((TOOL, assembly, "--from", "riscv32", *options, "--emit", "ir"), text=True)
    if "switch i64" not in ir:
        raise AssertionError("expected the compiler to generate a relative jump table")
    harness = """
unsigned select_case(unsigned,unsigned);
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        unsigned v=vectors[i];
        for(unsigned j=0;j<12;j++){
            if(select_case(j,v)!=(j<10?v+7*j:v^123))return 1;
        }
    }
    return 0;
}
"""
    executable(work, "riscv32", "switch-source", harness, assembly, provider)
    for target in TARGETS:
        artifact = work / f"switch-{target}.o"
        run(TOOL, assembly, "--from", "riscv32", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, f"switch-{target}.run", harness, artifact, provider)



def pointer_relocations(work):
    assembly = work / "pointer.s"
    assembly.write_text("""
.text
.globl pointed
pointed:
    lui a0,%hi(slot)
    lw a0,%lo(slot)(a0)
    lw a0,0(a0)
    ret
.data
.p2align 2
word:
    .word 729
slot:
    .word word
""")
    original = work / "pointer-original.o"
    clang("riscv32", "-c", assembly, "-o", original)
    refs = subprocess.check_output(("llvm-readelf", "-Wr", original), text=True)
    if not re.search(r"\bR_RISCV_32\b", refs):
        raise AssertionError(refs)
    body = "unsigned pointed(void); static int check(void){return pointed()!=729;}"
    executable(work, "riscv32", "pointer-source", body, original)
    for target in ("riscv32", "i386"):
        artifact = work / f"pointer-{target}.o"
        run(TOOL, assembly, "--from", "riscv32", "--args", "0", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, f"pointer-{target}.run", body, artifact)
    result = subprocess.run((TOOL, assembly, "--from", "riscv32", "--args", "0", "--target", "x86_64",
                             "--emit", "ir"), capture_output=True, text=True)
    if result.returncode == 0 or "require a 32-bit little-endian target" not in result.stderr:
        raise AssertionError(result.stderr)



def portable_cross_compile(work):
    source = ROOT / "examples" / "mix.pa"
    output, assembly = work / "mix-rv32.o", work / "mix-rv64.s"
    run(TOOL, source, "--target", "riscv64", "--emit", "asm", "-o", assembly)
    run(TOOL, assembly, "--from", "riscv64", "--args", "2", "--target", "riscv32", "--emit", "obj", "-o", output)
    body = """
u64 mix(u64,u64);
static int check(void){
    for(unsigned i=0;i<COUNT;i++)for(unsigned j=0;j<COUNT;j++)
        if(mix(vectors[i],vectors[j])!=((vectors[i]*vectors[j])^vectors[i]))return 1;
    return 0;
}
"""
    executable(work, "riscv32", "mix-rv64-to-rv32", body, output)


def llvm_fixture(work):
    body = urlopen(UPSTREAM, timeout=30).read()
    if sha256(body).hexdigest() != SHA256:
        raise AssertionError("LLVM RV32 fixture hash changed")
    llvm = body.decode()
    functions = dict((name, args.count("i32")) for name, args in re.findall(r"^define i32 @(\w+)\(([^()]*)\)", llvm, re.M))
    asm, ir, oracle = work / "llvm-rv32.s", work / "llvm-rv32.ll", work / "llvm-reference.ll"
    ir.write_bytes(body)
    oracle.write_text(re.sub(r"(^define i32 @)(\w+)", r"\1reference_\2", llvm, flags=re.M))
    clang("riscv32", "-Wno-override-module", "-O2", "-S", ir, "-o", asm)
    checks, declarations = [], []
    for name, count in functions.items():
        args = ",".join(["unsigned"] * count)
        declarations.append(f"unsigned {name}({args}),reference_{name}({args});")
        if count == 1:
            actual = "v & 31" if name.endswith("negative_constant_lhs") and name.startswith(("sll", "sra", "srl")) else "v"
        else:
            other = "w & 31" if name in {"sll", "srl", "sra"} else "w"
            actual = f"v,{other}"
        checks.append(f"if({name}({actual})!=reference_{name}({actual}))return {len(checks)+1};")
    harness = "\n".join(declarations) + """
static int check(void){
    for(unsigned i=0;i<COUNT;i++)for(unsigned j=0;j<COUNT;j++){
        unsigned v=vectors[i],w=vectors[j];
""" + "\n".join(checks) + """
    }
    return 0;
}
"""
    options = signature_options(functions)
    for target in ("riscv32", "x86_64", "aarch64", "riscv64"):
        output, reference = work / f"llvm-{target}.o", work / f"llvm-{target}-reference.o"
        clang(target, "-Wno-override-module", "-O2", "-c", oracle, "-o", reference)
        run(TOOL, asm, "--from", "riscv32", *options, "--target", target, "--emit", "obj", "-o", output)
        executable(work, target, f"llvm-{target}.run", harness, output, reference)
    return len(functions)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-rv32-") as directory:
        work = Path(directory)
        compiler_matrix(work)
        instruction_edges(work)
        switch_tables(work)
        pointer_relocations(work)
        portable_cross_compile(work)
        if args.llvm_upstream:
            print(f"Passed {llvm_fixture(work)} pinned LLVM RV32 ALU functions on four targets.")
    print("Passed RV32 ILP32D output from Clang, native execution, six target ABIs, and reassembled RISC-V output.")
