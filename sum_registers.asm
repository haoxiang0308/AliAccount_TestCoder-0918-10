; x86 Assembly program to calculate sum using registers
; This program calculates the sum of two numbers stored in registers

section .data
    num1 dd 10          ; First number
    num2 dd 20          ; Second number
    result dd 0         ; Storage for result

section .text
    global _start

_start:
    ; Load values into registers
    mov eax, [num1]     ; Load first number into EAX
    mov ebx, [num2]     ; Load second number into EBX
    
    ; Calculate sum using registers
    add eax, ebx        ; Add EBX to EAX, result stored in EAX
    
    ; Store result in memory
    mov [result], eax   ; Store sum from EAX to result variable
    
    ; Exit program
    mov eax, 1          ; sys_exit system call
    xor ebx, ebx        ; Exit status 0
    int 0x80            ; Call kernel