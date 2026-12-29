#include "Vhdmi_reset_probe.h"
#include <iostream>
#include <cstdlib>
Vhdmi_reset_probe d;
unsigned checks=0,releases=0,losses=0;
void check(bool en,bool rst,bool lane){
 d.eval();++checks;
 if(d.audio_reset!=!en){std::cerr<<"Audio reset mismatch at "<<checks<<"\n";std::exit(1);}
 if(d.div_enabled!=en||d.raster_reset!=rst||d.lanes!=(lane?15:0)){
  std::cerr<<"Mismatch at check "<<checks<<" en "<<int(d.div_enabled)
   <<" raster "<<int(d.raster_reset)<<" lanes "<<int(d.lanes)<<"\n";std::exit(1);
 }
}
void lose(){
 // No clock edge during lock loss, including when PCLK is stopped high.
 d.locked=0;check(false,true,true);++losses;
 if(!d.preset)std::exit(1);
 d.serial_clk=d.pixel_clk=0;check(false,true,true);
}
void check_memory_reset();
int main(){
 lose();
 for(int phase=0;phase<5;++phase)for(int stop=1;stop<=100;++stop){
  d.locked=1;check(false,true,true);
  unsigned sr=0,pr=0,release_edges=0;bool held=true;
  for(int t=0;t<stop;++t){
   d.serial_clk=!d.serial_clk;
   if(d.serial_clk){
    ++sr;
    // The pixel pipe and serial registers see the pre-edge values.
    if(pr>=4&&held&&++release_edges==2){held=false;++releases;}
   }
   // First pixel rise follows divider enable by 1..5 serial periods.
   if(t>=16+2*phase && (t-16-2*phase)%5==0){
    d.pixel_clk=!d.pixel_clk;
    if(d.pixel_clk)++pr;
   }
   check(sr>=8,pr<4,held);
   if(d.preset!=(pr<3)){std::cerr<<"Wrong local preset edge\n";return 1;}
  }
  lose();
 }
 // Fault-injection: even if the test-only divider emits premature pixel
 // edges, the positive first stage cannot qualify before divider enable.
 d.locked=1;
 for(int i=0;i<32;++i){d.pixel_clk=!d.pixel_clk;check(false,true,true);}
 for(int i=0;i<16;++i){d.serial_clk=!d.serial_clk;check(i>=14,true,true);}
 for(int i=0;i<8;++i){
  d.pixel_clk=!d.pixel_clk;check(true,i<6,true);
  if(d.preset!=(i<4))return 1;
 }
 d.serial_clk=1;check(true,false,true);
 d.serial_clk=0;check(true,false,true);
 d.serial_clk=1;check(true,false,false);++releases;
 lose();
 // Even a long locked interval without a pixel clock cannot release lanes.
 d.locked=1;
 for(int i=0;i<1000;i++){d.serial_clk=!d.serial_clk;check(i>=14,true,true);}
 lose();
 // The serializer clock may stop after the divider is enabled. No
 // lane may release on pixel edges alone; two serial rising edges are required.
 d.locked=1;
 for(int i=0;i<16;++i){d.serial_clk=!d.serial_clk;check(i>=14,true,true);}
 for(int i=0;i<8;++i){d.pixel_clk=!d.pixel_clk;check(true,i<6,true);}
 d.serial_clk=1;check(true,false,true);
 d.serial_clk=0;check(true,false,true);
 d.serial_clk=1;check(true,false,false);++releases;
 lose();
 std::cout<<"PASS "<<checks<<" HDMI and audio reset checks across five divider start phases, "
 <<releases<<" shared releases and "<<losses<<" asynchronous lock-loss/reset checks, including stopped clocks\n";
 check_memory_reset();
}

// One tick equals half a PHY period. The PLL pins are driven by this test.
// Sample values before simultaneous edges just as nonblocking updates do.
void check_memory_reset(){
 unsigned samples=0,runs=0,full=0;
 for(unsigned phase=0;phase<6;phase++)for(unsigned divphase=0;divphase<3;divphase++)
 for(unsigned stop=0;stop<=8;stop++){
  Vhdmi_reset_probe m;
  m.ref_clk=m.phy_clk=m.div3_clk=m.user_clk=m.mem_lock=0;
  m.serial_clk=m.pixel_clk=m.locked=0;
  m.eval();
  auto require=[&](bool ok,const char *reason){
   if(!ok){std::cerr<<reason<<" phase="<<phase<<" divphase="<<divphase
      <<" stop="<<stop<<" sample="<<samples<<"\n";std::exit(1);}
  };
  unsigned ref_count=0,init_edges=0,user_edges=0;
  bool qualified=false,released=false;
  for(unsigned t=0;t<6500;t++){
   // A partial lock streak must never qualify. The final lock transition
   // occurs after power-on reset. Delay D3 in one case to test a dead clock.
   m.mem_lock=(t>=1620&&t<2220)||t>=2340;
   bool ref=(t+phase)%6<3;
   bool div=(t+6-(1+2*divphase))%6<3;
   if(stop==8&&t<4021+2*divphase)div=false;
   bool user=(t%4)<2;
   bool rr=ref&&!m.ref_clk,dr=div&&!m.div3_clk,ur=user&&!m.user_clk;
   if(ur&&released)++user_edges;
   if(dr&&qualified)++init_edges;
   if(rr&&t>=2340)++ref_count;
   qualified=ref_count>=258; // two lock samples and 256 good edges
   released=init_edges>=3;
   m.ref_clk=ref;m.phy_clk=(t%2)==0;m.div3_clk=div;m.user_clk=user;
   m.eval();++samples;
   require(m.ip_init==div&&m.ip_phy==m.phy_clk,"PLL output mix-up");
   require(m.ref_ok==qualified&&!m.failed,"lock qualification");
   require(m.ip_released==released,"IP release edge");
   require(m.user_reset==(user_edges<4),"user reset edge");
   if(qualified && ((stop<3&&init_edges==stop) ||
        (stop>=3&&released&&user_edges==stop-3)))break;
  }
  require(qualified&&init_edges>=((stop<3)?stop:3)&&
          (stop<3||user_edges==stop-3),"startup phase missing");
  if(!m.user_reset)++full;
  // Freeze both PLL outputs and the user clock at their existing levels.
  // Three board-clock rises must latch loss even without a single PLL edge.
  m.mem_lock=0;
  for(int n=0;n<3;n++){
   m.ref_clk=0;m.eval();m.ref_clk=1;m.eval();
  }
  require(m.failed&&!m.ref_ok&&!m.ip_released&&m.user_reset,"stopped-clock assertion");
  m.mem_lock=1;
  for(int t=0;t<1800;t++){
   m.ref_clk=t%6<3;m.phy_clk=t%2==0;m.div3_clk=(t+5)%6<3;m.user_clk=t%4<2;
   m.eval();++samples;
   require(m.failed&&!m.ref_ok&&!m.ip_released&&m.user_reset,"sticky fault cleared");
  }
  m.final();++runs;
 }
 std::cout<<"PASS PSRAM reset wrapper, "<<runs<<" scenarios, "<<full
          <<" completed releases before loss, "<<samples<<" samples, stopped clocks and sticky relock\n";
}
