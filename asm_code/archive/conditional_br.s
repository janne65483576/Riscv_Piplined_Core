.section .text
.globl _start

_start:
    li x1, 100
    li x2, 100
    nop
    nop
    beq x1, x2, _end

    li x5, 0xffffffff

.org 400

_end:
    j _end
