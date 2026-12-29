#include "pico/stdlib.h"
#include "hardware/uart.h"
#include "tusb.h"
#include "bridge.h"

enum { TX_PIN=0,RX_PIN=1,HOST_ATTACH=2,RESET_STATUS=3 };
typedef struct { uint8_t dev,itf; bool armed; } Port;
static Port ports[3]; // keyboard, pad 0, pad 1
static uint8_t led_value,led_tx;
static bool led_dirty,led_in_flight;

uint32_t tusb_time_millis_api(void){return to_ms_since_boot(get_absolute_time());}
void send_bytes(const uint8_t *bytes,size_t n){uart_write_blocking(uart0,bytes,n);}
void keyboard_leds(uint8_t v){
 // Set 2 scroll/num/caps -> HID num/caps/scroll.
 led_value=(v>>1)|((v&1)<<2);
 led_dirty=true;
}
void tuh_hid_set_report_complete_cb(uint8_t dev,uint8_t itf,uint8_t id,uint8_t type,uint16_t n){
 (void)id;(void)type;(void)n;
 if(dev==ports[0].dev&&itf==ports[0].itf)led_in_flight=false;
}
static void arm(Port *p){
 if(p->dev&&!p->armed)p->armed=tuh_hid_receive_report(p->dev,p->itf);
}
void tuh_hid_mount_cb(uint8_t dev,uint8_t itf,const uint8_t *desc,uint16_t len){
 unsigned i;
 if(tuh_hid_interface_protocol(dev,itf)==HID_ITF_PROTOCOL_KEYBOARD){
  if(ports[0].dev)return;
  i=0;keyboard_connected(true);led_dirty=true;
 }else{
  for(i=1;i<=2&&ports[i].dev;i++){}
  if(i==3||!pad_mount(i-1,desc,len))return;
 }
 ports[i]=(Port){dev,itf,false};
 arm(&ports[i]);
}
void tuh_hid_umount_cb(uint8_t dev,uint8_t itf){
 for(unsigned i=0;i<3;i++)if(ports[i].dev==dev&&ports[i].itf==itf){
  ports[i]=(Port){0};
  if(!i){keyboard_connected(false);led_in_flight=false;}
  else pad_remove(i-1);
 }
}
void tuh_hid_report_received_cb(uint8_t dev,uint8_t itf,const uint8_t *data,uint16_t len){
 for(unsigned i=0;i<3;i++)if(ports[i].dev==dev&&ports[i].itf==itf){
  if(i)pad_report(i-1,data,len);else keyboard_report(data,len);
  ports[i].armed=false;arm(&ports[i]);
 }
}
int main(void){
 gpio_init(HOST_ATTACH);gpio_put(HOST_ATTACH,0);gpio_set_dir(HOST_ATTACH,GPIO_OUT);
 gpio_init(RESET_STATUS);gpio_set_dir(RESET_STATUS,GPIO_IN);gpio_pull_down(RESET_STATUS);
 uart_init(uart0,1000000);uart_set_format(uart0,8,1,UART_PARITY_NONE);
 gpio_pull_up(RX_PIN);
 gpio_set_function(TX_PIN,GPIO_FUNC_UART);gpio_set_function(RX_PIN,GPIO_FUNC_UART);
 if(!tuh_init(0))return 1;
 uint32_t last=tusb_time_millis_api()-250u;
 for(;;){
  gpio_put(HOST_ATTACH,gpio_get(RESET_STATUS));
  tuh_task_ext(0,false);
  for(unsigned i=0;i<3;i++)arm(&ports[i]);
  uint32_t now=tusb_time_millis_api();
  while(uart_is_readable(uart0))bridge_byte((uint8_t)uart_getc(uart0),now);
  if(now-last>=250){last=now;announce();}
  if(ports[0].dev&&led_dirty&&!led_in_flight){
   led_tx=led_value;
   if(tuh_hid_set_report(ports[0].dev,ports[0].itf,0,HID_REPORT_TYPE_OUTPUT,&led_tx,1)){
    led_dirty=false;led_in_flight=true;
   }
  }
 }
}
