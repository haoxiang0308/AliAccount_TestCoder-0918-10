section .text
    global add_numbers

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