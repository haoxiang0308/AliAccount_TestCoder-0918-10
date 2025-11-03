section .text
    global _start

_start:
    mov ecx, 10          ; contador de bucle

loop_start:
    ; Aquí iría el cuerpo del bucle
    ; Por ejemplo, una operación simple como decrementar ecx
    dec ecx              ; decrementa ecx

    cmp ecx, 0           ; compara ecx con 0
    jg loop_start        ; salta a loop_start si ecx > 0

    ; Terminar programa
    mov eax, 1           ; sys_exit
    int 0x80             ; llamada al sistema