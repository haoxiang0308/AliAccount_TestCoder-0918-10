; x86 Assembly program to calculate sum using registers
; This program adds two numbers stored in registers and saves the result

section .data
    num1    dd  15          ; First number
    num2    dd  25          ; Second number
    result  dd  0           ; Storage for result

section .text
    global _start

_start:
    ; Load the first number into EAX register
    mov eax, [num1]
    
    ; Load the second number into EBX register
    mov ebx, [num2]
    
    ; Add the two numbers (EAX = EAX + EBX)
    add eax, ebx
    
    ; Store the result in the result variable
    mov [result], eax
    
    ; Exit the program
    mov ebx, 0      ; exit status
    mov eax, 1      ; exit syscall number
    int 0x80        ; call kernel