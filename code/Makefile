RISCV_PREFIX = riscv64-unknown-elf-
CC = $(RISCV_PREFIX)gcc
OBJCOPY = $(RISCV_PREFIX)objcopy
OBJDUMP = $(RISCV_PREFIX)objdump

# === User-Config ===
C_FILE = sieve_of_eratosthenes.c   # hier dein C-File ändern
ASM_FILES = start.s soft_div/div.s

# Compiler/Linker Flags
CFLAGS = -march=rv32i -mabi=ilp32 -mno-div -ffreestanding -nostartfiles -O3
LDFLAGS = -T linker.ld -lgcc -static

# Build targets
BUILD = build
ELF = $(BUILD)/prog.elf
TEXT_BIN = $(BUILD)/prog_text.bin
DATA_BIN = $(BUILD)/prog_data.bin
DISAS = $(BUILD)/disassembly.asm

.PHONY: all clean

all: $(TEXT_BIN) $(DATA_BIN) $(DISAS)

# ELF bauen
$(ELF): $(ASM_FILES) $(C_FILE) linker.ld | $(BUILD)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(ASM_FILES) $(C_FILE)

# Text-Sektion extrahieren
$(TEXT_BIN): $(ELF)
	$(OBJCOPY) -O binary -j .text $< $@

# Data-Sektion extrahieren
$(DATA_BIN): $(ELF)
	$(OBJCOPY) -O binary -j .data -j .bss $< $@

# Disassembly erzeugen
$(DISAS): $(ELF)
	$(OBJDUMP) -d $< > $@

# Build-Verzeichnis erstellen
$(BUILD):
	mkdir -p $@

clean:
	rm -rf $(BUILD)