/* Use the target SDK for structures whose layouts vary across libc ABIs. */
#if !defined(_WIN32) || defined(__CYGWIN__)
#define _POSIX_C_SOURCE 200809L
#define _FILE_OFFSET_BITS 64
#endif
#include <limits.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

static void *pointer(uint64_t address) {
    return (void *)(uintptr_t)address;
}

static uint64_t load64(const unsigned char *from) {
    uint64_t value = 0;
    for (unsigned index = 0; index < 8; ++index)
        value |= (uint64_t)from[index] << (8 * index);
    return value;
}

static void store64(unsigned char *to, uint64_t value) {
    for (unsigned index = 0; index < 8; ++index)
        to[index] = (unsigned char)(value >> (8 * index));
}

static int64_t metadata(uint64_t record, uint64_t type, uint64_t size, int64_t modified) {
    unsigned char *out = pointer(record);
    if (!out)
        return -1;
    store64(out, type);
    store64(out + 8, size);
    store64(out + 16, (uint64_t)modified);
    return 0;
}

#if defined(_WIN32) && !defined(__CYGWIN__)
#include "os_sdk_windows.h"
#else
#include "os_sdk_posix.h"
#endif
