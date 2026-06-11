section .bss; block starting symbol
    num RESB 3; RESERVE 3 Bytes of Data

section .data
    num2 DB 3 DUP(2)

section .text
global _start

_start:
    ;MOV [num], 1; We cannot do this
    MOV bl, 1
    MOV [num], bl
    MOV bl, [num2]
    MOV [num+1], bl

    MOV eax, 1
    INT 80h
