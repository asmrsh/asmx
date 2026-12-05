/* POSIX libc and WASI libc adapters. Included by os_sdk.c. */
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <sys/stat.h>
#include <unistd.h>
#if ASMX_OS_SPAWN
#include <spawn.h>
#endif
#if ASMX_OS_WAIT
#include <sys/wait.h>
#endif
#if ASMX_OS_PROCESS_TERMINATE
#include <signal.h>
#endif

#if ASMX_OS_SPAWN
#ifdef __APPLE__
#include <crt_externs.h>
#define PROCESS_ENV (*_NSGetEnviron())
#else
extern char **environ;
#define PROCESS_ENV environ
#endif

static int redirects(posix_spawn_file_actions_t *actions, int copies[3], const unsigned char *table) {
    int original[3];
    for (int index = 0; index < 3; ++index) {
        uint64_t handle = load64(table + 8 * index);
        original[index] = -1;
        if (handle == UINT64_MAX)
            continue;
        if (handle > INT_MAX)
            return -1;
        original[index] = (int)handle;
        copies[index] = fcntl(original[index], F_DUPFD_CLOEXEC, 3);
        if (copies[index] < 0)
            return -1;
    }
    for (int index = 0; index < 3; ++index) {
        if (copies[index] >= 0 && posix_spawn_file_actions_adddup2(actions, copies[index], index))
            return -1;
    }
    for (int index = 0; index < 3; ++index) {
        int fd = original[index];
        if (fd < 3 || (index > 0 && original[0] == fd) || (index > 1 && original[1] == fd))
            continue;
        if (posix_spawn_file_actions_addclose(actions, fd))
            return -1;
    }
    return 0;
}

int64_t asmx_os_spawn(uint64_t path, uint64_t arguments, uint64_t count, uint64_t stdio) {
    const unsigned char *input = pointer(arguments);
    if (!path || (count && !input) || count > SIZE_MAX / 8 ||
        count > SIZE_MAX / sizeof(char *) - 2)
        return -1;
    char **argv = malloc(((size_t)count + 2) * sizeof(*argv));
    if (!argv)
        return -1;
    argv[0] = pointer(path);
    for (size_t index = 0; index < count; ++index) {
        argv[index + 1] = pointer(load64(input + 8 * index));
        if (!argv[index + 1]) {
            free(argv);
            return -1;
        }
    }
    argv[(size_t)count + 1] = NULL;

    pid_t child;
    int status;
    if (stdio) {
        posix_spawn_file_actions_t actions;
        status = posix_spawn_file_actions_init(&actions);
        if (status == 0) {
            int copies[3] = {-1, -1, -1};
            status = redirects(&actions, copies, pointer(stdio));
            if (status == 0)
                status = posix_spawn(&child, argv[0], &actions, NULL, argv, PROCESS_ENV);
            for (int index = 0; index < 3; ++index)
                if (copies[index] >= 0)
                    close(copies[index]);
            posix_spawn_file_actions_destroy(&actions);
        }
    } else {
        status = posix_spawn(&child, argv[0], NULL, NULL, argv, PROCESS_ENV);
    }
    free(argv);
    return status == 0 ? (int64_t)child : -1;
}
#endif

#if ASMX_OS_WAIT
int64_t asmx_os_wait(uint64_t process) {
    if (!process || process > INT_MAX)
        return -1;
    int status;
    pid_t child;
    do {
        child = waitpid((pid_t)process, &status, 0);
    } while (child < 0 && errno == EINTR);
    return child > 0 && WIFEXITED(status) ? WEXITSTATUS(status) : -1;
}
#endif

#if ASMX_OS_PROCESS_TERMINATE
int64_t asmx_os_process_terminate(uint64_t process) {
    return process && process <= INT_MAX ? kill((pid_t)process, SIGKILL) : -1;
}
#endif

#if ASMX_OS_SEEK
int64_t asmx_os_seek(uint64_t handle, int64_t offset, uint64_t origin) {
    static const int modes[] = {SEEK_SET, SEEK_CUR, SEEK_END};
    off_t native = (off_t)offset;
    if (handle > INT_MAX || origin >= sizeof(modes) / sizeof(*modes) || (int64_t)native != offset)
        return -1;
    return lseek((int)handle, native, modes[origin]);
}
#endif

#if ASMX_OS_STAT || ASMX_OS_FSTAT
static int64_t store_stat(uint64_t record, const struct stat *info) {
    uint64_t type = S_ISREG(info->st_mode) ? 1 : S_ISDIR(info->st_mode) ? 2 :
                    S_ISLNK(info->st_mode) ? 3 : 4;
    return metadata(record, type, info->st_size, info->st_mtime);
}
#endif

#if ASMX_OS_STAT
int64_t asmx_os_stat(uint64_t path, uint64_t record) {
    struct stat info;
    return path && stat(pointer(path), &info) == 0 ? store_stat(record, &info) : -1;
}
#endif

#if ASMX_OS_FSTAT
int64_t asmx_os_fstat(uint64_t handle, uint64_t record) {
    struct stat info;
    return handle <= INT_MAX && fstat((int)handle, &info) == 0 ? store_stat(record, &info) : -1;
}
#endif

#if ASMX_OS_MKDIR
int64_t asmx_os_mkdir(uint64_t path) {
    return path ? mkdir(pointer(path), 0777) : -1;
}
#endif

#if ASMX_OS_RMDIR
int64_t asmx_os_rmdir(uint64_t path) {
    return path ? rmdir(pointer(path)) : -1;
}
#endif

#if ASMX_OS_UNLINK
int64_t asmx_os_unlink(uint64_t path) {
    return path ? unlink(pointer(path)) : -1;
}
#endif

#if ASMX_OS_RENAME
int64_t asmx_os_rename(uint64_t from_path, uint64_t to_path) {
    return from_path && to_path ? rename(pointer(from_path), pointer(to_path)) : -1;
}
#endif

struct directory {
    DIR *stream;
    struct dirent *pending;
};

#if ASMX_OS_DIR_OPEN
int64_t asmx_os_dir_open(uint64_t path) {
    if (!path)
        return -1;
    DIR *stream = opendir(pointer(path));
    if (!stream)
        return -1;
    struct directory *directory = malloc(sizeof(*directory));
    if (!directory) {
        closedir(stream);
        return -1;
    }
    directory->stream = stream;
    directory->pending = NULL;
    return (uintptr_t)directory;
}
#endif

#if ASMX_OS_DIR_NEXT
int64_t asmx_os_dir_next(uint64_t iterator, uint64_t buffer, uint64_t capacity) {
    if (!iterator || iterator == UINT64_MAX || (capacity && !buffer))
        return -1;
    struct directory *directory = pointer(iterator);
    while (!directory->pending) {
        errno = 0;
        struct dirent *entry = readdir(directory->stream);
        if (!entry)
            return errno ? -1 : 0;
        if (strcmp(entry->d_name, ".") && strcmp(entry->d_name, ".."))
            directory->pending = entry;
    }
    const char *name = directory->pending->d_name;
    size_t bytes = strlen(name) + 1;
    if (bytes <= capacity) {
        memcpy(pointer(buffer), name, bytes);
        directory->pending = NULL;
    }
    return bytes;
}
#endif

#if ASMX_OS_DIR_CLOSE
int64_t asmx_os_dir_close(uint64_t iterator) {
    if (!iterator || iterator == UINT64_MAX)
        return -1;
    struct directory *directory = pointer(iterator);
    int result = closedir(directory->stream);
    free(directory);
    return result;
}
#endif
