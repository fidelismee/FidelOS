; Print string function (real mode)
; Input: SI = pointer to null-terminated string
print_string:
    pusha
    mov ah, 0x0E    ; BIOS teletype function

.print_loop:
    lodsb           ; Load byte from SI into AL, increment SI
    cmp al, 0       ; Check for null terminator
    je .done        ; If null, we're done
    
    int 0x10        ; Print character
    jmp .print_loop ; Continue printing

.done:
    popa
    ret
