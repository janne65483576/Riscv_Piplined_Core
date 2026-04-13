.section .text
.globl _start

_start:
    li x1, 120
    li x2, 30
    nop
    nop
    add x3, x1, x2
    nop
    nop
    mv x4, x3
    xor x1, x1, x1
    xor x2, x2, x2
    xor x3, x3, x3
    slli x4, x4, 2
    mv x4, x5
    srli x4, x4, 4