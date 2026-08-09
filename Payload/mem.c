#include <stddef.h>
#include <stdint.h>

void* memset(void* dst, int c, size_t n)
{
	unsigned char* p = (unsigned char*)dst;
	for (size_t i = 0; i < n; i++)
		p[i] = (unsigned char)c;
	return dst;
}

void* memcpy(void* dst, const void* src, size_t n)
{
	unsigned char* d = (unsigned char*)dst;
	const unsigned char* s = (const unsigned char*)src;
	for (size_t i = 0; i < n; i++)
		d[i] = s[i];
	return dst;
}

int memcmp(const void* a, const void* b, size_t n)
{
	const unsigned char* pa = (const unsigned char*)a;
	const unsigned char* pb = (const unsigned char*)b;
	for (size_t i = 0; i < n; i++)
	{
		if (pa[i] != pb[i])
			return pa[i] - pb[i];
	}
	return 0;
}

size_t strlen(const char* s)
{
	size_t len = 0;
	while (s[len] != 0)
		len++;
	return len;
}

char* strcpy(char* dst, const char* src)
{
	size_t i = 0;
	while (src[i] != 0)
	{
		dst[i] = src[i];
		i++;
	}
	dst[i] = 0;
	return dst;
}

char* strncpy(char* dst, const char* src, size_t n)
{
	size_t i = 0;
	while (i < n && src[i] != 0)
	{
		dst[i] = src[i];
		i++;
	}
	for (; i < n; i++)
		dst[i] = 0;
	return dst;
}

int strcmp(const char* a, const char* b)
{
	while (*a && *a == *b)
	{
		a++;
		b++;
	}
	return (unsigned char)*a - (unsigned char)*b;
}

int strncmp(const char* a, const char* b, size_t n)
{
	for (size_t i = 0; i < n; i++)
	{
		if (a[i] != b[i] || a[i] == 0 || b[i] == 0)
			return (unsigned char)a[i] - (unsigned char)b[i];
	}
	return 0;
}

char* strstr(const char* haystack, const char* needle)
{
	size_t nlen = strlen(needle);
	if (nlen == 0)
		return (char*)haystack;
	for (; *haystack != 0; haystack++)
	{
		if (strncmp(haystack, needle, nlen) == 0)
			return (char*)haystack;
	}
	return 0;
}

void* memmove(void* dst, const void* src, size_t n)
{
	unsigned char* d = (unsigned char*)dst;
	const unsigned char* s = (const unsigned char*)src;
	if (d < s)
	{
		for (size_t i = 0; i < n; i++)
			d[i] = s[i];
	}
	else
	{
		for (size_t i = n; i > 0; i--)
			d[i - 1] = s[i - 1];
	}
	return dst;
}

char* strchr(const char* s, int c)
{
	for (; *s != 0; s++)
	{
		if (*s == (char)c)
			return (char*)s;
	}
	return (char*)0;
}

uint64_t strtoull(const char* str, int base)
{
	uint64_t result = 0;
	int i = 0;
	if (base == 16 && str[0] == '0' && (str[1] == 'x' || str[1] == 'X'))
		i = 2;
	for (; str[i] != 0; i++)
	{
		int digit;
		if (str[i] >= '0' && str[i] <= '9')
			digit = str[i] - '0';
		else if (str[i] >= 'a' && str[i] <= 'f')
			digit = str[i] - 'a' + 10;
		else if (str[i] >= 'A' && str[i] <= 'F')
			digit = str[i] - 'A' + 10;
		else
			break;
		if (digit >= base)
			break;
		result = result * base + digit;
	}
	return result;
}

void* memchr(const void* s, int c, size_t n)
{
	const unsigned char* p = (const unsigned char*)s;
	for (size_t i = 0; i < n; i++)
	{
		if (p[i] == (unsigned char)c)
			return (void*)(p + i);
	}
	return (void*)0;
}
