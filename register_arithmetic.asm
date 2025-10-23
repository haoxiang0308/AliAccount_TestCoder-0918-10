; x86汇编程序 - 寄存器算术运算
section .data
    result_msg db 'Sum computed successfully', 0

section .bss
    sum resd 1          ; 为结果预留4字节

section .text
    global _start

_start:
    ; 使用不同的寄存器执行计算
    mov eax, 100        ; 加载第一个值到EAX
    mov ebx, 200        ; 加载第二个值到EBX
    mov ecx, 300        ; 加载第三个值到ECX
    mov edx, 400        ; 加载第四个值到EDX

    ; 执行连续加法运算
    lea eax, [eax + ebx] ; EAX = EAX + EBX (使用lea指令)
    lea eax, [eax + ecx] ; EAX = EAX + ECX
    lea eax, [eax + edx] ; EAX = EAX + EDX (最终结果为1000)

    ; 将最终结果存储到内存
    mov [sum], eax       ; 存储计算结果

    ; 程序正常退出
    mov eax, 1          ; 系统调用号 (sys_exit)
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核