"""Execute compiler-generated SIMD and portable vector operations on four targets."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run

RVV_RUNNER = ("env", "QEMU_CPU=rv64,v=true,vlen=128,elen=64", "qemu-riscv64")

SOURCES = """
typedef unsigned int words __attribute__((vector_size(16)));
typedef unsigned char bytes __attribute__((vector_size(16)));
typedef signed char signed_bytes __attribute__((vector_size(16)));
typedef float floats __attribute__((vector_size(16)));
void mix(words *out, const words *a, const words *b) { *out = ((*a + *b) ^ *a) << 5; }
void saturate(bytes *out, const bytes *a, const bytes *b) { *out = __builtin_elementwise_add_sat(*a, *b); }
void signed_saturate(signed_bytes *out, const signed_bytes *a, const signed_bytes *b) {
    *out = __builtin_elementwise_sub_sat(*a, *b);
}
void lane_order(words *out, const words *a) { *out = __builtin_shufflevector(*a, *a, 1, 0, 3, 2); }
void blend(floats *out, const floats *a, const floats *b, const floats *c) { *out = (*a * *b) + *c; }
void constant_mask(words *out, const words *a) {
    *out = *a ^ (words){0x45430201, 0x6f2e0d45, 0xffffff07, 0x80000030};
}
"""

REFERENCE = """
void mix(u64, u64, u64);
void saturate(u64, u64, u64);
void signed_saturate(u64, u64, u64);
void lane_order(u64, u64);
void blend(u64, u64, u64, u64);
void constant_mask(u64, u64);
static void put_word(unsigned char *p, unsigned bits) {
    for (unsigned i = 0; i < 4; ++i)
        p[i] = (unsigned char)(bits >> (8*i));
}
static unsigned word(const unsigned char *p) {
    unsigned value = 0;
    for (unsigned i = 0; i < 4; ++i)
        value |= (unsigned)p[i] << (8*i);
    return value;
}
static unsigned float_bits(float value) {
    union { float value; unsigned bits; } scalar = {.value = value};
    return scalar.bits;
}
static int check(void) {
    _Alignas(16) unsigned char a[16], b[16], c[16], out[16];
    const unsigned masks[] = {0x45430201, 0x6f2e0d45, 0xffffff07, 0x80000030};
    for (unsigned trial = 0; trial < COUNT; ++trial) {
        for (unsigned lane = 0; lane < 4; ++lane) {
            put_word(a+4*lane, (unsigned)vectors[(trial + lane) % COUNT]);
            put_word(b+4*lane, (unsigned)(vectors[(trial + lane * 7 + 3) % COUNT] >> 5));
        }
        mix((u64)out, (u64)a, (u64)b);
        for (unsigned lane = 0; lane < 4; ++lane) {
            unsigned x = word(a + 4*lane), y = word(b + 4*lane);
            if (word(out + 4*lane) != (((x+y)^x) << 5))
                return 1;
        }
        saturate((u64)out, (u64)a, (u64)b);
        for (unsigned i = 0; i < 16; ++i) {
            unsigned expected = (unsigned)a[i] + b[i];
            if (out[i] != (expected > 255 ? 255 : expected))
                return 2;
        }
        signed_saturate((u64)out, (u64)a, (u64)b);
        for (unsigned i = 0; i < 16; ++i) {
            int expected = (signed char)a[i] - (signed char)b[i];
            if ((signed char)out[i] != (expected > 127 ? 127 : expected < -128 ? -128 : expected))
                return 6;
        }
        lane_order((u64)out, (u64)a);
        for (unsigned i = 0; i < 4; ++i)
            if (word(out+4*i) != word(a+4*(i^1)))
                return 3;
        constant_mask((u64)out, (u64)a);
        for (unsigned i = 0; i < 4; ++i)
            if (word(out+4*i) != (word(a+4*i) ^ masks[i]))
                return 4;
        for (unsigned lane = 0; lane < 4; ++lane) {
            put_word(a+4*lane, float_bits((float)trial - 10.0f));
            put_word(b+4*lane, float_bits((float)lane * -0.5f));
            put_word(c+4*lane, float_bits(7.5f));
        }
        blend((u64)out, (u64)a, (u64)b, (u64)c);
        for (unsigned lane = 0; lane < 4; ++lane) {
            float expected = ((float)trial - 10.0f) * ((float)lane * -0.5f) + 7.5f;
            if (word(out+4*lane) != float_bits(expected))
                return 5;
        }
    }
    return 0;
}
"""


def native_matrix(work):
    source = work / "simd.c"
    source.write_text(SOURCES)
    flags = ("--signature", "mix=void(u64,u64,u64)", "--signature", "saturate=void(u64,u64,u64)",
             "--signature", "lane_order=void(u64,u64)", "--signature", "blend=void(u64,u64,u64,u64)",
             "--signature", "constant_mask=void(u64,u64)", "--signature", "signed_saturate=void(u64,u64,u64)")
    for source_arch in ARCHES:
        assembly = work / f"simd-{source_arch}.s"
        source_isa = ["-march=rv64gcv"] if source_arch == "riscv64" else []
        clang(source_arch, "-S", "-O2", "-ffp-contract=off", *source_isa, source, "-o", assembly)
        original = work / f"simd-original-{source_arch}.o"
        clang(source_arch, "-c", *source_isa, assembly, "-o", original)
        executable(work, source_arch, f"simd-original-{source_arch}", REFERENCE, original,
                   runner=RVV_RUNNER if source_isa else None)
        for target in (*ARCHES, "s390x"):
            obj = work / f"simd-{source_arch}-{target}.o"
            run(TOOL, assembly, "--from", source_arch, *flags, "--target", f"{target}-linux-gnu",
                "--emit", "obj", "-o", obj)
            executable(work, target, f"simd-{source_arch}-{target}", REFERENCE, obj)
        vector_obj = work / f"simd-{source_arch}-rvv.o"
        run(TOOL, assembly, "--from", source_arch, *flags, "--target", "riscv64",
            "--march", "rv64gcv", "--emit", "obj", "-o", vector_obj)
        instructions = subprocess.check_output(["llvm-objdump", "-d", "--mattr=+v", vector_obj], text=True)
        if not re.search(r"\bv(?:add|saddu|fmul)\.vv\b", instructions):
            raise RuntimeError(f"{source_arch}: no RVV arithmetic emitted for the vector target")
        executable(work, "riscv64", f"simd-{source_arch}-rvv", REFERENCE, vector_obj, runner=RVV_RUNNER)


def portable_matrix(work):
    source = work / "simd.pa"
    source.write_text("""
.func compute(dst, left, right)
    vload a, left, 0
    vload b, right, 0
    vadd.i32x4 sum, a, b
    vshuffle.i32x4 arranged, sum, b, 1, 0, 6, 5
    vextract.i32x4 last, arranged, 3
    vinsert.i32x4 inserted, arranged, 101, 2
    vsplat.i32x4 mask, 0xFFFFFFFF
    vxor.i32x4 inverted, inserted, mask
    vstore dst, 0, inverted
    ret last

.func low_half(dst, src) -> void
    vload.i32x2 pair, src, 0
    vsplat.i32x2 one, 1
    vadd.i32x2 bumped, pair, one
    vstore.i32x2 dst, 0, bumped
    ret
""")
    harness = """
u64 compute(u64,u64,u64);
void low_half(u64,u64);
static int check(void) {
    unsigned char left[16] = {1,0,0,0,2,0,0,0,3,0,0,0,4,0,0,0};
    unsigned char right[16] = {9,0,0,0,10,0,0,0,11,0,0,0,12,0,0,0};
    unsigned char out[16];
    unsigned char first[] = {243,245,154,245};
    if (compute((u64)out,(u64)left,(u64)right) != 10)
        return 1;
    for (unsigned n = 0; n < 16; ++n)
        if (out[n] != (n % 4 ? 255 : first[n/4]))
            return 2;
    low_half((u64)out, (u64)left);
    if (out[0] != 2 || out[4] != 3 || out[1] != 0 || out[7] != 0 || out[8] != first[2])
        return 3;
    return 0;
}
"""
    for target in (*ARCHES, "s390x"):
        obj = work / f"vector-portable-{target}.o"
        run(TOOL, source, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", obj)
        executable(work, target, f"vector-portable-{target}", harness, obj)


def rejected_configs(work):
    configurations = (
        ("beqz a0, .Lload\nvsetivli zero,4,e32,m1,ta,ma\n.Lload:\nvle32.v v8,(a0)",
         "undefined register $rvv_e32"),
        ("vsetivli zero,3,e32,m1,ta,ma", "requires 128 active bits"),
        ("vsetivli zero,4,e32,m1,ta,ma\nvle16.v v8,(a0)", "must match the configured SEW"),
        ("vsetivli zero,4,e32,m1,ta,ma\nvadd.vv v8,v8,v9,v0.t", "unsupported RVV instruction or masking mode"),
    )
    source = work / "rvv-invalid.s"
    for program, message in configurations:
        source.write_text(f".text\n.globl f\nf:\n{program}\nret\n")
        translation = subprocess.run([TOOL, source, "--from", "riscv64", "--signature", "f=void(u64)",
                                      "--emit", "ir"], capture_output=True, text=True)
        if not translation.returncode or message not in translation.stderr:
            raise RuntimeError(f"expected {message!r} for {program!r}, got {translation.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-vector-test-") as temporary:
        work = Path(temporary)
        native_matrix(work)
        portable_matrix(work)
        rejected_configs(work)
    print("Passed 12 native SIMD translations, 3 RVV target executions, and 4 portable vector targets.")
    print("Passed 4 RVV rejection cases.")
