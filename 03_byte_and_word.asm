section .data
    num1 DB 1
    num2 DB 2

section .text
global _start

_start:
    ; MOV ebx, [num1] ; This code loads 32 bits into ebx
    ; MOV ecx, [num2] ; hence we get more than 8 bits (garbage)
    ; May be content of num2 also when we load only num1 bit

    MOV bl, [num1]
    MOV bh, [num2]
    MOV eax, 1
    INT 80h
