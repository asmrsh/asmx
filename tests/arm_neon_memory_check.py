"""Compare ARM and Thumb NEON structure memory transfers across targets."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from arm_neon_check import execute
from check import clang
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


HARNESS = """
typedef __UINT32_TYPE__ U;
#ifdef SOURCE_ARM
#define ARGS unsigned,unsigned,unsigned
#define CALL(fn,d,s,k) fn((unsigned)(mem+(d)),(unsigned)(mem+(s)),(k))
#else
#define ARGS unsigned,unsigned,unsigned,u64
#define CALL(fn,d,s,k) fn((d),(s),(k),(u64)(__UINTPTR_TYPE__)mem)
#endif
"""
HANDWRITTEN = HARNESS + """
U unpack2(ARGS), unpack3(ARGS), unpack4(ARGS), stack3(ARGS);
U pack2(ARGS), pack3(ARGS), pack4(ARGS), lane_load(ARGS), lane_store(ARGS);
U replicate1(ARGS), replicate4(ARGS), writeback(ARGS), conditional(ARGS), partial(ARGS), lane_get(ARGS), lane_put(ARGS);
static int check(void) {
    _Alignas(32) unsigned char mem[160];
    unsigned char *a=mem+32, *b=mem+96;
    for(unsigned trial=0;trial<COUNT;++trial){
        for(unsigned i=0;i<sizeof(mem);++i) mem[i]=(unsigned char)(i*9+(vectors[(trial+i)%COUNT]>>(i%13)));
        if(CALL(unpack2,96,32,0)!=32) return 1;
        for(unsigned c=0;c<2;++c) for(unsigned i=0;i<8;++i) for(unsigned j=0;j<2;++j)
            if(b[16*c+2*i+j]!=a[4*i+2*c+j]) return 2;
        if(CALL(unpack3,96,32,0xfffffff8U)!=0xfffffff8U) return 3;
        for(unsigned c=0;c<3;++c) for(unsigned i=0;i<2;++i) for(unsigned j=0;j<4;++j)
            if(b[8*c+4*i+j]!=a[12*i+4*c+j]) return 4;
        CALL(unpack4,96,32,0);
        for(unsigned c=0;c<4;++c) for(unsigned i=0;i<8;++i)
            if(b[8*c+i]!=a[4*i+c]) return 5;
        CALL(pack2,96,32,0);
        for(unsigned c=0;c<2;++c) for(unsigned i=0;i<8;++i) for(unsigned j=0;j<2;++j)
            if(b[4*i+2*c+j]!=a[16*c+2*i+j]) return 6;
        CALL(pack3,96,32,0);
        for(unsigned c=0;c<3;++c) for(unsigned i=0;i<4;++i) for(unsigned j=0;j<2;++j)
            if(b[6*i+2*c+j]!=a[8*c+2*i+j]) return 7;
        CALL(pack4,96,32,0);
        for(unsigned c=0;c<4;++c) for(unsigned i=0;i<2;++i) for(unsigned j=0;j<4;++j)
            if(b[16*i+4*c+j]!=a[8*c+4*i+j]) return 8;
        CALL(stack3,96,32,0);
        for(unsigned c=0;c<3;++c) for(unsigned i=0;i<4;++i) for(unsigned j=0;j<2;++j)
            if(b[6*i+2*c+j]!=a[8*c+2*i+j]) return 9;
        if(CALL(lane_load,96,32,0)!=6) return 10;
        for(unsigned c=0;c<3;++c) for(unsigned i=0;i<8;++i)
            if(b[8*c+i]!=(i==4||i==5 ? a[24+2*c+i-4] : a[8*c+i])) return 11;
        for(unsigned i=0;i<32;++i) b[i]=0xa5;
        if(CALL(lane_store,96,32,0)!=12) return 12;
        for(unsigned c=0;c<3;++c) for(unsigned j=0;j<4;++j)
            if(b[4*c+j]!=a[8*c+4+j]) return 13;
        for(unsigned i=12;i<32;++i) if(b[i]!=0xa5) return 14;
        if(CALL(replicate1,96,32,0)!=4) return 15;
        for(unsigned i=0;i<16;++i) if(b[i]!=a[i%4]) return 16;
        if(CALL(replicate4,96,32,0)!=16) return 17;
        for(unsigned c=0;c<4;++c) for(unsigned i=0;i<8;++i)
            if(b[8*c+i]!=a[4*c+i%4]) return 18;
        CALL(writeback,96,32,0xfffffff8U);
        for(unsigned i=0;i<8;++i) if(b[i]!=a[i]||b[i+8]!=a[(int)i-8]) return 19;
        if(CALL(conditional,96,32,0)!=0 || b[0]!=a[4]) return 20;
        if(CALL(conditional,96,32,1)!=4 || b[0]!=a[0]) return 21;
        CALL(partial,96,32,0);
        for(unsigned i=0;i<8;++i) if(b[i]!=a[i]) return 22;
        if(CALL(lane_get,96,32,0)!=a[0]) return 23;
        if(CALL(lane_put,96,32,0x97U)!=0||b[0]!=0x97U) return 24;
    }
    return 0;
}
"""


def handwritten(work, state):
    thumb = state == "thumbv7"
    rows = [".text", ".syntax unified", ".fpu neon", ".thumb" if thumb else ".arm"]
    options = ["--arm-memory"]

    def define(name, *body):
        rows.append(f".globl {name}")
        if thumb:
            rows.append(".thumb_func")
        rows.extend((f"{name}:", *body, "bx lr"))
        options.extend(("--signature", f"{name}=u32(u32,u32,u32)"))

    define("unpack2", "mov r3,r1", "vld2.16 {d16-d19},[r1:128]!", "vst1.64 {d16-d19},[r0]",
           "sub r0,r1,r3")
    define("unpack3", "mov r3,r1", "vld3.32 {d16,d18,d20},[r1],r2",
           "vst1.64 {d16},[r0]!", "vst1.64 {d18},[r0]!", "vst1.64 {d20},[r0]", "sub r0,r1,r3")
    define("unpack4", "vld4.8 {d16-d19},[r1]", "vst1.64 {d16-d19},[r0]", "mov r0,#0")
    define("pack2", "vld1.64 {d16-d19},[r1]", "vst2.16 {d16-d19},[r0:128]", "mov r0,#0")
    define("pack3", "vld1.64 {d16-d18},[r1]", "vst3.16 {d16-d18},[r0]", "mov r0,#0")
    define("pack4", "vld1.64 {d16-d19},[r1]", "vst4.32 {d16-d19},[r0]", "mov r0,#0")
    define("stack3", "sub sp,sp,#24", "vld1.64 {d16-d18},[r1]", "vst3.16 {d16-d18},[sp:64]",
           "vld1.64 {d20-d22},[sp:64]!", "vst1.64 {d20-d22},[r0]", "mov r0,#0")
    define("lane_load", "vld1.64 {d16},[r1]!", "vld1.64 {d18},[r1]!", "vld1.64 {d20},[r1]!",
           "mov r3,r1", "vld3.16 {d16[2],d18[2],d20[2]},[r1]!",
           "vst1.64 {d16},[r0]!", "vst1.64 {d18},[r0]!", "vst1.64 {d20},[r0]", "sub r0,r1,r3")
    define("lane_store", "mov r3,r0", "vld1.64 {d16},[r1]!", "vld1.64 {d18},[r1]!", "vld1.64 {d20},[r1]!",
           "vst3.32 {d16[1],d18[1],d20[1]},[r0]!", "sub r0,r0,r3")
    define("replicate1", "mov r3,r1", "vld1.32 {d16[],d17[]},[r1]!", "vst1.64 {d16,d17},[r0]", "sub r0,r1,r3")
    define("replicate4", "mov r3,r1", "vld4.32 {d16[],d17[],d18[],d19[]},[r1:128]!",
           "vst1.64 {d16-d19},[r0]", "sub r0,r1,r3")
    define("writeback", "vld1.64 {d16},[r1],r2", "vld1.64 {d17},[r1]", "vst1.64 {d16,d17},[r0]", "mov r0,#0")
    select = ("cmp r2,#0", "ite ne", "vld1ne.32 {d16[]},[r1]!", "vld1eq.32 {d16[]},[r12]") if thumb else (
        "cmp r2,#0", "beq .Lelse", "vld1.32 {d16[]},[r1]!", "b .Ljoin",
        ".Lelse:", "vld1.32 {d16[]},[r12]", ".Ljoin:")
    define("conditional", "mov r3,r1", "add r12,r1,#4", *select, "vst1.64 {d16},[r0]", "sub r0,r1,r3")
    define("partial", *(f"vld1.8 {{d16[{index}]}},[r1]!" for index in range(8)),
           "vst1.64 {d16},[r0]", "mov r0,#0")
    define("lane_get", "vld1.8 {d16[1]},[r1]", "vmov.u8 r0,d16[1]")
    define("lane_put", "vmov.8 d16[6],r2", "vst1.8 {d16[6]},[r0]", "mov r0,#0")
    asm = work / f"{state}-structures.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, state, asm, options, HANDWRITTEN, targets=TARGETS,
            native_body="#define SOURCE_ARM\n" + HANDWRITTEN)


STORES = (
    ("vst2", "8d5cf1463b67c689a10326ba79ed994786a9d26dea3a12271f9c3394304f7245", "vst2Qi16", 2, 2),
    ("vst3", "fc62f1188b9f83c913f5c415346549a6eb467969d7d4be43789a9b0054c2578e", "vst3Qi8", 3, 1),
    ("vst4", "ba9488d84b99ba605553712bd1cb7eb6ab81f973b78cf307e85bb927e7bdcd82", "vst4Qi32", 4, 4),
)


LOADS = (
    ("vld2", "790d53f80ee6bb546812782bada546bd895a021ec9d8882e11103bdd4e9429b4", "vld2Qi16", 2, 2, 1),
    ("vld3", "fb73d8820165a5d65335347a4754e44b3630e533f78497927030d24066fbcc97", "vld3Qi32", 3, 4, 2),
    ("vld4", "bb04f05f994cc544a23d76b04ddac913361ce6bec3981a3667e97f60faf181c7", "vld4Qi8", 4, 1, 2),
)


def llvm_fixtures():
    fixtures = []
    for op, digest, name, *_ in (*STORES, *LOADS):
        source = llvm_source(f"ARM/{op}.ll", digest)
        function = llvm_function(source, name)
        intrinsic = re.search(r"@llvm\.arm\.neon\.[^(]+", function)[0]
        if op.startswith("vld"):
            structure = re.search(r"call (%struct\.[^ ]+)", function)[1]
            fixtures.append(next(row for row in source.splitlines() if row.startswith(structure + " = type")))
            declaration = f"declare {structure} {intrinsic}(ptr, i32)"
            # Keep the LLVM load and arithmetic. Export the result through the
            # backing memory as well so word-based targets use the same ABI.
            function = re.sub(r"define <[^>]+> (.+)\(ptr %A\)", r"define void \1(ptr %A, ptr %out)", function)
            function = re.sub(r"ret (<[^>]+> %\w+)", r"store \1, ptr %out, align 16\n  ret void", function)
        else:
            declaration = next(row.strip() for row in source.splitlines()
                               if row.lstrip().startswith("declare") and intrinsic + "(" in row)
        fixtures.extend((function, declaration))
    return fixtures


def upstream(work, state, fixtures):
    ir = work / f"{state}-llvm-structures.ll"
    ir.write_text("\n".join(fixtures) + "\n")
    asm = ir.with_suffix(".s")
    clang("armv7", "-O2", "-S", "-Wno-override-module", "-mfpu=neon",
          "-mthumb" if state == "thumbv7" else "-marm", ir, "-o", asm)
    if any(not re.search(rf"(?m)^\s*{op}\.", asm.read_text()) for op, *_ in (*STORES, *LOADS)):
        raise ValueError("pinned LLVM fixture did not emit the structure instructions")
    flags = ["--arm-memory"]
    body = HARNESS + """
#ifdef SOURCE_ARM
#undef ARGS
#undef CALL
#define ARGS unsigned,unsigned
#define CALL(fn,d,s,k) fn((unsigned)(mem+(d)),(unsigned)(mem+(s)))
#else
#undef ARGS
#undef CALL
#define ARGS unsigned,unsigned,u64
#define CALL(fn,d,s,k) fn((d),(s),(u64)(__UINTPTR_TYPE__)mem)
#endif
""" + "\n".join(f"void {name}(ARGS);" for _, _, name, *_ in (*STORES, *LOADS)) + """
static unsigned read(const unsigned char *p,unsigned width) {
    unsigned value=0;
    for(unsigned i=0;i<width;++i) value|=(unsigned)p[i]<<(8*i);
    return value;
}
static int check(void) {
    _Alignas(64) unsigned char mem[128];
    for(unsigned i=0;i<64;++i) mem[i]=(unsigned char)(vectors[(i+3)%COUNT]>>(i%32));
"""
    for i, (_, _, name, fields, width) in enumerate(STORES, 1):
        flags.extend(("--signature", f"{name}=void(u32,u32)"))
        body += f"""
    CALL({name},64,0,0);
    for(unsigned lane=0;lane<{16//width};++lane)
        for(unsigned element=0;element<{fields};++element)
            for(unsigned byte=0;byte<{width};++byte)
                if(mem[64+(lane*{fields}+element)*{width}+byte]!=mem[lane*{width}+byte]) return {i};
"""
    for i, (_, _, name, fields, width, selected) in enumerate(LOADS, 4):
        flags.extend(("--signature", f"{name}=void(u32,u32)"))
        body += f"""
    CALL({name},0,64,0);
    for(unsigned lane=0;lane<{16//width};++lane){{
        unsigned first=read(mem+lane*{fields*width},{width});
        unsigned other=read(mem+(lane*{fields}+{selected})*{width},{width});
        if(read(mem+64+lane*{width},{width})!=((first+other)&0x{(1<<(width*8))-1:x}U)) return {i};
    }}
"""
    body += "return 0;\n}\n"
    execute(work, state, asm, flags, body, targets=TARGETS, native_body="#define SOURCE_ARM\n" + body)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM ARM structure-memory cases")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-neon-memory-") as temp:
        work = Path(temp)
        for state in ("armv7", "thumbv7"):
            handwritten(work, state)
        print(f"Passed ARM and Thumb NEON interleaved, lane, replicate and writeback cases across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            fixtures = llvm_fixtures()
            for state in ("armv7", "thumbv7"):
                upstream(work, state, fixtures)
            print(f"Passed six pinned LLVM structure-memory fixtures in both states across {len(TARGETS)} targets.")
