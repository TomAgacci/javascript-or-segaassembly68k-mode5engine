ASM ?= vasmm68k_mot
ROM = mode5.bin
all:
	cd src && $(ASM) -Fbin -spaces -o ../$(ROM) all.asm
	python3 tools/fix_checksum.py $(ROM)
clean:
	rm -f $(ROM)
