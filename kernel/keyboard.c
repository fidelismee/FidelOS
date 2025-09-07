// Keyboard driver

#include "../include/keyboard.h"
#include "../include/terminal.h"

// Wait for keyboard controller to be ready
static void keyboard_wait() {
    while (inb(0x64) & 0x02);
}

// Read from keyboard controller
static uint8_t keyboard_read() {
    keyboard_wait();
    return inb(0x60);
}

// Write to keyboard controller
static void keyboard_write(uint8_t data) {
    keyboard_wait();
    outb(0x64, 0xD1);
    keyboard_wait();
    outb(0x60, data);
}

// Initialize keyboard
void keyboard_init() {
    // Enable keyboard
    keyboard_write(0xF4);
}

// Get character from keyboard (non-blocking)
char keyboard_getchar() {
    if ((inb(0x64) & 0x01) == 0) {
        return 0; // No key available
    }
    
    uint8_t scancode = inb(0x60);
    
    // Handle key press (ignore key releases for now)
    if (scancode & 0x80) {
        return 0; // Key release
    }
    
    // Simple scancode to ASCII mapping (US QWERTY layout)
    static const char scancode_map[] = {
        0, 0, '1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '-', '=', 0, 0,
        'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p', '[', ']', '\n', 0,
        'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l', ';', '\'', '`', 0, '\\',
        'z', 'x', 'c', 'v', 'b', 'n', 'm', ',', '.', '/', 0, '*', 0, ' ', 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
    };
    
    if (scancode < sizeof(scancode_map)) {
        return scancode_map[scancode];
    }
    
    return 0;
}

// Read string from keyboard (blocking)
void keyboard_readline(char* buffer, size_t size) {
    size_t index = 0;
    
    while (index < size - 1) {
        char c = keyboard_getchar();
        if (c == 0) {
            continue; // No key available
        }
        
        // Handle backspace
        if (c == '\b') {
            if (index > 0) {
                index--;
                terminal_putchar('\b');
                terminal_putchar(' ');
                terminal_putchar('\b');
            }
            continue;
        }
        
        // Handle enter
        if (c == '\n') {
            buffer[index] = '\0';
            terminal_putchar('\n');
            return;
        }
        
        // Handle printable characters
        if (c >= 32 && c <= 126) {
            buffer[index++] = c;
            terminal_putchar(c);
        }
    }
    
    buffer[size - 1] = '\0';
}
