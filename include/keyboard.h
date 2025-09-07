// Keyboard driver header

#ifndef KEYBOARD_H
#define KEYBOARD_H

#include <stddef.h>
#include "io.h"

// Keyboard functions
void keyboard_init();
char keyboard_getchar();
void keyboard_readline(char* buffer, size_t size);

#endif
