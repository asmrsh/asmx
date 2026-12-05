"""Single-module freestanding TLS runtime for cross-ISA execution tests."""

from string import Template

from check import EXIT, RUNNERS, clang, run

TLS_LAYOUT = """
SECTIONS {
    . = 0x10000;
    .text : { *(.text .text.*) }
    . = ALIGN(CONSTANT(MAXPAGESIZE));
    .note.gnu.build-id : { *(.note.gnu.build-id) }
    .rodata : { *(.rodata .rodata.* .srodata .srodata.*) }
    .eh_frame_hdr : { *(.eh_frame_hdr) }
    .eh_frame : { *(.eh_frame) }
    .rela.dyn : { *(.rela.dyn) }
    . = ALIGN(CONSTANT(MAXPAGESIZE));
    .data : { *(.data .data.* .sdata .sdata.*) *(.got .got.*) }
    .tdata : { *(.tdata .tdata.*) }
    .tbss : { *(.tbss .tbss.*) }
    .bss : { *(.bss .bss.* .sbss .sbss.*) *(COMMON) }
    tls_image = ADDR(.tdata);
    tls_image_end = ADDR(.tdata) + SIZEOF(.tdata);
    tls_memory_end = ADDR(.tbss) + SIZEOF(.tbss);
    tls_alignment = MAX(ALIGNOF(.tdata), ALIGNOF(.tbss));
    tls_rela_start = ADDR(.rela.dyn);
    tls_rela_end = ADDR(.rela.dyn) + SIZEOF(.rela.dyn);
}
"""

TLS_FP_CHECK = """
#ifdef ASMX_TLS_INTEGER_ONLY
#define TLS_FP_DIFFERENT(fn, input, expected) 0
#else
#define TLS_FP_DIFFERENT(fn, input, expected) ((fn)(input) != (expected))
#endif
"""

NATIVE_HARNESS = Template(TLS_FP_CHECK + """
extern const unsigned char tls_image[], tls_image_end[], tls_memory_end[], tls_alignment[];
static unsigned char slots[2][256] __attribute__((aligned(64)));
#define GUEST_WORD(value) ${guest_word}
_Thread_local unsigned foreign=GUEST_WORD(1000);
extern _Thread_local unsigned counter;
unsigned step_tls(unsigned),indexed_tls(unsigned),read_tls_pointer(void);
double step_tls_fp(double);

${resolver}

static void select_slot(unsigned i){
    unsigned long pointer=(unsigned long)slots[i]${tp_adjustment};
    __asm__ volatile ("${write_tp}" : : "r"(pointer) : "memory"${tp_clobbers});
}

__attribute__((noinline)) static int initially_clean(void){
    return GUEST_WORD(foreign)==1000 && GUEST_WORD(counter)==7;
}

_Noreturn static void quit(unsigned code){
    ${exit_code}
    __builtin_unreachable();
}

${runtime}

${entry_shim}
void ${entry_function}(void){
    ${startup}
    unsigned long initialized=(unsigned long)tls_image_end-(unsigned long)tls_image;
    unsigned long total=(unsigned long)tls_memory_end-(unsigned long)tls_image;
    if(total>sizeof(slots[0]) || initialized>total) quit(1);
    for(unsigned slot=0;slot<2;slot++){
        for(unsigned long i=0;i<initialized;i++) slots[slot][i]=tls_image[i];
        for(unsigned long i=initialized;i<total;i++) slots[slot][i]=0;
    }
    select_slot(0);
    if(!initially_clean() || indexed_tls(1)!=2 || indexed_tls(7)!=0) quit(2);
    if(step_tls(3)!=1012 || read_tls_pointer()!=10 || TLS_FP_DIFFERENT(step_tls_fp, 2.0, 2.5)) quit(3);
    select_slot(1);
    if(!initially_clean() || step_tls(4)!=1013 || TLS_FP_DIFFERENT(step_tls_fp, 4.0, 4.5)) quit(4);
    select_slot(0);
    if(read_tls_pointer()!=10 || step_tls(2)!=1016 || TLS_FP_DIFFERENT(step_tls_fp, 1.0, 3.5)) quit(5);
    quit(0);
}
""")


THREAD_POINTER = {
    "armv7": ("mov r0,%0; movw r7,#5; movt r7,#15; svc #0", "mrc p15,#0,%0,c13,c0,#3", "8"),
    **dict.fromkeys(("riscv32", "riscv64"), ("mv tp, %0", "mv %0, tp", "0x800")),
    "loongarch64": ("move $tp, %0", "move %0, $tp", "0"),
    "powerpc64le": ("mr 13,%0", "mr %0,13", "0x1000"),
    "powerpc64": ("mr 13,%0", "mr %0,13", "0x1000"),
}

ADDRESS_RESOLVER = Template('''
// This executable has a single TLS module and no dynamic loader.
void *__tls_get_addr(const unsigned long *index){
    unsigned long base;
    __asm__ ("${read_tp}" : "=r"(base));
    return (void *)(base + index[1] + ${dtv_bias});
}
''')

ARM_READ_TP = r"""
__asm__(".text\n.syntax unified\n.arm\n"
        ".globl __aeabi_read_tp\n.type __aeabi_read_tp,%function\n"
        "__aeabi_read_tp:\n"
        "mrc p15, #0, r0, c13, c0, #3\n"
        "bx lr\n");
"""

POWER_ENTRY = r"""
__asm__(".text\n"
        ".globl _start\n"
        "_start:\n"
        "lis 12,tls_test_start@ha\n"
        "addi 12,12,tls_test_start@l\n"
        "mtctr 12\n"
        "bctr\n");
"""

MIPS_ENTRY = r"""
__asm__(".text\n"
        ".option pic0\n"
        ".set noreorder\n"
        ".globl _start\n"
        "_start:\n"
        "dla $25,tls_test_start\n"
        "jr $25\n"
        "nop\n"
        ".set reorder\n"
        ".option pic2\n");
"""

MIPS_READ_TP = r".set push\n.set mips32r2\nrdhwr %0,$29\n.set pop"
MIPS_WRITE_TP = r"move $4,%0\nli $2,5242\nsyscall"


S390_RESOLVER = r"""
static unsigned long tls_block_size(void){
    unsigned long bytes=(unsigned long)tls_memory_end-(unsigned long)tls_image;
    unsigned long align=(unsigned long)tls_alignment;
    return (bytes+align-1)&-align;
}

long __tls_get_offset(unsigned long offset){
    unsigned long got;
    __asm__("lgr %0,%%r12" : "=r"(got));
    const unsigned long *index=(const unsigned long *)(got+offset);
    return index[1]-tls_block_size();
}
"""

LOONG_DESCRIPTOR_RUNTIME = r"""
struct tls_relocation { unsigned long address, info, addend; };
extern const struct tls_relocation tls_rela_start[], tls_rela_end[];
extern unsigned long tls_descriptor_offset(void);
__asm__(".text\n"
        "tls_descriptor_offset:\n"
        "ld.d $a0, $a0, 8\n"
        "jr $ra\n");

static void install_descriptors(void){
    for(const struct tls_relocation *rel=tls_rela_start; rel!=tls_rela_end; rel++){
        // The test image has one TLS module and only symbol-free TLS_DESC64 relocations.
        if(rel->info==0) continue;
        if(rel->info!=14) quit(6);
        unsigned long *descriptor=(unsigned long *)rel->address;
        descriptor[0]=(unsigned long)tls_descriptor_offset;
        descriptor[1]=rel->addend;
    }
}
"""


def prepare_native_tls(work, arch, *, swap_guest_words=False, integer_only=False):
    source = work / "native-tls.c"
    loong = arch == "loongarch64"
    z = arch == "s390x"
    power = arch in {"powerpc64", "powerpc64le"}
    o32 = arch in {"mips", "mipsel"}
    mips = o32 or arch in {"mips64", "mips64el"}
    arm = arch == "armv7"
    if mips:
        write = MIPS_WRITE_TP.replace("5242", "4283") if o32 else MIPS_WRITE_TP
        resolver = ADDRESS_RESOLVER.substitute(read_tp=MIPS_READ_TP, dtv_bias="0x1000")
    elif z:
        write, resolver = "srlg %%r1,%0,32; sar %%a0,%%r1; sar %%a1,%0", S390_RESOLVER
    else:
        write, read, bias = THREAD_POINTER[arch]
        resolver = ADDRESS_RESOLVER.substitute(read_tp=read, dtv_bias=bias)
    guest_word = "__builtin_bswap32(value)" if swap_guest_words else "(value)"
    mips_entry = MIPS_ENTRY.replace("dla $25", "la $25") if o32 else MIPS_ENTRY
    source.write_text(NATIVE_HARNESS.substitute(write_tp=write, resolver=resolver, exit_code=EXIT[arch],
                                                guest_word=guest_word,
                                                tp_adjustment="+tls_block_size()" if z else "+0x7000" if power or mips else "-8" if arm else "",
                                                tp_clobbers=', "r1"' if z else ', "$2", "$4", "$7"' if mips else ', "r0", "r7", "cc"' if arm else "",
                                                entry_shim=POWER_ENTRY if power else mips_entry if mips else "",
                                                entry_function="tls_test_start" if power or mips else "_start",
                                                runtime=LOONG_DESCRIPTOR_RUNTIME if loong else ARM_READ_TP if arm else "",
                                                startup="install_descriptors();" if loong else ""))
    (work / "tls.ld").write_text(TLS_LAYOUT)
    clang(arch, *(() if mips else ("-fno-pic",)), *(("-DASMX_TLS_INTEGER_ONLY",) if integer_only else ()),
          "-ftls-model=local-exec", "-O2", "-ffreestanding", "-fno-builtin",
          "-c", source, "-o", work / "native-tls.o", mips_pic=mips)


def native_tls_execution(work, arch, name, artifact, linker=None):
    binary = work / f"{name}.run"
    linker_flags = (f"--ld-path={linker}",) if linker else ("-fuse-ld=lld", "-Wl,--no-relax")
    clang(arch, *linker_flags, "-nostdlib", "-static", "-Wl,-e,_start",
          f"-Wl,-T,{work / 'tls.ld'}", work / "native-tls.o", artifact, "-o", binary)
    run(*RUNNERS[arch], binary)
