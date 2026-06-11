section .data

section .text
global _start

_start:
    MOV eax, 5
    MOV ebx, 3
    SUB eax, ebx; Result is +2
    MOV ecx, 5
    SUB eax, ecx; Result is -3
    MOV ebx, 3
    ADD eax, ebx; Result is 0
    INT 80h
