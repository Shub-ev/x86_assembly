extern test
extern exit

section .data

section .text
global main

main:
    PUSH 4
    PUSH 8

    CALL test

    PUSH eax    ; return value of test will be stored in EAX
    CALL exit
