%include "asm_io.inc"

segment .data 
    sum_msg     db "The total sum of array elements (1-100) is: ", 0 

segment .bss
    array resd  100

segment .text
    global asm_main

asm_main:
    enter   0, 0
    pusha

    mov     ecx, 100
    mov     ebx, 0

init_loop:
    mov     eax, 101
    sub     eax, ecx

    mov     [array + ebx*4], eax

    inc     ebx
    loop    init_loop

    mov     ecx, 100
    mov     ebx, 0
    mov     eax, 0

sum_loop:
    add     eax, [array + ebx*4]
    inc     ebx
    loop    sum_loop

    mov     ebx, eax

    mov     eax, sum_msg
    call    print_string

    mov     eax, ebx
    call    print_int
    call    print_nl

    popa
    mov     eax, 0
    leave
    ret