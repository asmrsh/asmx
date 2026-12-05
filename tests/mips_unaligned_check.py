"""Exercise MIPS64 partial loads and stores against native execution."""

import argparse
from hashlib import sha256
from pathlib import Path
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from mips_check import MIPS, TARGETS, compare

SOURCE = """
typedef __UINT32_TYPE__ W;
typedef __UINT64_TYPE__ U;
struct __attribute__((packed)) packet { unsigned char flag; W word; U wide; double real; };
struct packet global_packet={0x81,0x9abcdef0U,0x0123456789abcdefULL,-3.25};
static volatile struct packet message={0x19,0xdeadbeefU,0x1234567890abcdefULL,7.5};
U load_wide(const struct packet *p){return p->wide;}
U load_word(const struct packet *p){return p->word;}
double load_real(const struct packet *p){return p->real;}
void store_wide(struct packet *p,U x){p->wide=x;}
void store_word(struct packet *p,U x){p->word=(W)x;}
void store_real(struct packet *p,double x){p->real=x;}
U both(const struct packet *p){return p->wide+p->word;}
U read_global(void){return global_packet.wide;}
U update_static(U x){message.wide=x;return message.wide+message.word;}
U stack_probe(U x){volatile struct packet p;p.wide=x;p.word=(W)(x>>16);return p.wide^p.word;}
"""

HARNESS = """
u64 load_wide(const void*),load_word(const void*),both(const void*);
double load_real(const void*);
void store_wide(void*,u64),store_word(void*,u64),store_real(void*,double);
u64 read_global(void),update_static(u64),stack_probe(u64);
static unsigned byte(u64 value,unsigned n,unsigned i){return (value>>(8*(SOURCE_BIG?n-1-i:i)))&255;}
static int check(void){
    if(read_global()!=0x0123456789abcdefULL || update_static(37)!=0xdeadbeefULL+37) return 1;
    _Alignas(8) unsigned char area[32], expected[32];
    for(unsigned i=0;i<8;i++){
        unsigned char *p=area+i;
        u64 wide=vectors[i], word=vectors[COUNT-1-i]&0xffffffffULL;
        union {double d;u64 bits;} real={.d=-11.75+(double)i};
        for(unsigned j=0;j<32;j++) area[j]=expected[j]=0xbc;
        for(unsigned j=0;j<4;j++) expected[i+1+j]=byte(word,4,j);
        for(unsigned j=0;j<8;j++){
            expected[i+5+j]=byte(wide,8,j);
            expected[i+13+j]=byte(real.bits,8,j);
        }
        store_wide(p,wide);store_word(p,word);store_real(p,real.d);
        for(unsigned j=0;j<32;j++) if(area[j]!=expected[j]) return 2;
        if(load_wide(p)!=wide || load_word(p)!=word || load_real(p)!=real.d || both(p)!=wide+word) return 3;
    }
    for(unsigned i=0;i<COUNT;i++) if(stack_probe(vectors[i])!=(vectors[i]^((vectors[i]>>16)&0xffffffffULL))) return 4;
    return 0;
}
"""


def packed(work, arch, pic, optimization):
    source, asm = work / "packed.c", work / f"packed-{arch}-{'pic' if pic else 'abs'}-{optimization[1:]}.s"
    source.write_text(SOURCE)
    clang(arch, optimization, "-S", source, "-o", asm, mips_pic=pic)
    code = asm.read_text()
    for mnemonic in ("lwl", "lwr", "ldl", "ldr", "swl", "swr", "sdl", "sdr"):
        if "\t" + mnemonic + "\t" not in code:
            raise AssertionError(f"Clang packed fixture lacked {mnemonic}")
    signatures = dict(load_wide="1", load_word="1", both="1", load_real="f64(u64)",
                      store_wide="void(u64,u64)", store_word="void(u64,u64)", store_real="void(u64,f64)",
                      read_global="0", update_static="1", stack_probe="1")
    options = [part for name, contract in signatures.items() for part in ("--signature", f"{name}={contract}")]
    harness = f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + HARNESS
    executable(work, arch, asm.stem + "-original", harness, asm, mips_pic=pic)
    for target in TARGETS:
        artifact = work / f"{asm.stem}-to-{target}.o"
        run(TOOL, asm, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, mips_pic=pic and target in MIPS)


def individual(work, arch):
    asm = work / f"partials-{arch}.s"
    loads = ("lwl", "lwr", "ldl", "ldr")
    stores = ("swl", "swr", "sdl", "sdr")
    rows = [".text", ".set noreorder", ".set nomacro"]
    options = []
    for op in loads + stores:
        rows += [f".globl test_{op}", f"test_{op}:"]
        if op in loads:
            rows.append("move $2,$5")
        rows.extend(("jr $ra", f"{op} ${2 if op in loads else 5},-1($4)"))
        options += ["--signature", f"test_{op}={'u64' if op in loads else 'void'}(u64,u64)"]
    asm.write_text("\n".join(rows) + "\n")
    compare(work, arch, asm, options, f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
typedef __INT64_TYPE__ i64;
typedef __INT32_TYPE__ i32;
u64 test_lwl(const void*,u64),test_lwr(const void*,u64),test_ldl(const void*,u64),test_ldr(const void*,u64);
void test_swl(void*,u64),test_swr(void*,u64),test_sdl(void*,u64),test_sdr(void*,u64);
static u64 (*const loads[])(const void*,u64)={test_lwl,test_lwr,test_ldl,test_ldr};
static void (*const stores[])(void*,u64)={test_swl,test_swr,test_sdl,test_sdr};
static int check(void){
    _Alignas(8) unsigned char input[16],actual[16],expected[16];
    for(unsigned i=0;i<16;i++) input[i]=0x80+11*i;
    for(unsigned op=0;op<4;op++){
        unsigned size=op<2?4:8, left=op%2==0, ascending=SOURCE_BIG==left;
        for(unsigned lane=0;lane<size;lane++) for(unsigned w=0;w<COUNT;w++){
            unsigned addr=8+lane, count=ascending?size-lane:lane+1;
            u64 value=vectors[w], result=value;
            for(unsigned i=0;i<16;i++) actual[i]=expected[i]=input[i];
            for(unsigned i=0;i<count;i++){
                unsigned shift=8*(left?size-1-i:i), idx=ascending?addr+i:addr-i;
                result=(result&~(255ULL<<shift))|((u64)input[idx]<<shift);
                expected[idx]=(unsigned char)(value>>shift);
            }
            if(size==4) result=(u64)(i64)(i32)result;
            if(loads[op](input+addr+1,value)!=result) return 1+op;
            stores[op](actual+addr+1,value);
            for(unsigned i=0;i<16;i++) if(actual[i]!=expected[i]) return 5+op;
        }
    }
    return 0;
}
""")


def stack_and_delay(work, arch):
    asm = work / f"stack-partials-{arch}.s"
    left, right = (1, 8) if arch == "mips64" else (8, 1)
    single_byte_right = 0 if arch == "mips64" else 7
    asm.write_text(f"""
.text
.set noreorder
.set nomacro
.globl shifted_frame
shifted_frame:
    daddiu $sp,$sp,-32
    sd $fp,24($sp)
    daddiu $fp,$sp,3
    sdr $4,{right}($fp)
    sdl $4,{left}($fp)
    ldr $2,{right}($fp)
    ldl $2,{left}($fp)
    ld $fp,24($sp)
    jr $ra
    daddiu $sp,$sp,32
.globl load_in_slot
load_in_slot:
    ldr $2,{right}($4)
    jr $ra
    ldl $2,{left}($4)
.globl annulled_store
annulled_store:
    beql $6,$zero,.Lstore
    sdr $5,{single_byte_right}($4)
    jr $ra
    nop
.Lstore:
    jr $ra
    nop
""")
    compare(work, arch, asm, ("--signature", "shifted_frame=1", "--signature", "load_in_slot=1",
                              "--signature", "annulled_store=void(u64,u64,u64)"),
            f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
u64 shifted_frame(u64),load_in_slot(const void*);
void annulled_store(void*,u64,u64);
static int check(void){
    _Alignas(8) unsigned char data[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 x=vectors[i];
        if(shifted_frame(x)!=x) return 1;
        for(unsigned j=0;j<8;j++) data[1+j]=(unsigned char)(x>>(8*(SOURCE_BIG?7-j:j)));
        if(load_in_slot(data)!=x) return 2;
    }
    for(unsigned j=0;j<16;j++) data[j]=0;
    annulled_store((void*)0,0x1234,1);
    annulled_store(data,0x1234,0);
    for(unsigned j=0;j<16;j++) if(data[j]!=(j==(SOURCE_BIG?0:7)?0x34:0)) return 3;
    return 0;
}
""")


def rejected(work):
    source = work / "bad-partial.s"
    for body, expected in (
        ("ldl $2,7($4)\njr $ra\nnop", "undefined register r2"),
        ("ldl $2,6($4)\nldr $2,0($4)\njr $ra\nnop", "undefined register r2"),
        ("ldl $2,7($4)\n.Linside:\nldr $2,0($4)\njr $ra\nnop", "undefined register r2"),
        ("ldl $2,7($2)\nldr $2,0($2)\njr $ra\nnop", "undefined register r2"),
        ("ldl $2,32768($4)\njr $ra\nnop", "signed 16-bit offset"),
    ):
        source.write_text(f".text\n.set noreorder\n.globl test\ntest:\n{body}\n")
        result = subprocess.run((TOOL, source, "--from", "mips64el", "--signature", "test=1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


def upstream_copy(work):
    url = UPSTREAM.split("/llvm/test/", 1)[0] + "/llvm/test/CodeGen/Mips/unaligned-memops.ll"
    with urlopen(url, timeout=20) as response:
        raw = response.read()
    if sha256(raw).hexdigest() != "87f229b2f1810459c500ec3c2ce46ca57a09d8a4431a416dad1e92f5b8e5910c":
        raise AssertionError("unexpected LLVM MIPS unaligned-memory fixture hash")
    source = work / "unaligned-memops.ll"
    source.write_bytes(raw)
    for arch in MIPS:
        asm = work / f"llvm-unaligned-{arch}.s"
        clang(arch, "-Wno-override-module", "-O2", "-S", source, "-o", asm)
        compare(work, arch, asm, ("--signature", "g2=void(u64,u64)"), """
void g2(const void*,void*);
static int check(void){
    _Alignas(8) unsigned char data[16],expected[16];
    for(unsigned from=0;from<8;from++) for(unsigned to=0;to<8;to++){
        for(unsigned i=0;i<16;i++) data[i]=expected[i]=(unsigned char)(i*17);
        for(unsigned i=0;i<4;i++) expected[to+i]=data[from+i];
        g2(data+from,data+to);
        for(unsigned i=0;i<16;i++) if(data[i]!=expected[i]) return 1;
    }
    return 0;
}
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM MIPS memory fixture")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-unaligned-") as tmp:
        work = Path(tmp)
        for arch in MIPS:
            for pic in (False, True):
                for optimization in ("-O0", "-O2"):
                    packed(work, arch, pic, optimization)
            individual(work, arch)
            stack_and_delay(work, arch)
        rejected(work)
        if options.llvm_upstream:
            upstream_copy(work)
            print("Passed the pinned LLVM unaligned word copy at 64 alignment pairs in both byte orders and nine targets.")
    print("Passed ten packed-data functions at -O0 and -O2 for both N64 byte orders and PIC modes on nine targets.")
    print("Passed all eight partial-access instructions at every alignment, frame and delay-slot cases, and five rejections.")
