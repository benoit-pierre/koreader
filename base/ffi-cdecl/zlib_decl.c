#define Z_EXTERN
#include <zlib.h>

cdecl_out(alloc_func, typedef void *alloc_func;)
cdecl_out(free_func, typedef void *free_func;)

cdecl_struct(z_stream_s)
cdecl_type(z_stream)

cdecl_func(compressBound)
cdecl_func(compress2)
cdecl_func(crc32)
cdecl_func(uncompress)
cdecl_func(zlibVersion)
cdecl_func(inflateInit2_)
cdecl_func(inflate)
cdecl_func(inflateEnd)
cdecl_func(inflateReset)
