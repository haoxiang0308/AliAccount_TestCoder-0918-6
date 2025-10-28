section .data
    ; 定义一些数据变量（可选）
    msg db 'Calculation completed', 0

section .text
    global _start

_start:
    ; 使用寄存器进行计算和操作
    ; 将一些值加载到寄存器中
    mov eax, 10      ; 将10加载到EAX寄存器
    mov ebx, 20      ; 将20加载到EBX寄存器
    mov ecx, 30      ; 将30加载到ECX寄存器
    mov edx, 40      ; 将40加载到EDX寄存器

    ; 计算寄存器的和
    add eax, ebx     ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx     ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx     ; EAX = EAX + EDX = 60 + 40 = 100

    ; 结果现在存储在EAX寄存器中 (EAX = 100)

    ; 程序退出，返回码为EAX的值
    mov ebx, 0       ; 退出码
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核