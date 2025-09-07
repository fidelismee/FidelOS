; Protected mode switching functions

; Switch to protected mode
switch_to_pm:
    cli                     ; Disable interrupts
    
    ; Load GDT
    lgdt [gdt_descriptor]
    
    ; Set protected mode bit in CR0
    mov eax, cr0
    or eax, 0x1
    mov cr0, eax
    
    ; Far jump to flush pipeline and load CS with code segment selector
    jmp CODE_SEG:init_pm

[BITS 32]
; Initialize protected mode
init_pm:
    ; Set up segment registers
    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    
    ; Set up stack
    mov ebp, 0x90000        ; Stack base
    mov esp, ebp
    
    ; Call kernel entry point
    call KERNEL_OFFSET
    
    ; Should never return
    jmp $
