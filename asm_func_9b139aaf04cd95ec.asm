section .text
    global _start
    global add_numbers

; Function: add_numbers
; Parameters: two integers in EAX and EBX registers
; Returns: sum in EAX register
add_numbers:
    add eax, ebx      ; Add EBX to EAX
    ret               ; Return with result in EAX

; Example usage in a complete program
_start:
    mov eax, 5        ; Load first number into EAX
    mov ebx, 3        ; Load second number into EBX
    call add_numbers  ; Call the add function
    ; Result is now in EAX register
    
    ; Exit program
    mov eax, 1        ; sys_exit
    int 0x80          ; Call kernel