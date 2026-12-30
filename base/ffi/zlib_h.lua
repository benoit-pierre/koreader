-- Automatically generated with ffi-cdecl.

require("ffi").cdef[[
typedef void *alloc_func;
typedef void *free_func;
struct z_stream_s {
  unsigned char *next_in;
  uint32_t avail_in;
  unsigned long total_in;
  unsigned char *next_out;
  uint32_t avail_out;
  unsigned long total_out;
  char *msg;
  struct internal_state *state;
  alloc_func zalloc;
  free_func zfree;
  void *opaque;
  int data_type;
  unsigned long adler;
  unsigned long reserved;
};
typedef struct z_stream_s z_stream;
unsigned long compressBound(unsigned long);
int compress2(unsigned char *, unsigned long *, const unsigned char *, unsigned long, int);
unsigned long crc32(unsigned long, const unsigned char *, unsigned);
int uncompress(unsigned char *, unsigned long *, const unsigned char *, unsigned long);
const char *zlibVersion(void);
int inflateInit2_(z_stream *, int, const char *, int);
int inflate(z_stream *, int);
int inflateEnd(z_stream *);
int inflateReset(z_stream *);
]]
