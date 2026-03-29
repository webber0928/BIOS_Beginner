all:
	nasm -f bin OinkBL.asm -o OinkBL.bin
	qemu-system-x86_64 -drive format=raw,file=OinkBL.bin

clean:
	rm -f OinkBL.bin