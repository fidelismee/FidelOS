[BITS 32]
[GLOBAL inb]
[GLOBAL outb]

; Read byte from port
; uint8_t inb(uint16_t port)
inb:
    push ebp
    mov ebp, esp
    mov dx, [ebp+8]    ; Get port parameter
    in al, dx          ; Read byte from port
    pop ebp
    ret

; Write byte to port
; void outb(uint16_t port, uint8_t data)
outb:
    push ebp
    mov ebp, esp
    mov dx, [ebp+8]    ; Get port parameter
    mov al, [ebp+12]   ; Get data parameter
    out dx, al         ; Write byte to port
    pop ebp
    ret
