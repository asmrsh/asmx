"""Execute RISC-V atomic translations on little- and big-endian targets."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run

SOURCES = ("riscv32", "riscv64")
TARGETS = ("x86_64", "aarch64", "riscv32", "riscv64", "s390x", "powerpc64")
SOURCE = """
typedef unsigned W;
W add_word(void *p,W n){return __atomic_fetch_add((W*)p,n,__ATOMIC_ACQ_REL);}
W cas_word(void *p,void *e,W n){return __atomic_compare_exchange_n((W*)p,(W*)e,n,0,__ATOMIC_ACQ_REL,__ATOMIC_ACQUIRE);}
W weak_word(void *p,void *e,W n){return __atomic_compare_exchange_n((W*)p,(W*)e,n,1,__ATOMIC_RELAXED,__ATOMIC_RELAXED);}
W xor_byte(void *p,W n){return __atomic_fetch_xor((unsigned char*)p,(unsigned char)n,__ATOMIC_SEQ_CST);}
W add_byte(void *p,W n){return __atomic_fetch_add((unsigned char*)p,(unsigned char)n,__ATOMIC_RELAXED);}
W swap_half(void *p,W n){return __atomic_exchange_n((unsigned short*)p,(unsigned short)n,__ATOMIC_RELAXED);}
W read_word(void *p){return __atomic_load_n((W*)p,__ATOMIC_ACQUIRE);}
void write_word(void *p,W n){__atomic_store_n((W*)p,n,__ATOMIC_RELEASE);}
W read_seq(void *p){return __atomic_load_n((W*)p,__ATOMIC_SEQ_CST);}
void write_seq(void *p,W n){__atomic_store_n((W*)p,n,__ATOMIC_SEQ_CST);}
#if __riscv_xlen == 64 || defined(ASMX_TEST_WIDE)
typedef __UINT64_TYPE__ D;
D add_double(void *p,D n){return __atomic_fetch_add((D*)p,n,__ATOMIC_RELAXED);}
W cas_double(void *p,void *e,D n){return __atomic_compare_exchange_n((D*)p,(D*)e,n,0,__ATOMIC_SEQ_CST,__ATOMIC_SEQ_CST);}
#endif
"""
SIGNATURES = dict(add_word="u32(ptr,u32)", cas_word="u32(ptr,ptr,u32)", weak_word="u32(ptr,ptr,u32)",
                  xor_byte="u32(ptr,u32)", add_byte="u32(ptr,u32)", swap_half="u32(ptr,u32)",
                  read_word="u32(ptr)", write_word="void(ptr,u32)", read_seq="u32(ptr)", write_seq="void(ptr,u32)")
WIDE = dict(add_double="u64(ptr,u64)", cas_double="u32(ptr,ptr,u64)")

BYTES = """
typedef unsigned char byte;
static unsigned byte_index(unsigned i,unsigned size){
#if GUEST_BIG_ENDIAN
    return size-1-i;
#else
    return i;
#endif
}
static void encode(byte *p,unsigned size,u64 n){
    for(unsigned i=0;i<size;i++) p[byte_index(i,size)]=(byte)(n>>(8*i));
}
static u64 decode(const byte *p,unsigned size){
    u64 n=0;
    for(unsigned i=0;i<size;i++) n|=(u64)p[byte_index(i,size)]<<(8*i);
    return n;
}
"""
DECLARATIONS = """
typedef unsigned W;
W add_word(void*,W),cas_word(void*,void*,W),weak_word(void*,void*,W);
W xor_byte(void*,W),add_byte(void*,W),swap_half(void*,W),read_word(void*),read_seq(void*);
void write_word(void*,W),write_seq(void*,W);
"""
HARNESS = BYTES + DECLARATIONS + """
#if WIDE
u64 add_double(void*,u64);
W cas_double(void*,void*,u64);
#endif
static int check(void){
    _Alignas(8) byte p[8],e[8];
    encode(p,4,0x80000001); encode(e,4,17);
    if(read_word(p)!=0x80000001 || add_word(p,2)!=0x80000001 || decode(p,4)!=0x80000003) return 1;
    if(cas_word(p,e,11) || decode(e,4)!=0x80000003 || !cas_word(p,e,11) || decode(p,4)!=11) return 2;
    if(weak_word(p,e,7) || decode(e,4)!=11) return 3;
    while(!weak_word(p,e,7)) if(decode(e,4)!=11) return 4;
    write_word(p,0x12345678);
    if(read_seq(p)!=0x12345678) return 5;
#if GUEST_BIG_ENDIAN
    if(xor_byte(p+1,1)!=0x34 || decode(p,4)!=0x12355678) return 5;
    if(add_byte(p+2,8)!=0x56 || decode(p,4)!=0x12355e78) return 6;
    if(swap_half(p+2,0x9988)!=0x5e78 || decode(p,4)!=0x12359988) return 7;
#else
    if(xor_byte(p+1,1)!=0x56 || decode(p,4)!=0x12345778) return 5;
    if(add_byte(p+2,8)!=0x34 || decode(p,4)!=0x123c5778) return 6;
    if(swap_half(p+2,0x9988)!=0x123c || decode(p,4)!=0x99885778) return 7;
#endif
    write_seq(p,0xa1b2c3d4);
    if(decode(p,4)!=0xa1b2c3d4) return 8;
#if WIDE
    encode(p,8,0x8000000000000003ULL); encode(e,8,7);
    if(add_double(p,4)!=0x8000000000000003ULL || decode(p,8)!=0x8000000000000007ULL) return 9;
    if(cas_double(p,e,7) || decode(e,8)!=0x8000000000000007ULL || !cas_double(p,e,7) || decode(p,8)!=7) return 10;
#endif
    return 0;
}
"""

THREADS = '#include <pthread.h>\n#include <stdint.h>\ntypedef uint64_t u64;\n' + BYTES + DECLARATIONS + """
static _Alignas(4) unsigned char counter[4], cas_counter[4], lanes[4], flag[4];
static unsigned payload;
enum { workers=6, increments=20000 };
static void *increment(void *arg){
    unsigned lane=(uintptr_t)arg%4;
    for(unsigned i=0;i<increments;i++){
        add_word(counter,1);
        add_byte(lanes+lane,1);
        _Alignas(4) byte expected[4];
        W n=read_word(cas_counter);
        encode(expected,4,n);
        while(!cas_word(cas_counter,expected,n+1)) n=(W)decode(expected,4);
    }
    return arg;
}
static void *producer(void *arg){
    for(unsigned n=1;n<=10000;n++){
        while(read_word(flag)!=0){}
        payload=n*17;
        write_word(flag,n);
    }
    return arg;
}
int main(void){
    pthread_t threads[workers];
    for(int i=0;i<workers;i++) if(pthread_create(&threads[i],0,increment,(void*)(uintptr_t)i)) return 1;
    for(int i=0;i<workers;i++) if(pthread_join(threads[i],0)) return 2;
    if(read_word(counter)!=workers*increments || read_word(cas_counter)!=workers*increments) return 3;
    for(unsigned lane=0;lane<4;lane++)
        if(lanes[lane]!=(unsigned char)(increments*(lane<2?2:1))) return 4;
    if(pthread_create(&threads[0],0,producer,0)) return 5;
    for(unsigned n=1;n<=10000;n++){
        while(read_word(flag)!=n){}
        if(payload!=n*17) return 6;
        write_word(flag,0);
    }
    return pthread_join(threads[0],0)!=0;
}
"""


def options(arch, signatures):
    return ["--from", arch, *(arg for name, contract in signatures.items()
                              for arg in ("--signature", f"{name}={contract}"))]


def execute(work, asm, arch, signatures, harness, targets, march=None, original=True):
    opts = options(arch, signatures)
    if march:
        opts += ["--source-march", march]
    if original:
        executable(work, arch, asm.stem + "-original", harness, asm)
    for target in targets:
        artifact = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *opts, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def compiler_sequences(work, arch):
    wide = arch == "riscv64"
    signatures = SIGNATURES | (WIDE if wide else {})
    source = work / "atomics.c"
    source.write_text(SOURCE)
    for optimization in ("-O0", "-O2"):
        asm = work / f"{arch}{optimization}.s"
        clang(arch, optimization, "-S", source, "-o", asm)
        targets = TARGETS if not wide else tuple(t for t in TARGETS if t != "riscv32")
        execute(work, asm, arch, signatures, f"#define WIDE {int(wide)}\n" + HARNESS, targets)
        ir = subprocess.check_output([TOOL, asm, *options(arch, signatures), "--emit", "ir"], text=True)
        for expected in ("atomicrmw add", "cmpxchg weak", "load atomic i32", "store atomic i32",
                         "fence acquire", "fence release", "fence seq_cst", "acq_rel acquire"):
            if expected not in ir:
                raise AssertionError(f"{asm.name} IR missing {expected}")
        tc = work / "threads.c"
        tc.write_text(THREADS)
        binary = work / (asm.stem + "-threads")
        clang("x86_64", "-O2", "-pthread", tc, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)


def extensions(work, arch):
    wide = arch == "riscv64"
    result = "u64" if wide else "u32"
    functions = {"extension_byte": f"{result}(ptr,u32)", "extension_half": f"{result}(ptr,u32)",
                 "extension_cas": f"{result}(ptr,u32,u32)", "extension_cas_byte": f"{result}(ptr,u32,u32)"}
    asm = work / f"{arch}-extensions.s"
    bodies = {
        "extension_byte": "amoadd.b.aq a0,a1,(a0)",
        "extension_half": "amomin.h.rl a0,a1,(a0)",
        "extension_cas": "amocas.w.aqrl a1,a2,(a0)\nmv a0,a1",
        "extension_cas_byte": "amocas.b a1,a2,(a0)\nmv a0,a1",
    }
    if wide:
        functions["extension_cas_double"] = "u64(ptr,u64,u64)"
        bodies["extension_cas_double"] = "amocas.d.aq a1,a2,(a0)\nmv a0,a1"
    asm.write_text(".text\n" + "".join(f".globl {name}\n{name}:\n{body}\nret\n" for name, body in bodies.items()))
    harness = BYTES + f"#define WIDE {int(wide)}\n" + """
#if WIDE
typedef u64 XL;
XL extension_cas_double(void*,XL,XL);
#else
typedef unsigned XL;
#endif
XL extension_byte(void*,unsigned),extension_half(void*,unsigned);
XL extension_cas(void*,unsigned,unsigned),extension_cas_byte(void*,unsigned,unsigned);
static int check(void){
    _Alignas(8) byte p[8];
    encode(p,4,0x123485fe);
    if(extension_byte(p,4)!=(XL)-2 || decode(p,4)!=0x12348502) return 1;
    if(extension_half(p,2)!=(XL)-31486 || decode(p,4)!=0x12348502) return 2;
    if(extension_cas_byte(p+1,0x85,0xa2)!=(XL)-123 || decode(p,4)!=0x1234a202) return 3;
    encode(p,4,0x81234567);
    if(extension_cas(p,1,2)!=(XL)(int)0x81234567U || decode(p,4)!=0x81234567) return 4;
    if(extension_cas(p,0x81234567,5)!=(XL)(int)0x81234567U || decode(p,4)!=5) return 5;
#if WIDE
    encode(p,8,0x812345678abcdef0ULL);
    if(extension_cas_double(p,0x812345678abcdef0ULL,71)!=0x812345678abcdef0ULL || decode(p,8)!=71) return 6;
#endif
    return 0;
}
"""
    march = f"rv{'64' if wide else '32'}gc_zabha_zacas"
    execute(work, asm, arch, functions, harness, ("x86_64", "aarch64", "s390x"), march, original=False)


def rv64_word_abi(work):
    asm = work / "rv64-word-abi.s"
    asm.write_text("""
.text
.globl word_inputs
word_inputs:
    ld t0,0(sp)
    sltz a0,a0
    sltz t0,t0
    slli t0,t0,1
    or a0,a0,t0
    ret
.globl word_result
word_result:
    addi sp,sp,-16
    sd ra,8(sp)
    call return_word
    ld ra,8(sp)
    addi sp,sp,16
    sltz a0,a0
    ret
.globl return_word
return_word:
    lui a0,0x80000
    ret
""")
    signatures = {"word_inputs": "u64(" + ",".join(["u32"] * 9) + ")",
                  "word_result": "u64()", "return_word": "u32()"}
    harness = """
u64 word_inputs(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
u64 word_result(void);
static int check(void){
    return word_inputs(0x80000000U,0,0,0,0,0,0,0,0x80000000U)!=3 || word_result()!=1;
}
"""
    execute(work, asm, "riscv64", signatures, harness, TARGETS)


def rejected(work):
    asm = work / "invalid.s"
    cases = [
        ("sc.w a4,a1,(a0)", "SC has no verified LR"),
        ("lr.w a3,(a0)\nsc.w a4,a1,(a0)", "requires a bounded retry loop"),
        (".Lagain:\nlr.w a3,(a0)\nsc.w a4,a1,(a1)\nbnez a4,.Lagain", "requires a bounded retry loop"),
        (".Lagain:\nlr.w a3,(a0)\nsw a1,0(a0)\nsc.w a4,a1,(a0)\nbnez a4,.Lagain", "requires a bounded retry loop"),
        (".Lagain:\nlr.w a3,(a0)\naddi a1,a1,1\nsc.w a4,a1,(a0)\nbnez a4,.Lagain", "requires a bounded retry loop"),
        (".Lagain:\nlr.w a3,(a0)\naddi a0,a0,4\nsc.w a4,a1,(a0)\nbnez a4,.Lagain", "requires a bounded retry loop"),
        (".Lagain:\nlr.w a3,(a0)\nbeqz a3,.Lwrite\nmv a1,a3\n.Lwrite:\nsc.w a4,a1,(a0)\nbnez a4,.Lagain",
         "requires a bounded retry loop"),
        ("amoadd.d a1,a1,(a0)", "width no larger than XLEN"),
        ("fence ir,rw", "unsupported RISC-V I/O fence"),
        ("fence.i", "unsupported"),
    ]
    for body, diagnostic in cases:
        asm.write_text(f".text\n.globl test\ntest:\n{body}\nret\n")
        proc = subprocess.run([TOOL, asm, *options("riscv32", {"test": "void(ptr,u32)"}), "--emit", "ir"],
                              capture_output=True, text=True)
        if proc.returncode == 0 or diagnostic not in proc.stderr:
            raise AssertionError(proc.stderr)


def llvm_harness(entries):
    declarations, cases = [], []
    for name, returned, width, parameters, action in entries:
        # The LLVM fixtures omit the C ABI extension attributes. Read the
        # whole register and mask the result to the declared LLVM bit width.
        kind = "u64" if width == 64 else "unsigned"
        result = "void" if returned == "void" else kind
        arguments = ", ".join(("void *", *([kind] * (parameters - 1))))
        declarations.append(f"{result} {name}({arguments});")
        mask = hex((1 << width) - 1)
        if action is None:
            cases.append(f"""
        {{
            u64 a=left&{mask}ULL, b=right&{mask}ULL;
            encode(p,{width//8},a);
            {name}(p,a^1,b);
            if(decode(p,{width//8})!=a) return 1;
            {name}(p,a,b);
            if(decode(p,{width//8})!=b) return 2;
        }}""")
            continue
        if action in {"max", "min", "umax", "umin", "maxu", "minu"}:
            sign = "sign" if action in {"max", "min"} else "0"
            compare = ">" if "max" in action else "<"
            value = f"(a^{sign}){compare}(b^{sign})?a:b"
        else:
            value = {"xchg": "b", "swap": "b", "add": "a+b", "sub": "a-b", "and": "a&b", "clear": "a&~b", "or": "a|b",
                     "xor": "a^b", "nand": "~(a&b)"}[action]
        operand = ("0" if "_0_" in name else "mask") if parameters == 1 else "b"
        invocation = f"{name}(p,b)" if parameters == 2 else f"{name}(p)"
        check_old = f"if(({invocation}&mask)!=a) return 3;" if returned != "void" else f"{invocation};"
        cases.append(f"""
        {{
            u64 mask={mask}ULL, sign={hex(1 << (width-1))}ULL;
            u64 a=left&mask, b={operand if parameters == 1 else "right&mask"};
            encode(p,{width//8},a);
            {check_old}
            if(decode(p,{width//8})!=(({value})&mask)) return 4;
        }}""")
    return BYTES + "\n".join(declarations) + """
static int check(void){
    _Alignas(8) byte p[8];
    for(unsigned i=0;i<COUNT;i++){
        u64 left=vectors[i],right=vectors[COUNT-1-i];
""" + "\n".join(cases) + "\n    }\n    return 0;\n}\n"


def upstream(work):
    base = UPSTREAM.rsplit("/", 1)[0]
    fixtures = {
        "atomic-rmw": "d68e2583c67d9261329350981a5ef0ec3f432ba114b2a4006375c2f2e3d1d4ab",
        "atomic-cmpxchg": "d0a1ac411d6754f45041c36bf2f941d04ade2a3832294a0ecd3aef9765004364",
        "atomic-rmw-discard": "b23602e24132d764e059355402651c9de99e73205eeb43a1842533917881ebcd",
    }
    definition = re.compile(r"^define (\w+) @(\w+)\(ptr %\w+(, [^)]*)?\)[^\n]*\n.*?^}", re.M | re.S)
    for fixture, digest in fixtures.items():
        with urlopen(f"{base}/{fixture}.ll", timeout=20) as response:
            data = response.read()
        if sha256(data).hexdigest() != digest:
            raise AssertionError(f"unexpected LLVM fixture hash for {fixture}")
        for arch in SOURCES:
            widths = []
            for match in definition.finditer(data.decode()):
                result, name, params = match.groups()
                width = re.search(r"\bi(8|16|32|64)\b", params or result)
                widths.append((match, int(width[1])))
            ignored = {match[2] for match, width in widths if arch == "riscv32" and width == 64}
            source = work / f"llvm-{fixture}-{arch}.ll"
            source.write_text(definition.sub(lambda match: "" if match[2] in ignored else match[0], data.decode()))
            entries, signatures = [], {}
            for match, width in widths:
                result, name, params = match.groups()
                if name in ignored:
                    continue
                count = params.count(",") + 1 if params else 1
                rmw = re.search(r"^\s*%\w+ = atomicrmw (\w+) ", match[0], re.M)
                entries.append((name, result, width, count, rmw[1] if rmw else None))
                kind = "u64" if width == 64 else "u32"
                signature_result = "void" if result == "void" else kind
                signatures[name] = f"{signature_result}({','.join(['ptr', *([kind] * (count-1))])})"
            if not entries:
                raise AssertionError(f"{fixture} did not provide any runnable functions")
            asm = source.with_suffix(".s")
            clang(arch, "-Wno-override-module", "-O2", "-S", source, "-o", asm)
            execute(work, asm, arch, signatures, llvm_harness(entries), ("x86_64", "aarch64", "s390x", "powerpc64"))
            print(f"Passed {len(entries)} pinned LLVM {fixture} functions for {arch}.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="compare three pinned LLVM atomic fixtures")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-rv-atomic-check-") as tmp:
        for source in SOURCES:
            compiler_sequences(Path(tmp), source)
            extensions(Path(tmp), source)
        rv64_word_abi(Path(tmp))
        rejected(Path(tmp))
        print("Passed RV32 and RV64 atomics across six target ABIs, Zabha/Zacas translations, "
              "RV64 word ABI, four threaded runs, and ten negative cases.", flush=True)
        if args.llvm_upstream:
            upstream(Path(tmp))
