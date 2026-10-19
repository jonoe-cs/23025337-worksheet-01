# Compiler and Assembler Flags
NASM = nasm
NASMFLAGS = -f elf
CC = gcc
CFLAGS = -m32

# Target Executables
TARGETS = task1 task1_2 task2_1 task2_2 task2_3

.PHONY: all clean

all: $(TARGETS)

# Helper object files
asm_io.o: asm_io.asm
	$(NASM) $(NASMFLAGS) asm_io.asm -o asm_io.o

driver.o: driver.c
	$(CC) $(CFLAGS) -c driver.c -o driver.o

# Pattern rule for assembling task object files
%.o: %.asm
	$(NASM) $(NASMFLAGS) $< -o $@

# Rule for building executables
task%: task%.o driver.o asm_io.o
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -f *.o $(TARGETS)