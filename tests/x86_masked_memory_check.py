"""Compare AVX2 masked loads, stores, and gathers with the original x86-64 code."""

import argparse
from pathlib import Path
import subprocess
import tempfile

from check import TOOL
from x86_avx_check import llvm_fixtures, translate


TYPES = """
typedef __UINT32_TYPE__ u32;
typedef __UINTPTR_TYPE__ uptr;
#define V(name, scalar, count) typedef scalar name __attribute__((vector_size(sizeof(scalar)*(count))));
V(i32x4, u32, 4)
V(i32x8, u32, 8)
V(i64x2, u64, 2)
V(i64x4, u64, 4)
V(f32x4, float, 4)
V(f32x8, float, 8)
V(f64x2, double, 2)
V(f64x4, double, 4)
static u64 read_le(const unsigned char *p, unsigned width){
    u64 n=0;
    for(unsigned i=0;i<width;i++) n|=(u64)p[i]<<(8*i);
    return n;
}
"""
HAND = """
.text
.globl float_load
float_load:
    vmaskmovps 1(%rdi,%rsi,2),%ymm0,%ymm0
    ret
.globl float_store
float_store:
    vmaskmovpd %xmm1,%xmm0,1(%rdi)
    ret
.globl rip_load
rip_load:
    vpmaskmovd word_data(%rip),%xmm0,%xmm0
    ret
.globl mask_after
mask_after:
    vpgatherdd %ymm2,1(%rdi,%ymm1,4),%ymm0
    vmovaps %ymm2,%ymm0
    ret
.globl gather_absolute
gather_absolute:
    vpgatherqq %ymm2,(,%ymm1,1),%ymm0
    ret
.globl stack_masked
stack_masked:
    pushq %rbp
    movq %rsp,%rbp
    subq $32,%rsp
    vmovdqu %ymm0,(%rsp)
    vpmaskmovd %ymm1,%ymm2,(%rsp)
    vpmaskmovd -32(%rbp),%ymm3,%ymm0
    leave
    ret
.section .rodata
.p2align 4
word_data:
    .long 100,200,300,400
"""
HAND_HARNESS = TYPES + """
i32x8 float_load(void*,u64,i32x8);
void float_store(void*,i64x2,i64x2);
i32x4 rip_load(i32x4);
i32x8 mask_after(i32x8,void*,i32x8,i32x8);
i64x4 gather_absolute(i64x4,i64x4,i64x4);
i32x8 stack_masked(i32x8,i32x8,i32x8,i32x8);

static int check(void){
    unsigned char data[48], out[32];
    for(unsigned i=0;i<sizeof(data);i++) data[i]=3*i+7;
    for(unsigned i=0;i<sizeof(out);i++) out[i]=123;
    i32x8 mask={0x80000000,1,0x80000001,8,0,0xffffffff,4,0}, zero={0};
    i32x8 loaded=float_load(data,2,mask);
    i32x8 suppressed=float_load((void*)1,0,zero);
    i32x4 literal=rip_load((i32x4){0,0xffffffff,1,0x80000000});
    float_store(out,(i64x2){1,1UL<<63},(i64x2){1,0x1200340056007800UL});
    float_store((void*)1,(i64x2){1,1},(i64x2){0,0});
    i32x8 index={7,0x7fffffff,2,0x7fffffff,0x7fffffff,0,0x7fffffff,0x7fffffff};
    i32x8 result=mask_after(zero,data,index,mask);
    const u64 sign=1UL<<63;
    i64x4 absolute=gather_absolute((i64x4){7,8,9,10},
                                    (i64x4){(uptr)(data+3),1,(uptr)(data+15),1},
                                    (i64x4){sign,1,sign,1});
    i32x8 first={1,2,3,4,5,6,7,8}, second={9,10,11,12,13,14,15,16};
    i32x8 reloaded=stack_masked(first,second,mask,(i32x8){~0U,~0U,0,~0U,~0U,0,~0U,~0U});
    for(unsigned i=0;i<8;i++){
        if(reloaded[i]!=(i==2 || i==5 ? 0 : mask[i]>>31 ? second[i] : first[i])) return 5;
        u32 expected=mask[i]>>31 ? read_le(data+5+4*i,4) : 0;
        if(loaded[i]!=expected || suppressed[i] || result[i]) return 1;
    }
    if(literal[0] || literal[1]!=200 || literal[2] || literal[3]!=400) return 2;
    if(absolute[0]!=read_le(data+3,8) || absolute[1]!=8 ||
       absolute[2]!=read_le(data+15,8) || absolute[3]!=10) return 3;
    for(unsigned i=0;i<sizeof(out);i++){
        unsigned char expected=i>=9 && i<17 ? 0x1200340056007800UL>>(8*(i-9)) : 123;
        if(out[i]!=expected) return 4;
    }
    return 0;
}
"""
HAND_SIGNATURES = {
    "float_load": "i32x8(ptr,u64,i32x8)",
    "float_store": "void(ptr,i64x2,i64x2)",
    "rip_load": "i32x4(i32x4)",
    "mask_after": "i32x8(i32x8,ptr,i32x8,i32x8)",
    "gather_absolute": "i64x4(i64x4,i64x4,i64x4)",
    "stack_masked": "i32x8(i32x8,i32x8,i32x8,i32x8)",
}


def handwritten(work):
    asm = work / "avx-masked.s"
    asm.write_text(HAND)
    translate(work, asm, HAND_SIGNATURES, HAND_HARNESS, runner=())
    rejected = (
        ("vpgatherqd %xmm1,(%rdi,%ymm1,4),%xmm0", "i32x4(ptr,i32x4,i64x4)",
         "must be distinct registers"),
        ("vpmaskmovd %ymm0,%ymm1,-32(%rsp)\nvpmaskmovd -32(%rsp),%ymm1,%ymm0", "i32x8(i32x8,i32x8)",
         "read of uninitialized stack data"),
    )
    bad = work / "bad-avx-mask.s"
    for instruction, signature, reason in rejected:
        bad.write_text(f".text\n.globl f\nf:\n{instruction}\nret\n")
        result = subprocess.run([TOOL, bad, "--from", "x86_64", "--source-march", "haswell",
                                 "--signature", f"f={signature}", "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or reason not in result.stderr:
            raise AssertionError(result.stderr)
    print("Passed fault suppression, VSIB addressing, private frames and negative mask cases on seven targets.")


def llvm_cases():
    signatures, definitions, checks = {}, [], []

    def case(name, result, args, body):
        types = ",".join(args)
        signatures[name] = f"{result}({types})"
        symbol = "test_x86_avx2_" + name
        definitions.append(f"{result} {symbol}({types.replace('ptr', 'void*')});")
        checks.append("{\n" + body.replace("FIXTURE", symbol) + "\n}")

    for size in (128, 256):
        suffix = "_256" if size == 256 else ""
        for width, opcode in ((32, "d"), (64, "q")):
            count, stride = size // width, width // 8
            vec, word = f"i{width}x{count}", f"u{width}"
            case("maskload_" + opcode + suffix, vec, ("ptr", vec), f"""
    {vec} mask={{0}};
    if(FIXTURE((void*)1,mask)[0]) return 1;
    for(unsigned i=0;i<{count};i++) mask[i]=i%2 ? sign{width}|i : i;
    {vec} data=FIXTURE(bytes+1,mask);
    for(unsigned i=0;i<{count};i++)
        if(data[i]!=(i%2 ? read_le(bytes+1+i*{stride},{stride}) : 0)) return 2;
""")
            case("maskstore_" + opcode + suffix, "void", ("ptr", vec, vec), f"""
    unsigned char out[34];
    {vec} mask={{0}}, value={{0}};
    FIXTURE((void*)1,mask,value);
    for(unsigned i=0;i<sizeof(out);i++) out[i]=0xaa;
    for(unsigned i=0;i<{count};i++){{
        mask[i]=i%2 ? sign{width}|i : i;
        value[i]=({word})0xf1e2d3a496785b0cUL+i;
    }}
    FIXTURE(out+1,mask,value);
    if(out[0]!=0xaa || out[33]!=0xaa) return 3;
    for(unsigned i=0;i<{count}*{stride};i++){{
        unsigned lane=i/{stride}, byte=i%{stride};
        unsigned char expected=lane%2 ? value[lane]>>(8*byte) : 0xaa;
        if(out[i+1]!=expected) return 4;
    }}
""")
        for index_width, opcode in ((32, "d"), (64, "q")):
            for width, data_opcode in ((32, "d"), (64, "q"), (32, "ps"), (64, "pd")):
                active = size // max(width, index_width)
                count = max(128 // width, active)
                index_count = max(128 // index_width, active)
                data = f"{'f' if data_opcode.startswith('p') else 'i'}{width}x{count}"
                integer = f"i{width}x{count}"
                indices = f"i{index_width}x{index_count}"
                case(f"gather_{opcode}_{data_opcode}{suffix}", data, (data, "ptr", indices, data), f"""
    {integer} input={{0}}, mask={{0}}, bits;
    {indices} index={{0}};
    {data} values, m, gathered;
    for(unsigned i=0;i<{count};i++){{
        input[i]=27+17*i;
        mask[i]=(i%4!=1 ? sign{width} : 0)|i;
    }}
    for(unsigned i=0;i<{index_count};i++)
        index[i]=i%4==1 ? 0x7fffffffU : (u{index_width})((int)i*3-6);
    __builtin_memcpy(&values,&input,sizeof(values));
    __builtin_memcpy(&m,&mask,sizeof(m));
    gathered=FIXTURE(values,bytes+17,index,m);
    __builtin_memcpy(&bits,&gathered,sizeof(bits));
    for(unsigned i=0;i<{count};i++){{
        u{width} expected=i>={active} ? 0 : i%4==1 ? input[i] :
            read_le(bytes+17+2*((int)i*3-6),{width // 8});
        if(bits[i]!=expected) return {len(checks) + 10};
    }}
""")
    setup = """
static int check(void){
    unsigned char bytes[64];
    const u32 sign32=1U<<31;
    const u64 sign64=1UL<<63;
    for(unsigned i=0;i<sizeof(bytes);i++) bytes[i]=5*i+19;
"""
    return signatures, "\n".join([TYPES, *definitions, setup, *checks, "    return 0;\n}"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run every pinned AVX2 masked memory form")
    options = parser.parse_args()
    cpuinfo = Path("/proc/cpuinfo").read_text().split()
    if "avx2" not in cpuinfo:
        parser.error("requires a native x86-64 AVX2 host for masked access fault checks")
    with tempfile.TemporaryDirectory(prefix="asmx-masked-memory-") as temp:
        directory = Path(temp)
        handwritten(directory)
        if options.llvm_upstream:
            llvm_fixtures(directory, "masked-memory", *llvm_cases(), runner=())
