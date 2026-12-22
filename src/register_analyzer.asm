section .data
;Part A
value_a dq 100 ; 64 bits
value_b dq 250 ; 64 bits
value_c dq 500 ; 64 bits
byte_data db 0x3A ; 8 bits
word_data dw 0x1234 ; 16 bits
numbers dq 10, 20, 30, 40, 50 ; array of 5 64bit integers

section .bss
res_indirect resq 1 ; Task 2, value from rbx
res_elem1 resq 1 ; Task 4, number from array (20)
res_elem2 resq 1 
res_elem4 resq 1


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
     ; Part 2 A
    mov rax, rbx ; register addressing
    mov rcx, 100 ; immediate addressing
    mov rdx, 0x1234
    ; Part 2 B
    ; Task 1
    mov rax, [number] ; load fist element directly
    ; Task 2
    lea rbx, [number] ; load base addres of array into rbx
    mov rax, [rbx] ; access first elem though rbx
    mov [res_indirect], rax ; store in memory
    ; Task 3
    mov rcx, 2 ; index = 2
    mov rax, [ rbx + rcx*8] ; access 30 in 8 bytes
    ; Task 4
    mov rax, [rbx + 8] ;20
    mov [res_elem1], rax
    
    
    mov rax, [rbx + rcx*8] ; 30
    mov [res_elem2], rax
    
    mov rax, [rbx + 32] ; 50
    mov [res_elem4], rax
     ;Part 3
    ; Part A zero flag
    mov rax, 25
    sub rax, 25
    ; Part B  carry and C sign 
    mov ax, 3
    sub ax, 5
    ; Part D overflow
    mov al, 127
    add al, 1
     ;Part 3
    ; Part A zero flag
    mov rax, 25
    sub rax, 25
    ; Part B  carry and C sign 
    mov ax, 3
    sub ax, 5
    ; Part D overflow
    mov al, 127
    add al, 1
    ; Part 4
    ; Part A, and
    mov al, [bit_a]
    and al, [bit_b] ; 0x3C AND 0x0F = 0x0C 0000 1100
    mov [res_and], al ; store result in memory
    ; Part B, or
    mov al, [bit_a]
    or al, [bit_b] ; 0x3C OR 0x0F = 0x3F 0011 1111
    mov [res_or], al ; store
    ; Part C, xor
    mov al, [bit_a]
    xor al, [bit_a] ; 0x3C XOR 0x0F = 0x33 0011 0011
    mov [res_xor], al ; store
    ; Part D, not
    mov al, [bit_a]
    not al ; NOT 0x3C 1100 0011
    mov [res_not], al 
    
    xor rax, rax
    ret
