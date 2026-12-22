section .data
;Part A
value_a dq 100 ; 64 bits
value_b dq 250 ; 64 bits
value_c dq 500 ; 64 bits
byte_data db 0x3A ; 8 bits
word_data dw 0x1234 ; 16 bits


section .bss




section .text
global main
main:
mov rbp , rsp ; for correct debugging
    ; Task 1
    mov rax, [value_a] ; load value_a - 100 into rax
    mov rbx, [value_b] ; load value_b - 250 into rbx
    mov rcx, [value_c] ; load value_c - 500 into rcx
    mov al, [byte_data] ; load byte_data - 0x3A into al
    mov dx, [word_data] ; load word_data - 0x1234 into dx
    ;Task 2
    mov rax, 0x123456789ABCDEF0 ; load 64 bits value into rax
    mov al, 0x55 ; modify al, low 8 bits
    mov ax, 0x1122 ; modify ax, low 16 bits
    mov eax, 0xAABBCCDD ; modify eax and clears upper 32 bits of rax
    xor rax, rax
    ret
