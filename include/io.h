// I/O port functions

#ifndef IO_H
#define IO_H

#include <stdint.h>

// Read byte from port
uint8_t inb(uint16_t port);

// Write byte to port
void outb(uint16_t port, uint8_t data);

#endif
