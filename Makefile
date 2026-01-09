ASM      = nasm
ASMFLAGS = -f bin
SRC      = bootloader.asm
OUT      = boot.bin
IMG      = floppy.img

QEMU     = qemu-system-i386
QFLAGS   = -m 16M -boot a -fda $(IMG)

all: build

build: $(SRC)
	$(ASM) $(ASMFLAGS) -o $(OUT) $(SRC)
	@echo "Build complete: $(OUT)"

img: build
	dd if=/dev/zero of=$(IMG) bs=512 count=2880 status=none
	dd if=$(OUT) of=$(IMG) bs=512 count=1 conv=notrunc status=none
	@echo "Floppy image ready: $(IMG)"

run: img
	$(QEMU) $(QFLAGS)

clean:
	rm -f $(OUT) $(IMG)

.PHONY: all build img run clean