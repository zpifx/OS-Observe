#!/bin/bash
mkdir -p out/bin

if [[ $1 == "build" ]]; then
	as -o out/stage1.o stage1.S
	as -o out/main.o main.S
	ld -T linker.ld --oformat binary -o out/bin/boot.bin out/stage1.o out/main.o
elif [[ $1 == "run" ]]; then
	qemu-system-i386 -drive format=raw,file=out/bin/boot.bin
else
	echo "Specify a command!"
fi
