// Simple shell implementation

#include "../include/shell.h"
#include "../include/terminal.h"
#include "../include/keyboard.h"
#include "../include/string.h"

// Shell prompt
static const char* prompt = "fidelos> ";

// Shell commands
static void cmd_help();
static void cmd_echo(char* args);
static void cmd_clear();

// Command structure
typedef struct {
    const char* name;
    void (*func)(char* args);
    const char* description;
} command_t;

// Available commands
static command_t commands[] = {
    {"help", (void(*)(char*))cmd_help, "Show available commands"},
    {"echo", cmd_echo, "Echo arguments"},
    {"clear", (void(*)(char*))cmd_clear, "Clear screen"},
    {0, 0, 0} // Sentinel
};

// Start shell
void shell_start() {
    char input[256];
    
    terminal_writestring("FidelOS Shell v0.1\n");
    terminal_writestring("Type 'help' for available commands\n\n");
    
    while (1) {
        // Show prompt
        terminal_writestring(prompt);
        
        // Read input
        keyboard_readline(input, sizeof(input));
        
        // Skip empty input
        if (input[0] == '\0') {
            continue;
        }
        
        // Parse and execute command
        char* cmd = input;
        char* args = strchr(input, ' ');
        if (args) {
            *args = '\0'; // Null-terminate command
            args++;       // Move to arguments
        }
        
        // Find and execute command
        int found = 0;
        for (int i = 0; commands[i].name; i++) {
            if (strcmp(cmd, commands[i].name) == 0) {
                commands[i].func(args);
                found = 1;
                break;
            }
        }
        
        if (!found) {
            terminal_writestring("Unknown command: ");
            terminal_writestring(cmd);
            terminal_writestring("\n");
        }
    }
}

// Help command
static void cmd_help() {
    terminal_writestring("Available commands:\n");
    for (int i = 0; commands[i].name; i++) {
        terminal_writestring("  ");
        terminal_writestring(commands[i].name);
        terminal_writestring(" - ");
        terminal_writestring(commands[i].description);
        terminal_writestring("\n");
    }
}

// Echo command
static void cmd_echo(char* args) {
    if (args) {
        terminal_writestring(args);
    }
    terminal_writestring("\n");
}

// Clear command
static void cmd_clear() {
    terminal_initialize();
}
