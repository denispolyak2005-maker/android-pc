typedef unsigned short u16;
typedef unsigned char u8;

static volatile u16* const VGA = (u16*)0xB8000;

static void clear_screen(void) {
    for (int i = 0; i < 80 * 25; ++i) {
        VGA[i] = (u16)(' ' | 0x0F00);
    }
}

static void print_at(const char* text, int row, int col) {
    int pos = row * 80 + col;

    for (int i = 0; text[i] != '\0' && pos < 80 * 25; ++i) {
        VGA[pos++] = (u16)((u8)text[i] | 0x0B00);
    }
}

void kernel_main(void) {
    clear_screen();

    print_at("android PC", 5, 5);
    print_at("Real x86 kernel: boot successful!", 7, 5);
    print_at("Stage 1 - VGA text output", 9, 5);
    print_at("Welcome to android PC OS!", 11, 5);

    for (;;) {
        __asm__ volatile ("hlt");
    }
}
