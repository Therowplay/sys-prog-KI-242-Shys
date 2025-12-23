global _start

section .text

_start:
    ; Підготовка до виводу тексту
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, message    ; адреса повідомлення
    mov rdx, 12         ; кількість байтів (6 символів групи + 1 ентер)
    syscall             ; виклик ядра

    ; Підготовка до виходу exit
    mov rax, 60         ; номер системного виклику exit
    xor rdi, rdi        ; код повернення 0
    syscall             ; виклик ядра

section .data
    message: db "KI-242 Shys", 10, 10  ; 10 - це перенос рядка
