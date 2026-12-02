SECTIONS
{
    . = 0x7c00;
    .boot : { *(.boot) }
    .main 0x7e00 : { *(.main) }

    main_sectors = (SIZEOF(.main) + 511) / 512;
}
