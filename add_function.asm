section .text
    global add_numbers

; Function to add two integers
; Parameters: 
;   - First integer in EAX register
;   - Second integer in EBX register
; Returns:
;   - Sum in EAX register
add_numbers:
    add eax, ebx        ; Add EBX to EAX
    ret                 ; Return with result in EAX