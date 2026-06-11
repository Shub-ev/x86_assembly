section .data
    char DB 'A'
    list DB 1,2,3,4,5,6
    str1 DB "ABC", 0

section .text
global _start

_start:
    MOV bl, [char]
    MOV cl, [list]
    MOV dl, [str1]
    MOV eax,1
    INT 80h
