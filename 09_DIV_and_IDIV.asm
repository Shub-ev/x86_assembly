section .text
global _start

_start:
    MOV eax, 11
    MOV ecx, 2
    DIV ecx     ; this updates ax (quotient) and dx (reminder)

    MOV eax, 0  ; we have to reset eax and edx before
    MOV edx, 0  ; next division as division use ax and dx reg values

    MOV eax, -4
    MOV ecx, 2
    DIV ecx

    MOV eax, -8
    MOV ecx, 2
    IDIV ecx

    MOV eax, 1
    MOV ebx, 1
    INT 80h
