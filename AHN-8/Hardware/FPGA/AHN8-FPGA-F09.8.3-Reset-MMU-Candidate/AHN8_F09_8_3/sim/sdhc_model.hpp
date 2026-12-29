#pragma once
#include <array>
#include <map>
#include <vector>
#include <cstdint>
#include <stdexcept>
#include <string>

// PIN-level peer. No access to internal controller state. One instance per INIT.
struct Card {
 enum Fault {Good,Absent,BadReset,Legacy,Voltage,Echo,Prefix,Forever,NotPowered,
             Standard,NoRail,NoToken,DataError,Structure,Length,EndBit,
             CrcHigh,CrcLow,NoOcr,NoCsd,OpError,SilentCsd,SilentEcho};
 enum ReadFault {Valid,Silent,Illegal,Address,Missing,ErrorToken,BadHigh,BadLow,Corrupt,Plain};
 ReadFault read_fault=Valid;
 uint32_t expected_lba=0;
 unsigned reads=0;
 Fault fault;
 unsigned size, idle, gap, token_gap;
 unsigned selects=0, bits=0, high=0, attempts=0, next=0, elapsed=0, edge=0;
 bool cs=true, sck=false, mosi=true;
 std::array<uint8_t,6> frame{};
 std::vector<uint8_t> reply;
 Card(Fault f=Good,unsigned c_size=0x3fff,unsigned waits=2,unsigned delay=1,unsigned token=3):
   fault(f),size(c_size),idle(waits),gap(delay),token_gap(token){}
 void test(bool ok,const char* why) const {
  if(!ok)throw std::runtime_error(std::string("SD model ")+why+" select "+std::to_string(selects)+" bit "+std::to_string(bits));
 }
 static uint8_t crc7(const uint8_t *p,unsigned n){
  unsigned c=0;
  while(n--){
   uint8_t x=*p++;
   for(int b=7;b>=0;--b){
    unsigned feedback=((x>>b)^(c>>6))&1;
    c=((c<<1)&127)^(feedback?9:0);
   }
  }
  return (c<<1)|1;
 }
 // Simulated media only. Decode writes from MOSI, including the wire CRC,
 // then service later CMD17 requests from the captured data.
 enum WriteFault {Ok,NoCRCMode,NoCmd,CmdError,GapTimeout,NoAck,CRCReject,WriteReject,
                  InvalidAck,StuckBusy,StatusSilent,StatusR1,StatusFail,StatusWP,Locked};
 WriteFault write_fault=Ok;
 unsigned protected_bits=0,write_count=0,crc_enables=0,status_count=0;
 unsigned ack_delay=0,busy_bytes=3,pre_busy=0,payload_at=0;
 bool capture=false;
 uint8_t host_byte=0;
 uint16_t host_crc=0;
 using Block=std::array<uint8_t,512>;
 Block collected{};
 std::map<uint32_t,Block> media;
 void write_response(uint32_t arg){
  ++write_count;
  test(arg==expected_lba && arg<(size+1)*1024,"CMD24 address");
  if(write_fault==NoCmd){reply.assign(16,255);next=17;return;}
  if(write_fault==CmdError){reply.push_back(8);next=17;return;}
  reply.push_back(0);
  if(write_fault==GapTimeout){reply.insert(reply.end(),8192,0);next=17;return;}
  reply.insert(reply.end(),pre_busy,0);
  reply.push_back(255);
  payload_at=reply.size();capture=true;host_crc=0;
  reply.insert(reply.end(),515,255); // FE, data and CRC
  if(write_fault==NoAck){reply.insert(reply.end(),16,255);next=17;return;}
  reply.insert(reply.end(),ack_delay,255);
  uint8_t tok=write_fault==CRCReject?0x0b:write_fault==WriteReject?0xed:
              write_fault==InvalidAck?0x03:0xe5;
  reply.push_back(tok);
  if(write_fault==StuckBusy){reply.insert(reply.end(),32768,0);next=17;return;}
  reply.insert(reply.end(),busy_bytes,0);
  reply.push_back(255);
  next=(tok==0xe5)?13:17;
 }
 void host_data(unsigned pos,bool bit){
  unsigned n=pos/8;
  if(!capture || n<payload_at || n>=payload_at+515){test(bit,"response dummy");return;}
  host_byte=(host_byte<<1)|bit;
  if((pos&7)!=7)return;
  n-=payload_at;
  if(n==0)test(host_byte==0xfe,"write start token");
  else if(n<=512){
   collected[n-1]=host_byte;
   host_crc^=uint16_t(host_byte)<<8;
   for(unsigned k=0;k<8;k++)host_crc=(host_crc<<1)^((host_crc&0x8000)?0x1021:0);
  }else if(n==513)test(host_byte==(host_crc>>8),"CMD24 CRC16 high");
  else test(host_byte==(host_crc&255),"CMD24 CRC16 low");
 }
 void csd(){
  if(fault==NoToken)return;
  reply.insert(reply.end(),token_gap,255);
  if(fault==DataError){reply.push_back(0x0b);return;}
  reply.push_back(0xfe);
  uint8_t d[16]={0x40,0x0e,0,0x32,0x5b,0x59,0,0,0,0,0x7f,0x80,0x0a,0x40,0,0};
  d[7]=(size>>16)&63;d[8]=size>>8;d[9]=size;
  if(fault==Structure)d[0]=0;
  if(fault==Length)d[5]=0x58;
  d[14]=protected_bits;
  d[15]=crc7(d,15);
  if(fault==EndBit)d[15]&=254;
  uint16_t crc=0;
  for(uint8_t v:d){
   reply.push_back(v);
   crc^=uint16_t(v)<<8;
   for(int i=0;i<8;i++)crc=(crc<<1)^((crc&0x8000)?0x1021:0);
  }
  reply.push_back((crc>>8)^(fault==CrcHigh));
  reply.push_back((crc&255)^(fault==CrcLow));
 }
 static uint8_t sector_byte(uint32_t lba,unsigned i,bool plain=false){
  if(lba==0 && !plain && i>=510)return i==510?0x55:0xaa;
  return (i*37+19+(i>>8)*47+lba*13+(lba>>8)*7+(lba>>16)*5+(lba>>24)*3)&255;
 }
 void read_sector(uint32_t arg){
  ++reads;
  test(arg==expected_lba && arg<(size+1)*1024,"CMD17 address");
  if(read_fault==Silent){reply.assign(16,255);return;}
  if(read_fault==Illegal){reply.push_back(4);return;}
  if(read_fault==Address){reply.push_back(0x20);return;}
  reply.push_back(0);
  if(read_fault==Missing){reply.insert(reply.end(),8192,255);return;}
  reply.insert(reply.end(),token_gap,255);
  if(read_fault==ErrorToken){reply.push_back(0x09);return;}
  reply.push_back(0xfe);
  uint16_t crc=0;
  for(unsigned i=0;i<512;i++){
   uint8_t v=media.count(arg)?media.at(arg)[i]:sector_byte(arg,i,read_fault==Plain);
   reply.push_back(v^(read_fault==Corrupt && i==237?0x20:0));
   crc^=uint16_t(v)<<8;
   for(int bit=0;bit<8;bit++)crc=(crc<<1)^((crc&0x8000)?0x1021:0);
  }
  reply.push_back((crc>>8)^(read_fault==BadHigh));
  reply.push_back((crc&255)^(read_fault==BadLow));
 }
 void respond(){
  test(frame[0]==(0x40|next),"wrong command order");
  uint32_t arg=0;
  for(int i=1;i<5;i++)arg=(arg<<8)|frame[i];
  test(arg==((next==17||next==24)?expected_lba:next==59?1U:next==8?0x1aaU:next==41?0x40000000U:0U),"argument");
  test(frame[5]==crc7(frame.data(),5),"CRC7");
  capture=false;reply.assign(gap,255);
  switch(next){
   case 0:
    if(fault!=Absent)reply.push_back(fault==BadReset?5:1);
    next=8;break;
   case 8:
    if(fault==Legacy)reply.push_back(5);
    else if(fault==SilentEcho)reply.assign(16,255);
    else reply.insert(reply.end(),{1,0,0,uint8_t(fault==Voltage?2:1),uint8_t(fault==Echo?0xab:0xaa)});
    next=55;break;
   case 55:reply.push_back(fault==Prefix?5:1);next=41;break;
   case 41:
    ++attempts;
    if(fault==OpError)reply.push_back(9);
    else if(fault==Forever||attempts<=idle){reply.push_back(1);next=55;}
    else {reply.push_back(0);next=58;}
    break;
   case 58:
    if(fault==NoOcr)reply.push_back(4);
    else reply.insert(reply.end(),{0,uint8_t(fault==Standard?0x80:fault==NotPowered?0x40:0xc0),
                      uint8_t(fault==NoRail?0x0f:0xff),0x80,0});
    next=9;break;
   case 9:
    if(fault==SilentCsd)reply.assign(16,255);
    else if(fault==NoCsd)reply.push_back(8);
    else {reply.push_back(0);csd();}
    next=99;break;
   case 17:read_sector(arg);break;
   case 59:
    ++crc_enables;
    if(write_fault==NoCRCMode){reply.push_back(4);next=17;}
    else {reply.push_back(0);next=24;}
    break;
   case 24:write_response(arg);break;
   case 13:
    ++status_count;
    if(write_fault==StatusSilent)reply.assign(16,255);
    else {
     reply.push_back(write_fault==StatusR1?8:0);
     reply.push_back(write_fault==StatusFail?4:write_fault==StatusWP?0x20:write_fault==Locked?1:0);
    }
    next=17;break;
   default:test(false,"unexpected command");
  }
 }
 template<class D> void tick(D &d){
  if(!d.sd_activity && !elapsed){
   test(d.sd_cs_n && !d.sd_sclk && d.sd_mosi,"unsolicited SPI");return;
  }
  ++elapsed;
  if(cs!=d.sd_cs_n){
   test(!sck&&!d.sd_sclk,"select with clock high");
   if(cs){
    if(next==99)next=17;
    test(high==(selects?8u:80u),"CS high clocks");
    high=bits=0;++selects;
   }else{
    unsigned expected=fault==Absent?16:fault==NoToken && next==99?gap+1+8192:reply.size();
    test(bits==48+expected*8,"short/long reply");
    // A card can finish programming even if its status response is lost.
    if(capture && (write_fault==Ok || write_fault==StatusSilent))
     media[expected_lba]=collected;
    d.sd_miso=1;
   }
  }
  cs=d.sd_cs_n;
  if(d.sd_sclk)test(d.sd_mosi==mosi,"unstable MOSI");
  if(sck!=d.sd_sclk){
   if(edge)test(elapsed-edge==35 || (d.sd_sclk&&elapsed-edge==37),"divider");
   edge=elapsed;
   if(d.sd_sclk){
    if(cs){test(d.sd_mosi,"dummy clock MOSI");++high;}
    else {
     if(bits<48)frame[bits/8]=(frame[bits/8]<<1)|d.sd_mosi;
     else host_data(bits-48,d.sd_mosi);
     if(++bits==48)respond();
    }
   }else if(!cs&&bits>=48){
    unsigned pos=bits-48;
    d.sd_miso=pos/8>=reply.size()?1:(reply[pos/8]>>(7-pos%8))&1;
   }
  }
  sck=d.sd_sclk;mosi=d.sd_mosi;
  if(!d.sd_activity){
   test(cs&&!sck&&mosi&&high==8,"trailer / bus idle");edge=0;
  }
  else if(next==17||next==59||next==24||next==13)test(d.sd_ready,"lost READY during sector command");
  else test(!d.sd_ready,"premature READY");
 }
};
