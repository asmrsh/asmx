typedef __UINT64_TYPE__ u64;
typedef __UINTPTR_TYPE__ uptr;

u64 asmx_character_classes(u64);
u64 asmx_scan_line(u64, u64, u64, u64);
u64 asmx_literal(u64, u64);
u64 asmx_decode_string(u64, u64);
u64 asmx_fixture(void);
u64 asmx_append_integer(u64, u64);
u64 asmx_lower_x86(u64, u64, u64, u64);
u64 x86_64_mix(u64, u64);
u64 aarch64_mix(u64, u64);
u64 riscv64_mix(u64, u64);
u64 x86_64_bias(u64, u64, u64);
u64 aarch64_bias(u64, u64, u64);
u64 riscv64_bias(u64, u64, u64);
u64 x86_64_pair(unsigned int, u64);
u64 aarch64_pair(unsigned int, u64);
u64 riscv64_pair(unsigned int, u64);
void asmx_call_mutate(unsigned int *, unsigned int);
double asmx_native_float(float, double, unsigned int);
unsigned int asmx_native_flags(float, float, unsigned int);
unsigned int asmx_native_overflow(unsigned int);
double asmx_native_sse(float, double, const void *);
double asmx_native_rv_mix(float, double, unsigned int);
unsigned long long asmx_native_rv_unbox(unsigned long long);
unsigned int asmx_native_rv_convert(float);
float asmx_native_rv_memory(void *, float);
float asmx_native_rv_call(float, unsigned int);
float asmx_native_a64_call(float, unsigned int);
float asmx_native_sse_call(float, unsigned int);
u64 asmx_data_change(u64), asmx_data_a64(u64), asmx_data_rv(u64);
double asmx_data_load_sse(void);
double asmx_data_a64_fp(void);
unsigned int asmx_data_offset(void);
void *asmx_data_pointer(void);
extern unsigned char asmx_counter[8];
u64 asmx_data_x86_external(void), asmx_data_a64_external(void);
u64 asmx_data_rv_external(void), asmx_data_rv_absolute(void);
unsigned char asmx_external_counter[8] = {3, 5, 7, 9};
unsigned int asmx_atomic_add_arm(void *, unsigned int);
unsigned int asmx_atomic_cas_arm(void *, unsigned int, unsigned int);
void asmx_atomic_store_arm(void *, unsigned int);
unsigned int asmx_atomic_read_arm(void *);
unsigned int asmx_atomic_retry_arm(void *, unsigned int);
u64 asmx_atomic_add_rv(void *, unsigned int);
u64 asmx_atomic_cas_rv(void *, unsigned int, unsigned int);
u64 asmx_atomic_retry_rv(void *, unsigned int);
u64 asmx_atomic_x86_byte(void *, u64);
unsigned int asmx_atomic_x86_branch(void *, u64, u64);
typedef u64 (*native_callback)(unsigned int);
u64 asmx_native_pointer_x86(native_callback, unsigned int);
u64 asmx_native_pointer_arm(native_callback, unsigned int);
u64 asmx_native_pointer_rv(native_callback, unsigned int);
u64 asmx_native_tail_x86(native_callback, unsigned int);
u64 asmx_native_tail_arm(native_callback, unsigned int);
u64 asmx_native_tail_rv(native_callback, unsigned int);
u64 asmx_native_forward_x86(unsigned int);
u64 asmx_native_stack_x86(unsigned int);
u64 asmx_native_stack_arm(unsigned int);
u64 asmx_native_stack_rv(unsigned int);
u64 asmx_native_forward_arm(unsigned int);
u64 asmx_native_forward_rv(unsigned int);
u64 asmx_native_sse_to_long(double);
u64 asmx_native_sse_to_word(const void *);
double asmx_native_sse_from_word(const void *);
float asmx_native_sse_from_long(u64);
unsigned int asmx_native_sse_compare(double, const void *);
unsigned int asmx_x86_indexed_data(void *, u64, unsigned int);
u64 asmx_x86_lea_without_base(u64);
u64 asmx_x86_lea_word(u64, u64);
void asmx_native_packed_add(void *, const void *, const void *);
void asmx_native_packed_wide(void *, const void *);
void asmx_native_packed_zero(void *, const void *);
void asmx_native_packed_mix(void *, const void *);
void asmx_native_packed_sat(void *, const void *, const void *);
void asmx_native_neon_add(void *, const void *, const void *);
void asmx_native_neon_scalar(void *, const void *);
unsigned int asmx_mips_scalar_mips(unsigned int, unsigned int, unsigned int);
unsigned int asmx_mips_scalar_mipsel(unsigned int, unsigned int, unsigned int);
unsigned int asmx_mips_delay_mips(unsigned int, unsigned int, unsigned int);
unsigned int asmx_mips_delay_mipsel(unsigned int, unsigned int, unsigned int);
unsigned int asmx_mips_memory_mips(void *, unsigned int);
unsigned int asmx_mips_memory_mipsel(void *, unsigned int);
u64 asmx_native_cmov_word(unsigned int, unsigned int, u64);
u64 asmx_native_cmov_parity(double, double, u64, u64);
u64 asmx_native_set_below(u64, u64);
u64 asmx_rv32_pair_add(u64, u64);
u64 asmx_rv32_pair_middle(unsigned int, u64, unsigned int);
unsigned int asmx_rv32_memory_change(void *, unsigned int);
u64 asmx_native_div_word(unsigned int, unsigned int);
u64 asmx_native_div_unsigned(u64, u64, u64, void *);
u64 asmx_native_div_signed(u64, u64, u64, void *);
u64 asmx_sparc_leaf(u64, u64);
u64 asmx_sparc_window(u64, u64, u64);
u64 asmx_sparc_branch(u64, u64);
u64 asmx_sparc_memory(void *, u64);
u64 asmx_sparc_invoke(u64, u64);
float asmx_sparc_single(float, float);
double asmx_sparc_double(double, unsigned int, void *);
u64 asmx_sparc_compare(double, double);
float asmx_sparc_convert(double);
double asmx_sparc_fp_invoke(double, float);
#ifdef ASMX_NATIVE_RELOC_TEST
void *asmx_reloc_probe(void);
extern unsigned char asmx_reloc_vector[24], asmx_reloc_tail;
extern unsigned char *asmx_reloc_middle, *asmx_reloc_external, *asmx_reloc_constant;
extern void *(*asmx_reloc_function)(void);
#endif
u64 asmx_a64_quotient(u64, u64), asmx_a64_upper(u64, u64), asmx_a64_long_add(u64, u64, u64);
u64 asmx_rv_quotient(u64, u64), asmx_rv_rem(u64, u64), asmx_rv_upper(u64, u64);
double asmx_typed_forward(double, float, void *);
unsigned int asmx_typed_word(unsigned int);
double asmx_float_mixed(float, double);
u64 asmx_float_compare(float, float);
u64 asmx_float_saturate(double);
u64 asmx_vector_fixture(u64, u64, u64);

#ifdef ASMX_VECTOR_ABI_TEST
typedef unsigned int vector_small __attribute__((vector_size(16)));
typedef unsigned int vector_wide __attribute__((vector_size(32)));
vector_small asmx_vector_abi_small(vector_small, vector_small);
vector_wide asmx_vector_abi_wide(vector_wide, vector_wide);
vector_small asmx_native_vector_delta(vector_small, vector_small);
vector_wide asmx_native_vector_sum(vector_wide, vector_wide);
vector_small asmx_native_vector_call(vector_small, vector_small);
vector_small asmx_native_vector_tail(vector_small, vector_small);
vector_small asmx_native_neon_call(vector_small, vector_small);
typedef vector_small (*native_vector_callback)(vector_small, vector_small);
vector_small asmx_native_vector_callback(native_vector_callback, vector_small, vector_small);
#endif

#if defined(__riscv) && __riscv_xlen == 32
/* The freestanding RV32 fixture has no compiler-rt for f64-to-i64. */
long long __fixdfdi(double value) {
    union { double number; u64 bits; } encoded = {value};
    unsigned exponent = (encoded.bits >> 52) & 0x7ff;
    if (exponent < 1023)
        return 0;
    if (exponent >= 1086)
        return encoded.bits >> 63 ? (-9223372036854775807LL - 1) : 9223372036854775807LL;
    u64 fraction = (encoded.bits & 0xfffffffffffffULL) | (1ULL << 52);
    u64 whole = exponent < 1075 ? fraction >> (1075 - exponent) : fraction << (exponent - 1075);
    return encoded.bits >> 63 ? -(long long)whole : (long long)whole;
}
#endif

void asmx_mutate(unsigned int *value, unsigned int mask) {
    *value ^= mask;
}

float asmx_float_transform(float value, unsigned int times) {
    return value * (float)times;
}

u64 asmx_sparc_external(u64 left, u64 right) {
    return left * right;
}

double asmx_sparc_external_fp(double left, float right) {
    return left + right;
}

u64 asmx_callback(unsigned int value) {
    return (u64)value * 9 + 4;
}

static u64 address(const void *pointer) {
    return (uptr)pointer;
}

static int equal(const unsigned char *a, const unsigned char *b, unsigned size) {
    for (unsigned i = 0; i < size; ++i)
        if (a[i] != b[i])
            return 0;
    return 1;
}

static int check(void) {
    for (unsigned c = 0; c < 256; ++c) {
        unsigned digit = c >= '0' && c <= '9';
        unsigned start = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || c == '_';
        if (asmx_character_classes(c) != (digit | (start << 1)))
            return 1;
    }

    static const unsigned char line[] = "  .const key, \"a#\\\"b\" # ignored";
    static const unsigned char words[] = ".const\0key\0,\0\"a#\\\"b\"\0";
    static const unsigned char offsets[] = {0, 0, 7, 0, 11, 0, 13, 0};
    unsigned char decoded[8192];
    unsigned char positions[192];
    if (asmx_scan_line(address(line), sizeof(line) - 1, address(decoded), address(positions)) != 4)
        return 2;
    if (!equal(decoded, words, sizeof(words) - 1) || !equal(positions, offsets, sizeof(offsets)))
        return 3;
    if (asmx_scan_line(address(line), sizeof(line), address(decoded), address(positions)) != 4)
        return 4;
    if (asmx_scan_line(address("a\0"), 2, address(decoded), address(positions)) != (u64)-1)
        return 5;
    if (asmx_scan_line(address("\"unfinished"), 11, address(decoded), address(positions)) != (u64)-1)
        return 6;

    static const unsigned char minimum[] = {0, 0, 0, 0, 0, 0, 0, 128};
    if (!asmx_literal(address("-0x8000000000000000"), address(decoded)) ||
        !equal(decoded, minimum, sizeof(minimum)) ||
        asmx_literal(address("-9223372036854775809"), address(decoded)) ||
        asmx_literal(address("18446744073709551616"), address(decoded)) ||
        asmx_literal(address("0x"), address(decoded)))
        return 7;

    static const unsigned char text[] = {0xe4, 0xbd, 0xa0, 0xf0, 0x9f, 0x98, 0x80, 0, 10};
    if (asmx_decode_string(address("\"你\\uD83D\\uDE00\\u0000\\n\""), address(decoded)) != sizeof(text) ||
        !equal(decoded, text, sizeof(text)) ||
        asmx_decode_string(address("\"\\uD83D\""), address(decoded)) != (u64)-1 ||
        asmx_decode_string(address("\"\xc0\x80\""), address(decoded)) != (u64)-1)
        return 8;

    static const unsigned char largest[] = "18446744073709551615";
    u64 end = asmx_append_integer(address(decoded), (u64)-1);
    if (end - address(decoded) != sizeof(largest) - 1 ||
        !equal(decoded, largest, sizeof(largest) - 1))
        return 9;
    static const unsigned char lowered[] = "    mov32 r10, 3\n";
    static const char *const tokens[] = { "movl", "$3", ",", "%r10d" };
    unsigned char token_addresses[32];
    unsigned char fields[32];
    for (unsigned i = 0; i < 4; ++i)
        for (unsigned j = 0; j < 8; ++j)
            token_addresses[i * 8 + j] = address(tokens[i]) >> (j * 8);
    if (asmx_lower_x86(address(decoded), address(fields), address(token_addresses), 4) != 1 ||
        !equal(decoded, lowered, sizeof(lowered)))
        return 10;
    const u64 left = 0x9abcedf010121314ULL;
    const u64 right = 0x23456789abcdef01ULL;
    const u64 mixed = (left * right) ^ left;
    if (x86_64_mix(left, right) != mixed || aarch64_mix(left, right) != mixed ||
        riscv64_mix(left, right) != mixed)
        return 11;
    unsigned char bits[4];
    static const unsigned char float_bits[] = {0, 0, 0x20, 0x40};
    if (asmx_typed_forward(19.125, 2.5f, bits) != 19.125 ||
        !equal(bits, float_bits, sizeof(bits)) || asmx_typed_word(0x80000001U) != 0x80000001U)
        return 12;
    union { u64 bits; double number; } nan = {0x7ff8000000000000ULL};
    if (asmx_float_mixed(-2.5f, -3.125) != 5.625 ||
        asmx_float_compare(1.0f, 2.0f) != 1 || asmx_float_compare(2.0f, 1.0f) != 0 ||
        asmx_float_saturate(-17.75) != (u64)-17 || asmx_float_saturate(1.e100) != 0x7fffffffffffffffULL ||
        asmx_float_saturate(nan.number) != 0)
        return 13;
    unsigned char first[] = {1, 250, 255};
    unsigned char second[] = {1, 250, 255};
    unsigned char third[] = {1, 250, 255};
    static const unsigned char changed[] = {12, 5, 10};
    if (aarch64_bias(address(first), 3, 11) != 506 ||
        riscv64_bias(address(second), 3, 11) != 506 ||
        x86_64_bias(address(third), 3, 11) != 506 ||
        !equal(first, changed, sizeof(first)) || !equal(second, changed, sizeof(second)) ||
        !equal(third, changed, sizeof(third)))
        return 14;
    static const unsigned char left_vector[16] = {1, 0, 0xf0, 0xff, 2, 0, 0, 0x80};
    static const unsigned char right_vector[16] = {1, 0, 0x30, 0, 3, 0, 0, 0};
    static const unsigned char shifted[16] = {0, 0, 255, 255, 0, 0, 255, 255,
                                             0, 0, 255, 255, 0, 0, 255, 255};
    unsigned char result[16];
    if (asmx_vector_fixture(address(result), address(left_vector), address(right_vector)) != 65529 ||
        !equal(result, shifted, sizeof(shifted)))
        return 15;
#ifdef ASMX_VECTOR_ABI_TEST
    vector_small sm = asmx_vector_abi_small((vector_small){1, 2, 3, 4}, (vector_small){31, 22, 13, 4});
    for (unsigned i = 0; i < 4; ++i)
        if (sm[i] != 32 - i * 8)
            return 16;
    vector_wide wd = asmx_vector_abi_wide((vector_wide){1, 2, 3, 4, 5, 6, 7, 8},
                                          (vector_wide){16, 14, 12, 10, 8, 6, 4, 2});
    for (unsigned i = 0; i < 8; ++i)
        if (wd[i] != 17 - i)
            return 17;
#endif
    if (asmx_fixture())
        return 18;
    if (x86_64_pair(66051, 0x10000000ULL) != 1074336283ULL ||
        aarch64_pair(66051, 0x10000000ULL) != 1074336283ULL ||
        riscv64_pair(66051, 0x10000000ULL) != 1074336283ULL)
        return 19;
    unsigned int value = 0x12345678U;
    asmx_call_mutate(&value, 0x8000ffffU);
    if (value != 0x9234a987U)
        return 20;
    static const unsigned char minus_three[] = {0, 0, 0, 0, 0, 0, 8, 0xc0};
    if (asmx_native_float(2.5f, 1.25, 0xfffffffdU) != 0.125 ||
        asmx_native_sse(2.5f, 1.25, minus_three) != 0.125)
        return 21;
    if (asmx_native_flags(-1.0f, 1.0f, 1U) != 1 ||
        asmx_native_flags(-1.0f, 1.0f, 0U) != 0 ||
        asmx_native_flags(__builtin_nanf(""), 1.0f, 1U) != 0 ||
        asmx_native_overflow(41U) != 42U ||
        asmx_native_overflow(0x7fffffffU) != 0xffffffffU)
        return 22;
    if (asmx_native_rv_mix(2.5f, 1.25, 0xfffffffdU) != 0.125 ||
        asmx_native_rv_unbox(0x3f800000ULL) != 0xffffffff7fc00000ULL ||
        asmx_native_rv_unbox(0xffffffff3f800000ULL) != 0xffffffff40000000ULL ||
        asmx_native_rv_convert(__builtin_nanf("")) != 0x7fffffffU ||
        asmx_native_rv_convert(-1.75f) != 0xffffffffU)
        return 23;
    unsigned char rv_value[] = {0, 0, 0, 0x40};
    if (asmx_native_rv_memory(rv_value, 1.5f) != 3.5f ||
        rv_value[0] != 0 || rv_value[1] != 0 || rv_value[2] != 0x60 || rv_value[3] != 0x40)
        return 24;
    if (asmx_native_rv_call(1.25f, 6) != 7.5f ||
        asmx_native_a64_call(1.25f, 6) != 7.5f ||
        asmx_native_sse_call(1.25f, 6) != 7.5f)
        return 25;
    if (asmx_a64_quotient(9, 0) != 0 ||
        asmx_a64_quotient(0x8000000000000000ULL, -1) != 0x8000000000000000ULL ||
        asmx_rv_quotient(9, 0) != (u64)-1 ||
        asmx_rv_quotient(0x8000000000000000ULL, -1) != 0x8000000000000000ULL ||
        asmx_rv_quotient(-21, 4) != (u64)-5 ||
        asmx_rv_rem(0xa5a5a5a580000000ULL, 0) != 0xffffffff80000000ULL ||
        asmx_a64_upper(-1, -1) != (u64)-2 ||
        asmx_a64_long_add(0x12345678ffffffffULL, 0xfffffffffffffffeULL, 7) != 9 ||
        asmx_rv_upper(-2, -1) != (u64)-2)
        return 26;
    if (asmx_data_change(0x12345678U) != 0x12345678U ||
        asmx_data_change(0x11111111U) != 0x23456789U ||
        asmx_data_pointer() != asmx_counter || (address(asmx_counter) & 15U) != 0 ||
        asmx_counter[0] != 0x89 || asmx_counter[3] != 0x23 ||
        asmx_data_load_sse() != 3.5 || asmx_data_a64_fp() != 3.5 ||
        asmx_data_offset() != 0x23 ||
        asmx_data_x86_external() != 0x09070503ULL ||
        asmx_data_a64_external() != (0x8000000012345678ULL ^ 0x09070503ULL ^ 1ULL) ||
        asmx_data_rv_external() != (0x8000000012345678ULL ^ 0x09070503ULL) ||
        asmx_data_rv_absolute() != 0x8000000012345678ULL ||
        asmx_data_a64(1) != 0x8000000012345679ULL ||
        asmx_data_rv(1) != 0x8000000012345679ULL)
        return 27;
#ifdef ASMX_NATIVE_RELOC_TEST
    if (asmx_reloc_probe() != asmx_reloc_vector + 8 ||
        asmx_reloc_middle != asmx_reloc_vector + 8 || asmx_reloc_middle[0] != 5 ||
        asmx_reloc_external != asmx_external_counter ||
        asmx_reloc_function != asmx_reloc_probe || asmx_reloc_function() != asmx_reloc_middle ||
        asmx_reloc_constant[0] != 17 || asmx_reloc_tail != 0xa5)
        return 28;
#endif
    _Alignas(8) unsigned char atom[8] = {0};
    asmx_atomic_store_arm(atom, 0x80000000U);
    if (asmx_atomic_add_rv(atom, 41U) != 0xffffffff80000000ULL ||
        asmx_atomic_read_arm(atom) != 0x80000029U ||
        asmx_atomic_add_arm(atom, 0x300U) != 0x80000029U ||
        asmx_atomic_cas_arm(atom, 0, 1) != 0x80000329U ||
        asmx_atomic_cas_rv(atom, 0x80000329U, 0x1020304U) != 0xffffffff80000329ULL ||
        atom[0] != 4 || atom[1] != 3 || atom[2] != 2 || atom[3] != 1)
        return 29;
    if (asmx_atomic_x86_byte(atom, 0x12345678123456f3ULL) != 0x1234567812345604ULL ||
        atom[0] != 0xf7)
        return 30;
#ifdef ASMX_NATIVE_ATOMIC64_TEST
    if (asmx_atomic_x86_branch(atom, 0, 5) != 1 ||
        asmx_atomic_x86_branch(atom, 0x010203f7ULL, 5) != 0 ||
        atom[0] != 5 || atom[1] != 0 || atom[2] != 0 || atom[3] != 0)
        return 31;
#endif
    asmx_atomic_store_arm(atom, 0x80000000U);
    if (asmx_atomic_retry_rv(atom, 53U) != 0xffffffff80000000ULL ||
        asmx_atomic_retry_arm(atom, 3U) != 0x80000035U ||
        asmx_atomic_read_arm(atom) != 0x80000038U)
        return 32;
    if (asmx_native_pointer_x86(asmx_callback, 0xf0000001U) != 0x87000000dULL ||
        asmx_native_pointer_arm(asmx_callback, 0xf0000001U) != 0x87000000dULL ||
        asmx_native_pointer_rv(asmx_callback, 0xf0000001U) != 0x87000000dULL)
        return 33;
    if (asmx_native_tail_x86(asmx_callback, 0xf0000001U) != 0x87000000dULL ||
        asmx_native_tail_arm(asmx_callback, 0xf0000001U) != 0x87000000dULL ||
        asmx_native_tail_rv(asmx_callback, 0xf0000001U) != 0x87000000dULL ||
        asmx_native_forward_x86(0xf0000001U) != 0x87000000dULL ||
        asmx_native_stack_x86(0xf0000001U) != 0x96000000eULL ||
        asmx_native_stack_arm(0xf0000001U) != 0x96000000eULL ||
        asmx_native_stack_rv(0xf0000001U) != 0x96000000eULL ||
        asmx_native_forward_arm(0xf0000001U) != 0x87000000dULL ||
        asmx_native_forward_rv(0xf0000001U) != 0x87000000dULL)
        return 34;
    const unsigned char sse_invalid[] = {0, 0, 0x80, 0x7f};
    const unsigned char sse_negative[] = {0, 0, 0x78, 0xc0};
    const unsigned char sse_word[] = {0xeb, 0x32, 0xa4, 0xf8};
    const unsigned char sse_compare[] = {0, 0, 0, 0, 0, 0x80, 0x31, 0x40};
    if (asmx_native_sse_to_long(__builtin_nan("")) != 0x8000000000000000ULL ||
        asmx_native_sse_to_long(0x1p63) != 0x8000000000000000ULL ||
        asmx_native_sse_to_long(0x1.fffffffffffffp62) != 0x7ffffffffffffc00ULL ||
        asmx_native_sse_to_long(-3.875) != (u64)-3 ||
        asmx_native_sse_to_word(sse_invalid) != 0x80000000U ||
        asmx_native_sse_to_word(sse_negative) != 0xfffffffdU ||
        asmx_native_sse_from_word(sse_word) != -123456789.0 ||
        asmx_native_sse_compare(__builtin_nan(""), sse_compare) != 0 ||
        asmx_native_sse_compare(1.0, sse_compare) != 1 ||
        asmx_native_sse_compare(17.5, sse_compare) != 2 ||
        asmx_native_sse_compare(18.0, sse_compare) != 3)
        return 35;
#if !defined(__riscv) || __riscv_xlen != 32
    if (asmx_native_sse_from_long((u64)-0x100000000LL) != -0x1p32f)
        return 36;
#endif
    unsigned char indexed[16] = {0};
    if (asmx_x86_indexed_data(indexed, 2, 0x81923344U) != 0x81923344U ||
        indexed[8] != 0 || indexed[9] != 0x44 || indexed[10] != 0x33 ||
        indexed[11] != 0x92 || indexed[12] != 0x81 || indexed[13] != 0 ||
        asmx_x86_lea_without_base(4) != 53 ||
        asmx_x86_lea_word(0xfffffff9ULL, 13) != 6)
        return 37;
    unsigned char packed[32];
    static const unsigned char packed_source[32] = {
        1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 4, 0, 0, 0,
        5, 0, 0, 0, 6, 0, 0, 0, 7, 0, 0, 0, 8, 0, 0, 0
    };
    static const unsigned char packed_upper[32] = {
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        10, 0, 0, 0, 12, 0, 0, 0, 14, 0, 0, 0, 16, 0, 0, 0
    };
    static const unsigned char packed_byte[16] = {
        6, 0, 0, 0, 8, 0, 0, 0, 10, 0, 0, 0, 12, 0, 0, 0
    };
    static const unsigned char packed_zero[32] = {0};
    asmx_native_packed_add(packed, packed_source, packed_source + 16);
    if (!equal(packed, packed_byte, 16))
        return 38;
    asmx_native_packed_wide(packed, packed_source);
    if (!equal(packed, packed_upper, sizeof(packed)))
        return 39;
    asmx_native_packed_zero(packed, packed_source);
    if (!equal(packed, packed_zero, sizeof(packed)))
        return 40;
    static const unsigned char overlapping[] = {
        0, 0, 0xc0, 0x3f, 0, 0, 0, 0x40, 1, 2, 3, 4, 5, 6, 7, 8,
        0, 0, 0, 0xc0
    };
    static const unsigned char merged[] = {
        0, 0, 0, 0xbf, 0, 0, 0, 0x40, 1, 2, 3, 4, 5, 6, 7, 8,
        0, 0, 0, 0xc0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    };
    asmx_native_packed_mix(packed, overlapping);
    if (!equal(packed, merged, sizeof(merged)))
        return 43;
    static const unsigned char packed_max[16] = {252, 250, 255, 254};
    static const unsigned char packed_increment[16] = {6, 3, 0, 5};
    static const unsigned char packed_saturated[16] = {255, 253, 255, 255};
    asmx_native_packed_sat(packed, packed_max, packed_increment);
    if (!equal(packed, packed_saturated, sizeof(packed_saturated)))
        return 44;
    asmx_native_neon_add(packed, packed_source, packed_source + 16);
    if (!equal(packed, packed_byte, 16))
        return 46;
    static const unsigned char neon_scalar[16] = {0, 0, 0, 0xbf};
    asmx_native_neon_scalar(packed, overlapping);
    if (!equal(packed, neon_scalar, sizeof(neon_scalar)))
        return 47;
    if (asmx_mips_scalar_mips(0x80000000U, 7, 0x8000) != 0 ||
        asmx_mips_scalar_mipsel(0x80000000U, 7, 0x8000) != 0 ||
        asmx_mips_scalar_mips(12, 4, 34) != 0xffffffccU ||
        asmx_mips_scalar_mipsel(12, 4, 34) != 0xffffffccU)
        return 48;
    if (asmx_mips_delay_mips(10, 10, 5) != 19 ||
        asmx_mips_delay_mipsel(10, 10, 5) != 19 ||
        asmx_mips_delay_mips(10, 11, 5) != 15 ||
        asmx_mips_delay_mipsel(10, 11, 5) != 15)
        return 49;
    unsigned char mips_memory[8] = {0};
    static const unsigned char mips_big_memory[] = {0x56, 0x78, 0, 0, 0x81, 0x34, 0x56, 0x78};
    static const unsigned char mips_little_memory[] = {0x34, 0x81, 0, 0, 0x78, 0x56, 0x34, 0x81};
    if (asmx_mips_memory_mips(mips_memory, 0x81345678U) != 0x5678U ||
        !equal(mips_memory, mips_big_memory, sizeof(mips_memory)) ||
        asmx_mips_memory_mipsel(mips_memory, 0x81345678U) != 0xffff8134U ||
        !equal(mips_memory, mips_little_memory, sizeof(mips_memory)))
        return 50;
    if (asmx_native_cmov_word(0xfffffff9U, 1, 0xffff000012345678ULL) != 0xfffffff9U ||
        asmx_native_cmov_word(0x7fff0000U, 0x80000000U, 0xffff000012345678ULL) != 0x12345678U ||
        asmx_native_cmov_parity(__builtin_nan(""), 5.0, 9, 17) != 17 ||
        asmx_native_cmov_parity(4.0, 5.0, 9, 17) != 9)
        return 51;
    if (asmx_native_set_below(7, 9) != 1 ||
        asmx_native_set_below(9, 9) != 0 ||
        asmx_native_set_below((u64)-1, 9) != 0)
        return 52;
    if (asmx_rv32_pair_add(0x1ffffffffULL, 4) != 0x200000003ULL ||
        asmx_rv32_pair_add((u64)-1, 2) != 1 ||
        asmx_rv32_pair_middle(123U, 0x9e790003abcdef07ULL, 456U) != 0x9e790003abcdef07ULL)
        return 53;
    _Alignas(4) unsigned char rv32_memory[12] = {0};
    if (asmx_rv32_memory_change(rv32_memory, 0x81c33442U) != 0x81c33442U ||
        rv32_memory[7] != 0 || rv32_memory[8] != 0x42 ||
        rv32_memory[9] != 0x34 || rv32_memory[10] != 0xc3 || rv32_memory[11] != 0x81)
        return 54;
    unsigned char division_remainder[8];
    static const unsigned char unsigned_remainder[] = {0xf2, 0xde, 0xbc, 0x9a, 0x78, 0x56, 0x34, 0x12};
    static const unsigned char signed_remainder[] = {0xfe, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff};
    if (asmx_native_div_word((unsigned)-13, 4) != 0xfffffffdU ||
        asmx_native_div_unsigned(0x123456789abcdef0ULL, 0x8000000000000000ULL,
                                 0x8000000000000001ULL, division_remainder) != 0xfffffffffffffffeULL ||
        !equal(division_remainder, unsigned_remainder, sizeof(unsigned_remainder)) ||
        asmx_native_div_signed(0xfffffffffffffffcULL, 0xfffffffffffffffeULL, 3,
                               division_remainder) != 0xaaaaaaaaaaaaaaaaULL ||
        !equal(division_remainder, signed_remainder, sizeof(signed_remainder)))
        return 55;
    if (asmx_sparc_leaf(0x1234567800000000ULL, 0x200000005ULL) != 0x1234567800000000ULL ||
        asmx_sparc_window(0x300000001ULL, 7, 3) != 0x150000000aULL ||
        asmx_sparc_branch(0xf000000000000000ULL, 1) != 0xf000000000000004ULL ||
        asmx_sparc_branch(3, 4) != 12)
        return 56;
    _Alignas(8) unsigned char sparc_memory[24] = {0x81, 0xf2, 0xde, 0xbc, 0x9a, 0x78, 0x56, 0x34};
    if (asmx_sparc_memory(sparc_memory, 0) != 0xffffffffffff81f2ULL ||
        !equal(sparc_memory, sparc_memory + 8, 8) ||
        sparc_memory[16] != 0xff || sparc_memory[17] != 0xff ||
        sparc_memory[18] != 0x81 || sparc_memory[19] != 0xf2)
        return 57;
    if (asmx_sparc_invoke(7, 3) != 59)
        return 58;
    _Alignas(8) unsigned char sparc_double[24] = {0x40, 0x04};
    static const unsigned char sparc_double_result[8] = {0x40, 0x1e};
    if (asmx_sparc_single(2.5f, 7.0f) != 4.5f ||
        asmx_sparc_double(3.0, 0x89abcdefU, sparc_double) != 7.5 ||
        !equal(sparc_double + 16, sparc_double_result, sizeof(sparc_double_result)) ||
        sparc_double[8] != 0x89 || sparc_double[9] != 0xab ||
        sparc_double[10] != 0xcd || sparc_double[11] != 0xef)
        return 59;
    if (asmx_sparc_compare(7.0, 2.5) != 1 ||
        asmx_sparc_compare(__builtin_nan(""), 2.5) != 2 ||
        asmx_sparc_compare(2.5, 2.5) != 3)
        return 60;
    if (asmx_sparc_convert(-7.75) != -7.0f || asmx_sparc_fp_invoke(7.0, 2.5f) != 4.5)
        return 61;
#ifdef ASMX_VECTOR_ABI_TEST
    vector_small vector_left = {1, 3, 5, 7};
    vector_small vector_right = {4, 2, 3, 4};
    vector_small delta = asmx_native_vector_delta(vector_left, vector_right);
    vector_wide sum = asmx_native_vector_sum((vector_wide){1, 2, 3, 4, 5, 6, 7, 8},
                                             (vector_wide){2, 4, 6, 8, 10, 12, 14, 16});
    if (delta[0] != (unsigned)-3 || delta[1] != 1 || delta[2] != 2 || delta[3] != 3)
        return 41;
    for (unsigned i = 0; i < 8; ++i)
        if (sum[i] != 3 * (i + 1))
            return 42;
    vector_small call_result = asmx_native_vector_call(vector_left, vector_right);
    vector_small tail_result = asmx_native_vector_tail(vector_left, vector_right);
    vector_small callback_result =
        asmx_native_vector_callback(asmx_native_vector_delta, vector_left, vector_right);
    vector_small neon_call = asmx_native_neon_call(vector_left, vector_right);
    for (unsigned i = 0; i < 4; ++i)
        if (call_result[i] != delta[i] * 2 || tail_result[i] != delta[i] ||
            callback_result[i] != delta[i] || neon_call[i] != call_result[i])
            return 45;
#endif
    return 0;
}

_Noreturn void _start(void) {
    unsigned long status = check();
#if defined(__x86_64__)
    __asm__ volatile("syscall" :: "a"(60L), "D"(status) : "rcx", "r11", "memory");
#elif defined(__aarch64__)
    register unsigned long arg __asm__("x0") = status;
    register unsigned long number __asm__("x8") = 93;
    __asm__ volatile("svc #0" :: "r"(arg), "r"(number) : "memory");
#elif defined(__riscv)
    register unsigned long arg __asm__("a0") = status;
    register unsigned long number __asm__("a7") = 93;
    __asm__ volatile("ecall" :: "r"(arg), "r"(number) : "memory");
#elif defined(__s390x__)
    register unsigned long arg __asm__("r2") = status;
    __asm__ volatile("svc 1" :: "r"(arg) : "memory");
#else
#error missing Linux process exit ABI
#endif
    __builtin_unreachable();
}
