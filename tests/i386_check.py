"""Compare Intel386 System V integer assembly on its original and translated targets."""

import argparse
from ctypes import CDLL
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run, upstream_fixtures
from mips_check import TARGETS

DESTINATIONS = ("i386", "armv7", *TARGETS)
BASE = "-Wl,--image-base=0x10000000"
SOURCE = """
typedef __UINT32_TYPE__ U;
typedef __UINT64_TYPE__ Q;
U mix(U x,U y,U z){return ((x+y)*z)^(x>>3)^y;}
Q wide(Q a,Q b){return a*b+a-b;}
Q pick64(Q a,Q b){return a<b?a:b;}
U sum(const U *x,U n){U a=0;for(U i=0;i<n;i++){a+=x[i];}return a;}
U select32(U a,U b,U c){return a<b?b:c;}
U quot(U a,U b){return a/b+a%b;}
U squot(int a,int b){return a/b-a%b;}
extern U helper(U,U,U);
extern Q wider(Q,U,Q);
U call_helper(U a,U b){return helper(a,b,11)+a;}
U call_tail(U a,U b,U c){return helper(a,b,c);}
Q call_wider(Q a,U b,Q c){return wider(a,b,c)^a;}
U callback(U(*f)(U,U),U a,U b){return f(a,b)+a;}
U bit(U x){return (x&1)!=0;}
Q shift64(Q x,U n){return ((x<<n)^(x>>n));}
U small(const unsigned char *p,U i){return p[i]+(unsigned)(int)(signed char)p[i+1];}
void update(U *p,U x){*p+=x;}
"""

HARNESS = """
typedef __UINT32_TYPE__ U;
typedef __INT32_TYPE__ I;
U mix(U,U,U),sum(U,U),select32(U,U,U),quot(U,U),squot(I,I);
U call_helper(U,U),call_tail(U,U,U),callback(U,U,U),bit(U),small(U,U);
u64 wide(u64,u64),pick64(u64,u64),call_wider(u64,U,u64);
u64 shift64(u64,U);
void update(U,U);
U helper(U a,U b,U c){return a^13*b^c;}
u64 wider(u64 a,U b,u64 c){return a+17*b+3*c;}
static __attribute__((noinline)) U cb(U a,U b){return a-17*b;}
static _Alignas(4) unsigned char buffer[4*COUNT];
static int check(void){
    U sum_expected=0;
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i],b=vectors[COUNT-1-i];
        U x=(U)a,y=(U)b,z=37;
        if(mix(x,y,z)!=(((x+y)*z)^(x>>3)^y)) return 1;
        if(wide(a,b)!=a*b+a-b || pick64(a,b)!=(a<b?a:b)) return 2;
        if(shift64(a,i%64)!=((a<<(i%64))^(a>>(i%64)))) return 11;
        if(select32(x,y,z)!=(x<y?y:z) || bit(x)!=(x&1)) return 3;
        if(quot(x,y|1)!=x/(y|1)+x%(y|1)) return 4;
        I sx=(I)x, sy=-19;
        if(squot(sx,sy)!=(U)(sx/sy-sx%sy)) return 5;
        if(call_helper(x,y)!=helper(x,y,11)+x || call_tail(x,y,z)!=helper(x,y,z)) return 6;
        if(call_wider(a,y,b)!=(wider(a,y,b)^a)) return 12;
        if(callback((U)(__UINTPTR_TYPE__)cb,x,y)!=cb(x,y)+x) return 7;
        for(unsigned j=0;j<4;j++) buffer[4*i+j]=(unsigned char)(x>>(8*j));
        sum_expected+=x;
    }
    U pointer=(U)(__UINTPTR_TYPE__)buffer;
    if(sum(pointer,COUNT)!=sum_expected || sum(pointer,0)!=0) return 8;
    buffer[0]=2; buffer[1]=0x80; buffer[2]=0; buffer[3]=0;
    if(small(pointer,0)!=(U)-126) return 9;
    update(pointer,0x100);
    if(buffer[0]!=2 || buffer[1]!=0x81 || buffer[2]!=0 || buffer[3]!=0) return 10;
    return 0;
}
"""

SIGNATURES = dict(mix="3", sum="2", select32="3", quot="2", squot="2", call_helper="2", callback="3", bit="1",
                  call_tail="3",
                  small="2", wide="u64(u64,u64)", pick64="u64(u64,u64)", call_wider="u64(u64,u32,u64)",
                  update="void(u32,u32)", shift64="u64(u64,u32)")


def compiler_module(work, optimization, *frame_options):
    mode = "-".join(flag.removeprefix("-") for flag in frame_options) or "default"
    source, assembly = work / "source.c", work / f"{mode}-{optimization[1:]}.s"
    source.write_text(SOURCE)
    clang("i386", optimization, "-fno-unroll-loops", "-fno-vectorize", *frame_options, "-S", source, "-o", assembly)
    call, = (i for i, line in enumerate(assembly.read_text().splitlines(), 1) if re.match(r"\s*calll\s+\*", line))
    opts = [part for name, typ in SIGNATURES.items() for part in ("--signature", f"{name}={typ}")]
    opts += ["--extern", "helper=3", "--extern", "wider=u64(u64,u32,u64)",
             "--indirect", f"{call}=2"]
    executable(work, "i386", assembly.stem + "-original", HARNESS, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *opts, "--target", target, "--emit", "obj", "-o", artifact)
        flags = ("-mcpu=cortex-a15",) if target == "armv7" else ()
        executable(work, target, artifact.stem, HARNESS, artifact, BASE, *flags)


def data_module(work):
    source, assembly = work / "data.c", work / "data.s"
    source.write_text("""
typedef __UINT32_TYPE__ U;
U global_value=0x12345678U;
static U zeroed;
static const U lookup[]={3,5,13,17,31};
extern const unsigned char foreign[];
U bump(U n){global_value+=n;return global_value;}
U bss(U n){zeroed+=n;return zeroed;}
U index_value(U i){return lookup[i]+foreign[i];}
const U *address(void){return lookup;}
""")
    clang("i386", "-O2", "-S", source, "-o", assembly)
    options = ("--signature", "bump=1", "--signature", "bss=1", "--signature", "index_value=1",
               "--signature", "address=0", "--extern-data", "foreign")
    harness = """
typedef __UINT32_TYPE__ U;
const unsigned char foreign[]={1,10,100,17,31};
U bump(U),bss(U),index_value(U),address(void);
static int check(void){
    if(bump(1)!=0x12345679U || bump(0xffffffffU)!=0x12345678U) return 1;
    if(bss(5)!=5 || bss(36)!=41) return 2;
    const unsigned char *selected=(const unsigned char*)(__UINTPTR_TYPE__)address();
    for(unsigned i=0;i<5;i++){
        if(index_value(i)!=(U[]){4,15,113,34,62}[i]) return 3;
        if(selected[4*i]!=(U[]){3,5,13,17,31}[i] || selected[4*i+1] || selected[4*i+2] || selected[4*i+3]) return 4;
    }
    return 0;
}
"""
    executable(work, "i386", "data-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"data-{target}.o"
        run(TOOL, assembly, "--from", "i386", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, BASE)


def pic_module(work, optimization, call_form="plt", gcc=False):
    compiler = "gcc" if gcc else "clang"
    prefix = f"{compiler}-pic-{optimization[1:]}-{call_form}"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text("""
typedef __UINT32_TYPE__ U;
extern U pic_table[];
extern U pic_helper(U);
U pic_public=83;
static U tally;
static const U lookup[]={17,19,23,29,31,37};
__attribute__((noinline,visibility("hidden"))) U private_step(U x){return x*7+3;}
U pic_pick(U i){return lookup[i]+pic_table[i]+pic_public;}
U pic_update(U i){tally+=i;return pic_helper(pic_table[i])+tally;}
U pic_local(U i){static U local[8];return ++local[i]+private_step(i);}
U pic_offset(int i){return (&pic_table[2]+i)[0];}
""")
    if gcc:
        run("gcc", "-m32", optimization, "-fPIC", "-fno-optimize-sibling-calls", "-fno-ipa-stack-alignment", "-fno-ipa-ra",
            *(("-fno-plt",) if call_form == "got" else ()), "-S", source, "-o", assembly)
    else:
        clang("i386", optimization, "-fPIC", "-fno-optimize-sibling-calls", "-S", source, "-o", assembly)
    signatures = ("pic_pick", "pic_update", "pic_local", "pic_offset", "private_step")
    opts = [part for name in signatures for part in ("--signature", f"{name}=1")]
    opts += ["--extern", "pic_helper=1", "--extern-data", "pic_table"]
    if not gcc and call_form != "plt":
        replacement = (r"calll *pic_helper@GOT(%ebx)" if call_form == "got"
                       else "\tmovl pic_helper@GOT(%ebx), %edx\n\tcalll *%edx")
        text, calls = re.subn(r"calll\s+pic_helper@PLT", replacement, assembly.read_text())
        if calls != 1:
            raise AssertionError("expected one external PLT call")
        assembly.write_text(text)
        if call_form == "register":
            call, = (n for n, line in enumerate(text.splitlines(), 1) if "calll *%edx" in line)
            opts += ["--indirect", f"{call}=1"]
    harness = """
typedef __UINT32_TYPE__ U;
U pic_pick(U),pic_update(U),pic_local(U),pic_offset(int);
extern unsigned char pic_public[];
_Alignas(4) unsigned char pic_table[]={1,0,0,0,2,0,0,0,4,0,0,0,8,0,0,0,16,0,0,0,32,0,0,0};
U pic_helper(U a){return a*13+11;}
static int check(void){
#ifdef EXPECT_HIGH_DATA
    if((__UINTPTR_TYPE__)pic_table <= 0xffffffffULL) return 5;
#endif
    if(pic_public[0]!=83 || pic_public[1] || pic_public[2] || pic_public[3]) return 1;
    pic_public[0]=53;
    U total=0;
    for(unsigned i=0;i<6;i++){
        if(pic_pick(i)!=(U[]){17,19,23,29,31,37}[i]+pic_table[4*i]+53) return 2;
        total+=i;
        if(pic_update(i)!=pic_helper(pic_table[4*i])+total) return 3;
        if(pic_local(i)!=i*7+4 || pic_local(i)!=i*7+5) return 4;
        if(pic_offset((int)i-2)!=pic_table[4*i]) return 6;
    }
    return 0;
}
"""
    executable(work, "i386", prefix + "-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *opts, "--target", target, "--emit", "obj", "-o", artifact)
        if target in {"i386", "armv7"}:
            flags = (BASE,)
        else:
            flags = ("-fPIE", "-DEXPECT_HIGH_DATA=1", "-Wl,--image-base=0x110000000")
        executable(work, target, artifact.stem, harness, artifact, *flags, mips_pic=target in {"mips64", "mips64el"})
        if target == "x86_64" and not gcc and optimization == "-O2":
            driver = work / f"{prefix}-shared.c"
            driver.write_text(harness.replace("static int check", "int check"))
            library = work / f"{prefix}.so"
            clang("x86_64", "-shared", "-fPIC", "-fuse-ld=lld", "-Wl,-z,text", "-DEXPECT_HIGH_DATA=1",
                  driver, artifact, "-o", library)
            if CDLL(str(library)).check() != 0:
                raise AssertionError("shared i386 PIC translation failed")


def stack_aliases(work):
    assembly = work / "stack-aliases.s"
    assembly.write_text("""
.text
.globl stack_aliases
stack_aliases:
    pushl %ebx
    subl $8,%esp
    movl %esp,%ebx
    leal 4(%ebx),%ecx
    movl 16(%ebx),%eax
    testl %eax,%eax
    je .Lzero
    movl %ecx,%edx
    jmp .Lmerge
.Lzero:
    leal 4(%esp),%edx
.Lmerge:
    movl %eax,(%edx)
    subl $4,%esp
    movl (%edx),%eax
    leal 8(%ebx),%esp
    movl (%esp),%ebx
    addl $4,%esp
    retl
""")
    harness = """
typedef __UINT32_TYPE__ U;
U stack_aliases(U);
static int check(void){
    for(unsigned i=0;i<COUNT;i++)
        if(stack_aliases((U)vectors[i])!=(U)vectors[i]) return 1;
    return 0;
}
"""
    executable(work, "i386", "stack-aliases-original", harness, assembly)
    for target in DESTINATIONS:
        artifact = work / f"stack-aliases-{target}.o"
        run(TOOL, assembly, "--from", "i386", "--args", "1", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def jump_tables(work, optimization, pic, gcc=False):
    compiler = "gcc" if gcc else "clang"
    prefix = f"{compiler}-switch-{optimization[1:]}-{'pic' if pic else 'absolute'}"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text("\n".join(f"extern unsigned case_{i}(unsigned);" for i in range(8)) + """
unsigned dispatch(unsigned selector,unsigned x){
    switch(selector){
    case 7: return case_0(x);
    case 8: return case_1(x);
    case 9: return case_2(x);
    case 11: return case_3(x);
    case 12: return case_4(x);
    case 13: return case_5(x);
    case 14: return case_6(x);
    case 15: return case_7(x);
    default: return x+100;
    }
}
""")
    flags = (optimization, "-fPIC" if pic else "-fno-pic", "-fno-optimize-sibling-calls", "-S", source, "-o", assembly)
    if gcc:
        run("gcc", "-m32", "-fno-ipa-stack-alignment", "-fno-ipa-ra", *flags)
    else:
        clang("i386", *flags)
    got = "@GOTOFF" if pic else ""
    if not re.search(rf"(?m)^\s*\.long\s+\.L[\w.]+{got}\s*(?:#.*)?$", assembly.read_text()):
        raise AssertionError(f"{prefix} did not emit the expected jump table")
    options = [part for i in range(8) for part in ("--extern", f"case_{i}=1")]
    harness = "\n".join(f"unsigned case_{i}(unsigned x){{return (x^{i+17}U)+{i*23}U;}}" for i in range(8)) + """
unsigned dispatch(unsigned,unsigned);
static int check(void){
    const int cases[]={0,1,2,-1,3,4,5,6,7};
    for(unsigned j=0;j<COUNT;j++){
        unsigned x=(unsigned)vectors[j];
        for(unsigned s=0;s<=17;s++){
            int i=s>=7 && s<=15 ? cases[s-7] : -1;
            unsigned expected=i<0 ? x+100 : (x^(i+17U))+i*23U;
            if(dispatch(s,x)!=expected) return 1;
        }
        if(dispatch(0xffffffffU,x)!=x+100 || dispatch(0x80000000U,x)!=x+100) return 2;
    }
    return 0;
}
"""
    executable(work, "i386", prefix + "-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", "--signature", "dispatch=2", *options,
            "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, BASE, mips_pic=pic and target in {"mips64", "mips64el"})


def rejected_jump_tables(work):
    assembly = work / "bad-switch.s"
    for bound, branch, target, diagnostic in (
        (2, "ja", ".Lzero", "requires a matching unsigned bounds check"),
        (1, "jg", ".Lzero", "requires a matching unsigned bounds check"),
        (1, "ja", ".Lforeign", "unknown switch label .Lforeign"),
    ):
        assembly.write_text(f"""
.text
.globl dispatch
dispatch:
    movl 4(%esp),%eax
    cmpl ${bound},%eax
    {branch} .Lzero
    jmpl *.Ltable(,%eax,4)
.Lzero:
    movl $0,%eax
    retl
.Lone:
    movl $1,%eax
    retl
.size dispatch, .-dispatch
.globl foreign
foreign:
.Lforeign:
    movl $2,%eax
    retl
.size foreign, .-foreign
.section .rodata
.Ltable:
    .long .Lzero, {target}
""")
        result = subprocess.run((TOOL, assembly, "--from", "i386", "--signature", "dispatch=1",
                                 "--signature", "foreign=1", "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)
    assembly.write_text("""
.text
.globl dispatch
dispatch:
    movl 4(%esp),%eax
    movl 8(%esp),%edx
    cmpl $1,%eax
    ja .Lzero
    movl .Ltable@GOTOFF(%edx,%eax,4),%eax
    addl %edx,%eax
    jmpl *%eax
.Lzero:
    movl $0,%eax
    retl
.Lone:
    movl $1,%eax
    retl
.section .rodata
.Ltable:
    .long .Lzero@GOTOFF, .Lone@GOTOFF
""")
    result = subprocess.run((TOOL, assembly, "--from", "i386", "--args", "2", "--emit", "ir"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "low relocation has no matching high part" not in result.stderr:
        raise AssertionError(result.stderr)


def data_pointers(work, pic):
    prefix = "pointers-pic" if pic else "pointers-absolute"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text("""
typedef unsigned U;
extern U foreign_values[];
extern U foreign_callback(U);
static const U local_values[]={13,29,47};
static U local_callback(U x){return (x+19)*5;}
const U *slots[]={local_values+1,foreign_values+1};
U (*callback_slot)(U)=foreign_callback;
U (*local_slot)(U)=local_callback;
U read_slot(U i){return *slots[i];}
U call_slot(U x){return callback_slot(x)+3;}
U call_local_slot(U x){return local_slot(x)^3;}
""")
    clang("i386", "-O2", "-fPIC" if pic else "-fno-pic", "-S", source, "-o", assembly)
    indirect = [n for n, line in enumerate(assembly.read_text().splitlines(), 1) if re.match(r"\s*calll\s+\*", line)]
    if len(indirect) != 2:
        raise AssertionError("expected two indirect calls through initialized pointers")
    opts = [part for name in ("read_slot", "call_slot", "call_local_slot", "local_callback")
            for part in ("--signature", f"{name}=1")]
    opts += ["--extern-data", "foreign_values", "--extern", "foreign_callback=1"]
    opts += [part for line in indirect for part in ("--indirect", f"{line}=1")]
    harness = """
unsigned foreign_values[]={103,107};
unsigned foreign_callback(unsigned x){return (x^17)+41;}
extern const unsigned *slots[];
extern unsigned (*callback_slot)(unsigned);
unsigned read_slot(unsigned),call_slot(unsigned),call_local_slot(unsigned);
static int check(void){
    if(read_slot(0)!=29 || read_slot(1)!=107 || slots[1]!=foreign_values+1 || callback_slot!=foreign_callback)
        return 1;
    slots[0]=foreign_values;
    if(read_slot(0)!=103) return 2;
    for(unsigned i=0;i<COUNT;i++){
        unsigned x=(unsigned)vectors[i];
        if(call_slot(x)!=foreign_callback(x)+3 || call_local_slot(x)!=(((x+19)*5)^3)) return 3;
    }
    return 0;
}
"""
    executable(work, "i386", prefix + "-original", harness, assembly)
    for target in ("i386", "armv7", "thumbv7"):
        artifact = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *opts, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if target == "thumbv7" else target, artifact.stem, harness, artifact)
    result = subprocess.run((TOOL, assembly, "--from", "i386", *opts, "--target", "aarch64", "--emit", "obj"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "require a 32-bit little-endian target" not in result.stderr:
        raise AssertionError(result.stderr)


def rejected(work):
    assembly = work / "bad.s"
    for body, diagnostic in (
        ("movl 0(%esp),%eax\nretl", "outside the private frame or incoming arguments"),
        ("pushl %eax\nretl", "unbalanced source stack"),
        ("movl $1,%ebx\nmovl $0,%eax\nretl", "modified callee-saved registers"),
        ("pushl $0\ncalll helper\nretl", "source stack is misaligned at call"),
        ("movl missing,%eax\nretl", "no definition or declaration for symbol missing"),
        ("movl $0,%eax\nretl\n.data\nobject:\n.long f-.", "unsupported pointer relocation"),
        ("movl %esp,%eax\nretl", "source stack address used as ordinary data"),
        ("pushl $0\nmovl %esp,%eax\nmovl %eax,(%eax)\npopl %eax\nretl", "stack address used as ordinary data"),
        ("pushl $0\nmovl %esp,%ecx\naddl $4,%esp\nmovl (%ecx),%eax\nretl", "outside the private frame"),
        ("movl 4(%esp),%ecx\nmovl f@GOT(%ecx),%eax\nretl", "low relocation has no matching high part"),
        ("""pushl %ebx
            calll .Lpc
            .Lpc:
            popl %ebx
            .Lhere:
            addl $_GLOBAL_OFFSET_TABLE_+(.Lhere-.Lpc),%ebx
            xorl %ebx,%ebx
            movl f@GOT(%ebx),%eax
            popl %ebx
            retl""", "low relocation has no matching high part"),
        ("""subl $8,%esp
            leal (%esp),%ecx
            cmpl $0,12(%esp)
            je .Lmerge
            leal 4(%esp),%ecx
            .Lmerge:
            movl $1,(%ecx)
            addl $8,%esp
            movl $0,%eax
            retl""", "ambiguous i386 source stack address"),
    ):
        assembly.write_text(f".text\n.globl f\nf:\n{body}\n")
        result = subprocess.run((TOOL, assembly, "--from", "i386", "--signature", "f=1", "--extern", "helper=1",
                                 "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


def roundtrip(work):
    source = work / "roundtrip.pa"
    source.write_text("""
.func cross(a:u32,b:u32,c:u32) -> u32
    add x, a, b
    mul y, x, c
    xor z, y, b
    ret z
""")
    asm, obj = work / "roundtrip-i386.s", work / "roundtrip-aarch64.o"
    run(TOOL, source, "--target", "i386", "--emit", "asm", "-o", asm)
    run(TOOL, asm, "--from", "i386", "--args", "3", "--target", "aarch64", "--emit", "obj", "-o", obj)
    harness = """
typedef __UINT32_TYPE__ U;
U cross(U,U,U);
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        U a=(U)vectors[i],b=(U)vectors[COUNT-1-i],c=91;
        if(cross(a,b,c)!=(((a+b)*c)^b)) return 1;
    }
    return 0;
}
"""
    executable(work, "i386", "roundtrip-i386", harness, asm)
    executable(work, "aarch64", "roundtrip-aarch64", harness, obj)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM integer fixtures")
    parser.add_argument("--gcc", action="store_true", help="exercise GCC's i386 PIC thunks and -fno-plt code")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-i386-") as tmp:
        work = Path(tmp)
        compiler_module(work, "-O2")
        compiler_module(work, "-O2", "-fno-omit-frame-pointer")
        compiler_module(work, "-O0", "-fno-omit-frame-pointer")
        compiler_module(work, "-O0", "-mstackrealign")
        data_module(work)
        pic_module(work, "-O0")
        pic_module(work, "-O2")
        pic_module(work, "-O2", call_form="got")
        pic_module(work, "-O2", call_form="register")
        if opts.gcc:
            pic_module(work, "-O0", gcc=True)
            pic_module(work, "-O2", call_form="got", gcc=True)
        stack_aliases(work)
        for pic in (False, True):
            jump_tables(work, "-O0", pic)
            jump_tables(work, "-O2", pic)
            if opts.gcc:
                jump_tables(work, "-O2", pic, gcc=True)
            data_pointers(work, pic)
        rejected_jump_tables(work)
        rejected(work)
        roundtrip(work)
        if opts.llvm_upstream:
            with urlopen(UPSTREAM, timeout=20) as response:
                upstream_fixtures(work, response.read(), "i386")
            print("Passed 20 pinned LLVM integer functions through i386 on four targets.")
    print("Passed 15 i386 compiler functions in four frame and optimization modes on eleven targets.")
    print("Passed ELF32 data and stack alias joins on eleven targets, twelve rejection checks, and a portable round-trip.")
    print("Passed i386 PIC data access, PLT and GOT calls, and high target addresses on the cross-target matrix.")
    print("Passed i386 absolute and PIC jump tables on eleven targets and four switch rejection checks.")
    print("Passed i386 ELF32 data and function-pointer initializers on i386, ARMv7, and Thumb-2.")
    if opts.gcc:
        print("Passed GCC i386 PIC thunks, -fno-plt calls, and jump tables on eleven targets.")
