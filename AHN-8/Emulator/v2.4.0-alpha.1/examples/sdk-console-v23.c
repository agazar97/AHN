#include <stdint.h>
#include <ahn8_console.h>
#include <stdio.h>
int main(void)
{
    uint8_t result=6*7;
    ahn8_console_clear();
    ahn8_console_println("Hello from AHN-8!");
    ahn8_console_printf("Result: %u\n",result);
    ahn8_console_println("Árvíztűrő tükörfúrógép");
    ahn8_console_println("¡Hola! ¿Cómo estás?");
    ahn8_console_set_color(AHN8_TEXT_ACCENT);
    puts("┌───────────┐");
    puts("│  AHN-8    │");
    puts("└───────────┘");
    return result;
}
