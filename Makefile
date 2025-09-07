# FidelOS Makefile

# Tools
NASM = nasm
GCC = gcc
LD = ld
QEMU = qemu-system-x86_64
DD = dd

# Flags
NASMFLAGS = -f bin
GCCFLAGS = -m32 -ffreestanding -nostdlib -nostdinc -fno-builtin -fno-stack-protector -nostartfiles -nodefaultlibs -Wall -Wextra -c
LDFLAGS = -m elf_i386 -T linker.ld -nostdlib

# Output files
BOOTLOADER = boot/boot.bin
KERNEL = kernel/kernel.bin
OS_IMAGE = fidelos.img

# Source files
BOOT_SRC = boot/boot.asm
KERNEL_ASM_SRC = kernel/entry.asm kernel/io.asm
KERNEL_C_SRC = kernel/main.c kernel/terminal.c kernel/keyboard.c kernel/shell.c kernel/string.c
KERNEL_ASM_OBJ = $(KERNEL_ASM_SRC:.asm=.o)
KERNEL_C_OBJ = $(KERNEL_C_SRC:.c=.o)
KERNEL_OBJ = $(KERNEL_ASM_OBJ) $(KERNEL_C_OBJ)

# Default target
all: $(OS_IMAGE)

# Build bootloader
$(BOOTLOADER): $(BOOT_SRC) boot/print.asm boot/disk.asm boot/gdt.asm boot/pm.asm
	$(NASM) $(NASMFLAGS) $< -o $@

# Build kernel assembly object files
%.o: %.asm
	$(NASM) -f elf32 $< -o $@

# Build kernel C object files
%.o: %.c
	$(GCC) $(GCCFLAGS) $< -o $@

# Link kernel
$(KERNEL): $(KERNEL_OBJ) linker.ld
	$(LD) $(LDFLAGS) -o $@ $(KERNEL_OBJ)

# Create OS image
$(OS_IMAGE): $(BOOTLOADER) $(KERNEL)
	$(DD) if=/dev/zero of=$@ bs=512 count=2880 2>/dev/null
	$(DD) if=$(BOOTLOADER) of=$@ conv=notrunc 2>/dev/null
	$(DD) if=$(KERNEL) of=$@ seek=1 conv=notrunc 2>/dev/null

# Run in QEMU
run: $(OS_IMAGE)
	$(QEMU) -drive format=raw,file=$(OS_IMAGE)

# Clean build files
clean:
	rm -f $(BOOTLOADER) $(KERNEL) $(OS_IMAGE) $(KERNEL_OBJ)

.PHONY: all run clean
