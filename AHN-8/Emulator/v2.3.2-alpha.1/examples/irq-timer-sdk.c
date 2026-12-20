#include <ahn8.h>
static uint16_t handlers[8];
extern uint16_t timer_handler_address(void);
volatile uint8_t irq_ticks;

int main(void)
{
    ahn8_irq_disable();
    ahn8_irq_mask(0);
    if(ahn8_bios_version()<AHN8_BIOS_VERSION) return 1;
    handlers[AHN8_IRQ_TIMER1]=timer_handler_address();
    if(ahn8_irq_install(handlers)!=AHN8_OK) return 2;
    (*(volatile uint8_t*)0xF310)=0;
    (*(volatile uint8_t*)0xF316)=1;
    (*(volatile uint8_t*)0xF311)=2;
    (*(volatile uint8_t*)0xF312)=99;
    (*(volatile uint8_t*)0xF313)=0;
    (*(volatile uint8_t*)0xF310)=7;
    irq_ticks=0;
    ahn8_irq_mask(1<<AHN8_IRQ_TIMER1);
    ahn8_irq_enable();
    while(irq_ticks<10) {}
    ahn8_irq_disable();
    ahn8_irq_mask(0);
    (*(volatile uint8_t*)0xF310)=0;
    (*(volatile uint8_t*)0xF316)=1;
    ahn8_irq_install((uint16_t*)0);
    return 0xA5;
}
