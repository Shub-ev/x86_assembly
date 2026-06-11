section .data

section .text
global _start

_start:
    MOV eax, 1
    MOV ebx, 2
    ADD eax, ebx;   ADD destination, source

    MOV cl, 0b11111111
    MOV dl, 0b00000001
    ADD cl, dl
    ADC ch, 0;      ADD with Carry
    INT 80h
