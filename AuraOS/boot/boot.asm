; 最小化的引导程序
bits 32
org 0x100000              ; 内核加载到1MB

section .multiboot
align 4

multiboot_header:
    dd 0x1BADB002        ; Multiboot魔数
    dd 0x00000003        ; 标志位
    dd -(0x1BADB002 + 0x00000003) ; 校验和

section .text
global _start
extern kernel_main

_start:
    ; 设置栈
    mov esp, stack_top
    
    ; 调用内核主函数
    call kernel_main
    
    ; 如果内核返回，则停机
    cli
.halt:
    hlt
    jmp .halt

section .bss
align 16
stack_bottom:
    resb 16384           ; 16KB栈
stack_top: