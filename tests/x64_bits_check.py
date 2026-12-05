"""Check x86-64 BMI, BMI2 and bit-count lowering against original execution."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source
from x86_packed_convert_check import Cases


TEST_HELPERS = """
static u64 lowmask(unsigned bits){
    return bits>=64 ? (u64)-1 : (1UL<<bits)-1;
}
static u64 scatter(u64 value,u64 mask,unsigned width,int deposit){
    u64 result=0;
    unsigned next=0;
    for(unsigned i=0;i<width;i++){
        if((mask>>i)&1){
            unsigned src=deposit?next:i, dst=deposit?i:next;
            result|=((value>>src)&1)<<dst;
            next++;
        }
    }
    return result;
}
static unsigned bitcount(u64 value,unsigned width,int mode){
    unsigned count=0;
    if(mode==0){
        for(unsigned i=0;i<width;i++) count+=(value>>i)&1;
    }else{
        while(count<width && !(value & (1UL<<(mode==1?count:width-1-count)))) count++;
    }
    return count;
}
"""
UNARY = {"blsi", "blsr", "blsmsk", "popcnt", "tzcnt", "lzcnt"}
WIDTHS = {32: "u32", 64: "u64"}


def harness(suite):
    return "typedef unsigned u32;\n" + suite.harness().replace("static int check(void){", TEST_HELPERS + "\nstatic int check(void){", 1)


def operation_case(op, width, memory=None, immediate=None, double_input=None):
    typ = WIDTHS[width]
    count = width - 1
    params = (typ,) if op in UNARY or op == "rorx" else (typ, typ)
    invocation = "x" if len(params) == 1 else "x,y"
    encode = ""
    if memory is not None:
        params = tuple("ptr" if memory == i else kind for i, kind in enumerate(params))
        encode = f"""
        unsigned char bytes[8];
        write_le(bytes,{'x' if memory == 0 else 'y'},{width // 8});
"""
        invocation = ",".join("bytes" if i == memory else name for i, name in enumerate(invocation.split(",")))
    if op in UNARY:
        setup, expected = {
            "blsi": ("", "x & -x"), "blsr": ("", "x & (x-1)"), "blsmsk": ("", "x ^ (x-1)"),
            "popcnt": ("", f"bitcount(x,{width},0)"),
            "tzcnt": ("", f"bitcount(x,{width},1)"),
            "lzcnt": ("", f"bitcount(x,{width},2)"),
        }[op]
    elif op == "bextr":
        setup, expected = f"""
        const unsigned controls[]={{0,1,5,{width-1},{width},{width+1},127,255}};
        unsigned start=controls[i%8], length=controls[j%8];
        y=0xa56b0000U | start | (length<<8);
""", f"start<{width}? (x>>start)&lowmask(length) : 0"
    elif op == "bzhi":
        setup, expected = f"""
        const unsigned sizes[]={{0,1,7,{width-1},{width},{width+1},255,256,511}};
        y=0xabc00000U|sizes[j%9];
        unsigned size=y&255;
""", f"size>={width}?x:x&lowmask(size)"
    elif op == "andn":
        setup, expected = "", "(~x)&y"
    elif op in {"pdep", "pext"}:
        setup, expected = "", f"scatter(x,y,{width},{int(op == 'pdep')})"
    else:
        shift = str(immediate) if op == "rorx" else "y"
        setup = f"unsigned n=(unsigned){shift}&{count};"
        expected = {"shlx": "x<<n", "shrx": "x>>n",
                    "sarx": f"(({'int' if width == 32 else 'long'})x)>>n",
                    "rorx": f"(x>>n)|(x<<((-n)&{count}))"}[op]
    if double_input:
        expected = re.sub(rf"\b{double_input}\b", f"(({typ})({double_input}+{double_input}))", expected)
    return typ, params, f"""
    const {typ} mask=(1UL<<{count});
    const {typ} special[]={{0,1,7,8,mask,mask-1,mask+1,({typ})-1,0x81819100U}};
    unsigned limit=sizeof(special)/sizeof(*special);
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){{
        {typ} x=i<limit?special[i]:vectors[i], y=j<limit?special[j]:vectors[j];
        {setup}
        {encode}
        {typ} expected=({typ})({expected});
        if(FUNCTION({invocation})!=expected) return 1;
    }}
"""


def flags_cases(suite, emit):
    for op in ("andn", "bextr", "blsi", "blsr", "blsmsk", "bzhi", "popcnt", "tzcnt", "lzcnt"):
        name = "flags_" + op
        use_sign = op not in {"bextr", "tzcnt", "lzcnt"}
        use_overflow = op not in {"tzcnt", "lzcnt"}
        data = "%rsi,%r8" if op in UNARY else ("%rdx,%rsi,%r8" if op != "andn" else "%rsi,%rdx,%r8")
        regs = ["xorl %eax,%eax", f"{op}q {data}", "setz %al", "setc %ah"]
        if use_sign:
            regs.extend(("sets %cl", "movb %cl,0(%rdi)"))
        if use_overflow:
            regs.extend(("seto %cl", "movb %cl,1(%rdi)"))
        if op == "popcnt":
            regs.extend(("setp %cl", "movb %cl,2(%rdi)"))
        emit(name, "\n".join(regs))
        expected = {
            "andn": "((x&~y)==0)",
            "bextr": "((((y&255)>=64)?0:((x>>(y&63))&lowmask((y>>8)&255)))==0)",
            "blsi": "(!x) | ((x!=0)<<8)",
            "blsr": "((x&(x-1))==0) | ((!x)<<8)",
            "blsmsk": "(!x)<<8",
            "bzhi": "((x&lowmask(y&255))==0) | (((y&255)>=64)<<8)",
            "popcnt": "!x",
            "tzcnt": "(x&1) | ((!x)<<8)",
            "lzcnt": "(x>>63) | ((!x)<<8)",
        }[op]
        sign = {
            "andn": "(x&~y)>>63", "blsi": "(x&-x)>>63", "blsr": "(x&(x-1))>>63",
            "blsmsk": "(x^(x-1))>>63", "bzhi": "(x&lowmask(y&255))>>63", "popcnt": "0",
        }.get(op)
        condition = (" || status[0]!=(" + sign + ")" if sign is not None else "")
        condition += " || status[1]" if use_overflow else ""
        condition += " || status[2]" if op == "popcnt" else ""
        suite.add(name, "u32", ("ptr", "u64", "u64"), f"""
    const u64 v[]={{0,1,1UL<<63,-1UL,0x55aa7c0,0x3f,0x1005,0xff3f,0x40}};
    for(unsigned i=0;i<9;i++) for(unsigned j=0;j<9;j++){{
        u64 x=v[i],y=v[j];
        unsigned char status[3]={{99,99,99}};
        u32 result=FUNCTION(status,x,y);
        if(result!=({expected}){condition}) return 2;
    }}
""")
    for op, form in (
        ("pdep", "%rsi,%rdi,%r8"), ("pext", "%rsi,%rdi,%r8"), ("shlx", "%rsi,%rdi,%r8"),
        ("shrx", "%rsi,%rdi,%r8"), ("sarx", "%rsi,%rdi,%r8"),
        ("rorx", "$13,%rdi,%r8"), ("mulx", "%rdi,%r8,%r8"),
    ):
        name = "preserve_" + op
        emit(name, f"xorl %eax,%eax\nmovq %rsi,%rdx\ncmpq %rsi,%rdi\n{op}q {form}\nsetb %al\nsete %ah")
        suite.add(name, "u32", ("u64", "u64"), """
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){
        u64 a=vectors[i],b=vectors[j];
        if(FUNCTION(a,b)!=((a<b)|((a==b)<<8))) return 3;
    }
""")


def mulx_case(width):
    typ = WIDTHS[width]
    return typ, ("ptr", typ, typ), f"""
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){{
        const {typ} x=vectors[i], y=vectors[j];
        unsigned char upper[{width // 8}];
        {typ} low=FUNCTION(upper,x,y);
        unsigned __int128 product=(unsigned __int128)x*y;
        if(low!=({typ})product) return 10;
        for(unsigned k=0;k<sizeof(upper);k++)
            if(upper[k]!=(unsigned char)(product>>({width}+8*k))) return 11;
    }}
"""


def handwritten(work, runner):
    suite, rows = Cases(), [".text"]

    def emit(name, body):
        rows.append(f".globl {name}\n{name}:\n{body}\nret\n")

    for suffix, width, keys in (("l", 32, ("%edi", "%esi", "%eax")), ("q", 64, ("%rdi", "%rsi", "%rax"))):
        a, b, result = keys
        for op in (*sorted(UNARY), "andn", "bextr", "bzhi", "pdep", "pext", "shlx", "shrx", "sarx", "rorx"):
            name = f"run_{op}_{width}"
            operands = (f"{a},{result}" if op in UNARY else f"$255,{a},{result}" if op == "rorx" else
                        f"{b},{a},{result}")
            emit(name, f"{op}{suffix} {operands}")
            suite.add(name, *operation_case(op, width, immediate=255))
        name = f"check_mulx_{width}"
        high, low, value = ("%edx", "%eax", "%esi") if width == 32 else ("%rdx", "%rax", "%rsi")
        emit(name, f"mulx{suffix} {value},{low},{high}\nmov{suffix} {high},(%rdi)")
        suite.add(name, *mulx_case(width))
        name = f"alias_mulx_{width}"
        high, value = ("%edx", "%edi") if width == 32 else ("%rdx", "%rdi")
        emit(name, f"mov{suffix} {b},{high}\nmulx{suffix} {value},{result},{result}")
        typ = WIDTHS[width]
        suite.add(name, typ, (typ, typ), f"""
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){{
        {typ} x=vectors[i],y=vectors[j];
        if(FUNCTION(x,y)!=(({typ})(((unsigned __int128)x*y)>>{width}))) return 12;
    }}
""")
    flags_cases(suite, emit)
    emit("roundtrip_bits", "pdepq %rsi,%rdi,%rax\npextq %rsi,%rax,%rax")
    suite.add("roundtrip_bits", "u64", ("u64", "u64"), """
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++){
        u64 x=vectors[i], mask=vectors[j];
        if(FUNCTION(x,mask)!=(x&lowmask(bitcount(mask,64,0)))) return 15;
    }
""")
    emit("shift_memory", "shrxq %rsi,5(%rdi,%rsi,1),%rax")
    suite.add("shift_memory", "u64", ("ptr", "u64"), """
    unsigned char bytes[14];
    write_le(bytes+6,0x1122334455667788UL,8);
    if(FUNCTION(bytes,1)!=0x089119a22ab33bc4UL) return 13;
""")
    for op in ("popcnt", "lzcnt", "tzcnt"):
        name = op + "_word"
        emit(name, f"movq %rdi,%rax\n{op} %ax,%ax")
        mode = {"popcnt": 0, "tzcnt": 1, "lzcnt": 2}[op]
        suite.add(name, "u64", ("u64",), f"""
    for(unsigned i=0;i<COUNT;i++){{
        u64 x=vectors[i];
        if(FUNCTION(x)!=((x&~65535UL)|bitcount(x&65535U,16,{mode}))) return 14;
    }}
""")
    asm = work / "bmi.s"
    asm.write_text("\n".join(rows))
    translate(work, asm, suite.signatures, harness(suite), runner=runner)
    invalid = work / "undefined.s"
    invalid.write_text(".text\n.globl f\nf:\nxorl %eax,%eax\nbextrq %rsi,%rdi,%rcx\nsets %al\nret\n")
    result = subprocess.run([TOOL, invalid, "--from", "x86_64", "--signature", "f=u32(u64,u64)", "--emit", "ir"],
                            capture_output=True, text=True)
    if result.returncode != 1 or "undefined register flags_mi" not in result.stderr:
        raise AssertionError(result.stderr)


def compiler(work, runner):
    source = work / "compiler.c"
    source.write_text("""
#include <immintrin.h>
unsigned long long extract(unsigned long long x,unsigned long long mask){return _pext_u64(x,mask);}
unsigned long long scatter_bits(unsigned long long x,unsigned long long mask){return _pdep_u64(x,mask);}
unsigned int clear32(unsigned int x,unsigned int n){return _bzhi_u32(x,n);}
unsigned long long take(unsigned long long x,unsigned long long control){
    return __builtin_ia32_bextr_u64(x,control);
}
unsigned long long widenmul(unsigned long long *high,unsigned long long x,unsigned long long y){return _mulx_u64(x,y,high);}
""")
    suite = Cases()
    for name, op, width in (("extract", "pext", 64), ("scatter_bits", "pdep", 64), ("clear32", "bzhi", 32),
                            ("take", "bextr", 64)):
        suite.add(name, *operation_case(op, width))
    suite.add("widenmul", *mulx_case(64))
    for opt in ("-O0", "-O2"):
        asm = work / f"compiler-bmi{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffreestanding", "-S", source, "-o", asm)
        translate(work, asm, suite.signatures, harness(suite), runner=runner)


def upstream(work, runner):
    files = {
        "bmi": ("738ac29aa7fde7b467452980f9a14c4d0e1def4dc22ebbbee39f04e39ef24724", (
            ("andn32", "andn", 32, None), ("andn32_load", "andn", 32, 1), ("andn64", "andn", 64, None),
            ("bextr32", "bextr", 32, None), ("bextr32_load", "bextr", 32, 0),
            ("blsi32", "blsi", 32, None), ("blsi32_load", "blsi", 32, 0), ("blsi64", "blsi", 64, None),
            ("blsr32", "blsr", 32, None), ("blsr32_load", "blsr", 32, 0), ("blsr64", "blsr", 64, None),
            ("blsmsk32", "blsmsk", 32, None), ("blsmsk32_load", "blsmsk", 32, 0),
        )),
        "bmi2": ("2ec4853b981e631fd3e3414528c3b61d3b9317583a9d63374cd5f05005612b9e", (
            ("bzhi32", "bzhi", 32, None), ("bzhi32_load", "bzhi", 32, 0),
            ("pdep32", "pdep", 32, None), ("pdep32_load", "pdep", 32, 1),
            ("pext32", "pext", 32, None), ("pext32_load", "pext", 32, 1),
        )),
    }
    total = 0
    for filename, (digest, cases) in files.items():
        source = llvm_source(filename, digest, filename=f"{filename}.ll")
        functions = {m[1]: m[0] for m in re.finditer(
            r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", source, re.M | re.S)}
        suite, bodies = Cases(), []
        for name, op, width, memory in cases:
            doubled = {"bzhi32": "x", "pdep32": "y", "pext32": "y"}.get(name)
            suite.add(name, *operation_case(op, width, memory, double_input=doubled))
            bodies.append(functions[name])
        dependencies = set(re.findall(r"@([\w.]+)\(", "\n".join(bodies)))
        declarations = [m[0] for m in re.finditer(r"^declare [^\n]+ @([\w.]+)\([^)]*\)[^\n]*", source, re.M)
                        if m[1] in dependencies]
        llvm_compile(work, filename, bodies + declarations, suite.signatures, harness(suite), runner=runner)
        total += len(cases)
    print(f"Passed {total} pinned LLVM BMI/BMI2 fixtures on seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM BMI fixtures")
    options = parser.parse_args()
    features = Path("/proc/cpuinfo").read_text().split()
    runner = () if {"bmi1", "bmi2"}.issubset(features) else ("qemu-x86_64", "-cpu", "max")
    with tempfile.TemporaryDirectory(prefix="asmx-bmi-") as temp:
        work = Path(temp)
        compiler(work, runner)
        handwritten(work, runner)
        print("Passed Clang BMI/BMI2 output, both widths, defined flags and MULX alias checks on seven targets.")
        if options.llvm_upstream:
            upstream(work, runner)
