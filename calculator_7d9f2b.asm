; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（如果需要）

section .bss
    ; 未初始化数据段
    result resd 1       ; 保存结果的变量

section .text
    global _start

_start:
    ; 使用不同的寄存器来计算和
    mov eax, 5          ; 将5放入EAX
    mov ebx, 15         ; 将15放入EBX
    mov ecx, 25         ; 将25放入ECX
    mov edx, 35         ; 将35放入EDX

    ; 将寄存器的值相加
    add eax, ebx        ; EAX = EAX + EBX (5 + 15 = 20)
    add eax, ecx        ; EAX = EAX + ECX (20 + 25 = 45)
    add eax, edx        ; EAX = EAX + EDX (45 + 35 = 80)

    ; 将结果保存到内存位置
    mov [result], eax   ; 保存最终和到result变量

    ; 程序正常退出
    mov eax, 1          ; sys_exit系统调用
    xor ebx, ebx        ; 设置退出状态为0
    int 0x80            ; 调用内核