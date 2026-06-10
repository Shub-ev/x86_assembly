section .data
    num DD 5 ; DB, DW, DD, DQ, DT

section .text
global _start

_start:
    MOV eax, 1
    MOV ebx, [num]
    INT 80h
