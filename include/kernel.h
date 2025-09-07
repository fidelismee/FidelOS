// Kernel header file

#ifndef KERNEL_H
#define KERNEL_H

// Function declarations
void kernel_main();

// Terminal functions
void terminal_initialize();
void terminal_putchar(char c);
void terminal_writestring(const char* data);

// Shell functions
void shell_start();

#endif
