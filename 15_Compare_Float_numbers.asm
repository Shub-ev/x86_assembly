section .data
    asd DD 5.34
    qwe DD 4.12

section .text
global _start

_start:
    MOVSS xmm0, [asd]
    MOVSS xmm1, [qwe]

    UCOMISS xmm0, xmm1
    JBE _lab
    JMP _rts

_lab:
    MOV ebx, 1
    JMP _end

_rts:
    MOV ebx, 2
    JMP _end

_end:
    MOV eax, 1
    INT 80h
