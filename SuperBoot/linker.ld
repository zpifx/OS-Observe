SECTIONS
{
    . = 0x7c00;
    .boot : { *(.boot) }
    .main 0x7e00 : { *(.main) *(.text .text.*) *(.rodata .rodata.*) *(.data) }

    main_sectors = (SIZEOF(.main) + 511) / 512;
}
