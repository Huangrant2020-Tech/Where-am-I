/* 该 SDK 的 tbd 未导出 _memset/_strchr/_memcpy 等符号，本地补齐，走严格链接。
   iOS 6 的 libsystem 无这些符号时，flat-namespace 懒绑定会在首次执行到
   调用点时失败并 EXC_BREAKPOINT —— 这是切歌闪退的根因。
   optnone 防止循环被优化回 memset/memcpy 调用造成无限递归 */
#include <stddef.h>

#ifdef __clang__
__attribute__((optnone))
#endif
void *memset(void *b, int c, size_t len) {
	unsigned char *p = (unsigned char *)b;
	while (len--) *p++ = (unsigned char)c;
	return b;
}

#ifdef __clang__
__attribute__((optnone))
#endif
char *strchr(const char *s, int c) {
	for (;;) {
		if (*s == (char)c) return (char *)s;
		if (*s == '\0') return 0;
		s++;
	}
}

#ifdef __clang__
__attribute__((optnone))
#endif
void *memcpy(void *dst, const void *src, size_t n) {
	unsigned char *d = (unsigned char *)dst;
	const unsigned char *s = (const unsigned char *)src;
	while (n--) *d++ = *s++;
	return dst;
}

#ifdef __clang__
__attribute__((optnone))
#endif
void *memmove(void *dst, const void *src, size_t n) {
	unsigned char *d = (unsigned char *)dst;
	const unsigned char *s = (const unsigned char *)src;
	if (d < s) {
		while (n--) *d++ = *s++;
	} else {
		d += n;
		s += n;
		while (n--) *--d = *--s;
	}
	return dst;
}

#ifdef __clang__
__attribute__((optnone))
#endif
size_t strlen(const char *s) {
	size_t n = 0;
	while (*s++) n++;
	return n;
}

#ifdef __clang__
__attribute__((optnone))
#endif
char *strcpy(char *d, const char *s) {
	char *p = d;
	while ((*d++ = *s++)) ;
	return p;
}

#ifdef __clang__
__attribute__((optnone))
#endif
int strcmp(const char *a, const char *b) {
	while (*a && *a == *b) { a++; b++; }
	return (unsigned char)*a - (unsigned char)*b;
}

#ifdef __clang__
__attribute__((optnone))
#endif
char *strncpy(char *d, const char *s, size_t n) {
	char *p = d;
	while (n > 0 && *s) { *d++ = *s++; n--; }
	while (n-- > 0) *d++ = '\0';
	return p;
}

#ifdef __clang__
__attribute__((optnone))
#endif
int strncmp(const char *a, const char *b, size_t n) {
	while (n-- > 0) {
		if (*a != *b) return (unsigned char)*a - (unsigned char)*b;
		if (*a == '\0') return 0;
		a++;
		b++;
	}
	return 0;
}
