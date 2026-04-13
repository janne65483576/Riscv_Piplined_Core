.section .text
.global _start

_start:
    li x10, 7             # x10 = 7
    jal x1, test_add

hang:
    jal x0, hang

# x10 += 3 → x10 = 10
test_add:
    addi x10, x10, 3
    nop
    nop
    jal x1, test_slt

# x10 = (x10 < 15) → 1
test_slt:
    li x5, 15
    nop
    nop
    slt x10, x10, x5
    nop
    nop
    jal x1, test_xor

# x10 = x10 ^ 1 → 0
test_xor:
    li x6, 1
    nop
    nop
    xor x10, x10, x6
    nop
    nop
    jal x1, test_sll

# x10 <<= 2 → 0
test_sll:
    li x7, 2
    nop
    nop
    sll x10, x10, x7
    nop
    nop
    jal x1, test_or

# x10 |= 0x5 → 5
test_or:
    li x28, 0x5
    nop
    nop
    or x10, x10, x28
    nop
    nop
    jal x1, check_result

# Vergleich: x10 == 5 → x11 = 1, sonst x11 = 0
check_result:
    li x29, 5
    nop
    nop
    xor x30, x10, x29
    nop
    nop
    sltiu x11, x30, 1
    nop
    nop
    jalr x0, x1, 0
