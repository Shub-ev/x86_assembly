section .data
    flt DD 3.14
    asd DD 2.3

section .text
global _start

_start:
    MOVSS xmm0, [flt]   ; SS here stands for Scalar Single-precision
                        ; we have xmm0 to xmm15 used to store float numbers
    MOVSS xmm1, [asd]

    ADDSS xmm0, xmm1

    MOV eax, 1
    MOV ebx, 1
    INT 80h
