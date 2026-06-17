section .text
global _start

_start:
    MOV eax, 0b0010
    SHR eax, 1  ; SHR -> Shift right
                ; last value / dropped bit goes to carry
    SHR eax, 1
                ; SHR by 1 result in div by 2 to that number
                ; (use this in case of /2 instead of DIV)
                ; same way SHL by 1 result in Mul by 2 to that
                ; number -> use this in case of *2 instead of MUL
    MOV eax, 1
    SHL eax, 1
    SHL eax, 1

    SAR eax, 1  ; aithmatic shift same as SHR but preserve the
                ; value of sign-bit
    SAL eax, 1

    MOV eax, 1
    MOV ebx, 1
    INT 80h
