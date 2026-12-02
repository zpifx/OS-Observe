#include "typedef.h"
#include "fat16.h"

static inline void putc(char c)
{
	asm volatile ("int $0x10"
			:
			: "a"(0x0e00 | c),
			  "b"(0x0007)
	);
}
static inline void puts(char *s)
{
	int i = 0;
	while (s[i] != 0)
	{
		putc(s[i]);
		i++;
	}
}

static inline void halt(void)
{
	while (1) asm volatile("nop");
}

int _start(void)
{
	puts("Started SuperBoot Version 0.1.0a\r\n");
	puts("Avaliable Entries: ");

	/* 
	ScanBootFS();
        ListBootFS();
	GetUserInput();
	LaunchSelectedOS();	
	*/

	puts("\r\n[ERROR] No OS Found!\r\n");
	halt();
}
