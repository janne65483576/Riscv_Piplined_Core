.section .text
.globl _start

_start:
    # input t0
    # output t1
    # counter t2
    li t0, 25
square:
    xor t1, t1, t1
    mv t2, t0 # counter = input_value
    loop: 
        add t1, t1, t0 # output += input_value
        addi t2, t2, -1  # counter--
        bnez t2, loop # if counter = 0
    
    li t0, 0x4000000
    sw t1, 0(t0)