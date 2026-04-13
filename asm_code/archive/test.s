.section .text
.globl _start

_start:
    li t0, (1 << 3)
    csrs mstatus, t0
    la t0, trap_handler
    csrw mtvec, t0
    li t0, 0
loop:
    addi t0, t0, 1
    nop
    nop
    j loop
trap_handler:
    li t1, 1
    nop
    nop