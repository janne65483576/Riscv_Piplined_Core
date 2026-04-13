.section .text
.globl _start

_start:

    li s1, 0x4000000
    li s2, 0x8000000
    li s3, 0x7f

    loop:
    lbu t0, 0(s2)
    bgtu t0, s3, output
    j loop
    output:
        sb t0, 0(s1)
        j loop
