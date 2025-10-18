; x86汇编程序：使用寄存器计算和
section .data
    result db 0          ; 存储结果

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10          ; 将10放入EAX寄存器
    mov ebx, 20          ; 将20放入EBX寄存器
    add eax, ebx         ; EAX = EAX + EBX (10 + 20 = 30)
    
    ; 将结果保存到内存
    mov [result], eax
    
    ; 退出程序
    mov eax, 1           ; 系统调用号 (sys_exit)
    mov ebx, 0           ; 退出状态
    int 0x80             ; 调用内核