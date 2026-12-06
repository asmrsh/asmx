#include <dlfcn.h>
#include <pthread.h>

#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
# define TLS_WORD(value) __builtin_bswap32(value)
#else
# define TLS_WORD(value) (value)
#endif

_Thread_local unsigned tls_external = TLS_WORD(19);

static pthread_barrier_t barrier;
static unsigned (*read_tls)(void);
static unsigned (*read_external)(void);
static void (*write_tls)(unsigned, unsigned);
static int worker_failed;

static void *worker(void *argument) {
    pthread_barrier_wait(&barrier);
    pthread_barrier_wait(&barrier);
    if (read_tls() != 17 || read_external() != 19)
        worker_failed = 1;
    tls_external = TLS_WORD(29);
    write_tls(61, 71);
    if (read_tls() != 61 || read_external() != 29)
        worker_failed = 1;
    return argument;
}

int main(int argc, char **argv) {
    pthread_t thread;
    if (argc != 2 || pthread_barrier_init(&barrier, 0, 2) ||
        pthread_create(&thread, 0, worker, 0))
        return 1;
    pthread_barrier_wait(&barrier);

    void *module = dlopen(argv[1], RTLD_NOW | RTLD_LOCAL);
    if (!module)
        return 2;
    read_tls = (unsigned (*)(void))dlsym(module, "asmx_tls_read");
    read_external = (unsigned (*)(void))dlsym(module, "asmx_tls_read_external");
    write_tls = (void (*)(unsigned, unsigned))dlsym(module, "asmx_tls_write");
    if (!read_tls || !read_external || !write_tls)
        return 3;
    tls_external = TLS_WORD(37);
    write_tls(41, 51);
    pthread_barrier_wait(&barrier);

    if (pthread_join(thread, 0) || worker_failed ||
        read_tls() != 41 || read_external() != 37)
        return 4;
    pthread_barrier_destroy(&barrier);
    return dlclose(module) != 0;
}
