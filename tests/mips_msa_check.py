"""Compare Release 5 MSA assembly with original execution on an MSA CPU."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from mips_check import MIPS, TARGETS

SOURCE = """
typedef unsigned char B __attribute__((vector_size(16)));
typedef unsigned short H __attribute__((vector_size(16)));
typedef unsigned V __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(16)));
void byte_add(B *o,const B *a,const B *b){*o=*a+*b;}
void half_sub(H *o,const H *a,const H *b){*o=*a-*b;}
void words(V *o,const V *a,const V *b){*o=(*a**b)^(*a<<7);}
void floats(F *o,const F *a,const F *b){*o=*a+*b;}
void doubles(D *o,const D *a,const D *b){*o=*a**b;}
"""

HAND = """
.text
.set noreorder
.set nomacro
.set msa
.globl raw_word
raw_word:
    ld.b $w0,0($4)
    jr $ra
    copy_u.w $2,$w0[0]
.globl lane_word
lane_word:
    ld.w $w0,0($4)
    jr $ra
    copy_u.w $2,$w0[0]
.globl split_alias
split_alias:
    dmtc1 $5,$f0
    insert.d $w0[1],$6
    jr $ra
    st.d $w0,0($4)
.globl scalar_alias
scalar_alias:
    ld.d $w0,0($4)
    jr $ra
    dmfc1 $2,$f0
.globl shuffle
shuffle:
    ld.w $w0,0($5)
    ld.w $w1,0($6)
    ilvr.w $w2,$w0,$w1
    shf.w $w2,$w2,27
    jr $ra
    st.w $w2,0($4)
.globl masked
masked:
    ld.w $w0,0($5)
    ld.w $w1,0($6)
    adds_u.w $w2,$w0,$w1
    clt_u.w $w0,$w0,$w1
    bsel.v $w0,$w1,$w2
    jr $ra
    st.w $w0,0($4)
.globl unaligned
unaligned:
    ld.w $w0,0($5)
    srli.w $w0,$w0,16
    jr $ra
    st.w $w0,0($4)
"""

HARNESS = """
typedef __UINT32_TYPE__ u32;
void byte_add(void*,const void*,const void*),half_sub(void*,const void*,const void*);
void words(void*,const void*,const void*),floats(void*,const void*,const void*),doubles(void*,const void*,const void*);
u64 raw_word(const void*),lane_word(const void*),scalar_alias(const void*);
void split_alias(void*,u64,u64),shuffle(void*,const void*,const void*),masked(void*,const void*,const void*);
void unaligned(void*,const void*);
static void put(unsigned char *p,unsigned n,u64 x){
    for(unsigned i=0;i<n;i++) p[i]=(unsigned char)(x>>(8*(SOURCE_BIG?n-1-i:i)));
}
static u64 get(const unsigned char *p,unsigned n){
    u64 val=0;
    for(unsigned i=0;i<n;i++) val|=(u64)p[i]<<(8*(SOURCE_BIG?n-1-i:i));
    return val;
}
static int check(void){
    _Alignas(16) unsigned char a[32],b[32],out[32];
    for(unsigned i=0;i<16;i++){a[i]=(unsigned char)(15*i+3);b[i]=(unsigned char)(93*i+4);}
    byte_add(out,a,b);
    for(unsigned i=0;i<16;i++) if(out[i]!=(unsigned char)(a[i]+b[i])) return 1;
    half_sub(out,a,b);
    for(unsigned i=0;i<16;i+=2) if(get(out+i,2)!=(unsigned short)(get(a+i,2)-get(b+i,2))) return 2;
    words(out,a,b);
    for(unsigned i=0;i<16;i+=4){
        u32 x=(u32)get(a+i,4),y=(u32)get(b+i,4);
        if(get(out+i,4)!=((x*y)^(x<<7))) return 3;
    }
    if(lane_word(a)!=get(a,4)) return 4;
    if(raw_word(a)!=((u64)a[0]|(u64)a[1]<<8|(u64)a[2]<<16|(u64)a[3]<<24)) return 5;
    if(scalar_alias(a)!=get(a,8)) return 6;
    split_alias(out,0x1020304050607080ULL,0xabcdef1122334455ULL);
    if(get(out,8)!=0x1020304050607080ULL || get(out+8,8)!=0xabcdef1122334455ULL) return 7;
    shuffle(out,a,b);
    if(get(out,4)!=get(a+4,4) || get(out+4,4)!=get(b+4,4)
      || get(out+8,4)!=get(a,4) || get(out+12,4)!=get(b,4)) return 8;
    for(unsigned i=0;i<16;i+=4){put(a+i,4,i==0?0xfffffff0:0x1234+i);put(b+i,4,0xfffffff1+i);}
    masked(out,a,b);
    for(unsigned i=0;i<16;i+=4){
        u64 x=get(a+i,4), y=get(b+i,4), sum=x+y;
        if(get(out+i,4)!=(x<y?(sum>0xffffffff?0xffffffff:sum):y)) return 9;
    }
    a[16]=0xA5;out[0]=0xBB;out[17]=0xCC;
    unaligned(out+1,a+1);
    if(out[0]!=0xBB || out[17]!=0xCC) return 10;
    for(unsigned i=1;i<17;i+=4) if(get(out+i,4)!=(get(a+i,4)>>16)) return 11;
    for(unsigned i=0;i<4;i++){
        union {float f;u32 u;} x={.f=(float)i-2.5f},y={.f=4.0f*(float)i};
        put(a+4*i,4,x.u);put(b+4*i,4,y.u);
    }
    floats(out,a,b);
    for(unsigned i=0;i<4;i++){
        union {float f;u32 u;} expect={.f=5.0f*(float)i-2.5f};
        if(get(out+4*i,4)!=expect.u) return 12;
    }
    for(unsigned i=0;i<2;i++){
        union {double f;u64 u;} x={.f=(double)i+1.25},y={.f=-8.0};
        put(a+8*i,8,x.u);put(b+8*i,8,y.u);
    }
    doubles(out,a,b);
    for(unsigned i=0;i<2;i++){
        union {double f;u64 u;} expect={.f=-10.0-8.0*(double)i};
        if(get(out+8*i,8)!=expect.u) return 13;
    }
    return 0;
}
"""

COUNTS = dict(byte_add=3, half_sub=3, words=3, floats=3, doubles=3, raw_word=1, lane_word=1,
              split_alias=3, scalar_alias=1, shuffle=3, masked=3, unaligned=2)
OUTPUT_POINTER = {"byte_add", "half_sub", "words", "floats", "doubles", "split_alias", "shuffle", "masked", "unaligned"}
OPTIONS = tuple(arg for name, count in COUNTS.items()
                for arg in ("--signature", f"{name}=void({','.join(['u64'] * count)})" if name in OUTPUT_POINTER
                            else f"{name}={count}"))


def check_arch(work, arch):
    source, assembly = work / "msa.c", work / f"msa-{arch}.s"
    source.write_text(SOURCE)
    clang(arch, "-march=mips64r5", "-mmsa", "-mnan=2008", "-O2", "-S", source, "-o", assembly)
    code = assembly.read_text()
    for op in ("addv.b", "subv.h", "mulv.w", "fadd.w", "fmul.d"):
        if f"\t{op}\t" not in code:
            raise AssertionError(f"Clang did not emit {op}")
    marker = code.index('\t.section\t".note.GNU-stack"')
    assembly.write_text(code[:marker] + HAND + "\n" + code[marker:])
    harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + HARNESS
    executable(work, arch, f"original-{arch}", harness, assembly, "-march=mips64r6", "-mmsa", "-mnan=2008",
               runner=[f"qemu-{arch}", "-cpu", "I6400"])
    for target in TARGETS:
        artifact = work / f"msa-{arch}-{target}.o"
        run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def rejected(work):
    assembly = work / "bad-msa.s"
    for body, diagnostic in (
        ("ld.d $w0,0($4)\ndmtc1 $5,$f0\nst.d $w0,0($4)", "undefined register $msa0_"),
        ("ldi.b $w24,0", "modified callee-saved registers"),
        ("ld.w $w0,3($4)", "signed scaled 10-bit field"),
        ("ld.b $w0,0($4)\ncopy_u.b $2,$w0[16]", "invalid MIPS MSA lane"),
    ):
        assembly.write_text(f".text\n.set noreorder\n.globl test\ntest:\n{body}\njr $ra\nnop\n")
        result = subprocess.run((TOOL, assembly, "--from", "mips64el", "--signature", "test=void(u64,u64)",
                                 "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


def vector_abi(work, arch, pic):
    mode = "pic" if pic else "absolute"
    source, assembly = work / "msa-abi.c", work / f"msa-abi-{arch}-{mode}.s"
    source.write_text("""
typedef __UINT64_TYPE__ U;
typedef unsigned V __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
V combine(U x,V a,V b){return (a+b)^((unsigned)x);}
V stack_vector(U a,U b,U c,U d,U e,U f,U g,V value,U trailing){
    return value+((unsigned)(a^g^trailing));
}
extern V provider(U,V,V);
V send_vector(U x,V a,V b){return provider(x,a,b)+(unsigned)x;}
V vector_callback(V (*fn)(U,V,V),V a,V b){return fn(19,a,b)-b;}
F vector_float(F a,F b){return a*b+a;}
""")
    clang(arch, "-march=mips64r5", "-mmsa", "-mnan=2008", "-O2", "-S", source, "-o", assembly, mips_pic=pic)
    rows = assembly.read_text().splitlines()
    start = next(i for i, row in enumerate(rows) if row.startswith("vector_callback:"))
    jalr = next(i for i, row in enumerate(rows[start:], start + 1) if re.fullmatch(r"\s*jalr\s+\$25", row))
    options = ("--signature", "combine=i32x4(u64,i32x4,i32x4)",
               "--signature", "stack_vector=i32x4(u64,u64,u64,u64,u64,u64,u64,i32x4,u64)",
               "--signature", "send_vector=i32x4(u64,i32x4,i32x4)",
               "--signature", "vector_callback=i32x4(u64,i32x4,i32x4)",
               "--signature", "vector_float=f32x4(f32x4,f32x4)",
               "--extern", "provider=i32x4(u64,i32x4,i32x4)", "--indirect", f"{jalr}=i32x4(u64,i32x4,i32x4)")
    harness = """
typedef unsigned V __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
V combine(u64,V,V),send_vector(u64,V,V);
V stack_vector(u64,u64,u64,u64,u64,u64,u64,V,u64);
V vector_callback(V(*)(u64,V,V),V,V);
F vector_float(F,F);
V provider(u64 x,V a,V b){return (b-a)^(unsigned)(x*13);}
static int check(void){
    V a={0,1,0xdeadbeefU,0xfffffff1U},b={4,0xffffffffU,99,6};
    for(unsigned j=0;j<COUNT;j++){
        u64 x=vectors[j];
        V m=combine(x,a,b), n=send_vector(x,a,b), s=stack_vector(3,4,5,6,7,8,9,b,x);
        V expect_m=(a+b)^(unsigned)x, expect_n=provider(x,a,b)+(unsigned)x;
        V expect_s=b+(unsigned)(3^9^x);
        V via_pointer=vector_callback(provider,a,b), expect_pointer=provider(19,a,b)-b;
        for(unsigned i=0;i<4;i++)
            if(m[i]!=expect_m[i] || n[i]!=expect_n[i] || s[i]!=expect_s[i] || via_pointer[i]!=expect_pointer[i]) return 1;
    }
    F x=vector_float((F){1.25f,0.0f,9.0f,-12.5f},(F){3.0f,4.0f,5.0f,-2.0f});
    if(x[0]!=5.0f || x[1]!=0.0f || x[2]!=54.0f || x[3]!=12.5f) return 2;
    return 0;
}
"""
    executable(work, arch, assembly.stem + "-original", harness, assembly, "-march=mips64r6", "-mmsa", "-mnan=2008",
               runner=[f"qemu-{arch}", "-cpu", "I6400"], mips_pic=pic)
    for target in TARGETS:
        artifact = work / f"{assembly.stem}-to-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        flags = ("-march=z13",) if target == "s390x" else ()
        executable(work, target, artifact.stem, harness, artifact, *flags, mips_pic=pic and target in MIPS)


def roundtrip(work, arch):
    source = work / "msa-roundtrip.pa"
    source.write_text("""
.func add(a:i32x4,b:i32x4) -> i32x4
    vadd.i32x4 out, a, b
    ret out
""")
    asm = work / f"portable-{arch}.s"
    restored = work / f"portable-{arch}-aarch64.o"
    run(TOOL, source, "--target", arch, "--emit", "asm", "-o", asm)
    run(TOOL, asm, "--from", arch, "--signature", "add=i32x4(i32x4,i32x4)",
        "--target", "aarch64", "--emit", "obj", "-o", restored)
    harness = """
typedef unsigned V __attribute__((vector_size(16)));
V add(V,V);
static int check(void){
    V result=add((V){0xffffffffU,23,5,7},(V){3,100,9,11});
    return result[0]!=2 || result[1]!=123 || result[2]!=14 || result[3]!=18;
}
"""
    executable(work, arch, asm.stem, harness, asm)
    executable(work, "aarch64", restored.stem, harness, restored)


def upstream_bitcasts(work):
    url = UPSTREAM.split("/llvm/test/", 1)[0] + "/llvm/test/CodeGen/Mips/msa/bitcast.ll"
    with urlopen(url, timeout=20) as response:
        raw = response.read()
    if sha256(raw).hexdigest() != "ea9a5bb7e901c8259056e1b42466228d49e61df71edff4e74b880974c2b25d66":
        raise AssertionError("unexpected LLVM MSA bitcast fixture hash")
    source = work / "msa-bitcast.ll"
    source.write_bytes(raw)
    cases = re.findall(r"^define void @(v\d+[if]\d+)_to_(v\d+[if]\d+)\(", raw.decode(), re.MULTILINE)
    if len(cases) != 49:
        raise AssertionError("expected 49 LLVM vector bitcast cases")
    names = [f"{start}_to_{end}" for start, end in cases]
    declarations = "\n".join(f"void {name}(void*,void*);" for name in names)
    opts = tuple(token for name in names for token in ("--signature", f"{name}=void(u64,u64)"))
    def phase(spelling):
        kind, width = re.search(r"([if])(\d+)$", spelling).groups()
        return f"{int(width) // 8},{int(kind == 'f')}"
    records = ",\n".join(f"{{{name},{phase(start)},{phase(end)}}}" for name, (start, end) in zip(names, cases, strict=True))
    for arch in MIPS:
        asm = work / f"llvm-msa-{arch}.s"
        clang(arch, "-Wno-override-module", "-march=mips64r5", "-mmsa", "-mnan=2008", "-O2", "-S", source, "-o", asm)
        harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + declarations + """
typedef void (*test_fn)(void*,void*);
static const struct {test_fn fn;unsigned from,from_fp,to,to_fp;} cases[]={
""" + records + """
};
static void twice(unsigned char *p,unsigned size,unsigned floating){
    if(floating && size==2) return;
    for(unsigned start=0;start<16;start+=size){
        u64 bits=0;
        for(unsigned j=0;j<size;j++) bits|=(u64)p[start+j]<<(8*(SOURCE_BIG?size-1-j:j));
        if(floating && size==4){
            union {__UINT32_TYPE__ bits;float f;} v={.bits=(__UINT32_TYPE__)bits};
            v.f+=v.f;
            bits=v.bits;
        }else if(floating){
            union {u64 bits;double f;} v={.bits=bits};
            v.f+=v.f;
            bits=v.bits;
        }else bits+=bits;
        for(unsigned j=0;j<size;j++) p[start+j]=(unsigned char)(bits>>(8*(SOURCE_BIG?size-1-j:j)));
    }
}
static int check(void){
    _Alignas(16) unsigned char input[16],result[16],expected[16];
    for(unsigned i=0;i<sizeof(cases)/sizeof(*cases);i++) for(unsigned seed=0;seed<12;seed++){
        for(unsigned j=0;j<16;j++) input[j]=expected[j]=(unsigned char)(1+((j*5+seed)%17));
        twice(expected,cases[i].from,cases[i].from_fp);
        twice(expected,cases[i].to,cases[i].to_fp);
        cases[i].fn(input,result);
        for(unsigned j=0;j<16;j++) if(result[j]!=expected[j]) return i+1;
    }
    return 0;
}
"""
        executable(work, arch, asm.stem + "-original", harness, asm, "-march=mips64r6", "-mmsa", "-mnan=2008",
                   runner=[f"qemu-{arch}", "-cpu", "I6400"])
        for target in TARGETS:
            artifact = work / f"{asm.stem}-to-{target}.o"
            run(TOOL, asm, "--from", arch, *opts, "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, artifact.stem, harness, artifact)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM MSA bitcast fixture")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-msa-") as tmp:
        work = Path(tmp)
        for arch in MIPS:
            check_arch(work, arch)
            for pic in (False, True):
                vector_abi(work, arch, pic)
            roundtrip(work, arch)
        rejected(work)
        if opts.llvm_upstream:
            upstream_bitcasts(work)
            print("Passed 49 pinned LLVM MSA bitcast functions per byte order on nine targets.")
    print("Passed twelve MIPS MSA functions per source byte order on nine targets and four rejection checks.")
    print("Passed five N64 vector ABI functions in PIC and non-PIC modes on nine targets and two round-trips.")
