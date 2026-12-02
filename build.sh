#!/bin/bash

build-superboot() {
	echo "Building SuperBoot"
	mkdir -p out/bin
	as -o out/stage1.o SuperBoot/stage1.S
	as -o out/boot.o SuperBoot/boot.S
	ld -T SuperBoot/linker.ld --oformat binary -o out/bin/SuperBoot.bin out/stage1.o out/boot.o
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
