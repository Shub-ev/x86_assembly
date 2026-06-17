section .data

section .text
global main

addTwo:
    ADD eax, ebx
    RET             ; return

main:
    MOV eax, 5
    MOV ebx, 4

    CALL addTwo

    MOV ebx, eax
    MOV eax, 1
    INT 80h
