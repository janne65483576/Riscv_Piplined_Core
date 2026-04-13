.section .text
.globl _start

_start:

    la a0, msg
    call text_to_terminal

    inf:
        j inf

# a0 ptr to string
# string is null terminated
text_to_terminal:
    
    li t1, 0
    lui t2, 0x4000

    loop:
        lbu t0, 0(a0)
        beq t0, t1, end
        sb t0, 0(t2)
        addi a0, a0, 1
        j loop

    end:
        ret

.section .data
msg: .string "Hallo Welt"
