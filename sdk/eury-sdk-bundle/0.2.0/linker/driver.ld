/* SPDX-License-Identifier: MIT OR Apache-2.0 */
/*
 * EuryOS SDK 0.2.0 native package layout.
 *
 * Package binaries are loaded into their own AddressSpace. The fixed low VA
 * and bounded stack are part of the package-loader contract for this bundle.
 * The stack is not in .bss: the target spec declares it (`-z stack-size`, a
 * PT_GNU_STACK header) and the loader maps it below a guard page.
 */
ENTRY(_start)

/* `eury-sdk`'s `entry!` references this symbol: a bundle whose linker script does not
 * declare it (an older one, with a `.bss` stack and no `PT_GNU_STACK` sizing) fails to
 * link instead of starting with no stack. */
__eury_stack_sized = 1;

SECTIONS
{
    . = 0x40000000;

    .text : ALIGN(4096) { *(.text .text.*) }
    .rodata : ALIGN(4096) { *(.rodata .rodata.*) }
    .data : ALIGN(4096) { *(.data .data.*) }

    .bss (NOLOAD) : ALIGN(4096)
    {
        __bss_start = .;
        *(.bss .bss.*)
        *(COMMON)

        __bss_end = .;
    }

    . = ALIGN(16);

    /DISCARD/ :
    {
        *(.comment)
        *(.note*)
        *(.eh_frame*)
    }
}
