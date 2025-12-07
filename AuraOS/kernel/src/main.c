// 最简单的内核
#define VGA_MEMORY 0xB8000
#define SCREEN_WIDTH 80
#define SCREEN_HEIGHT 25

// VGA颜色
enum vga_color {
    COLOR_BLACK = 0,
    COLOR_BLUE = 1,
    COLOR_GREEN = 2,
    COLOR_CYAN = 3,
    COLOR_RED = 4,
    COLOR_MAGENTA = 5,
    COLOR_BROWN = 6,
    COLOR_LIGHT_GREY = 7,
    COLOR_DARK_GREY = 8,
    COLOR_LIGHT_BLUE = 9,
    COLOR_LIGHT_GREEN = 10,
    COLOR_LIGHT_CYAN = 11,
    COLOR_LIGHT_RED = 12,
    COLOR_LIGHT_MAGENTA = 13,
    COLOR_YELLOW = 14,
    COLOR_WHITE = 15,
};

// 创建颜色字节
static inline uint8_t make_color(enum vga_color fg, enum vga_color bg) {
    return fg | bg << 4;
}

// 创建VGA条目
static inline uint16_t make_vga_entry(char c, uint8_t color) {
    uint16_t c16 = c;
    uint16_t color16 = color;
    return c16 | color16 << 8;
}

// 清屏
void clear_screen(uint8_t color) {
    volatile uint16_t* vga = (volatile uint16_t*)VGA_MEMORY;
    uint16_t blank = make_vga_entry(' ', color);
    
    for (int i = 0; i < SCREEN_WIDTH * SCREEN_HEIGHT; i++) {
        vga[i] = blank;
    }
}

// 打印字符串
void print_string(const char* str, uint8_t color) {
    volatile uint16_t* vga = (volatile uint16_t*)VGA_MEMORY;
    
    for (int i = 0; str[i] != '\0'; i++) {
        vga[i] = make_vga_entry(str[i], color);
    }
}

// 内核主函数
void kernel_main(void) {
    // 清屏为蓝色背景，白色文字
    uint8_t color = make_color(COLOR_WHITE, COLOR_BLUE);
    clear_screen(color);
    
    // 打印欢迎消息
    print_string("Welcome to AuraOS! Kernel loaded successfully.", color);
    
    // 无限循环
    while (1) {
        // 空循环
    }
}