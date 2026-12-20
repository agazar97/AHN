#include <stdint.h>
#include <ahn8_console.h>
uint8_t result;
int main(void)
{
    result = 6 * 7;
    ahn8_console_print("Hello from console!");
    return result;
}
