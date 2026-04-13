.section .text
.globl _start

_start:
    li x1, 20
    sb x1, 1(x0)