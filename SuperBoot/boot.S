.code16
.section .main, "ax"
.globl _head_main

_head_main:
	jmp _start_main

_print_si:
	pushaw
	mov $0x0e, %ah
.L_print_si_loop:
	lodsb
	testb %al, %al
	jz .L_print_si_loop_end
	int $0x10
	jmp .L_print_si_loop
.L_print_si_loop_end:
	popaw
	ret

_start_main:	
	mov $welcome_message, %si
	call _print_si

_halt_cpu:
	hlt
	jmp _halt_cpu

welcome_message: .asciz "SuperBoot has loaded!\r\n"

	.balign 512, 0
