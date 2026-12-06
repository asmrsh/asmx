#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef uint64_t u64;
#define ERR UINT64_MAX
#define PTR(x) ((u64)(uintptr_t)(x))
#define TEST(condition) do { if (!(condition)) { fprintf(stderr, "line %d\n", __LINE__); return 1; } } while (0)

u64 open_file(u64, u64), read_file(u64, u64, u64), write_file(u64, u64, u64), close_file(u64);
u64 metadata(u64, u64), file_metadata(u64, u64);
u64 seek_start(u64, u64), seek_current(u64, u64), seek_end(u64, u64), seek_invalid(u64, u64);
u64 make_directory(u64), remove_directory(u64), remove_file(u64), rename_file(u64, u64);
u64 open_directory(u64), next_entry(u64, u64, u64), close_directory(u64);
#ifndef __wasi__
u64 spawn(u64, u64, u64, u64), wait_for(u64), terminate(u64);
#endif

static u64 load(const unsigned char *bytes) {
    u64 result = 0;
    for (unsigned i = 0; i < 8; ++i)
        result |= (u64)bytes[i] << (8 * i);
    return result;
}

static void store(unsigned char *bytes, u64 value) {
    for (unsigned i = 0; i < 8; ++i)
        bytes[i] = (unsigned char)(value >> (8 * i));
}

static int check_files(void) {
    static const char folder[] = "asmx-data";
    static const char before[] = "asmx-data/old.dat";
    static const char renamed[] = "asmx-data/\xe6\xb5\x8b\xe8\xaf\x95.dat";
    static const char name[] = "\xe6\xb5\x8b\xe8\xaf\x95.dat";
    unsigned char record[25] = {0};  /* Deliberately unaligned output. */
    TEST(make_directory(PTR(folder)) == 0);
    TEST(make_directory(PTR(folder)) == ERR);
    TEST(metadata(PTR(folder), PTR(record + 1)) == 0 && load(record + 1) == 2);
    u64 iterator = open_directory(PTR(folder));
    TEST(iterator != ERR && next_entry(iterator, 0, 0) == 0 && close_directory(iterator) == 0);
    TEST(open_directory(PTR(before)) == ERR);

    u64 output = open_file(PTR(before), 1);
    TEST(output != ERR);
    TEST(write_file(output, PTR("abcdef"), 6) == 6);
    TEST(seek_start(output, UINT64_C(1) << 40) == (UINT64_C(1) << 40));
    TEST(seek_end(output, (u64)-2) == 4);
    TEST(seek_current(output, (u64)-1) == 3);
    TEST(seek_invalid(output, 0) == ERR);
    TEST(seek_start(output, (u64)-1) == ERR);
    TEST(write_file(output, PTR("Z"), 1) == 1);
    TEST(file_metadata(output, PTR(record + 1)) == 0 &&
         load(record + 1) == 1 && load(record + 9) == 6 && load(record + 17) > 0);
    TEST(close_file(output) == 0);
    TEST(rename_file(PTR(before), PTR(renamed)) == 0);
    TEST(metadata(PTR(before), PTR(record + 1)) == ERR);
    TEST(metadata(PTR(renamed), PTR(record + 1)) == 0 &&
         load(record + 1) == 1 && load(record + 9) == 6);

    u64 file = open_file(PTR(renamed), 0);
    char contents[8] = {0};
    TEST(file != ERR && read_file(file, PTR(contents), sizeof(contents)) == 6 &&
         !strcmp(contents, "abcZef") && close_file(file) == 0);
    iterator = open_directory(PTR(folder));
    TEST(iterator != ERR);
    char listed[64] = {42};
    TEST(next_entry(iterator, 0, 0) == sizeof(name));
    TEST(next_entry(iterator, PTR(listed), 1) == sizeof(name) && listed[0] == 42);
    TEST(next_entry(iterator, PTR(listed), sizeof(listed)) == sizeof(name) && !strcmp(name, listed));
    TEST(next_entry(iterator, PTR(listed), sizeof(listed)) == 0);
    TEST(next_entry(iterator, 0, 0) == 0);
    TEST(close_directory(iterator) == 0);
    TEST(remove_file(PTR(renamed)) == 0 && remove_directory(PTR(folder)) == 0);
    return 0;
}

#ifndef __wasi__
static int check_child(void) {
#ifdef _WIN32
    const char child_path[] = ".\\asmx child.exe";
#else
    const char child_path[] = "./asmx child";
#endif
    static const char in_path[] = "child-input", out_path[] = "child-output", err_path[] = "child-error";
    static const char expected[] = "<>\n<with space>\n<some \"quotes\" and \\>\n<\xe6\xb5\x8b\xe8\xaf\x95>\ninput!\n";
    static const char *const arguments[] = {"", "with space", "some \"quotes\" and \\", "\xe6\xb5\x8b\xe8\xaf\x95"};
    unsigned char argv[32], redirects[24];
    for (unsigned i = 0; i < 4; ++i)
        store(argv + 8 * i, PTR(arguments[i]));
    u64 input = open_file(PTR(in_path), 1);
    TEST(input != ERR && write_file(input, PTR("input!\n"), 7) == 7 && close_file(input) == 0);
    input = open_file(PTR(in_path), 0);
    u64 output = open_file(PTR(out_path), 1), errors = open_file(PTR(err_path), 1);
    TEST(input != ERR && output != ERR && errors != ERR);
    store(redirects, input);
    store(redirects + 8, output);
    store(redirects + 16, errors);

    TEST(spawn(PTR(child_path), 0, 1, 0) == ERR);
    unsigned char invalid[24];
    memcpy(invalid, redirects, sizeof(invalid));
    store(invalid + 16, INT64_MAX);
    TEST(spawn(PTR(child_path), PTR(argv), 4, PTR(invalid)) == ERR);

    u64 process = spawn(PTR(child_path), PTR(argv), 4, PTR(redirects));
    TEST(process != ERR && wait_for(process) == 37);
    TEST(write_file(errors, PTR("+"), 1) == 1); /* The child owned only copies. */
    TEST(close_file(input) == 0 && close_file(output) == 0 && close_file(errors) == 0);

    char data[128] = {0};
    output = open_file(PTR(out_path), 0);
    TEST(output != ERR && read_file(output, PTR(data), sizeof(data)) == sizeof(expected) - 1 &&
         !memcmp(data, expected, sizeof(expected) - 1) && close_file(output) == 0);
    errors = open_file(PTR(err_path), 0);
    TEST(errors != ERR && read_file(errors, PTR(data), sizeof(data)) == 5 &&
         !memcmp(data, "err!+", 5) && close_file(errors) == 0);
    TEST(remove_file(PTR(in_path)) == 0 && remove_file(PTR(out_path)) == 0 &&
         remove_file(PTR(err_path)) == 0);

    store(argv, PTR("--wait"));
    process = spawn(PTR(child_path), PTR(argv), 1, 0);
    TEST(process != ERR && terminate(process) == 0);
#ifdef _WIN32
    TEST(wait_for(process) == 1);
#else
    TEST(wait_for(process) == ERR);
#endif
    return 0;
}
#endif

int main(void) {
    if (check_files())
        return 1;
#ifndef __wasi__
    if (check_child())
        return 1;
#endif
    return 0;
}
