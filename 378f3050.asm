; x86汇编程序：使用寄存器计算和
section .data
    msg db 'Sum of registers: ', 0
    msg_len equ $ - msg
    result db 0          ; 存储结果

section .bss
    buffer resb 10       ; 预留缓冲区

section .text
    global _start

_start:
    ; 初始化多个寄存器并计算它们的和
    mov eax, 5           ; 将5放入EAX寄存器
    mov ebx, 10          ; 将10放入EBX寄存器
    mov ecx, 15          ; 将15放入ECX寄存器
    mov edx, 20          ; 将20放入EDX寄存器
    
    ; 将所有寄存器的值相加
    add eax, ebx         ; EAX = EAX + EBX (5 + 10 = 15)
    add eax, ecx         ; EAX = EAX + ECX (15 + 15 = 30)
    add eax, edx         ; EAX = EAX + EDX (30 + 20 = 50)
    
    ; 将结果保存到内存
    mov [result], eax
    
    ; 退出程序
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核