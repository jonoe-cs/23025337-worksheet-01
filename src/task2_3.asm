%include "asm_io.inc"

segment .data
    prompt_start    db "Enter start index (1-100): ", 0
    prompt_end      db "Enter end index (1-100): ", 0
    suc_msg         db "The sum of elements in that range is: ", 0
    err_msg         db "Error: Invalid input! You must enter a value between 1-100.", 10, 0

segment .bss
    array           resd  100
    start_index     resd 1
    end_index       resd 1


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
    mov     [array + ebx * 4], eax
    inc     ebx
    loop    init_loop

    mov     eax, prompt_start
    call    print_string
    call    read_int
    mov     [start_index], eax

    mov     eax, prompt_end
    call    print_string
    call    read_int
    mov     [end_index], eax

    cmp     dword [start_index], 1
    jl      invalid_input

    cmp     dword [end_index], 100
    jg      invalid_input

    mov     eax, [start_index]
    cmp     eax, [end_index]
    jg      invalid_input

    mov     ecx, [end_index]
    sub     ecx, [start_index]
    inc     ecx

    mov     ebx, [start_index]
    dec     ebx

    mov     eax, 0

sum_range_loop:
    add     eax, [array + ebx * 4]
    inc     ebx
    loop    sum_range_loop

    mov     ebx, eax

    mov     eax, suc_msg
    call    print_string

    mov     eax, ebx
    call    print_int
    call    print_nl
    
    jmp     end_program

invalid_input:
    mov     eax, err_msg
    call    print_string

end_program:
    popa
    mov     eax, 0
    leave
    ret


