section .data
    list DB 1, 2, 3, 4

section .text
global _start

_start:
    MOV al, 4   ; number of elements in array
    MOV ebx, 0   ; index of elements

_loop:
    CMP al, 0   ; compare if all elements are iterated
    JG _load
    JMP _end

_load:
    SUB al, 1
    MOV cl, [list + ebx]
    INC ebx     ; increment ebx = ebx + 1
    JMP _loop

_end:
    MOV eax, 1
    MOV ebx, 2
    INT 80h
