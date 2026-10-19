%include "asm_io.inc"

segment .data
    prompt1 db "Enter a number: ", 0
    prompt2 db "Enter another number: ", 0
    outmsg1 db "You entered ", 0
    outmsg2 db " and ", 0
    outmsg3 db ", the sum of which is ", 0

segment .bss
    input1 resd 1
    input2 resd 1

segment .text
    global asm_main

asm_main:
    enter   0, 0            ; setup frame pointer
    pusha

    mov     eax, prompt1    ; print first prompt
    call    print_string

    call    read_int        ; read first integer
    mov     [input1], eax

    mov     eax, prompt2    ; print second prompt
    call    print_string

    call    read_int        ; read second integer
    mov     [input2], eax

    mov     eax, [input1]   ; eax = input1
    add     eax, [input2]   ; eax = input1 + input2
    mov     ebx, eax        ; ebx = sum

    ; dump registers to inspect internal state
    dump_regs 1

    ; print output formatted message
    mov     eax, outmsg1
    call    print_string
    mov     eax, [input1]
    call    print_int

    mov     eax, outmsg2
    call    print_string
    mov     eax, [input2]
    call    print_int

    mov     eax, outmsg3
    call    print_string
    mov     eax, ebx
    call    print_int
    call    print_nl

    popa
    mov     eax, 0          ; return back to C driver
    leave
    ret