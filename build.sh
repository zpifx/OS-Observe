#!/bin/bash

build-superboot() {
	echo "Building SuperBoot"
	mkdir -p out/bin
	as --32 -o out/stage1.o SuperBoot/stage1.S
	gcc -m16 -ffreestanding -fno-pie -fno-stack-protector -fno-asynchronous-unwind-tables -fno-unwind-tables -Os -nostdlib -c SuperBoot/main.c -o out/main.o
	gcc -m16 -ffreestanding -fno-pie -fno-stack-protector -fno-asynchronous-unwind-tables -fno-unwind-tables -Os -nostdlib -c SuperBoot/fat16.c -o out/fat16.o
	ld -m elf_i386 -T SuperBoot/linker.ld --oformat binary -o out/bin/SuperBoot.bin out/stage1.o out/main.o out/fat16.o
}

build-all() {
	echo "Building all pieces"
	build-superboot
	echo "Combining all the pieces"
	cat out/bin/SuperBoot.bin > oso.img
}

if [[ $1 == "all" ]]; then
	build-all
elif [[ $1 == "SuperBoot" ]]; then
	build-superboot
elif [[ $1 == "clean" ]]; then
	rm -rf out oso.img
elif [[ $1 == "run" ]]; then
	qemu-system-i386 -drive format=raw,file=oso.img
fi
