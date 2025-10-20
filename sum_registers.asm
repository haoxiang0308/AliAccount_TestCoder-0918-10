; x86汇编程序 - 使用寄存器计算两个数的和
section .data
    num1    dd  15          ; 第一个数字
    num2    dd  25          ; 第二个数字
    result  dd  0           ; 存储结果

section .text
    global _start

_start:
    ; 将num1加载到eax寄存器
    mov eax, [num1]
    
    ; 将num2加载到ebx寄存器
    mov ebx, [num2]
    
    ; 计算eax + ebx，结果存储在eax中
    add eax, ebx
    
    ; 将结果保存到result内存位置
    mov [result], eax
    
    ; 程序退出
    mov eax, 1      ; sys_exit系统调用号
    mov ebx, 0      ; 退出状态
    int 0x80        ; 调用内核