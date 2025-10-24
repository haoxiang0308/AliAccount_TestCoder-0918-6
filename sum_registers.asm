; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（如果需要）

section .text
    global _start

_start:
    ; 使用寄存器进行计算
    mov eax, 10      ; 将10放入eax寄存器
    mov ebx, 20      ; 将20放入ebx寄存器
    add eax, ebx     ; eax = eax + ebx (10 + 20 = 30)
    
    ; 结果现在在eax寄存器中 (eax = 30)
    
    ; 退出程序
    ; 在Linux x86系统上使用系统调用
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核