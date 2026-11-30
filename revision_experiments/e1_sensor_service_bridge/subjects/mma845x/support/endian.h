#ifndef ENDIAN_H
#define ENDIAN_H
#include<stdint.h>

static inline unsigned short __bswap16 (unsigned short int __bsx)
{
  return ((((__bsx) >> 8) & 0xff) | (((__bsx) & 0xff) << 8));
}
static inline unsigned int __bswap32 (unsigned int __bsx)
{
  return ((((__bsx) & 0xff000000) >> 24) | (((__bsx) & 0x00ff0000) >>  8) |
  (((__bsx) & 0x0000ff00) <<  8) | (((__bsx) & 0x000000ff) << 24));
}
# define __bswap_constant_64(x) \
    ((((x) & 0xff00000000000000ull) >> 56)				      \
      | (((x) & 0x00ff000000000000ull) >> 40)				      \
      | (((x) & 0x0000ff0000000000ull) >> 24)				      \
      | (((x) & 0x000000ff00000000ull) >> 8)				      \
      | (((x) & 0x00000000ff000000ull) << 8)				      \
      | (((x) & 0x0000000000ff0000ull) << 24)				      \
      | (((x) & 0x000000000000ff00ull) << 40)				      \
      | (((x) & 0x00000000000000ffull) << 56))

# define __bswap64(x) \
    (__extension__							      \
      ({ union { __extension__ unsigned long long int __ll;		      \
    unsigned int __l[2]; } __w, __r;			      \
        if (__builtin_constant_p (x))					      \
    __r.__ll = __bswap_constant_64 (x);				      \
  else								      \
    {								      \
      __w.__ll = (x);						      \
      __r.__l[0] = __bswap_32 (__w.__l[1]);			      \
      __r.__l[1] = __bswap_32 (__w.__l[0]);			      \
    }								      \
  __r.__ll; }))

#define NGHTTP_PLATFORM_HTONS(_n)  ((uint16_t)((((_n) & 0xff) << 8) | (((_n) >> 8) & 0xff)))
#define htons(x) NGHTTP_PLATFORM_HTONS(x)
#define	bswap16(x)	__bswap16(x)
#define	bswap32(x)	__bswap32(x)
#define	bswap64(x)	__bswap64(x)
#if BYTE_ORDER == _LITTLE_ENDIAN
#define	htobe16(x)	bswap16((x))
#define	htobe32(x)	bswap32((x))
#define	htobe64(x)	bswap64((x))
#define	htole16(x)	((uint16_t)(x))
#define	htole32(x)	((uint32_t)(x))
#define	htole64(x)	((uint64_t)(x))

#define	be16toh(x)	bswap16((x))
#define	be32toh(x)	bswap32((x))
#define	be64toh(x)	bswap64((x))
#define	le16toh(x)	((uint16_t)(x))
#define	le32toh(x)	((uint32_t)(x))
#define	le64toh(x)	((uint64_t)(x))

#else /* _BYTE_ORDER != _LITTLE_ENDIAN */
#define	htobe16(x)	((uint16_t)(x))
#define	htobe32(x)	((uint32_t)(x))
#define	htobe64(x)	((uint64_t)(x))
#define	htole16(x)	bswap16((x))
#define	htole32(x)	bswap32((x))
#define	htole64(x)	bswap64((x))

#define	be16toh(x)	((uint16_t)(x))
#define	be32toh(x)	((uint32_t)(x))
#define	be64toh(x)	((uint64_t)(x))
#define	le16toh(x)	bswap16((x))
#define	le32toh(x)	bswap32((x))
#define	le64toh(x)	bswap64((x))
#endif /* _BYTE_ORDER == _LITTLE_ENDIAN */

typedef struct __attribute__((packed))
{
  uint16_t val;
}uint16_una_t;
static inline uint16_t unaligned_get_u16(const void *ptr)
{
    const uint16_una_t *tmp = (const uint16_una_t *)ptr;
    return tmp->val;
}

static inline uint16_t byteorder_lebuftohs(const uint8_t *buf)
{
    return le16toh(unaligned_get_u16(buf));
}
#endif