[BITS 16]
[ORG 0x7C00]

start:
    cli
    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov si, message     ; SI → string

print_loop:
    lodsb               ; AL = [SI], SI++
    cmp al, 0
    je done
    call print_char
    jmp print_loop

; -------------------------
; Print a single character
; -------------------------
print_char:
    push ax
    mov ah, 0x0E
    mov bh, 0x00
    mov bl, 0x07
    int 0x10
    pop ax
    ret

done:
    cli
halt:
    hlt
    jmp halt

message db "Hello from custom bootloader!", 0

times 510-($-$$) db 0
dw 0xAA55