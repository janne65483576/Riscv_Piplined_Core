.section .text
.globl _start

_start:
    li x1, 0x0000000F     # Maske zum Setzen (untere 4 Bits)
    li x2, 0x000000F0     # Maske zum Schreiben
    li x3, 0xFFFFFFFF     # Maske zum Löschen

    # === Test 1: CSRRW - schreibe x2 in mstatus
    csrrw x10, mstatus, x2   # mstatus := x2; x10 ← alt (0)
    nop
    nop

    # === Test 2: CSRRS - setze untere 4 Bits in mstatus
    csrrs x11, mstatus, x1   # mstatus |= x1; x11 ← alt
    nop
    nop

    # === Test 3: CSRRC - lösche alle Bits (mit x3)
    csrrc x12, mstatus, x3   # mstatus &= ~x3; x12 ← alt
    nop
    nop

    # === Test 4: CSRR - lese mstatus ohne Änderung
    csrrs x13, mstatus, x0   # nur lesen → x13 ← mstatus

    # === Test 5: Schreibe mtvec
    csrrw x14, mtvec, x2     # mtvec := x2

    # === Test 6: Setze Bit 0 in mie
    li x4, 0x1
    csrrs x15, mie, x4       # mie |= 0x1; x15 ← alt

    nop
    nop

    # === Test 7: Lösche Bit 0 in mie
    csrrc x16, mie, x4       # mie &= ~0x1; x16 ← alt

    # === Test 8: Schreibe mepc (z. B. aktuelle PC simulieren)
    li x5, 0x100
    csrrw x17, mepc, x5      # mepc := 0x100

    # === Test 9: Lese mcause (sollte 0 sein)
    csrrs x18, mcause, x0    # x18 ← mcause

    # === Test 10: Schreibe mcause
    li x6, 0xBEEF
    csrrw x19, mcause, x6    # mcause := 0xBEEF

    # === Test 11: Lese mip
    csrrs x20, mip, x0       # x20 ← mip

    # Ende
    loop:
      j loop
