; OinkBL.asm
org 0x7c00 ; 最前面的32KB-512B(MBR)-512B(data stack)=7C00

section .text
    global _start

_start:
    ; 1. 初始化段暫存器 (很重要，確保資料讀取正確)
    xor ax, ax
    mov ds, ax
    mov es, ax

    ; 2. 清除螢幕 (保持你原本的邏輯)
    mov ah, 0x06  ; AH=0x06 清屏
    mov al, 0x00  ; AL=0x00 清屏
    mov bh, 0x07  ; 顏色，黑底白字
    mov cx, 0x00  ; 清屏行數
    mov dx, 0x184f ; 清屏的結束位置
    int 0x10      ; 呼叫BIOS的int 0x10，執行清屏

    ; 3. 設定字串指標
    mov si, msg          ; 將 msg 的記憶體位址存入 SI (Source Index)

print_char:
    lodsb                ; 將 [SI] 指向的字元載入 AL，並自動將 SI + 1
    cmp al, 0            ; 檢查是否讀到字串結尾 (我們定義結尾為 0)
    je done              ; 如果 AL == 0，代表印完了，跳到結束

    mov ah, 0x0e         ; BIOS TTY 功能
    int 0x10             ; 呼叫中斷顯示 AL 裡的字元
    jmp print_char       ; 跳回 print_char 繼續下一個字

done:
    cli                  ; 關閉中斷
    hlt                  ; 停止 CPU

; --- 資料區 ---
; 你可以隨意修改引號內的文字，結尾記得留個 0
msg db 'Hello! This message is printed by an ASM loop.', 0

; --- 填充到 512 Bytes ---
times 510-($-$$) db 0
dw 0xaa55     ; 表示引導扇區的結束