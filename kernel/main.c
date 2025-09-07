// Kernel main entry point
// This is called from the bootloader after switching to protected mode

#include "../include/kernel.h"

// Kernel entry point
void kernel_main() {
    // Initialize terminal
    terminal_initialize();
    
    // Print welcome message
    terminal_writestring("FidelOS Kernel loaded successfully!\n");
    terminal_writestring("Welcome to FidelOS v0.1\n\n");
    
    // Start the shell
    shell_start();
    
    // Should never reach here
    while (1) {
        // Halt the CPU
        asm volatile ("hlt");
    }
}
