ENTRY(main)

SECTIONS
{
	. = 0xA2000000;
	.text : {
        *(.text*)
    }

    . = ALIGN(4096);

    .data : {
        *(.data*)
        *(.sdata*)
        *(.rodata*)
        *(.bss*)
        *(COMMON)
    }
}