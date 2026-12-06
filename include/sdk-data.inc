# The target compiler builds SDK operations against its system headers.
.Lsdk_c_source:
    .incbin "runtime/os_sdk.c"
.Lsdk_c_end:
.Lsdk_posix_source:
    .incbin "runtime/os_sdk_posix.h"
.Lsdk_posix_end:
.Lsdk_windows_source:
    .incbin "runtime/os_sdk_windows.h"
.Lsdk_windows_end:

.balign 8
.Lsdk_assets:
    .quad .Lsdk_c_source, .Lsdk_c_end - .Lsdk_c_source
    .quad .Lsdk_posix_source, .Lsdk_posix_end - .Lsdk_posix_source
    .quad .Lsdk_windows_source, .Lsdk_windows_end - .Lsdk_windows_source
