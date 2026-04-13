.section .text
.globl _start

_start:
    li x1, 4
    li x2, 300
    nop
    nop
    sw x2, 12(x1)