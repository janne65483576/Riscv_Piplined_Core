.section .text
.global _start

_start:
    li x31, 1          # Ergebnisregister = 1 (ok)

# --- ADD ---
    li x1, 1
    li x2, 2
    add x3, x1, x2     # x3 = 3
    li x4, 3
    bne x3, x4, fail

# --- SUB ---
    sub x5, x2, x1     # x5 = 1
    li x6, 1
    bne x5, x6, fail

# --- AND ---
    li x1, 0xF0
    li x2, 0xCC
    and x3, x1, x2     # 0xC0
    li x4, 0xC0
    bne x3, x4, fail

# --- OR ---
    or x5, x1, x2      # 0xFC
    li x6, 0xFC
    bne x5, x6, fail

# --- XOR ---
    xor x3, x1, x2     # 0x3C
    li x4, 0x3C
    bne x3, x4, fail

# --- SLT (signed) ---
    li x1, -5
    li x2, 3
    slt x3, x1, x2     # x3 = 1
    li x4, 1
    bne x3, x4, fail

# --- SLTU (unsigned) ---
    li x1, -1          # 0xFFFFFFFF
    li x2, 0
    sltu x3, x2, x1    # x3 = 1
    li x4, 1
    bne x3, x4, fail

# --- SLL ---
    li x1, 1
    li x2, 3
    sll x3, x1, x2     # x3 = 8
    li x4, 8
    bne x3, x4, fail

# --- SRL ---
    li x1, 32
    li x2, 2
    srl x3, x1, x2     # x3 = 8
    li x4, 8
    bne x3, x4, fail

# --- SRA ---
    li x1, -16
    li x2, 2
    sra x3, x1, x2     # x3 = -4
    li x4, -4
    bne x3, x4, fail

# --- ADDI ---
    li x1, 7
    addi x3, x1, 5     # x3 = 12
    li x4, 12
    bne x3, x4, fail

# --- Memory (LW + SW) ---
    li x1, 0x12345678
    li x2, 0x1000
    sw x1, 0(x2)
    lw x3, 0(x2)
    bne x3, x1, fail

# --- LBU + SB ---
    li x1, 0xAB
    sb x1, 3(x2)       # Speicheradresse 0x1003
    lbu x3, 3(x2)
    bne x3, x1, fail

# --- LHU + SH ---
    li x1, 0xBEEF
    sh x1, 2(x2)       # Speicheradresse 0x1002
    lhu x3, 2(x2)
    bne x3, x1, fail

# --- LUI + AUIPC ---
    lui x1, 0x12345     # x1 = 0x12345000
    auipc x2, 0x10      # x2 = PC + 0x1000 (relativ)
    # keine Prüfung nötig

# --- JAL ---
    jal x0, skip1
    li x31, 0          # darf nicht ausgeführt werden

skip1:

# --- JALR ---
    auipc x5, 0
    addi x5, x5, 16     # Adresse nach JALR
    nop
    nop
    jalr x0, x5, 0
    li x31, 0          # darf nicht ausgeführt werden

# --- Alles geklappt ---
success:
    li x31, 1
    j done

fail:
    li x31, 0

done:
    j done
