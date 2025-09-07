; Global Descriptor Table (GDT) for protected mode

gdt_start:
    ; Null descriptor (required)
    dq 0

; Code segment descriptor
gdt_code:
    dw 0xFFFF       ; Limit (0-15)
    dw 0x0000       ; Base (0-15)
    db 0x00         ; Base (16-23)
    db 10011010b    ; Access byte (present, ring 0, code, executable, readable)
    db 11001111b    ; Flags (granularity, 32-bit) + Limit (16-19)
    db 0x00         ; Base (24-31)

; Data segment descriptor
gdt_data:
    dw 0xFFFF       ; Limit (0-15)
    dw 0x0000       ; Base (0-15)
    db 0x00         ; Base (16-23)
    db 10010010b    ; Access byte (present, ring 0, data, writable)
    db 11001111b    ; Flags (granularity, 32-bit) + Limit (16-19)
    db 0x00         ; Base (24-31)

gdt_end:

; GDT descriptor
gdt_descriptor:
    dw gdt_end - gdt_start - 1  ; Size of GDT
    dd gdt_start                ; Start address of GDT

; Constants for segment selectors
CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start
