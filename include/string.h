// String utility functions

#ifndef STRING_H
#define STRING_H

#include <stddef.h>

// String length
size_t strlen(const char* str);

// String compare
int strcmp(const char* s1, const char* s2);

// Find character in string
char* strchr(const char* str, int c);

#endif
