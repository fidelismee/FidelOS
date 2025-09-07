[BITS 32]
[GLOBAL _start]

; Kernel entry point
_start:
    ; Set up stack
    mov esp, 0x90000
    
    ; Call kernel main function
    call kernel_main
    
    ; Infinite loop if kernel returns
    cli
    hlt
