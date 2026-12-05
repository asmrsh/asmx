"""Compare AArch64 flag manipulation and conditional instructions with original execution."""

import argparse
import hashlib
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from a64_carry_check import translate
from x86_packed_convert_check import Cases


MARCH = "armv8.5-a"
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/MC/AArch64/armv8.4a-flag.s")
SHA256 = "699814b4bfeb512da0312078966b217b51b88c813a5faf8262f4ace60c42f15a"


def emit(rows, name, *code):
    rows.extend((f".globl {name}", f"{name}:", *code, "ret"))


def expected_flags(instruction):
    op, *operands = instruction.split()
    if op == "cfinv":
        return "before^2"
    if op == "axflag":
        return "((before&5)!=0)*4 | ((before&3)==2)*2"
    if op == "xaflag":
        return "((before&6)==0)*8 | ((before&6)==6)*4 | ((before&6)!=0)*2 | ((before&6)==4)"
    if op.startswith("setf"):
        width = int(op[4:])
        value = "0UL" if operands[0] == "wzr" else "source"
        return (f"(before&2) | (({value}>>{width-1})&1)*8"
                f" | (({value}&{(1 << width)-1})==0)*4"
                f" | ((({value}>>{width})^({value}>>{width-1}))&1)")
    shift, mask = (int(part.strip(",#")) for part in operands[1:])
    value = "0UL" if operands[0] == "xzr," else "source"
    rotated = f"(({value}>>{shift})|({value}<<{64-shift}))" if shift else value
    return f"(before&{15^mask}) | ({rotated}&{mask})"


def manipulate(rows, suite, name, instruction):
    emit(rows, name, "msr NZCV,x0", instruction, "mrs x0,NZCV")
    suite.add(name, "u64", ("u64", "u64"), f"""
    for(unsigned before=0;before<16;before++) for(unsigned i=0;i<COUNT;i++){{
        u64 source=vectors[i];
        u64 expected={expected_flags(instruction)};
        if(FUNCTION(((u64)before<<28)|0xf00000000fffffffUL,source)!=(expected<<28)) return 1;
    }}
""")


def handwritten(work):
    suite, rows = Cases(), [".text"]
    for instruction in ("cfinv", "setf8 w1", "setf16 w1", "axflag", "xaflag"):
        manipulate(rows, suite, instruction.split()[0] + "_nzcv", instruction)
    for shift in (0, 1, 59, 62, 63):
        for mask in range(16):
            manipulate(rows, suite, f"rmif_{shift}_{mask}", f"rmif x1, #{shift}, #{mask}")
    emit(rows, "carry_only", "rmif x0,#63,#2", "adc x0,x1,xzr")
    suite.add("carry_only", "u64", ("u64", "u64"), """
    if(FUNCTION(1,12)!=13 || FUNCTION(0x8000000000000000UL,12)!=12) return 2;
""")
    emit(rows, "partial_conditions", "setf8 w0", "cset w0,lt")
    suite.add("partial_conditions", "u32", ("u32",), """
    if(FUNCTION(128)!=0 || FUNCTION(256)!=1 || FUNCTION(384)!=1 || FUNCTION(0)!=0) return 3;
""")
    emit(rows, "preserve_conditions", "msr nzcv,x0", "cfinv", "cset w0,ls")
    suite.add("preserve_conditions", "u32", ("u64",), """
    for(unsigned before=0;before<16;before++)
        if(FUNCTION((u64)before<<28)!=((before&6)!=0)) return 4;
""")
    emit(rows, "flag_compare", "msr nzcv,x0", "ccmn x1,x2,#6,eq",
         "ccmp w3,#3,#9,hs", "mrs x0,nzcv")
    suite.add("flag_compare", "u64", ("u64", "u64", "u64", "u32"), """
    for(unsigned z=0;z<2;z++) for(unsigned i=0;i<COUNT;i++) for(unsigned b=0;b<9;b++)
        for(unsigned x=0;x<6;x++){
            unsigned carry=!z || vectors[i]+vectors[b]<vectors[i];
            unsigned nzcv=carry ? x<3 ? 8 : x==3 ? 6 : 2 : 9;
            if(FUNCTION((u64)z<<30,vectors[i],vectors[b],x)!=(u64)nzcv<<28) return 5;
        }
""")
    emit(rows, "always_compare", "ccmn w0,#1,#15,al", "ccmp w0,#1,#15,nv", "mrs x0,nzcv")
    suite.add("always_compare", "u64", ("u32",), """
    if(FUNCTION(0)!=(8UL<<28) || FUNCTION(1)!=(6UL<<28)) return 6;
""")
    emit(rows, "float_compare", "fmov d0,x1", "fmov d1,x2", "msr nzcv,x0", "fccmp d0,d1,#9,eq",
         "mrs x4,nzcv", "str x4,[x3]", "axflag", "mrs x4,nzcv", "str x4,[x3,#8]", "xaflag", "mrs x0,nzcv")
    suite.add("float_compare", "u64", ("u64", "u64", "u64", "ptr"), """
    const u64 samples[]={0xbff0000000000000UL,0,0x3ff0000000000000UL,0x7ff8000000000000UL};
    const u64 arm[]={8,6,2,3};
    const u64 external[]={0,6,2,4};
    for(unsigned z=0;z<2;z++) for(unsigned i=0;i<4;i++){
        unsigned char out[16];
        u64 result=FUNCTION((u64)z<<30,samples[i],0,out);
        if(read_le(out,8)!=(z ? arm[i] : 9)<<28 ||
           read_le(out+8,8)!=(z ? external[i] : 4)<<28 ||
           result!=(z ? arm[i] : 3)<<28) return 8;
    }
""")
    emit(rows, "logical_flags", "msr nzcv,x0", "bics w1,w1,w2,ror #1", "mrs x3,nzcv", "str x3,[x4]",
         "tst x3,#0x80000000", "mrs x3,nzcv", "str x3,[x4,#8]",
         "ands x0,x1,#0xffffffff", "mrs x3,nzcv", "str x3,[x4,#16]")
    suite.add("logical_flags", "u64", ("u64", "u64", "u64", "u64", "ptr"), """
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){
        unsigned b=(unsigned)vectors[j], v=(unsigned)vectors[i]&~((b>>1)|(b<<31));
        u64 first=v ? (v&0x80000000U ? 8UL<<28 : 0) : 4UL<<28;
        unsigned char out[24];
        u64 result=FUNCTION(0x30000000UL,vectors[i],vectors[j],0,out);
        if(result!=v || read_le(out,8)!=first || read_le(out+8,8)!=(first&0x80000000UL ? 0 : 4UL<<28) ||
           read_le(out+16,8)!=(v ? 0 : 4UL<<28)) return 7;
    }
""")
    asm = work / "nzcv.s"
    asm.write_text("\n".join(rows) + "\n")
    translate(work, asm, suite, MARCH)


def upstream(work):
    with urlopen(UPSTREAM, timeout=30) as response:
        data = response.read()
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("LLVM AArch64 FlagM fixture has an unexpected digest")
    suite, rows = Cases(), [".text"]
    for line in data.decode().splitlines():
        instruction = line.strip()
        if instruction and not instruction.startswith("//"):
            manipulate(rows, suite, f"flagm_{len(suite.signatures)}", instruction)
    asm = work / "llvm_flagm.s"
    asm.write_text("\n".join(rows) + "\n")
    translate(work, asm, suite, MARCH)
    print(f"Passed {len(suite.signatures)} pinned LLVM AArch64 FlagM cases across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="execute pinned LLVM FlagM inputs")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-a64-nzcv-") as temp:
        work = Path(temp)
        handwritten(work)
        print("Passed AArch64 NZCV, masked flag writes, logical flag setters and conditional compares across seven targets.")
        if options.llvm_upstream:
            upstream(work)
