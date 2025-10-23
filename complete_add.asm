section .data
    num1 dd 10      ; First number
    num2 dd 20      ; Second number

section .text
    global _start

; Function: add_numbers
; Parameters: two integers passed on the stack (first at [ebp+8], second at [ebp+12])
; Returns: sum in EAX register
add_numbers:
    push ebp        ; Save base pointer
    mov ebp, esp    ; Set up new base pointer
    
    mov eax, [ebp+8]    ; Load first parameter into EAX
    add eax, [ebp+12]   ; Add second parameter to EAX
    
    pop ebp         ; Restore base pointer
    ret             ; Return with result in EAX

; Main function
_start:
    push dword [num2]   ; Push second number
    push dword [num1]   ; Push first number
    call add_numbers    ; Call the add function
    add esp, 8          ; Clean up stack (2 parameters * 4 bytes each)
    
    ; Result is now in EAX register
    ; Exit program with result as exit code
    mov ebx, eax        ; Move result to EBX (exit status)
    mov eax, 1          ; sys_exit system call
    int 0x80            ; Call kernel