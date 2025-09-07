/* Linker script for FidelOS kernel */

ENTRY(_start)

SECTIONS
{
    /* Kernel is loaded at 1MB (0x100000) */
    . = 0x100000;
    
    /* Kernel sections */
    .text : {
        *(.text)
    }
    
    .rodata : {
        *(.rodata)
    }
    
    .data : {
        *(.data)
    }
    
    .bss : {
        *(COMMON)
        *(.bss)
    }
    
    /* End of kernel */
    end = .;
}
