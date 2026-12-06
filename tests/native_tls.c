#include <pthread.h>

unsigned asmx_tls_read(void);
unsigned asmx_tls_read_next(void);
unsigned asmx_tls_read_blank(void);
unsigned asmx_tls_read_external(void);
unsigned *asmx_tls_pointer(void);
void asmx_tls_write(unsigned, unsigned);

#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
# define TLS_WORD(value) __builtin_bswap32(value)
#else
# define TLS_WORD(value) (value)
#endif

_Thread_local unsigned tls_external = TLS_WORD(19);
static int worker_failed;

static void *worker(void *arg) {
    asmx_tls_write(41, 81);
    worker_failed = asmx_tls_read() != 41 || asmx_tls_read_blank() != 81 ||
                    asmx_tls_read_next() != 29 || asmx_tls_read_external() != 19 ||
                    TLS_WORD(*asmx_tls_pointer()) != 29;
    return arg;
}

int main(void) {
    pthread_t thread;
    if (asmx_tls_read() != 17 || asmx_tls_read_next() != 29 || asmx_tls_read_blank() ||
        asmx_tls_read_external() != 19)
        return 1;
    asmx_tls_write(31, 71);
    *asmx_tls_pointer() = TLS_WORD(47);
    tls_external = TLS_WORD(37);
    if (pthread_create(&thread, 0, worker, 0) || pthread_join(thread, 0))
        return 2;
    if (worker_failed || asmx_tls_read() != 31 || asmx_tls_read_blank() != 71 ||
        asmx_tls_read_next() != 47 || asmx_tls_read_external() != 37)
        return 3;
    return 0;
}
