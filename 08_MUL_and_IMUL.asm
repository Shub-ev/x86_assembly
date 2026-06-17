section .text
global _start

_start:
    MOV al, 2
    MOV bl, 5
    MUL bl;     RESULT is 10

    MOV al, 0xFF
    MOV bl, 2
    MUL bl;     RESULT is al = -2 & eax = 510

    MOV al, 0xFF
    MOV bl, 2
    IMUL bl

    INT 80h
