; Disk loading functions
; Load kernel from disk to memory

; Load kernel from disk
; Kernel is loaded to 0x1000:0x0000 (physical address 0x10000)
load_kernel:
    pusha
    mov bx, KERNEL_OFFSET  ; ES:BX = 0x1000:0x0000
    
    ; Set up disk address packet
    mov ah, 0x42           ; Extended read function
    mov dl, [boot_drive]   ; Drive number
    mov si, dap            ; Pointer to DAP
    
    int 0x13               ; Read sectors
    jc disk_error          ; If carry flag set, error
    
    mov si, kernel_loaded_msg
    call print_string
    
    popa
    ret

disk_error:
    mov si, disk_error_msg
    call print_string
    jmp $                  ; Hang on error

; Disk Address Packet structure
dap:
    db 0x10               ; Size of DAP (16 bytes)
    db 0                  ; Unused
    dw 15                 ; Number of sectors to read (kernel size)
    dw 0                  ; Offset (0x0000)
    dw 0x1000             ; Segment (0x1000)
    dq 1                  ; Starting LBA (sector 1, after boot sector)

; Messages
disk_error_msg db 'Disk read error!', 0x0D, 0x0A, 0
kernel_loaded_msg db 'Kernel loaded successfully.', 0x0D, 0x0A, 0

; Constants
KERNEL_OFFSET equ 0x10000  ; Physical address where kernel is loaded
