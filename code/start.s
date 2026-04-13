.section .text.start
.global _start

_start:
    li sp, 0x00110000      # Stack irgendwo ins RAM legen

    call main

1:
    j 1b
