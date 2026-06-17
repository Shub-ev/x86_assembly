section .text
global _start

_start:
    MOV eax, 1
    MOV ebx, 2
    CMP eax, ebx    ; CMP eax, ebx internally performs eax - ebx and sets the flags
                    ; (ZF, SF, CF, OF, etc.) based on that result without storing the result anywhere.
                    ; Subsequent conditional jumps (JE, JG, JL, etc.) determine the comparison outcome
                    ; by examining those flags.
    JL _less
    JMP _end
_more:
    MOV ecx, 1
    JMP _end

_less:
    MOV ecx, 2
    JMP _end

_end:
    MOV eax, 1
    MOV ebx, 1
    INT 80h
