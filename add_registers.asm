; x86汇编程序：使用寄存器计算和并保存结果
section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    sum resb 4          ; 用于存储计算结果

section .text
    global _start

_start:
    ; 初始化一些寄存器值
    mov eax, 10         ; 将10放入EAX
    mov ebx, 20         ; 将20放入EBX
    mov ecx, 30         ; 将30放入ECX
    mov edx, 40         ; 将40放入EDX

    ; 计算所有寄存器的和
    mov edi, eax        ; 将EAX的值复制到EDI作为累加器
    add edi, ebx        ; EDI = EDI + EBX
    add edi, ecx        ; EDI = EDI + ECX
    add edi, edx        ; EDI = EDI + EDX

    ; 将结果保存到内存中
    mov [sum], edi      ; 将EDI中的和保存到sum变量

    ; 在实际应用中，您可以在这里添加代码将结果输出到控制台
    ; 或者执行其他操作

    ; 退出程序
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核