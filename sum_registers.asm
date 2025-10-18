; x86汇编程序 - 计算寄存器的和
section .data
    result_msg db 'Sum of registers: ', 0
    newline db 10, 0

section .bss
    sum resb 4

section .text
    global _start

_start:
    ; 初始化一些寄存器的值
    mov eax, 10      ; EAX = 10
    mov ebx, 20      ; EBX = 20
    mov ecx, 30      ; ECX = 30
    mov edx, 40      ; EDX = 40

    ; 计算寄存器的和
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 将结果保存到内存中
    mov [sum], eax

    ; 退出程序
    mov eax, 1       ; sys_exit
    mov ebx, 0       ; exit status
    int 0x80