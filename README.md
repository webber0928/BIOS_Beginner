# BIOS_Beginner
BIOS beginner study

## 安裝開發與測試工具
直接安裝 nasm（組譯器）和 qemu（模擬器）：

```
brew install nasm qemu
```

## 編譯與執行

```
nasm -f bin OinkBL.asm -o OinkBL.bin
qemu-system-x86_64 -drive format=raw,file=OinkBL.bin
```

Makefile

```
make
```