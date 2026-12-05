"""Compare x86-64 arithmetic carry chains with original execution."""

import argparse
from pathlib import Path
import re
import tempfile

from check import TOOL, clang, executable, run
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source
from x86_packed_convert_check import Cases


TEST_HELPERS = """
typedef unsigned __int128 wide_u;
typedef __int128 wide_s;
static u64 read_le(const unsigned char *p,unsigned n){
    u64 result=0;
    for(unsigned i=0;i<n;i++) result|=(u64)p[i]<<(i*8);
    return result;
}
static wide_s signed_bits(u64 x,unsigned width){
    u64 sign=1UL<<(width-1);
    return x&sign ? (wide_s)x-((wide_s)1<<width) : (wide_s)x;
}
static unsigned even_parity(unsigned n){
    unsigned parity=1;
    for(unsigned i=0;i<8;i++) parity^=(n>>i)&1;
    return parity;
}
"""


def harness(suite):
    return "typedef unsigned u32;\n" + suite.harness().replace(
        "static int check(void){", TEST_HELPERS + "\nstatic int check(void){", 1)


def arithmetic_case(width, subtract):
    mask = "(u64)-1" if width == 64 else f"(1UL<<{width})-1"
    return f"""
    const u64 mask={mask}, top=1UL<<{width-1};
    const u64 edges[]={{0,1,2,7,0x77,0x80,top-1,top,top+1,mask-1,mask}};
    unsigned size=sizeof(edges)/sizeof(*edges);
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<size;j++) for(unsigned carry=0;carry<2;carry++){{
        u64 a=i<size?edges[i]:vectors[i], b=edges[j], x=a&mask,y=b&mask;
        wide_u full={"(wide_u)x-y-carry" if subtract else "(wide_u)x+y+carry"};
        wide_s signed_full=signed_bits(x,{width}){"-" if subtract else "+"}signed_bits(y,{width}){"-" if subtract else "+"}carry;
        u64 value=(u64)full&mask;
        unsigned char result[13];
        FUNCTION(result,a,b,carry);
        if(read_le(result,8)!=((a&~mask)|value)) return 1;
        unsigned c={"(wide_u)x<(wide_u)y+carry" if subtract else f"full>>{width}"}, o=signed_full<-((wide_s)top)||signed_full>=top;
        unsigned s=(value&top)!=0, z=value==0, p=even_parity(value&255);
        if(result[8]!=c || result[9]!=o || result[10]!=s || result[11]!=z || result[12]!=p) return 2;
    }}
"""


def handwritten(work, runner):
    suite, rows = Cases(), [".text"]

    def emit(name, body):
        rows.append(f".globl {name}\n{name}:\n{body}\nret\n")

    for size, suffix, acc, rhs in ((8, "b", "%al", "%dl"), (16, "w", "%ax", "%dx"),
                                  (32, "l", "%eax", "%edx"), (64, "q", "%rax", "%rdx")):
        for op in ("adc", "sbb"):
            name = f"flags_{op}_{size}"
            flags = "\n".join(f"set{cond} %r8b\nmovb %r8b,{i+8}(%rdi)" for i, cond in enumerate("c oszp".replace(" ", "")))
            emit(name, f"movq %rsi,%rax\naddb $-1,%cl\n{op}{suffix} {rhs},{acc}\nmovq %rax,(%rdi)\n{flags}")
            check = arithmetic_case(size, op == "sbb")
            if size == 32:
                check = check.replace("((a&~mask)|value)", "value")
            suite.add(name, "void", ("ptr", "u64", "u64", "u32"), check)

    emit("dual_chains", """movabsq $0x7fffffffffffffff,%r10
addq $1,%r10
clc
adcxq %rdx,%rsi
adoxq %r8,%rcx
setc %al
seto %r10b
sets %r11b
setl %r9b
movb %r9b,19(%rdi)
movl $0,%r9d
movq %rsi,(%rdi)
movq %rcx,8(%rdi)
movb %al,16(%rdi)
movb %r10b,17(%rdi)
movb %r11b,18(%rdi)
adcxq %r9,%rsi
adoxq %r9,%rcx
movq %rsi,20(%rdi)
movq %rcx,28(%rdi)""")
    suite.add("dual_chains", "void", ("ptr", "u64", "u64", "u64", "u64"), """
    const u64 e[]={0,1,2,0x8000000000000000UL,-2UL,-1UL};
    for(unsigned i=0;i<6;i++) for(unsigned j=0;j<6;j++) for(unsigned k=0;k<6;k++) for(unsigned l=0;l<6;l++){
        unsigned char out[36];
        dual_chains(out,e[i],e[j],e[k],e[l]);
        wide_u cf=(wide_u)e[i]+e[j], of=(wide_u)e[k]+e[l]+1;
        if(read_le(out,8)!=(u64)cf || read_le(out+8,8)!=(u64)of) return 3;
        if(out[16]!=(cf>>64) || out[17]!=(of>>64) || out[18]!=1 || out[19]!=(1^(of>>64))) return 4;
        if(read_le(out+20,8)!=(u64)(cf+(cf>>64)) || read_le(out+28,8)!=(u64)(of+(of>>64))) return 5;
    }
""")
    emit("chain_memory", """stc
adcq %rdx,1(%rdi,%rsi,2)
incq 9(%rdi,%rsi,2)
decq 17(%rdi,%rsi,2)
cmc
sbbq $1,25(%rdi,%rsi,2)
setc %al
movzbl %al,%eax""")
    suite.add("chain_memory", "u32", ("ptr", "u64", "u64"), """
    for(unsigned i=0;i<COUNT;i++){
        unsigned char mem[36];
        for(unsigned j=0;j<sizeof(mem);j++) mem[j]=0x5a;
        u64 a=vectors[i], b=vectors[(i+1)%COUNT], c=vectors[(i+2)%COUNT], d=vectors[(i+3)%COUNT];
        write_le(mem+3,a,8); write_le(mem+11,b,8); write_le(mem+19,c,8); write_le(mem+27,d,8);
        unsigned carry=FUNCTION(mem,1,b);
        wide_u sum=(wide_u)a+b+1;
        u64 borrow=(sum>>64)?1:2;
        if(read_le(mem+3,8)!=(u64)sum || read_le(mem+11,8)!=b+1 || read_le(mem+19,8)!=c-1 ||
           read_le(mem+27,8)!=d-borrow || carry!=(d<borrow)) return 6;
        if(mem[0]!=0x5a || mem[1]!=0x5a || mem[2]!=0x5a || mem[35]!=0x5a) return 7;
    }
""")
    emit("split_branch", """testl %edx,%edx
je .Llow
stc
jmp .Ljoin
.Llow:
clc
.Ljoin:
adcq $0,%rdi
movq %rdi,%rax""")
    suite.add("split_branch", "u64", ("u64", "u64", "u32"), """
    if(FUNCTION(5,0,0)!=5 || FUNCTION(5,0,2)!=6 || FUNCTION(-1UL,0,1)) return 8;
""")
    emit("only_of", "addl $1,%edi\nadoxq %rsi,%rdx\nseto %al\nmovzbl %al,%eax")
    suite.add("only_of", "u32", ("u32", "u64", "u64"), """
    if(FUNCTION(0x7fffffffU,0,-1UL)!=1 || FUNCTION(0,0,-1UL)!=0) return 9;
""")
    emit("adx_memory", """movl $0,%eax
addl $1,%eax
stc
adcxl 1(%rdi),%esi
adoxl 5(%rdi),%edx
setc %al
seto %ah
movl %esi,9(%rdi)
movl %edx,13(%rdi)
movzwl %ax,%eax""")
    suite.add("adx_memory", "u32", ("ptr", "u32", "u32"), """
    unsigned char data[18]={0};
    write_le(data+1,0xffffffffU,4);
    write_le(data+5,0xffffffffU,4);
    if(FUNCTION(data,0,2)!=257 || read_le(data+9,4)!=0 || read_le(data+13,4)!=1) return 10;
""")
    asm = work / "carry.s"
    asm.write_text("\n".join(rows))
    translate(work, asm, suite.signatures, harness(suite), runner=runner)


def wide_integer_cases(c):
    c.write_text("""
typedef unsigned long U;
typedef unsigned __int128 Big;
U compiled_add(U lo,U hi,U x,U y, U *upper){
    Big a=((Big)hi<<64)|lo,b=((Big)y<<64)|x;
    Big r=a+b; *upper=r>>64; return r;
}
U compiled_sub(U lo,U hi,U x,U y, U *upper){
    Big a=((Big)hi<<64)|lo,b=((Big)y<<64)|x;
    Big r=a-b; *upper=r>>64; return r;
}
""")
    suite = Cases()
    for name, op in (("compiled_add", "+"), ("compiled_sub", "-")):
        suite.add(name, "u64", ("u64", "u64", "u64", "u64", "ptr"), f"""
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){{
        wide_u a=((wide_u)vectors[j]<<64)|vectors[i], b=((wide_u)vectors[(j+1)%9]<<64)|vectors[j];
        wide_u wanted=a{op}b;
        unsigned char high[8];
        u64 low=FUNCTION(a,a>>64,b,b>>64,high);
        if(low!=(u64)wanted || read_le(high,8)!=(u64)(wanted>>64)) return 11;
    }}
""")
    return suite


def compiler(work, runner):
    c = work / "carry.c"
    suite = wide_integer_cases(c)
    for opt in ("-O0", "-O2"):
        asm = work / f"compiler-carry{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffreestanding", "-S", c, "-o", asm)
        translate(work, asm, suite.signatures, harness(suite), runner=runner)


def upstream(work, runner):
    text = llvm_source("adx", "b4498d3b5560527d27b02a4d9b2a2bd43170c3bc399f236540eec2c03bafa539",
                       filename="adx-intrinsics.ll")
    functions = {m[1]: m[0] for m in re.finditer(
        r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", text, re.M | re.S)}
    suite, snippets = Cases(), []
    for stem, bits, memory in (
        ("addcarry", 32, None), ("addcarry", 64, None), ("subborrow", 32, None), ("subborrow", 64, None),
        ("addcarry", 32, 0), ("addcarry", 32, 1),
    ):
        name = f"test_{stem}_{bits}" + ("_load" if memory == 0 else "_load2" if memory == 1 else "")
        # Widen the one-byte result at the C ABI boundary.
        body = functions[name].replace("define i8 @", "define i32 @", 1)
        body = re.sub(r"  ret i8 (%\d+)", r"  %abi_carry = zext i8 \1 to i32\n  ret i32 %abi_carry", body)
        snippets.append(body)
        typ = f"u{bits}"
        params = ("u32", "ptr" if memory == 0 else typ, "ptr" if memory == 1 else typ, "ptr")
        address = "in_a" if memory == 0 else "x"
        right = "in_b" if memory == 1 else "y"
        operator = "-" if stem == "subborrow" else "+"
        carry = "(wide_u)x<(wide_u)y+c" if stem == "subborrow" else f"full>>{bits}"
        suite.add(name, "u32", params, f"""
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++) for(unsigned c=0;c<2;c++){{
        {typ} x=vectors[i], y=vectors[j];
        wide_u full=(wide_u)x{operator}y{operator}c;
        unsigned char in_a[{bits//8}],in_b[{bits//8}],out[{bits//8}];
        write_le(in_a,x,{bits//8}); write_le(in_b,y,{bits//8});
        u32 result=FUNCTION(c,{address},{right},out);
        if(result!=({carry}) || read_le(out,{bits//8})!=({typ})full) return 12;
    }}
""")
    declarations = [line for line in text.splitlines()
                    if line.startswith("declare ") and ("@llvm.x86.addcarry." in line or "@llvm.x86.subborrow." in line)]
    llvm_compile(work, "adx", snippets + declarations, suite.signatures, harness(suite), runner=runner)
    print(f"Passed {len(suite.signatures)} pinned LLVM carry/borrow fixtures across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM carry and borrow tests")
    options = parser.parse_args()
    features = Path("/proc/cpuinfo").read_text().split()
    runner = () if "adx" in features else ("qemu-x86_64", "-cpu", "max")
    with tempfile.TemporaryDirectory(prefix="asmx-carry-") as temp:
        work = Path(temp)
        compiler(work, runner)
        handwritten(work, runner)
        print("Passed wide arithmetic, ADC/SBB flags, and independent ADX carry chains across seven targets.")
        if options.llvm_upstream:
            upstream(work, runner)
