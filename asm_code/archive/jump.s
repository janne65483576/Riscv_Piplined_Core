.section .text
.globl _start

_start:
    addi x1, x1, 1
    j _start

    nop
    nop
    nop
    nop
    nop
    nop
    nop
    nop
_test:
    addi x2, x2, 1