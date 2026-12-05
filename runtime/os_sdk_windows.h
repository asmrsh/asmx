/* Win32 adapter. Included by os_sdk.c. */
#ifndef _WIN32_WINNT
#define _WIN32_WINNT 0x0600
#endif
#include <windows.h>
#include <wchar.h>

static WCHAR *wide_string(uint64_t address) {
    if (!address)
        return NULL;
    const char *bytes = pointer(address);
    int count = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, bytes, -1, NULL, 0);
    if (count <= 0 || count > 32768)
        return NULL;
    WCHAR *wide = malloc((size_t)count * sizeof(*wide));
    if (wide && MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, bytes, -1, wide, count) != count) {
        free(wide);
        return NULL;
    }
    return wide;
}

static HANDLE native_handle(uint64_t handle) {
    return (HANDLE)(uintptr_t)handle;
}

static int valid_handle(HANDLE handle) {
    return handle != NULL && handle != INVALID_HANDLE_VALUE;
}

#if ASMX_OS_SPAWN
enum { command_limit = 32767 };

struct command_line {
    WCHAR *data;
    size_t size;
};

static int append(struct command_line *command, WCHAR ch, size_t copies) {
    if (copies > command_limit - 1 - command->size)
        return -1;
    while (copies--)
        command->data[command->size++] = ch;
    return 0;
}

/* Quote one argument using the Windows C runtime argv convention. */
static int append_argument(struct command_line *command, const WCHAR *argument) {
    if ((command->size && append(command, L' ', 1)) || append(command, L'"', 1))
        return -1;
    size_t slashes = 0;
    for (; *argument; ++argument) {
        if (*argument == L'\\') {
            ++slashes;
            continue;
        }
        size_t escaped = (*argument == L'"') ? slashes * 2 + 1 : slashes;
        if (append(command, L'\\', escaped) || append(command, *argument, 1))
            return -1;
        slashes = 0;
    }
    return append(command, L'\\', slashes * 2) || append(command, L'"', 1) ? -1 : 0;
}

static WCHAR *make_command(const WCHAR *exe, uint64_t arguments, uint64_t count) {
    const unsigned char *table = pointer(arguments);
    if ((count && !table) || count > command_limit / 3 || wcschr(exe, L'"'))
        return NULL;
    struct command_line command = {malloc(command_limit * sizeof(WCHAR)), 0};
    if (!command.data)
        return NULL;
    if (append_argument(&command, exe)) {
        free(command.data);
        return NULL;
    }
    for (size_t index = 0; index < count; ++index) {
        WCHAR *arg = wide_string(load64(table + 8 * index));
        int result = arg ? append_argument(&command, arg) : -1;
        free(arg);
        if (result) {
            free(command.data);
            return NULL;
        }
    }
    command.data[command.size] = 0;
    return command.data;
}

static int redirect(HANDLE handles[3], const unsigned char *table) {
    static const DWORD standard[] = {STD_INPUT_HANDLE, STD_OUTPUT_HANDLE, STD_ERROR_HANDLE};
    HANDLE self = GetCurrentProcess();
    for (int index = 0; index < 3; ++index) {
        uint64_t requested = load64(table + 8 * index);
        HANDLE source = requested == UINT64_MAX ? GetStdHandle(standard[index]) :
                        native_handle(requested);
        if (!valid_handle(source) ||
            !DuplicateHandle(self, source, self, &handles[index], 0, TRUE, DUPLICATE_SAME_ACCESS))
            return -1;
    }
    return 0;
}

static BOOL spawn_redirected(WCHAR *exe, WCHAR *command, uint64_t stdio,
                             PROCESS_INFORMATION *child) {
    HANDLE handles[3] = {NULL, NULL, NULL};
    SIZE_T bytes = 0;
    InitializeProcThreadAttributeList(NULL, 1, 0, &bytes);
    LPPROC_THREAD_ATTRIBUTE_LIST attributes = bytes ? malloc(bytes) : NULL;
    BOOL created = FALSE;
    if (attributes && InitializeProcThreadAttributeList(attributes, 1, 0, &bytes)) {
        if (redirect(handles, pointer(stdio)) == 0 &&
            UpdateProcThreadAttribute(attributes, 0, PROC_THREAD_ATTRIBUTE_HANDLE_LIST,
                                      handles, sizeof(handles), NULL, NULL)) {
            STARTUPINFOEXW startup = {0};
            startup.StartupInfo.cb = sizeof(startup);
            startup.StartupInfo.dwFlags = STARTF_USESTDHANDLES;
            startup.StartupInfo.hStdInput = handles[0];
            startup.StartupInfo.hStdOutput = handles[1];
            startup.StartupInfo.hStdError = handles[2];
            startup.lpAttributeList = attributes;
            created = CreateProcessW(exe, command, NULL, NULL, TRUE, EXTENDED_STARTUPINFO_PRESENT,
                                     NULL, NULL, &startup.StartupInfo, child);
        }
        DeleteProcThreadAttributeList(attributes);
    }
    for (int index = 0; index < 3; ++index)
        if (handles[index])
            CloseHandle(handles[index]);
    free(attributes);
    return created;
}

int64_t asmx_os_spawn(uint64_t path, uint64_t arguments, uint64_t count, uint64_t stdio) {
    WCHAR *exe = wide_string(path);
    if (!exe)
        return -1;
    WCHAR *command = make_command(exe, arguments, count);
    if (!command) {
        free(exe);
        return -1;
    }
    PROCESS_INFORMATION child;
    BOOL created;
    if (stdio) {
        created = spawn_redirected(exe, command, stdio, &child);
    } else {
        STARTUPINFOW startup = {0};
        startup.cb = sizeof(startup);
        created = CreateProcessW(exe, command, NULL, NULL, FALSE, 0,
                                 NULL, NULL, &startup, &child);
    }
    free(command);
    free(exe);
    if (!created)
        return -1;
    CloseHandle(child.hThread);
    return (uintptr_t)child.hProcess;
}
#endif

#if ASMX_OS_WAIT
int64_t asmx_os_wait(uint64_t process) {
    HANDLE handle = native_handle(process);
    if (!valid_handle(handle))
        return -1;
    int64_t result = -1;
    DWORD code;
    if (WaitForSingleObject(handle, INFINITE) == WAIT_OBJECT_0 && GetExitCodeProcess(handle, &code))
        result = code & 255;
    CloseHandle(handle);
    return result;
}
#endif

#if ASMX_OS_PROCESS_TERMINATE
int64_t asmx_os_process_terminate(uint64_t process) {
    HANDLE handle = native_handle(process);
    return valid_handle(handle) && TerminateProcess(handle, 1) ? 0 : -1;
}
#endif

#if ASMX_OS_SEEK
int64_t asmx_os_seek(uint64_t handle, int64_t offset, uint64_t origin) {
    static const DWORD modes[] = {FILE_BEGIN, FILE_CURRENT, FILE_END};
    LARGE_INTEGER distance, position;
    distance.QuadPart = offset;
    if (!valid_handle(native_handle(handle)) || origin >= sizeof(modes) / sizeof(*modes) ||
        !SetFilePointerEx(native_handle(handle), distance, &position, modes[origin]))
        return -1;
    return position.QuadPart;
}
#endif

#if ASMX_OS_STAT || ASMX_OS_FSTAT
static int64_t handle_stat(HANDLE handle, uint64_t record) {
    BY_HANDLE_FILE_INFORMATION info;
    if (!valid_handle(handle) || !GetFileInformationByHandle(handle, &info))
        return -1;
    uint64_t type = info.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY ? 2 : 1;
    uint64_t bytes = ((uint64_t)info.nFileSizeHigh << 32) | info.nFileSizeLow;
    uint64_t ticks = ((uint64_t)info.ftLastWriteTime.dwHighDateTime << 32) |
                     info.ftLastWriteTime.dwLowDateTime;
    int64_t modified = (int64_t)(ticks / 10000000) - INT64_C(11644473600);
    return metadata(record, type, bytes, modified);
}
#endif

#if ASMX_OS_STAT
int64_t asmx_os_stat(uint64_t path, uint64_t record) {
    WCHAR *wide = wide_string(path);
    if (!wide)
        return -1;
    HANDLE file = CreateFileW(wide, FILE_READ_ATTRIBUTES, FILE_SHARE_READ | FILE_SHARE_WRITE |
                              FILE_SHARE_DELETE, NULL, OPEN_EXISTING, FILE_FLAG_BACKUP_SEMANTICS, NULL);
    free(wide);
    if (!valid_handle(file))
        return -1;
    int64_t result = handle_stat(file, record);
    CloseHandle(file);
    return result;
}
#endif

#if ASMX_OS_FSTAT
int64_t asmx_os_fstat(uint64_t handle, uint64_t record) {
    return handle_stat(native_handle(handle), record);
}
#endif

#if ASMX_OS_MKDIR
int64_t asmx_os_mkdir(uint64_t path) {
    WCHAR *wide = wide_string(path);
    BOOL result = wide && CreateDirectoryW(wide, NULL);
    free(wide);
    return result ? 0 : -1;
}
#endif

#if ASMX_OS_RMDIR
int64_t asmx_os_rmdir(uint64_t path) {
    WCHAR *wide = wide_string(path);
    BOOL result = wide && RemoveDirectoryW(wide);
    free(wide);
    return result ? 0 : -1;
}
#endif

#if ASMX_OS_UNLINK
int64_t asmx_os_unlink(uint64_t path) {
    WCHAR *wide = wide_string(path);
    BOOL result = wide && DeleteFileW(wide);
    free(wide);
    return result ? 0 : -1;
}
#endif

#if ASMX_OS_RENAME
int64_t asmx_os_rename(uint64_t from_path, uint64_t to_path) {
    WCHAR *from = wide_string(from_path);
    WCHAR *to = wide_string(to_path);
    BOOL result = from && to && MoveFileExW(from, to, MOVEFILE_REPLACE_EXISTING);
    free(to);
    free(from);
    return result ? 0 : -1;
}
#endif

struct directory {
    HANDLE search;
    WIN32_FIND_DATAW entry;
    int pending;
};

#if ASMX_OS_DIR_OPEN
static WCHAR *search_pattern(const WCHAR *path) {
    size_t length = wcslen(path);
    if (!length || length > 32764)
        return NULL;
    WCHAR *pattern = malloc((length + 3) * sizeof(*pattern));
    if (!pattern)
        return NULL;
    memcpy(pattern, path, length * sizeof(*pattern));
    WCHAR last = path[length - 1];
    if (last != L'\\' && last != L'/' && last != L':')
        pattern[length++] = L'\\';
    pattern[length++] = L'*';
    pattern[length] = 0;
    return pattern;
}

int64_t asmx_os_dir_open(uint64_t path) {
    WCHAR *wide = wide_string(path);
    if (!wide)
        return -1;
    DWORD attributes = GetFileAttributesW(wide);
    WCHAR *pattern = attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY)
        ? search_pattern(wide) : NULL;
    free(wide);
    if (!pattern)
        return -1;
    struct directory *directory = malloc(sizeof(*directory));
    if (!directory) {
        free(pattern);
        return -1;
    }
    directory->search = FindFirstFileW(pattern, &directory->entry);
    DWORD error = directory->search == INVALID_HANDLE_VALUE ? GetLastError() : 0;
    free(pattern);
    if (error && error != ERROR_FILE_NOT_FOUND && error != ERROR_NO_MORE_FILES) {
        free(directory);
        return -1;
    }
    directory->pending = valid_handle(directory->search);
    return (uintptr_t)directory;
}
#endif

#if ASMX_OS_DIR_NEXT
int64_t asmx_os_dir_next(uint64_t iterator, uint64_t buffer, uint64_t capacity) {
    if (!iterator || iterator == UINT64_MAX || (capacity && !buffer))
        return -1;
    struct directory *directory = pointer(iterator);
    if (!valid_handle(directory->search) || directory->pending < 0)
        return 0;
    for (;;) {
        if (!directory->pending && !FindNextFileW(directory->search, &directory->entry)) {
            if (GetLastError() != ERROR_NO_MORE_FILES)
                return -1;
            directory->pending = -1;
            return 0;
        }
        if (wcscmp(directory->entry.cFileName, L".") && wcscmp(directory->entry.cFileName, L".."))
            break;
        directory->pending = 0;
    }
    directory->pending = 1;
    const WCHAR *name = directory->entry.cFileName;
    int bytes = WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, name, -1, NULL, 0, NULL, NULL);
    if (!bytes)
        return -1;
    if ((uint64_t)bytes <= capacity) {
        if (WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, name, -1,
                                pointer(buffer), bytes, NULL, NULL) != bytes)
            return -1;
        directory->pending = 0;
    }
    return bytes;
}
#endif

#if ASMX_OS_DIR_CLOSE
int64_t asmx_os_dir_close(uint64_t iterator) {
    if (!iterator || iterator == UINT64_MAX)
        return -1;
    struct directory *directory = pointer(iterator);
    BOOL closed = !valid_handle(directory->search) || FindClose(directory->search);
    free(directory);
    return closed ? 0 : -1;
}
#endif
