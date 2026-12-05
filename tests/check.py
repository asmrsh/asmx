#!/usr/bin/env python3
"""Run the native translation matrix and compare pinned LLVM ALU fixtures."""

import argparse
import hashlib
from pathlib import Path
import random
import re
import subprocess
import tempfile
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
TOOL = ROOT / "asmx"
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu64.ll")
SHA256 = "b63f36002302c20b411d6a80b1c8e6ed076e2fb23ce4eaa85c527e1c71324a76"
ARCHES = ("x86_64", "aarch64", "riscv64")
RUNNERS = {"sparc": ["qemu-sparc"], "sparcv9": ["qemu-sparc64"], "loongarch64": ["qemu-loongarch64"], "x86_64": [], "aarch64": ["qemu-aarch64"], "riscv64": ["qemu-riscv64"], "riscv32": ["qemu-riscv32"], "s390x": ["qemu-s390x"],
           "i386": ["qemu-i386"],
           "mips64": ["qemu-mips64"], "mips64el": ["qemu-mips64el"], "mips": ["qemu-mips"], "mipsel": ["qemu-mipsel"],
           "armv7": ["qemu-arm"], "powerpc": ["qemu-ppc"], "powerpc64le": ["qemu-ppc64le"], "powerpc64": ["qemu-ppc64"]}
POWER_EXIT = ('register unsigned long r0 __asm__("r0") = 1;'
              'register unsigned long r3 __asm__("r3") = code;'
              '__asm__ volatile("sc" :: "r"(r0), "r"(r3) : "cr0", "memory");')
MIPS_EXIT = ('register unsigned long v0 __asm__("$2") = 5058;'
             'register unsigned long a0 __asm__("$4") = code;'
             '__asm__ volatile("syscall" :: "r"(v0), "r"(a0) : "memory");')
MIPS_O32_EXIT = MIPS_EXIT.replace("5058", "4001")
EXIT = {
    "sparcv9": 'register unsigned long o0 __asm__("o0") = code;'
               'register unsigned long g1 __asm__("g1") = 1;'
               '__asm__ volatile("ta 0x6d" :: "r"(o0), "r"(g1) : "memory");',
    "sparc": 'register unsigned long o0 __asm__("o0") = code;'
             'register unsigned long g1 __asm__("g1") = 1;'
             '__asm__ volatile("ta 0x10" :: "r"(o0), "r"(g1) : "memory");',
    "mips": MIPS_O32_EXIT,
    "mipsel": MIPS_O32_EXIT,
    "mips64": MIPS_EXIT,
    "mips64el": MIPS_EXIT,
    "powerpc64le": POWER_EXIT,
    "powerpc64": POWER_EXIT,
    "powerpc": POWER_EXIT,
    "x86_64": '__asm__ volatile("syscall" :: "a"(60UL), "D"(code) : "rcx", "r11", "memory");',
    "i386": '__asm__ volatile("int $0x80" :: "a"(1U), "b"((unsigned)code) : "memory");',
    "aarch64": 'register unsigned long r0 __asm__("x0") = code;'
               'register unsigned long r8 __asm__("x8") = 93;'
               '__asm__ volatile("svc #0" :: "r"(r0), "r"(r8) : "memory");',
    "armv7": 'register unsigned long r0 __asm__("r0") = code;'
             'register unsigned long r7 __asm__("r7") = 1;'
             '__asm__ volatile("svc #0" :: "r"(r0), "r"(r7) : "memory");',
    "s390x": 'register unsigned long r2 __asm__("r2") = code;'
             '__asm__ volatile("svc 1" :: "r"(r2) : "memory");',
    "loongarch64": 'register unsigned long r0 __asm__("a0") = code;'
                   'register unsigned long r7 __asm__("a7") = 93;'
                   '__asm__ volatile("syscall 0" :: "r"(r0), "r"(r7) : "memory");',
    **dict.fromkeys(("riscv32", "riscv64"),
                    'register unsigned long r0 __asm__("a0") = code;'
                    'register unsigned long r7 __asm__("a7") = 93;'
                    '__asm__ volatile("ecall" :: "r"(r0), "r"(r7) : "memory");'),
}
VECTORS = [0, 1, 31, 63, 64, (1 << 31) - 1, 1 << 31, 1 << 63, (1 << 64) - 1]
RANDOM = random.Random(42)
VECTORS.extend(RANDOM.getrandbits(64) for _ in range(35))
SHIFT_SOURCES = {
    "x86_64": ("x86:LE:64:default", "movq %rdi, %rax\nshlq %cl, %rax\nretq"),
    "aarch64": ("AARCH64:LE:64:v8A", "lsl x0, x0, x3\nret"),
    "riscv64": ("RISCV:LE:64:default", "sll a0, a0, a3\nret"),
}
FIXTURES = (
    "addi", "slti", "sltiu", "xori", "ori", "andi", "slli", "srli", "srai",
    "add", "sub", "sll", "slt", "sltu", "xor", "srl", "sra", "or", "and", "sraiw_i64",
)


def run(*command):
    subprocess.run(command, check=True)


def clang(arch, *options, mips_pic=False):
    suffix = {"armv7": "gnueabihf", "mips64": "gnuabi64", "mips64el": "gnuabi64"}.get(arch, "gnu")
    triple = f"{arch}-linux-{suffix}"
    if arch in {"powerpc64le", "powerpc64"}:
        abi = ("-mabi=elfv2", "-mcpu=pwr8")
    elif arch in {"mips", "mipsel"}:
        abi = ("-march=mips32r2", "-mabi=32")
        abi += ("-fPIC",) if mips_pic else ("-mno-abicalls", "-fno-pic", "-G0")
    elif arch in {"mips64", "mips64el"}:
        abi = ("-march=mips64r2", "-mabi=64")
        abi += ("-fPIC",) if mips_pic else ("-mno-abicalls", "-fno-pic", "-G0")
    elif arch == "sparc":
        abi = ("-mcpu=v8",)
    elif arch == "i386":
        abi = ("-march=i686", "-fno-pic", "-fno-pie")
    else:
        abi = ()
    run("clang", "--no-default-config", f"--target={triple}", *abi, *options)


def executable(work, arch, name, body, *artifacts, runner=None, mips_pic=False, linker=None):
    harness = work / f"{name}.c"
    binary = work / name
    inputs = ", ".join(f"{value}{'ULL' if arch in {'riscv32', 'sparc', 'powerpc'} else 'UL'}" for value in VECTORS)
    entry = "asmx_pic_entry" if mips_pic else "_start"
    startup = r'''
__asm__(".text\n.set push\n.set noreorder\n.option pic0\n.globl _start\n_start:\n"
        "dla $25,asmx_pic_entry\njr $25\nnop\n.option pic2\n.set pop\n");
''' if mips_pic else ""
    if arch in {"mips", "mipsel"}:
        startup = startup.replace("dla $25", "la $25")
    harness.write_text(f"""
typedef __UINT64_TYPE__ u64;
static const u64 vectors[] = {{ {inputs} }};
#define COUNT (sizeof(vectors) / sizeof(*vectors))
{body}
{startup}
_Noreturn void {entry}(void) {{
    u64 code = check();
    {EXIT[arch]}
    __builtin_unreachable();
}}
""")
    flags = ["-mstackrealign"] if arch in {"x86_64", "i386"} else []
    if arch in {"mips", "mipsel", "mips64", "mips64el"}:
        flags.append("-Wl,-e,_start")
    linker_flag = f"--ld-path={linker}" if linker else "-fuse-ld=lld"
    clang(arch, linker_flag, "-nostdlib", "-static", "-ffreestanding", "-fno-stack-protector", "-O2",
          *flags, str(harness), *artifacts, "-o", str(binary), mips_pic=mips_pic)
    run(*(RUNNERS[arch] if runner is None else runner), binary)


def translation_matrix(work):
    portable = ROOT / "examples" / "mix.pa"
    check = """
u64 mix(u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j)
            if (mix(vectors[i], vectors[j]) != ((vectors[i] * vectors[j]) ^ vectors[i]))
                return 1;
    return 0;
}
"""
    for source in ARCHES:
        assembly = work / f"mix-{source}.s"
        run(TOOL, portable, "--target", source, "-o", assembly)
        executable(work, source, f"portable-{source}", check, assembly)
        for target in ARCHES:
            artifact = work / f"mix-{source}-{target}.o"
            run(TOOL, assembly, "--from", source, "--args", "2",
                "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, f"{source}-{target}", check, artifact)
    extra = work / "powerpc64.o"
    run(TOOL, portable, "--target", "powerpc64le-linux-gnu", "--emit", "obj", "-o", extra)
    header = subprocess.check_output(["llvm-readelf", "-h", extra], text=True)
    if "PowerPC64" not in header:
        raise RuntimeError("expected a PowerPC64 object")


def call_matrix(work):
    check = """
u64 call_pair(u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            u64 a = vectors[i], b = vectors[j];
            if (call_pair(a, b) != 9 * a + 4 * b)
                return 1;
        }
    return 0;
}
"""
    for source in ARCHES:
        assembly = ROOT / "examples" / "native" / f"call_pair-{source}.s"
        executable(work, source, f"original-call-{source}", check, assembly)
        for target in ARCHES:
            artifact = work / f"call-{source}-{target}.o"
            run(TOOL, assembly, "--from", source, "--signature", "call_pair=2",
                "--signature", "step=2", "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, f"call-{source}-{target}", check, artifact)


def generated_call_matrix(work):
    original = work / "source_calls.c"
    original.write_text("""
typedef unsigned long u64;
__attribute__((noinline)) u64 step(u64 a, u64 b) { return (a * b) ^ a; }
u64 apply(u64 a, u64 b) { return step(step(a, b), b); }
""")
    check = """
u64 apply(u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            u64 a = vectors[i], b = vectors[j], first = a * b ^ a;
            if (apply(a, b) != (first * b ^ first))
                return 1;
        }
    return 0;
}
"""
    for source in ARCHES:
        assembly = work / f"generated-call-{source}.s"
        clang(source, "-S", "-O2", original, "-o", assembly)
        executable(work, source, f"original-generated-call-{source}", check, original)
        for target in ARCHES:
            artifact = work / f"generated-call-{source}-{target}.o"
            run(TOOL, assembly, "--from", source, "--signature", "step=2",
                "--signature", "apply=2", "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, f"generated-call-{source}-{target}", check, artifact)


def memory_matrix(work):
    reference = """
extern u64 bias_bytes(u64, u64, u64);
#ifdef PORTABLE
extern u64 bias_twice(u64, u64, u64);
extern u64 unaligned_words(u64);
#endif
static int check(void) {
    unsigned char bytes[65];
    for (u64 len = 0; len < sizeof(bytes); ++len)
        for (u64 i = 0; i < COUNT; ++i) {
            u64 sum = 0, second = 0, bias = vectors[i];
            for (u64 j = 0; j < sizeof(bytes); ++j) {
                unsigned char original = (unsigned char)(j * 17 + len * 9);
                bytes[j] = original;
                if (j < len) {
                    sum += original;
                    second += (unsigned char)(original + bias);
                }
            }
            u64 address = (u64)bytes;
#ifdef PORTABLE
            if (bias_twice(address, len, bias) != sum + second)
                return 1;
#else
            if (bias_bytes(address, len, bias) != sum)
                return 1;
#endif
            for (u64 j = 0; j < sizeof(bytes); ++j) {
                u64 expected = j * 17 + len * 9;
                if (j < len)
#ifdef PORTABLE
                    expected += 2 * bias;
#else
                    expected += bias;
#endif
                if (bytes[j] != (unsigned char)expected)
                    return 2;
            }
        }
#ifdef PORTABLE
    for (unsigned j = 0; j < sizeof(bytes); ++j)
        bytes[j] = (unsigned char)(0x80 + j);
    if (unaligned_words((u64)bytes) != 0x8887868584838281UL)
        return 3;
    const unsigned char expected[] = {0x80, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87,
                                     0x88, 0x89, 0x81, 0x82, 0xff, 0xff, 0xff, 0xff,
                                     0xff, 0xff, 0x82, 0x83, 0x14, 0x15, 0x96};
    for (unsigned j = 0; j < sizeof(expected); ++j)
        if (bytes[j] != expected[j])
            return 4;
#endif
    return 0;
}
"""
    portable = work / "memory.pa"
    portable.write_text((ROOT / "examples" / "bias_bytes.pa").read_text() + """
.func unaligned_words(data)
    load64 value, data, 1
    load16s signed, data, 1
    store64 data, 10, signed
    load32 word, data, 2
    xor32 low, word, 0x90900000
    store32 data, 18, low
    ret value
""")
    for arch in (*ARCHES, "s390x"):
        artifact = work / f"portable-memory-{arch}.o"
        run(TOOL, portable, "--target", f"{arch}-linux-gnu", "--emit", "obj", "-o", artifact)
        executable(work, arch, f"portable-memory-{arch}", "#define PORTABLE\n" + reference, artifact)
    for source in ARCHES:
        assembly = ROOT / "examples" / "native" / f"bias_bytes-{source}.s"
        executable(work, source, f"original-memory-{source}", reference, assembly)
        for target in ARCHES:
            artifact = work / f"memory-{source}-{target}.o"
            run(TOOL, assembly, "--from", source, "--args", "3",
                "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, f"memory-{source}-{target}", reference, artifact)


def branch_edges(work):
    instructions = {
        "x86_64": ("cmpl %esi, %edi\n", "jb .Lbelow", "jl .Lbelow",
                   "movq $0, %rax\nret", "movq $1, %rax\nret"),
        "aarch64": ("cmp w0, w1\n", "b.lo .Lbelow", "b.lt .Lbelow",
                    "mov x0, #0\nret", "mov x0, #1\nret"),
        "riscv64": ("slli a0, a0, 32\nslli a1, a1, 32\n",
                    "bltu a0, a1, .Lbelow", "blt a0, a1, .Lbelow",
                    "li a0, 0\nret", "li a0, 1\nret"),
    }
    for arch, (compare, unsigned, signed, false, true) in instructions.items():
        for kind, branch in [("unsigned", unsigned), ("signed", signed)]:
            assembly = work / f"below-{arch}-{kind}.s"
            assembly.write_text(f"below:\n{compare}{branch}\n{false}\n.Lbelow:\n{true}\n")
            output = work / f"below-{arch}-{kind}.o"
            run(TOOL, assembly, "--from", arch, "--args", "2", "--target", "x86_64",
                "--emit", "obj", "-o", output)
            value_type = "unsigned" if kind == "unsigned" else "int"
            check = f"""
u64 below(u64, u64);
static int check(void) {{
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j)
            if (below(vectors[i], vectors[j]) != (({value_type})vectors[i] < ({value_type})vectors[j]))
                return 1;
    return 0;
}}
"""
            executable(work, "x86_64", f"branch-{arch}-{kind}", check, output)


def shift_edges(work, sleigh):
    check = """
u64 shift(u64, u64, u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j)
            if (shift(vectors[i], 0, 0, vectors[j]) != (vectors[i] << (vectors[j] & 63)))
                return 1;
    return 0;
}
"""
    for arch, (language, instructions) in SHIFT_SOURCES.items():
        assembly = work / f"shift-{arch}.s"
        assembly.write_text(f".text\n.globl shift\nshift:\n{instructions}\n")
        translated = work / f"shift-{arch}.o"
        run(TOOL, assembly, "--from", arch, "--args", "4", "--target", "x86_64",
            "--emit", "obj", "-o", translated)
        executable(work, "x86_64", f"shift-edge-{arch}", check, translated)
        if sleigh:
            check_pcode_shift(work, arch, language, assembly)


def check_pcode_shift(work, arch, language, assembly):
    import pypcode

    obj = work / "sleigh.o"
    raw = work / "sleigh.text"
    clang(arch, "-c", assembly, "-o", obj)
    run("llvm-objcopy", "--dump-section", f".text={raw}", obj)
    operations = pypcode.Context(language).translate(raw.read_bytes()).ops
    opcode = pypcode.OpCode
    masks = {("const", 63)}
    masked = set()
    shift_uses_mask = False
    for op in operations:
        inputs = [(value.space.name, value.offset) for value in op.inputs]
        if op.opcode == opcode.INT_SUB and inputs == [("const", 64), ("const", 1)]:
            masks.add((op.output.space.name, op.output.offset))
        if op.opcode == opcode.INT_AND and any(value in masks for value in inputs):
            masked.add((op.output.space.name, op.output.offset))
        if op.opcode == opcode.INT_LEFT and inputs[1] in masked:
            shift_uses_mask = True
    if not shift_uses_mask:
        raise RuntimeError(f"{arch}: SLEIGH did not produce a masked shift count")
    if operations[-1].opcode != opcode.RETURN:
        raise RuntimeError(f"{arch}: SLEIGH did not decode the function return")


def sleigh_frontend(work):
    source = ROOT / "examples" / "native" / "mix-armv7.s"
    check = """
u64 mix_armv7(u64, u64, u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            unsigned a = vectors[i], b = vectors[j], c = vectors[COUNT - j - 1], d = vectors[(i + j) % COUNT];
            u64 expected = ((a + b) ^ c) * d;
            if (mix_armv7(vectors[i], vectors[j], vectors[COUNT - j - 1], vectors[(i + j) % COUNT]) != expected)
                return 1;
        }
    return 0;
}
"""
    for arch in (*ARCHES, "armv7"):
        artifact = work / f"armv7-via-sleigh-{arch}.o"
        run(TOOL, source, "--from", "armv7", "--args", "4", "--target", arch, "--emit", "obj", "-o", artifact)
        executable(work, arch, f"armv7-via-sleigh-{arch}", check, artifact)
    arithmetic = work / "arm-flags.s"
    arithmetic.write_text("""
.globl flags
flags:
    adds r2, r0, r1
    mov r0, #0
    orrcs r0, r0, #1
    orrvs r0, r0, #2
    orrmi r0, r0, #4
    orreq r0, r0, #8
    bx lr
""")
    check_flags = """
#ifdef ORIGINAL_ARM
unsigned flags(unsigned, unsigned);
#else
u64 flags(u64, u64);
#endif
static int check(void) {
    for (unsigned i = 0; i < COUNT; ++i)
        for (unsigned j = 0; j < COUNT; ++j) {
            unsigned a = vectors[i], b = vectors[j], sum = a + b;
            long long signed_sum = (long long)(int)a + (int)b;
            unsigned expected = ((u64)a + b > 0xffffffffULL)
                | ((signed_sum > 2147483647LL || signed_sum < -2147483648LL) << 1)
                | ((sum >> 31) << 2) | ((sum == 0) << 3);
            if (flags(a, b) != expected) return 1;
        }
    return 0;
}
"""
    executable(work, "armv7", "arm-original-flags", "#define ORIGINAL_ARM\n" + check_flags, arithmetic)
    for arch in (*ARCHES, "armv7", "s390x"):
        artifact = work / f"arm-flags-{arch}.o"
        run(TOOL, arithmetic, "--from", "armv7", "--args", "2", "--target", arch, "--emit", "obj", "-o", artifact)
        executable(work, arch, f"arm-flags-{arch}", check_flags, artifact)
    bad = work / "bad-armv7.s"
    for instruction, expected in [
        ("add r0, pc, #4", "PC-relative"),
        ("ldr r0, [r1]", "unsupported ARMv7 instruction"),
        ("add r4, r0, r1", "return with modified callee-saved registers: r4"),
        ("add r0, r0, r2", "undefined register r2"),
        ("adcs r0, r0, r1", "undefined register CY"),
        ("b #256", "branch target is outside"),
        ("bx r0", "indirect call requires --indirect 2=SIGNATURE"),
    ]:
        bad.write_text(f"f:\n {instruction}\n bx lr\n")
        failed = subprocess.run([TOOL, bad, "--from", "armv7", "--args", "2", "--emit", "ir"],
                                capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"unexpected SLEIGH diagnostic: {failed.stderr}")


def sleigh_control_and_memory(work, thumb=False):
    c_source = work / "arm-scan.c"
    c_source.write_text("""
unsigned scan(unsigned count, int cutoff, const signed char *src) {
    unsigned sum = 0;
    while (count--) {
        int value = *src++;
        if (value > cutoff)
            sum += value;
    }
    return sum;
}
""")
    scan = work / "arm-scan.s"
    clang("armv7", "-mthumb" if thumb else "-marm", "-O2", "-fno-vectorize", "-fno-slp-vectorize", "-S",
          c_source, "-o", scan)
    update = work / "arm-update.s"
    update.write_text((".thumb\n.thumb_func\n" if thumb else "") + """
.globl update
update:
    cmp r0, #0
""" + ("    it eq\n" if thumb else "") + """\
    bxeq lr
    mov r12, #0
1:
    ldrsh r3, [r1], #2
    asrs r3, r3, r2
    adc r12, r12, r3
    strh r12, [r1, #-2]
    subs r0, r0, #1
    bne 1b
    mov r0, r12
    bx lr
""")
    harness = """
#ifdef ORIGINAL_ARM
unsigned scan(unsigned, int, const signed char *);
unsigned update(unsigned, unsigned char *, unsigned);
#define SCAN(n, cutoff, buf) scan(n, cutoff, (const signed char *)(buf) + 2)
#define UPDATE(n, buf, shift) update(n, (buf) + 2, shift)
#else
u64 scan(u64, u64, u64, u64);
u64 update(u64, u64, u64, u64);
#define SCAN(n, cutoff, buf) scan(n, cutoff, 2, (u64)(__UINTPTR_TYPE__)(buf))
#define UPDATE(n, buf, shift) update(n, 2, shift, (u64)(__UINTPTR_TYPE__)(buf))
#endif
static const unsigned counts[] = {0, 1, 7, 17};
static const unsigned shifts[] = {1, 7, 15, 16, 31, 32, 33, 63, 255};
static int check(void) {
    _Alignas(4) unsigned char bytes[36];
    for (unsigned k = 0; k < sizeof(counts)/sizeof(*counts); ++k) {
        unsigned count = counts[k];
        for (unsigned i = 0; i < sizeof(bytes); ++i)
            bytes[i] = (unsigned char)(120 + 19*i);
        const int cutoffs[] = {-129, -50, 0, 45, 126, 127, (-2147483647 - 1), 2147483647};
        for (unsigned c = 0; c < sizeof(cutoffs)/sizeof(*cutoffs); ++c) {
            unsigned sum = 0;
            for (unsigned i = 0; i < count; ++i) {
                int value = (signed char)bytes[2+i];
                if (value > cutoffs[c]) sum += value;
            }
            if (SCAN(count, cutoffs[c], bytes) != sum) return 1;
        }
        for (unsigned s = 0; s < sizeof(shifts)/sizeof(*shifts); ++s) {
            unsigned shift = shifts[s];
            unsigned sum = 0;
            unsigned short expected[17];
            for (unsigned i = 0; i < sizeof(bytes); ++i)
                bytes[i] = (unsigned char)(120 + 19*i);
            for (unsigned i = 0; i < count; ++i) {
                int value = (short)(bytes[2+2*i] | bytes[3+2*i] << 8);
                unsigned clamped = shift > 32 ? 32 : shift;
                unsigned carry = ((unsigned)value >> (clamped - 1)) & 1;
                int shifted = clamped == 32 ? -(value < 0) : value >> clamped;
                sum += shifted + carry;
                expected[i] = (unsigned short)sum;
            }
            if (UPDATE(count, bytes, shift) != sum) return 2;
            for (unsigned i = 0; i < count; ++i)
                if ((bytes[2+2*i] | bytes[3+2*i] << 8) != expected[i]) return 3;
            if (bytes[0] != 120 || bytes[1] != 139) return 4;
        }
    }
    return 0;
}
"""
    executable(work, "armv7", "arm-original-cfg-memory", "#define ORIGINAL_ARM\n" + harness, scan, update)
    targets = (*ARCHES, "armv7", "s390x") + (("thumbv7",) if thumb else ())
    for arch in targets:
        artifacts = []
        for source in (scan, update):
            artifact = work / f"{source.stem}-{arch}.o"
            run(TOOL, source, "--from", "armv7", "--args", "3", "--arm-memory", "--target", arch,
                "--emit", "obj", "-o", artifact)
            artifacts.append(artifact)
        executable(work, "armv7" if arch == "thumbv7" else arch, f"arm-cfg-memory-{arch}", harness, *artifacts)


def thumb_encodings(work):
    source = work / "thumb-it.s"
    body = """\
.globl choose
choose:
    cmp r0, #0
    ite eq
    moveq r0, r1
    addne.w r0, r0, r1
    cbnz r0, 1f
    movw r0, #0x1234
1:
    bx lr
"""
    original = work / "thumb-original-it.s"
    original.write_text(".syntax unified\n.thumb\n.thumb_func\n" + body)
    source.write_text(body)
    harness = """
#ifdef ORIGINAL_ARM
unsigned choose(unsigned, unsigned);
#else
u64 choose(u64, u64);
#endif
static int check(void) {
    for (unsigned i = 0; i < COUNT; ++i)
        for (unsigned j = 0; j < COUNT; ++j) {
            unsigned a = vectors[i], b = vectors[j];
            unsigned result = a ? a+b : b;
            if (choose(a,b) != (result ? result : 0x1234)) return 1;
        }
    return 0;
}
"""
    executable(work, "armv7", "thumb-original-it", "#define ORIGINAL_ARM\n" + harness, original)
    for arch in (*ARCHES, "s390x", "thumbv7"):
        artifact = work / f"thumb-it-{arch}.o"
        run(TOOL, source, "--from", "thumbv7", "--args", "2", "--target", arch, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if arch == "thumbv7" else arch, f"thumb-it-{arch}", harness, artifact)
    emitted = subprocess.check_output([TOOL, source, "--from", "thumbv7", "--args", "2", "--target", "thumbv7"],
                                      text=True)
    if not re.search(r"(?m)^\s*\.code\s+16\b", emitted):
        raise RuntimeError("thumbv7 target did not emit Thumb assembly")
    for text, diagnostic in (
        ("b .Linside\ncmp r0,#0\nit eq\n.Linside:\nmoveq r0,r1\nbx lr", "direct branch into a Thumb IT block"),
        ("b .Lwide+2\n.Lwide:\nmovw r0,#0x1234\nbx lr", "branch target is outside"),
        ("mov r0,r1\n.arm\nbx lr", "switching between ARM and Thumb"),
    ):
        source.write_text(f"f:\n{text}\n")
        failure = subprocess.run([TOOL, source, "--from", "thumbv7", "--args", "2", "--emit", "ir"],
                                 capture_output=True, text=True)
        if failure.returncode != 1 or diagnostic not in failure.stderr:
            raise RuntimeError(f"expected {diagnostic!r} for {text!r}, got {failure.stderr!r}")


def sleigh_multiple_transfers(work):
    source = work / "arm-copy-multiple.s"
    body = """\
.globl copy_multiple
copy_multiple:
    ldmia r0!, {r2,r3}
    stmia r1!, {r2,r3}
    ldrd r2,r3,[r0]
    eor r2,r2,r3
    strd r2,r3,[r1]
    mov r0,r2
    bx lr
"""
    harness = """
#ifdef ORIGINAL_ARM
unsigned copy_multiple(unsigned char *, unsigned char *);
#define COPY(buf) copy_multiple((buf), (buf)+16)
#else
u64 copy_multiple(u64, u64, u64);
#define COPY(buf) copy_multiple(0, 16, (u64)(__UINTPTR_TYPE__)(buf))
#endif
static int check(void) {
    for (unsigned n = 0; n < COUNT; ++n) {
        _Alignas(8) unsigned char buf[32];
        for (unsigned i = 0; i < 32; ++i)
            buf[i] = i < 16 ? (unsigned char)(vectors[n] >> (8*(i%8))) ^ (3*i) : 0;
        u64 result = COPY(buf);
        u64 expected = 0;
        for (unsigned i = 0; i < 16; ++i) {
            unsigned byte = buf[i];
            if (i >= 8 && i < 12) {
                byte ^= buf[i+4];
                expected |= (u64)byte << (8*(i-8));
            }
            if (buf[16+i] != byte) return 1;
        }
        if (result != expected) return 2;
    }
    return 0;
}
"""
    for mode in ("armv7", "thumbv7"):
        state = ".arm\n" if mode == "armv7" else ".thumb\n.thumb_func\n"
        source.write_text(".syntax unified\n" + state + body)
        executable(work, "armv7", f"{mode}-original-copy-multiple", "#define ORIGINAL_ARM\n" + harness, source)
        for arch in (*ARCHES, "s390x", "thumbv7"):
            artifact = work / f"{mode}-copy-multiple-{arch}.o"
            run(TOOL, source, "--from", mode, "--args", "2", "--arm-memory", "--target", arch,
                "--emit", "obj", "-o", artifact)
            executable(work, "armv7" if arch == "thumbv7" else arch, f"{mode}-copy-multiple-{arch}", harness, artifact)


def sleigh_stack_frames(work):
    c_source = work / "arm-frame.c"
    c_source.write_text("""
unsigned framed(unsigned a, unsigned b, unsigned c, unsigned d,
                unsigned e, unsigned f, unsigned g) {
    volatile unsigned local[3];
    __asm__ volatile("" ::: "r4", "r5");
    local[0] = a + e;
    local[1] = b ^ f;
    local[2] = c + g + d;
    return local[0] + local[1] * local[2];
}
""")
    harness = """
#ifdef ORIGINAL_ARM
unsigned framed(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
#define FRAMED(a,b,c,d,e,f,g) framed(a,b,c,d,e,f,g)
#else
u64 framed(u64,u64,u64,u64,u64,u64,u64,u64);
#define FRAMED(a,b,c,d,e,f,g) framed(a,b,c,d,e,f,g,0)
#endif
static int check(void) {
    for (unsigned i = 0; i < COUNT; ++i) {
        unsigned a = vectors[i], b = vectors[(i+1) % COUNT], c = vectors[(i+2) % COUNT];
        unsigned d = vectors[(i+3) % COUNT], e = vectors[(i+4) % COUNT];
        unsigned f = vectors[(i+5) % COUNT], g = vectors[(i+6) % COUNT];
        unsigned expected = (a + e) + (b ^ f) * (c + g + d);
        if (FRAMED(a,b,c,d,e,f,g) != expected) return 1;
    }
    return 0;
}
"""
    for source_mode in ("armv7", "thumbv7"):
        asm = work / f"frame-{source_mode}.s"
        mode = "-marm" if source_mode == "armv7" else "-mthumb"
        clang("armv7", mode, "-O2", "-fno-omit-frame-pointer", "-mno-omit-leaf-frame-pointer",
              "-S", c_source, "-o", asm)
        executable(work, "armv7", f"frame-{source_mode}-original", "#define ORIGINAL_ARM\n" + harness, asm)
        for target in (*ARCHES, "s390x", "thumbv7"):
            artifact = work / f"frame-{source_mode}-{target}.o"
            run(TOOL, asm, "--from", source_mode, "--args", "7", "--arm-memory", "--target", target,
                "--emit", "obj", "-o", artifact)
            executable(work, "armv7" if target == "thumbv7" else target, f"frame-{source_mode}-{target}", harness, artifact)
    bad = work / "arm-frame-invalid.s"
    for program, diagnostic in (
        ("push {r4}\n bx lr", "unbalanced source stack"),
        ("push {r4,lr}\n str r0,[sp,#4]\n pop {r4,pc}", "does not hold the source return address"),
        ("push {r4,lr}\n mov r4,r0\n pop {r5,pc}", "does not hold the saved register r5"),
        ("sub sp,sp,#4\n ldr r0,[sp]\n add sp,sp,#4\n bx lr", "uninitialized stack data"),
        ("cmp r0,#0\n subne sp,sp,#4\n bx lr", "stack depths differ"),
        ("ldr r0,[sp]\n bx lr", "outside the private frame or incoming arguments"),
        ("sub sp,sp,#2\n add sp,sp,#2\n bx lr", "breaks 4-byte alignment"),
        ("mov lr,r0\n bx lr", "without restoring the source link register"),
    ):
        bad.write_text(f"f:\n {program}\n")
        failure = subprocess.run([TOOL, bad, "--from", "armv7", "--args", "4", "--arm-memory", "--emit", "ir"],
                                 capture_output=True, text=True)
        if failure.returncode != 1 or diagnostic not in failure.stderr:
            raise RuntimeError(f"expected {diagnostic!r} for {program!r}, got {failure.stderr!r}")


def upstream_fixtures(work, data, source_arch="riscv64"):
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("LLVM fixture SHA-256 mismatch")
    definitions = {
        name: (parameters, body)
        for name, parameters, body in re.findall(
            r"(?ms)^define i64 @([a-z0-9_]+)\(([^\n]*)\) nounwind \{\n(.*?)^\}", data.decode()
        )
    }
    reference = work / "reference.ll"
    translated = work / "translated.ll"
    original_ir, lowered_ir, declarations, comparisons = [], [], [], []
    for name in FIXTURES:
        params, body = definitions[name]
        original = f"define i64 @{name}({params}) nounwind {{\n{body}}}\n"
        original_ir.append(original)
        ir = work / f"{name}.ll"
        assembly = work / f"{name}.s"
        ir.write_text(original)
        clang(source_arch, "-S", "-O2", "-Wno-override-module", "-fno-addrsig", "-fno-ident",
              ir, "-o", assembly)
        count = params.count("i64 ")
        contract = (("--signature", f"{name}=u64({','.join(['u64'] * count)})")
                    if source_arch == "i386" else ("--args", str(count)))
        lifted = subprocess.check_output([TOOL, assembly, "--from", source_arch, *contract, "--emit", "ir"], text=True)
        lowered_ir.append(lifted.replace(f"@{name}(", f"@lifted_{name}(", 1))
        types = ", ".join(["u64"] * count)
        args = "a" if count == 1 else "a, b"
        if name in ("sll", "srl", "sra"):
            args = "a, b & 63"  # LLVM's upstream IR has out-of-range shift poison.
        declarations.extend([f"u64 {name}({types});", f"u64 lifted_{name}({types});"])
        comparisons.append(f"if ({name}({args}) != lifted_{name}({args})) return {len(comparisons) + 1};")
    reference.write_text("".join(original_ir))
    translated.write_text("".join(lowered_ir))
    check = "\n".join(declarations) + """
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            u64 a = vectors[i], b = vectors[j];
""" + "\n".join(comparisons) + """
        }
    return 0;
}
"""
    targets = (*ARCHES, source_arch) if source_arch not in ARCHES else ARCHES
    for arch in targets:
        expected = work / f"reference-{arch}.o"
        actual = work / f"lifted-{arch}.o"
        for ir, obj in [(reference, expected), (translated, actual)]:
            clang(arch, "-c", "-O2", "-Wno-override-module", ir, "-o", obj)
        executable(work, arch, f"llvm-{source_arch}-{arch}", check, expected, actual)


def diagnostics(work):
    bad = work / "bad.s"
    for arch, source, expected in [
        ("x86_64", "f:\n movq (%rdi,%rsi), %rax\n ret\n", "line 2"),
        ("x86_64", "f:\n movq %rsi, %rax\n ret\n", "undefined register rsi"),
        ("x86_64", "f:\n movq %rdi, %rax\n addq $0xffffffff, %rax\n ret\n", "signed 32-bit"),
        ("aarch64", "f:\n mul x0, x0, #42\n ret\n", "<stdin>:2"),
        ("riscv64", "f:\n j somewhere\n", "line 2"),
        ("riscv64", "f:\n addi a0, a0, 2048\n ret\n", "<stdin>:2"),
        ("portable", ".func f()\n ret missing\n", "undefined register missing"),
        ("portable", ".func f()\n ret 0\n ret 1\n", "instruction after ret"),
        ("portable", ".func f(flag)\n br flag, done\n mov value, 1\ndone:\n ret value\n",
         "undefined register value"),
        ("portable", ".func f()\n call a, missing\n ret a\n", "invalid call to missing"),
        ("portable", ".func f(x)\nnext:\n brz x, next\n", "falls off"),
        ("x86_64", "f:\n cmpq $0, %rdi\n tzcntq %rdi, %rax\n js .Lret\n.Lret:\n ret\n",
         "undefined register flags_mi"),
    ]:
        bad.write_text(source)
        extra = [] if arch == "portable" else ["--from", arch, "--args", "1"]
        failed = subprocess.run([TOOL, bad, "--emit", "ir", *extra], capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"unexpected diagnostic for {source!r}: {failed.stderr}")


def frame_diagnostics(work):
    source = work / "bad-frame.s"
    cases = [
        ("x86_64", "f:\n call f\n ret\n", "misaligned at call"),
        ("x86_64", "f:\n movq %rdi, %rbx\n movq %rbx, %rax\n ret\n",
         "modified callee-saved registers"),
        ("aarch64", "f:\n sub sp, sp, #16\n str x30, [sp, #1]\n str x30, [sp, #2]\n bl f\n"
                    " ldr x30, [sp, #1]\n add sp, sp, #16\n ret\n", "does not hold the source return address"),
        ("x86_64", "f:\n subq $8, %rsp\n movq (%rsp), %rax\n addq $8, %rsp\n ret\n",
         "uninitialized stack data"),
        ("x86_64", "f:\n pushq %rdi\n call f\n addq %rdi, %rax\n popq %rdi\n ret\n",
         "undefined register rdi"),
        ("aarch64", "f:\n bl f\n ret\n", "without restoring the source link register"),
        ("aarch64", "f:\n cbz x0, .Lmerge\n sub sp, sp, #16\n.Lmerge:\n ret\n",
         "stack depths differ"),
        ("riscv64", "f:\n addi sp, sp, -16\n sd ra, 8(sp)\n sw a0, 8(sp)\n call f\n ld ra, 8(sp)\n"
                    " addi sp, sp, 16\n ret\n", "does not hold the source return address"),
    ]
    for arch, assembly, expected in cases:
        source.write_text(assembly)
        failed = subprocess.run([TOOL, source, "--from", arch, "--args", "1", "--emit", "ir"],
                                capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"unexpected source frame diagnostic for {arch}: {failed.stderr}")



def main():
    parser = argparse.ArgumentParser(description=__doc__)
    upstream = parser.add_mutually_exclusive_group()
    upstream.add_argument("--llvm-upstream", action="store_true", help="fetch the pinned LLVM fixture")
    upstream.add_argument("--llvm-file", type=Path, help="use a local copy of the pinned LLVM fixture")
    parser.add_argument("--sleigh", action="store_true", help="cross-check three shift encodings with pypcode")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-test-") as folder:
        work = Path(folder)
        diagnostics(work)
        frame_diagnostics(work)
        translation_matrix(work)
        call_matrix(work)
        generated_call_matrix(work)
        memory_matrix(work)
        branch_edges(work)
        shift_edges(work, options.sleigh)
        print("Passed 9 native pairs, 3 portable targets, PowerPC64 code generation and 12 rejection cases.")
        print("Passed 18 multi-function translations with calls and stack frames, 9 from Clang assembly.")
        print("Passed 9 native loop translations and 4 portable memory/loop targets, including big-endian s390x.")
        print("Passed 6 signed/unsigned native branch and 3 native shift-count edge tests.")
        if options.sleigh:
            sleigh_frontend(work)
            sleigh_control_and_memory(work)
            sleigh_control_and_memory(work, thumb=True)
            thumb_encodings(work)
            sleigh_multiple_transfers(work)
            sleigh_stack_frames(work)
            print("Passed 3 SLEIGH encoding checks and ARMv7 SLEIGH translation to 4 targets.")
            print("Passed ARMv7 flags, control flow, and guest memory on 5 targets against the original ARM binaries.")
            print("Passed Thumb mixed-width instructions, IT predicates, and guest memory against original Thumb binaries.")
            print("Passed 10 ARM/Thumb stack-frame translations and 8 rejection cases.")
        if options.llvm_upstream or options.llvm_file:
            if options.llvm_file:
                data = options.llvm_file.read_bytes()
            else:
                with urlopen(UPSTREAM, timeout=30) as response:
                    data = response.read()
            upstream_fixtures(work, data)
            upstream_fixtures(work, data, "loongarch64")
            print(f"Passed {len(FIXTURES)} upstream LLVM fixtures from RV64 on 3 targets and LoongArch64 on 4 targets.")


if __name__ == "__main__":
    main()
