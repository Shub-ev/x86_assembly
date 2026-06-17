extern printf
extern exit

section .data
    msg DD "Hello World!", 0
    msg2 DD "Test message!", 0
    fmt DB "Output is: %s %s", 10, 0   ; 10 is next-line

section .text
global main     ; we need main as we are runing our object file through GCC

main:
    PUSH msg2
    PUSH msg    ; I want msg after fmt hence i PUSH msg before fmt on stack
    PUSH fmt

    CALL printf

    PUSH 1
    CALL exit
