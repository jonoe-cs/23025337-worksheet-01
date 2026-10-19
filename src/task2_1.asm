%include "asm_io.inc"

segment .data
    prompt_name db "Enter your name: ", 0
    prompt_num  db "Enter number of times to print (51-99): ", 0
    welcome_msg db "Welcome, ", 0
    err_msg     db "Error: Invalid input! You must enter a value between 50 and 100.", 10, 0

segment .bss
    user_name   resb 64
    count       resd 1

segment .text
    global asm_main

asm_main:
    enter   0, 0
    pusha

    mov     eax, prompt_name
    call    print_string

    mov     edi, user_name

read_name_loop:
    call    read_char
    cmp     al, 10
    je      name_done
    cmp     al, 13
    je      name_done
    mov     [edi], al
    inc     edi
    jmp     read_name_loop

name_done:
    mov     byte [edi], 0

    mov     eax, prompt_num
    call    print_string
    call    read_int
    mov     [count], eax

    cmp     eax, 50
    jle     invalid_input
    cmp     eax, 100
    jge     invalid_input

    mov     ecx, [count]

    

print_loop:
    push    ecx

    mov     eax, welcome_msg
    call    print_string

    mov     eax, user_name
    call    print_string

    call    print_nl

    pop     ecx
    loop    print_loop

    jmp     end_program

invalid_input:
    mov     eax, err_msg
    call    print_string


end_program:
    popa
    mov     eax, 0
    leave
    ret