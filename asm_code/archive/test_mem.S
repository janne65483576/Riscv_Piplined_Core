.section .text
.globl _start

_start:
    li x1, 10
    li x2, 50
    li x3, 100

    sw x1, 0(x0)
    sw x2, 4(x0)
    sw x3, 8(x0)

    nop 
    nop

    lw x5, 4(x0)
    lw x4, 0(x0)
    lw x6, 8(x0)