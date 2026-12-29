#ifdef UART_SUBSET
#include "uart_model.h"
#else
#include "Vahn8_uart.h"
#endif
#include <cstdint>
#include <iostream>
#include <cstdlib>
static Vahn8_uart u;
static uint64_t cycles=0,frames=0;
static void check(bool x,const char* s){if(!x){std::cerr<<"FAIL "<<s<<" cycle "<<cycles<<"\n";std::exit(1);}}
static void tick(){u.clk=0;u.eval();u.clk=1;u.eval();u.clk=0;u.eval();++cycles;}
static void ticks(unsigned n){while(n--)tick();}
static unsigned peek(unsigned a){u.addr=a;u.eval();return u.rdata;}
static void wr(unsigned a,unsigned v){u.addr=a;u.wdata=v;u.write=1;u.commit=1;tick();u.commit=u.write=0;u.eval();}
static unsigned capture(){u.addr=5;u.read_capture=1;u.eval();unsigned val=u.rdata;tick();u.read_capture=0;return val;}
static void pop(){u.addr=5;u.write=0;u.commit=1;tick();u.commit=0;u.eval();}
static unsigned get(){unsigned val=capture();pop();return val;}
static void reset(){u.rx=1;u.rst=1;u.write=u.commit=u.read_capture=0;tick();u.rst=0;ticks(4);check(u.tx==1&&peek(0)==0&&peek(1)==0&&peek(2)==176&&peek(3)==0&&peek(6)==0&&peek(7)==0,"reset");}
static void config(unsigned d){wr(0,0);wr(2,d&255);wr(3,d>>8);wr(0,1);ticks(4);check(peek(1)==8,"enabled idle");}
static void drive(bool b,unsigned p){u.rx=b;ticks(p);}
static void start_data(unsigned v,unsigned p){drive(0,p);for(unsigned i=0;i<8;i++)drive((v>>i)&1,p);}
static void receive(unsigned v,unsigned p,bool stop=true){start_data(v,p);drive(stop,p);if(stop)++frames;}
static void txrx(unsigned x,unsigned y,unsigned p){
 // Start both directions simultaneously, receive unrelated byte externally.
 u.rx=0;wr(4,x);check(u.tx==0&&(peek(1)&1),"TX start");
 // RX wire start lasts p clocks including write edge. TX starts after edge;
 // verify every TX bit for precisely p clocks and RX input independently.
 for(unsigned bit=0;bit<10;bit++){
  bool expected=bit==0?0:bit==9?1:((x>>(bit-1))&1);
  bool incoming=bit==0?0:bit==9?1:((y>>(bit-1))&1);
  u.rx=incoming;
  for(unsigned k=0;k<p;k++){check(u.tx==expected,"TX bit or bit period");tick();}
 }
 u.rx=1;ticks(4);
 check(u.tx&&peek(1)==10&&peek(6)==1,"full duplex status");
 check(get()==y&&peek(6)==0&&peek(1)==8,"RX value/pop");++frames;
}
int main(){
 reset();wr(4,0x55);check(peek(7)==4,"disabled TX reject");wr(1,4);check(peek(7)==0,"W1C");
 for(unsigned d:{1u,15u,176u}){
  config(d);
  for(unsigned v=0;v<256;v++)txrx(v,(v*73+19)&255,16*d);
 }
 config(0);txrx(0x55,0xaa,16);
 config(257);txrx(0x18,0xc3,4112);
 // Slowest divisor is real, not truncated to 16 bits of bit period.
 config(65535);txrx(0x96,0x69,1048560);
 reset();config(15);const unsigned p=240;
 // Stage low without changing active timing, reject high/ctrl/TX in flight.
 wr(2,7);
 wr(4,0x00);wr(3,0);wr(0,0);wr(4,0xff);
 check(peek(0)==1&&peek(7)==4&&peek(3)==0,"busy configuration/TX rejected");
 ticks(10*p);check(u.tx&&peek(1)==12,"old TX finished");
 wr(1,4);wr(3,0);txrx(0x81,0xa5,112);
 config(15);
 // Empty snapshot then receive in the stalled response: must not pop new byte.
 check(capture()==0,"empty read");receive(0x42,p);pop();
 check(peek(6)==1&&get()==0x42,"empty read preserved arrival");
 // Full snapshot, drop newest on overrun, then consume original.
 receive(0x11,p);check(capture()==0x11,"full read capture");
 receive(0x22,p);check(peek(7)==1&&peek(5)==0x11,"overrun retains older byte");
 pop();check(peek(6)==0,"commit consumed captured byte");wr(1,4);
 // Pop and receive on same cycle; no overrun, next byte retained.
 receive(0x33,p);check(capture()==0x33,"captured existing byte");
 start_data(0x44,p);u.rx=1;ticks(p/2+2);pop();ticks(p/2);
 check(peek(7)==0&&peek(6)==1&&get()==0x44,"simultaneous pop and receive");
 // Independent sender clock at +/-2% nominal period (240 +/- 5).
 for(unsigned external:{235u,245u})for(unsigned v=0;v<256;v++){
  receive(v,external);check(get()==v&&peek(7)==0,"baud mismatch tolerance");
 }
 // Clear concurrent with framing event: event must win.
 start_data(0x75,p);u.rx=0;ticks(p/2+2);wr(1,4);
 check(peek(7)==2,"new framing event wins W1C");
 drive(1,p);wr(1,4);
 // A configuration change during an incoming frame is rejected.
 drive(0,p);wr(3,1);check(peek(7)==4&&peek(3)==0,"RX busy protects divisor");
 // Warm reset halfway through RX clears framing state and pending data.
 reset();config(15);
 // False start rejected; bad stop flagged; prolonged break not repeated.
 drive(0,p/4);drive(1,p);check(peek(6)==0&&peek(7)==0,"false start");
 receive(0x64,p,false);check(peek(7)==2&&peek(6)==0,"framing error");
 wr(1,4);drive(0,20*p);check(peek(7)==0&&peek(6)==0,"break suppresses repeats");
 drive(1,p);receive(0xc9,p);check(get()==0xc9,"break recovery");
 // Back-to-back frames, receive while software not reading => overrun.
 receive(0x17,p);receive(0x71,p);check(peek(7)==1&&get()==0x17,"back-to-back overrun");
 wr(1,4);wr(4,0x00);ticks(15);reset();
 // Disabled receiver ignores traffic, then re-enable only after idle high.
 receive(0x77,p);check(peek(6)==0&&peek(7)==0,"RX disabled");
 config(15);receive(0x5a,p);check(get()==0x5a,"re-enabled RX");
 std::cout<<"PASS "<<frames<<" valid test frames, "<<cycles<<" cycles; all 256 TX/RX values at three divisors; endpoints, commit races, overflow, framing, break, reset\n";
}
