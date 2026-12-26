
CC = gcc
AS = gcc
LD = ld

CFLAGS = -m32 -std=gnu99 -ffreestanding -O2 -Wall -Wextra -fno-stack-protector -fno-pie -fno-builtin
ASFLAGS = -m32 -ffreestanding -fno-pie
LDFLAGS = -m elf_i386 -T linker.ld

.PHONY: all build iso clean check

all: iso

check:
	@command -v gcc
	@command -v ld
	@command -v grub-mkrescue
	@command -v xorriso

build:
	mkdir -p build/boot/grub

build/boot.o: boot/boot.s | build
	$(AS) $(ASFLAGS) -c $< -o $@

build/kernel.o: kernel/kernel.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build/kernel.elf: build/boot.o build/kernel.o linker.ld
	$(LD) $(LDFLAGS) -o $@ build/boot.o build/kernel.o

iso: check build/kernel.elf
	cp build/kernel.elf build/boot/kernel.elf
	cp boot/grub.cfg build/boot/grub/grub.cfg
	grub-mkrescue -o build/android-pc.iso build

clean:
	rm -rf build
	
