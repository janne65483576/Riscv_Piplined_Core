.section .text
.global _start

_start:

    la t0, inter
    csrw mtvec, t0

    li t0, 0x8
    csrw mstatus, t0

    li t0, 0 # a = 0
    li t1, 1 # b = 1
    li t2, 0 # a + b
    li t3, 46 # counter n - 1

fib_loop:
    beqz t3, fib_done      # if counter == n, done
    add t2, t1, t0         # x9 = a + b (next fib number)
    mv t0, t1              # a = b
    mv t1, t2              # b = next
    addi t3, t3, -1        # counter++
    j fib_loop

fib_done:
    mv s1, t2

    j _start

inter:
    xor x1, x1, x1
    addi x1, x1, 1
    addi x1, x1, 1
    addi x1, x1, 1
    addi x1, x1, 1
    addi x1, x1, 1
    mret
