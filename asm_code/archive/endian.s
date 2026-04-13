.section .text
.globl _start

_start:
    li t0, 0x54982343
    sw t0, 4(zero)

    lbu t1, 4(zero)
    lbu t1, 5(zero)
    lbu t1, 6(zero)
    lbu t1, 7(zero)

    lw t0, 4(zero)
