"""Compare F16C results with native x86-64 and run the translations on seven targets."""

import argparse
from pathlib import Path
import re
import tempfile

from check import clang
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source


TYPES = """
typedef unsigned short H __attribute__((vector_size(16)));
typedef unsigned short Hwide __attribute__((vector_size(32)));
typedef float S __attribute__((vector_size(16)));
typedef float W __attribute__((vector_size(32)));
"""
UTILITIES = """
static unsigned bits(float value){
    union { float value; unsigned bits; } box={.value=value};
    return box.bits;
}
static float single(unsigned bits){
    union { float value; unsigned bits; } box={.bits=bits};
    return box.value;
}
static unsigned widen_reference(unsigned h){
    unsigned sign=(h&0x8000)<<16, exp=(h>>10)&31, frac=h&1023;
    if(exp==0) return sign|bits(frac*0x1p-24f);
    if(exp==31) return sign|0x7f800000|(frac<<13)|(frac?0x400000:0);
    return sign|((exp+112)<<23)|(frac<<13);
}
static unsigned le_word(const unsigned char *p){
    return (unsigned)p[0]|((unsigned)p[1]<<8);
}
"""
COMPILER = TYPES + """
H from_float(W a){return (H)__builtin_ia32_vcvtps2ph256(a,0);}
typedef _Float16 F16 __attribute__((vector_size(16)));
W from_half(H a){return __builtin_convertvector((F16)a,W);}
"""
COMPILER_HARNESS = TYPES + UTILITIES + """
H from_float(W);
W from_half(H);
static int check(void){
    H h={0,0x8000,1,0x8001,0x3c00,0x7c00,0xfabc,0x7c73};
    W expanded=from_half(h);
    H folded=from_float(expanded);
    for(unsigned i=0;i<8;i++){
        unsigned expected=h[i];
        if(i==7) expected|=0x200;
        if(bits(expanded[i])!=widen_reference(h[i]) || folded[i]!=expected) return 1;
    }
    return 0;
}
"""
HAND = """
.text
.globl widen4
widen4:
    vcvtph2ps %xmm0,%xmm0
    ret
.globl widen8
widen8:
    vcvtph2ps %xmm0,%ymm0
    ret
.globl load4
load4:
    vcvtph2ps 1(%rdi),%xmm0
    ret
.globl load8
load8:
    vcvtph2ps 1(%rdi,%rsi,2),%ymm0
    ret
.globl store4
store4:
    vcvtps2ph $3,%xmm0,1(%rdi)
    ret
.globl store8
store8:
    vcvtps2ph $3,%ymm0,1(%rdi,%rsi,2)
    ret
.globl load_const
load_const:
    vcvtph2ps half_data(%rip),%ymm0
    ret
.globl clear_upper
clear_upper:
    vcvtps2ph $0,%ymm0,%xmm0
    ret
.globl stack_convert
stack_convert:
    vcvtps2ph $0,%ymm0,-16(%rsp)
    vcvtph2ps -16(%rsp),%ymm0
    ret
.section .rodata
.p2align 4
half_data:
    .short 1,0x8000,0x3c00,0xbc00,0x7c00,0xfc00,0x7d22,0x7bff
"""
HAND_SIGNATURES = {
    "widen4": "f32x4(i16x8)", "widen8": "f32x8(i16x8)",
    "load4": "f32x4(ptr)", "load8": "f32x8(ptr,u64)", "store4": "void(ptr,f32x4)",
    "store8": "void(ptr,u64,f32x8)", "load_const": "f32x8()", "clear_upper": "i16x16(f32x8)",
    "stack_convert": "f32x8(f32x8)",
}
HAND_HARNESS = TYPES + UTILITIES + """
S widen4(H),load4(void*);
W widen8(H),load8(void*,u64),load_const(void),stack_convert(W);
Hwide clear_upper(W);
void store4(void*,S),store8(void*,u64,W);
typedef H (*Narrow8)(W);
typedef H (*Narrow4)(S);
DECLARATIONS

#ifdef __x86_64__
static int check_page_boundary(void){
    const long page=4096;
    register long fd __asm__("r8")=-1, offset __asm__("r9")=0;
    register long flags __asm__("r10")=0x22; /* MAP_PRIVATE | MAP_ANONYMOUS */
    long mapping=9; /* Linux x86-64 mmap */
    __asm__ volatile("syscall" : "+a"(mapping) : "D"(0L), "S"(2*page), "d"(3L),
                     "r"(flags), "r"(fd), "r"(offset) : "rcx","r11","memory");
    if(mapping<0) return 18;
    long protect=10; /* mprotect */
    __asm__ volatile("syscall" : "+a"(protect) : "D"(mapping+page), "S"(page), "d"(0L)
                     : "rcx","r11","memory");
    if(protect) return 19;
    unsigned char *end=(unsigned char *)(mapping+page);
    S a={1,2,3,4};
    W b={-1,-2,-3,-4,-5,-6,-7,-8};
    store4(end-9,a);
    S x=load4(end-9);
    store8(end-19,1,b);
    W y=load8(end-19,1);
    for(unsigned i=0;i<8;i++)
        if((i<4 && x[i]!=a[i]) || y[i]!=b[i]) return 20;
    return 0;
}
#endif

static int check(void){
    for(unsigned base=0;base<65536;base+=8){
        H input;
        for(unsigned i=0;i<8;i++) input[i]=base+i;
        W w=widen8(input);
        S s=widen4(input);
        for(unsigned i=0;i<8;i++)
            if(bits(w[i])!=widen_reference(input[i]) || (i<4 && bits(s[i])!=widen_reference(input[i]))) return 1;
    }
    /* Test below, at and above every positive binary16 midpoint and its negative mirror. */
    for(unsigned half=0;half<0x7c00;half++){
        float lo=single(widen_reference(half));
        float hi=half==0x7bff?65536.0f:single(widen_reference(half+1));
        unsigned mid=bits((lo+hi)*0.5f);
        W w={lo,single(mid-1),single(mid),single(mid+1)};
        for(unsigned i=0;i<4;i++) w[4+i]=single(bits(w[i])|0x80000000);
        for(unsigned mode=0;mode<5;mode++){
            H received=wide_modes[mode](w);
            H short_received=narrow_modes[mode]((S){w[4],w[5],w[6],w[7]});
            for(unsigned i=0;i<8;i++){
                unsigned lane=i%4, negative=i/4;
                unsigned nearest=lane==3 || (lane==2 && half%2);
                unsigned outward=mode==1 && negative || mode==2 && !negative;
                unsigned up=mode==0 || mode==4 ? nearest : outward && lane!=0;
                unsigned expected=(half+up)|(negative<<15);
                if(received[i]!=expected || (i>=4 && short_received[lane]!=expected)) return 2+mode;
                if(i<4 && short_received[4+i]) return 7;
            }
        }
    }
    W extra={single(0),single(0x80000000),single(1),single(0x80000001),
             single(0x7f7fffff),single(0xff7fffff),single(0x7f800001),single(0xffd0483a)};
    const H expected[5]={
        {0,0x8000,0,0x8000,0x7c00,0xfc00,0x7e00,0xfe82},
        {0,0x8000,0,0x8001,0x7bff,0xfc00,0x7e00,0xfe82},
        {0,0x8000,1,0x8000,0x7c00,0xfbff,0x7e00,0xfe82},
        {0,0x8000,0,0x8000,0x7bff,0xfbff,0x7e00,0xfe82},
        {0,0x8000,0,0x8000,0x7c00,0xfc00,0x7e00,0xfe82}
    };
    for(unsigned mode=0;mode<5;mode++){
        H result=wide_modes[mode](extra);
        for(unsigned i=0;i<8;i++) if(result[i]!=expected[mode][i]) return 8+mode;
    }

    unsigned char bytes[24], small[12];
    for(unsigned i=0;i<sizeof(bytes);i++) bytes[i]=0x5b;
    for(unsigned i=0;i<sizeof(small);i++) small[i]=0x5b;
    store4(small,(S){1.0009765625f,-1.0009765625f,0x1p-24f,-0.0f});
    store8(bytes,1,extra);
    for(unsigned i=0;i<sizeof(bytes);i++){
        unsigned char expected_byte=i>=3 && i<19?expected[3][(i-3)/2]>>(8*((i-3)%2)):0x5b;
        if(bytes[i]!=expected_byte) return 13;
    }
    if(small[0]!=0x5b || small[9]!=0x5b || small[10]!=0x5b || small[11]!=0x5b) return 14;
    const H small_values={0x3c01,0xbc01,1,0x8000};
    S s=load4(small);
    W wide=load8(bytes,1), c=load_const(), stack=stack_convert(extra);
    Hwide cleared=clear_upper(extra);
    const H literal={1,0x8000,0x3c00,0xbc00,0x7c00,0xfc00,0x7d22,0x7bff};
    for(unsigned i=0;i<8;i++){
        if(i<4 && (le_word(small+1+2*i)!=small_values[i] || bits(s[i])!=widen_reference(small_values[i]))) return 15;
        if(bits(wide[i])!=widen_reference(expected[3][i]) || bits(c[i])!=widen_reference(literal[i])) return 16;
        if(bits(stack[i])!=widen_reference(expected[0][i]) || cleared[i]!=expected[0][i] || cleared[i+8]) return 17;
    }
#ifdef __x86_64__
    return check_page_boundary();
#else
    return 0;
#endif
}
"""


def handwritten(work, runner):
    source = work / "half.s"
    assembly = [HAND]
    signatures = HAND_SIGNATURES.copy()
    declarations = []
    for bits, register, arg in ((128, "%xmm0", "f32x4"), (256, "%ymm0", "f32x8")):
        names = []
        for mode, imm in enumerate((0, 1, 2, 3, 255)):
            name = f"narrow_{bits}_{mode}"
            names.append(name)
            signatures[name] = f"i16x8({arg})"
            declarations.append(f"H {name}({'S' if bits == 128 else 'W'});")
            assembly.append(f".text\n.globl {name}\n{name}:\nvcvtps2ph ${imm},{register},%xmm0\nret\n")
        typ, name = ("Narrow4", "narrow_modes") if bits == 128 else ("Narrow8", "wide_modes")
        declarations.append(f"static {typ} {name}[] = {{{','.join(names)}}};")
    source.write_text("\n".join(assembly))
    translate(work, source, signatures, HAND_HARNESS.replace("DECLARATIONS", "\n".join(declarations)), runner=runner)


def upstream(work, runner):
    source = llvm_source("f16c", "976ab500625cebafe55bea30cea886c9e5c5b2e3730ab0b26b57b908b7572fb4",
                         filename="f16c-intrinsics.ll")
    bodies = {match[1]: match[0] for match in re.finditer(
        r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]+\)[^\n]*\{\n.*?^}", source, re.M | re.S)}
    signatures, declarations, checks = {}, [], []
    for suffix, lanes in (("128", 4), ("256", 8), ("128_m", 4), ("256_m", 8), ("128_m2", 4), ("128_m3", 4)):
        mnemonic = "test_x86_vcvtps2ph_" + suffix
        vector = "S" if lanes == 4 else "W"
        if suffix.isnumeric():
            signatures[mnemonic] = f"i16x8(f32x{lanes})"
            declarations.append(f"H {mnemonic}({vector});")
            checks.append(f'''
    H v{suffix}={mnemonic}(({vector}){{2,-4,0x1.002p0f,0x1.006p0f}});
    for(unsigned i=0;i<8;i++) if(v{suffix}[i]!=nearest[i]) return 1;
''')
        else:
            signatures[mnemonic] = f"void(ptr,f32x{lanes})"
            declarations.append(f"void {mnemonic}(void*,{vector});")
            checks.append(f'''
    for(unsigned i=0;i<16;i++) bytes[i]=0x55;
    {mnemonic}(bytes,({vector}){{2,-4,0x1.002p0f,0x1.006p0f}});
    for(unsigned i=0;i<8;i++) if(le_word(bytes+2*i)!=(i<{lanes}?truncated[i]:0x5555)) return 2;
''')
    fragments = [*(bodies[name] for name in signatures),
                 *(line for line in source.splitlines() if line.startswith("declare ")), "attributes #0 = { nounwind }"]
    constants = """
static int check(void){
    const H nearest={0x4000,0xc400,0x3c00,0x3c02};
    const H truncated={0x4000,0xc400,0x3c00,0x3c01};
    unsigned char bytes[16] __attribute__((aligned(16)));
"""
    harness = "\n".join([TYPES, UTILITIES, *declarations, constants, *checks, "return 0;\n}"])
    llvm_compile(work, "f16c", fragments, signatures, harness, runner=runner)
    print(f"Passed {len(signatures)} pinned LLVM F16C fixtures across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM F16C fixtures")
    options = parser.parse_args()
    features = Path("/proc/cpuinfo").read_text().split()
    runner = () if {"avx2", "f16c"}.issubset(features) else ("qemu-x86_64", "-cpu", "max")
    with tempfile.TemporaryDirectory(prefix="asmx-f16c-") as temp:
        work = Path(temp)
        src = work / "compiler.c"
        src.write_text(COMPILER)
        for opt in ("-O0", "-O2"):
            asm = work / f"half{opt}.s"
            clang("x86_64", opt, "-march=haswell", "-S", src, "-o", asm)
            translate(work, asm, {"from_float": "i16x8(f32x8)", "from_half": "f32x8(i16x8)"}, COMPILER_HARNESS, runner=runner)
        handwritten(work, runner)
        print("Passed all binary16 inputs, both vector widths and every signed midpoint in all rounding modes on seven targets.")
        if options.llvm_upstream:
            upstream(work, runner)
