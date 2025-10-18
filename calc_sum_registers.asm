; x86汇编代码：使用寄存器计算和
section .data
    ; 数据段（可选，这里主要是为了演示如何存储结果）
    output_msg db 'Calculation completed', 0xA
    output_len equ $ - output_msg

section .bss
    ; 未初始化数据段
    result resb 4

section .text
    global _start

_start:
    ; 加载值到寄存器
    mov eax, 5          ; 第一个操作数
    mov ebx, 15         ; 第二个操作数
    mov ecx, 25         ; 第三个操作数
    
    ; 使用寄存器计算和
    add eax, ebx        ; eax = eax + ebx = 5 + 15 = 20
    add eax, ecx        ; eax = eax + ecx = 20 + 25 = 45
    
    ; 将结果存储到内存
    mov [result], eax   ; 将最终和存储到result位置
    
    ; 输出完成信息（可选，用于调试）
    mov edx, output_len ; 消息长度
    mov ecx, output_msg ; 消息内容
    mov ebx, 1          ; 文件描述符 (stdout)
    mov eax, 4          ; 系统调用号 (sys_write)
    int 0x80            ; 调用内核
    
    ; 程序退出
    mov eax, 1          ; 系统调用号 (sys_exit)
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核