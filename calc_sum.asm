; x86汇编程序 - 计算寄存器值的和
section .data
    msg db 'Calculation complete', 0

section .bss
    output resb 4

section .text
    global _start

_start:
    ; 初始化寄存器
    mov eax, 5           ; 第一个操作数
    mov ebx, 15          ; 第二个操作数
    mov ecx, 25          ; 第三个操作数
    mov edx, 35          ; 第四个操作数

    ; 将寄存器值相加
    push eax             ; 保存eax到栈
    add ebx, ecx         ; ebx = ebx + ecx
    add ebx, edx         ; ebx = ebx + edx
    pop eax              ; 恢复eax
    add eax, ebx         ; eax = eax + ebx (得到总和: 5+15+25+35=80)

    ; 将结果保存到内存
    mov [output], eax

    ; 退出程序
    mov eax, 1          ; sys_exit
    xor ebx, ebx        ; 设置ebx为0 (更高效的方式)
    int 0x80