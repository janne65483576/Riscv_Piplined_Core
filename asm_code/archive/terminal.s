.section .text
.globl _start

_start:
    lui x10, 0x4000

    li x1, 'h'
    li x2, 'a'
    slli x2, x2, 8
    or x1, x1, x2
    li x2, 'l'
    slli x2, x2, 16
    or x1, x1, x2
    li x2, 'l'
    slli x2, x2, 24
    or x1, x1, x2
    sw x1, 0(x10)
    
    li x1, 'o'
    sw x1, 0(x10)
    