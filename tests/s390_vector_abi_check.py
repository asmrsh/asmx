"""Exercise the s390x vector ABI through native callers on seven Linux targets."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from loong_check import TARGETS

SOURCE = """
typedef __UINT64_TYPE__ U;
typedef unsigned W __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(16)));
typedef __UINT64_TYPE__ Q __attribute__((vector_size(16)));
__attribute__((noinline))
W blend(W a,W b,U c) { return (a+b)^(W){c,c,c,c}; }
D sum_fp(D a,D b) { return a+b; }
__attribute__((noinline))
Q wide(Q a,Q b,Q c,Q d,Q e,Q f,Q g,Q h,U x,U y,U z,U w,U t,U r,Q i,Q j,float s) {
    return (((a-b)+(c-d))^((e+f)-(g+h)))+i-j+((Q){x+y,z+w}^(Q){t+r,(U)s});
}
Q invoke(Q a,Q b,Q c,Q d,Q e,Q f,Q g,Q h,U x,U y,U z,U w,U t,U r,Q i,Q j,float s) {
    return wide(a,b,c,d,e,f,g,h,x,y,z,w,t,r,i,j,s)^a;
}
extern W external(W,W,U);
W linked(W a,W b,U q) { return external(a,b,q)+b; }
W tail_linked(W a,W b,U q) { return external(a,b,q); }
W callback(W (*f)(W,W,U),W a,W b,U q) { return f(a,b,q)+a; }
W tail_callback(W (*f)(W,W,U),W a,W b,U q) { return f(a,b,q); }
"""
HARNESS = """
typedef unsigned W __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(16)));
typedef __UINT64_TYPE__ Q __attribute__((vector_size(16)));
W blend(W,W,u64);
D sum_fp(D,D);
Q wide(Q,Q,Q,Q,Q,Q,Q,Q,u64,u64,u64,u64,u64,u64,Q,Q,float);
Q invoke(Q,Q,Q,Q,Q,Q,Q,Q,u64,u64,u64,u64,u64,u64,Q,Q,float);
W linked(W,W,u64),tail_linked(W,W,u64);
W callback(W (*)(W,W,u64),W,W,u64),tail_callback(W (*)(W,W,u64),W,W,u64);
W external(W a,W b,u64 q) {
    unsigned n=(unsigned)q;
    return (a-b)+(W){n,n+1,n+2,n+3};
}
static W cb(W a,W b,u64 q) {
    unsigned n=(unsigned)q;
    return (a^b)+(W){2*n,n-1,n+7,n};
}
static W sample(unsigned n) {
    return (W){(unsigned)vectors[n%COUNT],(unsigned)(vectors[(n+7)%COUNT]>>8),
               (unsigned)vectors[(n+2)%COUNT],(unsigned)(vectors[(n+11)%COUNT]>>17)};
}
static int same(W a,W b) {
    for(unsigned k=0;k<4;k++) if (a[k]!=b[k]) return 0;
    return 1;
}
static int check(void) {
    for (unsigned n=0;n<COUNT;n++) {
        W a=sample(n), b=sample(n+1);
        Q q[10];
        for(unsigned i=0;i<10;i++) q[i]=(Q){vectors[(n+i)%COUNT],vectors[(n+3*i+7)%COUNT]};
        Q expected=(((q[0]-q[1])+(q[2]-q[3]))^((q[4]+q[5])-(q[6]+q[7])))+q[8]-q[9]+(Q){5^21,12^17};
        if(!same(blend(a,b,n),(a+b)^(W){n,n,n,n})) return 1;
        Q wx=wide(q[0],q[1],q[2],q[3],q[4],q[5],q[6],q[7],2,3,5,7,8,13,q[8],q[9],17.0f);
        if(wx[0]!=expected[0] || wx[1]!=expected[1]) return 2;
        Q ix=invoke(q[0],q[1],q[2],q[3],q[4],q[5],q[6],q[7],2,3,5,7,8,13,q[8],q[9],17.0f);
        if(ix[0]!=(expected[0]^q[0][0]) || ix[1]!=(expected[1]^q[0][1])) return 3;
        if(!same(linked(a,b,n),external(a,b,n)+b) || !same(tail_linked(a,b,n),external(a,b,n))) return 4;
        if(!same(callback(cb,a,b,n),cb(a,b,n)+a) || !same(tail_callback(cb,a,b,n),cb(a,b,n))) return 5;
    }
    D x=sum_fp((D){3.375,-7.0},(D){1.125,0.25});
    if(x[0]!=4.5 || x[1]!=-6.75) return 6;
    return 0;
}
"""


def module_options(callback_lines):
    small = "i32x4(i32x4,i32x4,u64)"
    wide = "i64x2(" + ",".join(["i64x2"] * 8 + ["u64"] * 6 + ["i64x2", "i64x2", "f32"]) + ")"
    cb = "i32x4(u64,i32x4,i32x4,u64)"
    signatures = [f"{name}={small}" for name in ("blend", "linked", "tail_linked")]
    signatures += [f"wide={wide}", f"invoke={wide}", f"callback={cb}", f"tail_callback={cb}",
                   "sum_fp=f64x2(f64x2,f64x2)"]
    options = [part for sig in signatures for part in ("--signature", sig)]
    options += ["--extern", f"external={small}"]
    for line in callback_lines:
        options.extend(("--indirect", f"{line}={small}"))

    return options

def compiler_module(work):
    source = work / "vector-abi.c"
    source.write_text(SOURCE)
    asm = work / "vector-abi.s"
    clang("s390x", "-march=z15", "-O2", "-S", source, "-o", asm)
    callback_lines = [i for i, raw in enumerate(asm.read_text().splitlines(), 1)
                      if re.fullmatch(r"\s*(?:basr\s+%r14,\s*%r\d+|br\s+%r[0-9])", raw)]
    assert len(callback_lines) == 2
    options = module_options(callback_lines)

    original = work / "original.o"
    clang("s390x", "-march=z15", "-c", asm, "-o", original)
    executable(work, "s390x", "original", HARNESS, original, "-march=z15")
    for target in TARGETS:
        artifact = work / f"module-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--source-march", "z15", *options,
            "--target", target, "--emit", "obj", "-o", artifact)
        flags = ("-march=z13",) if target == "s390x" else ()
        executable(work, target, artifact.stem, HARNESS, artifact, *flags)
    attributes = subprocess.check_output(("readelf", "-A", work / "module-s390x.o"), text=True)
    if "Tag_GNU_S390_ABI_Vector: hardware" not in attributes:
        raise AssertionError(f"s390x output lacks the hardware vector ABI ELF attribute: {attributes}")


def byte_order(work):
    asm = work / "register-bytes.s"
    asm.write_text("""
.text
.globl reg_bytes
reg_bytes:
    vst %v24,0(%r2)
    br %r14
.globl fp_bits
fp_bits:
    vl %v24,0(%r2)
    br %r14
.globl byte_roundtrip
byte_roundtrip:
    vlr %v24,%v26
    br %r14
""")
    signatures = ("--signature", "reg_bytes=void(u64,i32x4)", "--signature", "fp_bits=f32x4(u64)",
                  "--signature", "byte_roundtrip=i8x16(i8x16,i8x16)")
    harness = """
typedef unsigned W __attribute__((vector_size(16)));
typedef unsigned char B __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
void reg_bytes(unsigned char*,W);
F fp_bits(unsigned char*);
B byte_roundtrip(B,B);
static int check(void) {
    _Alignas(16) unsigned char data[16];
    const unsigned char expected[16]={0x3f,0x80,0,0,0xc0,0x10,0,0,0x3e,0x80,0,0,0x40,0xe0,0,0};
    reg_bytes(data,(W){0x3f800000,0xc0100000,0x3e800000,0x40e00000});
    for(unsigned i=0;i<16;i++) if(data[i]!=expected[i]) return 1;
    F v=fp_bits(data);
    if(v[0]!=1.0f || v[1]!=-2.25f || v[2]!=0.25f || v[3]!=7.0f) return 2;
    B a={0},b={0},r;
    for(unsigned i=0;i<16;i++) b[i]=7+3*i;
    r=byte_roundtrip(a,b);
    for(unsigned i=0;i<16;i++) if(r[i]!=b[i]) return 3;
    return 0;
}
"""
    original = work / "bytes-original.o"
    clang("s390x", "-march=z13", "-c", asm, "-o", original)
    executable(work, "s390x", "bytes-original", harness, original, "-march=z13")
    for target in TARGETS:
        artifact = work / f"bytes-{target}.o"
        run(TOOL, asm, "--from", "s390x", *signatures, "--target", target, "--emit", "obj", "-o", artifact)
        flags = ("-march=z13",) if target == "s390x" else ()
        executable(work, target, artifact.stem, harness, artifact, *flags)


def portable_roundtrip(work):
    source = work / "typed.pa"
    source.write_text("""
.extern external(a:i32x4,b:i32x4,n:u64) -> i32x4
.func add(a:i32x4,b:i32x4) -> i32x4
    vadd.i32x4 result, a, b
    ret result
.func transform(a:i32x4,b:i32x4,n:u64) -> i32x4
    call summed, add, a, b
    call transformed, external, summed, b, n
    vxor.i32x4 result, transformed, a
    ret result
""")
    harness = """
typedef unsigned W __attribute__((vector_size(16)));
W add(W,W);
W transform(W,W,u64);
W external(W a,W b,u64 n) { return a^b^(W){n+1,n+3,n+5,n+7}; }
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        unsigned j=(i+2)%COUNT;
        W a={(unsigned)vectors[i],7+3*i,1,i}, b={9,(unsigned)vectors[j],i+7,19};
        W x=add(a,b), y=transform(a,b,i);
        W expected=external(a+b,b,i)^a;
        for(unsigned k=0;k<4;k++) {
            if(x[k]!=a[k]+b[k] || y[k]!=expected[k]) return 1;
        }
    }
    return 0;
}
"""
    asm = work / "portable-vector.s"
    run(TOOL, source, "--target", "s390x", "-o", asm)
    for target in TARGETS:
        flags = ("-march=z13",) if target == "s390x" else ()
        original = work / f"portable-{target}.o"
        run(TOOL, source, "--target", target, "--emit", "obj", "-o", original)
        executable(work, target, original.stem, harness, original, *flags)
        recovered = work / f"recovered-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--signature", "add=i32x4(i32x4,i32x4)",
            "--signature", "transform=i32x4(i32x4,i32x4,u64)", "--extern", "external=i32x4(i32x4,i32x4,u64)",
            "--target", target, "--emit", "obj", "-o", recovered)
        executable(work, target, recovered.stem, harness, recovered, *flags)


def rejected(work):
    asm = work / "bad.s"
    cases = (
        (".text\nf:\n br %r14\n", "f=i32x4(i32x4)", ("--source-march", "z10"), "require a z13"),
        (".text\nf:\n br %r14\n", "f=i32x4(i32x4)", ("--target", "s390x", "--march", "z10"), "require a z13"),
        (".text\nf:\n br %r14\n.gnu_attribute 8,1# software ABI\n",
         "f=i32x4(i32x4)", (), "require the hardware vector ABI"),
        (".text\nf:\n br %r14\n", "f=i32x4()", (), "undefined register v24_head"),
    )
    for source, signature, options, diagnostic in cases:
        asm.write_text(source)
        result = subprocess.run((TOOL, asm, "--from", "s390x", "--signature", signature, "--emit", "ir", *options),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((signature, options, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-s390-vector-abi-") as temp:
        work = Path(temp)
        compiler_module(work)
        byte_order(work)
        portable_roundtrip(work)
        rejected(work)
    print("Passed 28 typed vector ABI translations, original QEMU executions, and 4 rejection cases.")
