; x86汇编程序：使用寄存器计算两个数的和
section .data
    ; 定义数据段中的变量
    val1 dd 100         ; 第一个操作数
    val2 dd 200         ; 第二个操作数
    sum_result dd 0     ; 存储结果

section .text
    ; 程序入口点
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, [val1]     ; 将val1的值加载到eax寄存器
    mov ebx, [val2]     ; 将val2的值加载到ebx寄存器
    add eax, ebx        ; 将ebx的值加到eax（eax = eax + ebx）
    mov [sum_result], eax   ; 将结果存储到sum_result变量中

    ; 程序正常退出
    mov eax, 1          ; 系统调用号 (sys_exit)
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核