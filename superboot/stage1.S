.code16
.section .boot, "ax"

_head:
	jmp _start
	nop
	.fill 90 - (. - _head), 1, 0

_start:
	cli
	xorw %ax, %ax
	movw %ax, %ds
	movw %ax, %es
	movw %ax, %ss
	movw $0x7c00, %sp
	sti

	movb %dl, boot_drive

	movb $0x02, %ah
	movb $1, %al
	movb $0, %ch
	movb $2, %cl
	movb $0, %dh
	movb boot_drive, %dl
	movw $0x7e00, %bx
	int $0x13
	jc disk_error

	jmp _head_main

halt_cpu:
	hlt
	jmp halt_cpu

disk_error:
	movb $0x0e, %ah
	movw $beep_disk_fail, %si
.Ldisk_error_loop:
	lodsb
	testb %al, %al
	jz halt_cpu
	int $0x10
	jmp .Ldisk_error_loop
	
boot_drive: .byte 0
beep_disk_fail: .ascii "fail\007\007\007\007\007"

boot_signature:
	.fill 510 - (. - _head), 1, 0
	.word 0xaa55
