section .text
global _start

_start:
    MOV eax, 0b01001
    MOV ebx, 0b00111
    AND eax, ebx

    MOV eax, 0b0011
    MOV ebx, 0b1001
    OR eax, ebx

    NOT eax         ; this will flip all the bits results
                    ; in regative number to recover we can remove
                    ; those extra 1s with mask
    MOV ebx, 0xF    ; we want only last 4 bits
    AND eax, ebx

    MOV ebx, 0b0101 ; eax now is 0b0100
    XOR eax, ebx

    MOV eax, 1
    MOV ebx, 1
    INT 80h
