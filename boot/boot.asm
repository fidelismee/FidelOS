[BITS 16]          ; 16-bit real mode
[ORG 0x7C00]      ; MBR loads at 0x7C00

; Bootloader entry point
start:
    ; Set up segment registers
    cli             ; Disable interrupts
    xor ax, ax      ; Zero AX
    mov ds, ax      ; Set DS to 0
    mov es, ax      ; Set ES to 0
    mov ss, ax      ; Set SS to 0
    mov sp, 0x7C00  ; Set stack pointer just below bootloader
    sti             ; Enable interrupts

    ; Save boot drive number
    mov [boot_drive], dl

    ; Display boot message
    mov si, boot_msg
    call print_string

    ; Load kernel from disk
    call load_kernel

    ; Switch to protected mode
    call switch_to_pm

    ; This should never be reached
    jmp $

; Include utility functions
%include "boot/print.asm"
%include "boot/disk.asm"
%include "boot/gdt.asm"
%include "boot/pm.asm"

; Data section
boot_msg db 'FidelOS Bootloader starting...', 0x0D, 0x0A, 0
boot_drive db 0

; Boot signature
times 510-($-$$) db 0
dw 0xAA55
