/* 最小化链接脚本 */
ENTRY(_start)

SECTIONS {
    /* 内核加载到1MB */
    . = 0x100000;
    
    /* Multiboot头部必须在前面 */
    .multiboot : {
        *(.multiboot)
    }
    
    /* 文本段 */
    .text : {
        *(.text)
    }
    
    /* 数据段 */
    .data : {
        *(.data)
    }
    
    /* BSS段 */
    .bss : {
        *(.bss)
        *(COMMON)
    }
}