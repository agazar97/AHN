#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <cassert>
#include "cpu_dsp0976.h"
Old old_alu;
New dut;
Addr addr;
uint64_t alu_count=0,addr_count=0;
void test_alu(unsigned op,unsigned x,unsigned y,unsigned f,
              unsigned rel,unsigned delta,unsigned sp,unsigned step) {
 old_alu.op=dut.op=op;old_alu.x=dut.x=x;old_alu.y=dut.y=y;
 old_alu.flags_in=dut.flags_in=f;
 dut.relative_base=rel;dut.delta=delta;dut.sp=sp;dut.stack_delta=step;
 old_alu.eval();dut.eval();
 if(old_alu.result!=dut.result||old_alu.flags_out!=dut.flags_out||
    old_alu.word_op!=dut.word_op||old_alu.write_result!=dut.write_result||
    dut.relative_address!=((rel+delta)&65535)||dut.stack_step!=((sp+step)&65535)) {
  std::cerr<<"FAIL ALU/relative/stack op="<<op<<" x="<<x<<" y="<<y<<" flags="<<f<<"\n";std::exit(1);
 }
 ++alu_count;
}
void test_addr(unsigned pc,unsigned a,unsigned hi,unsigned lo) {
 addr.pc=pc;addr.address=a;addr.mem_hi=hi;addr.lo=lo;addr.eval();
 assert(addr.next_pc==((pc+1)&65535));
 assert(addr.bus_address==((a+hi)&65535));
 assert(addr.int_vector==6+2*lo);
 ++addr_count;
}
int main(){
 std::mt19937 rng(0x0976);
 for(unsigned op=0;op<256;op++)for(unsigned x=0;x<256;x++)for(unsigned y=0;y<256;y++)
  for(unsigned f:{0u,2u,16u,18u})test_alu(op,x|0xa500,y|0x5a00,f,65535,65535,65535,65535);
 std::cout<<"PASS exhaustive opcode/byte pairs with C and I, max outer lane carry: "<<alu_count<<" vectors\n";
 uint64_t before=alu_count;
 for(unsigned op=0x40;op<=0x46;op++)for(unsigned x=0;x<65536;x++)
  for(unsigned y:{0u,1u,0x7fu,0x80u,0xffu,0x100u,0x7fffu,0x8000u,0xfffeu,0xffffu})
   for(unsigned f:{0u,2u,16u,18u})test_alu(op,x,y,f,65535,65535,65535,65535);
 std::cout<<"PASS full 16-bit X domain with ten corner Y patterns: "<<alu_count-before<<" vectors\n";
 before=alu_count;
 for(unsigned rel=0;rel<65536;rel++)for(unsigned lo=0;lo<256;lo++){
  unsigned delta=lo|((lo&128)?0xff00u:0);
  test_alu(0x41,65535,65535,2,rel,delta,rel,(lo&1)?65535:1);
 }
 std::cout<<"PASS exhaustive signed 8-bit displacement at every address and both stack directions: "<<alu_count-before<<" vectors\n";
 before=alu_count;
 for(unsigned i=0;i<2000000;i++)test_alu(rng()&255,rng()&65535,rng()&65535,rng()&31,rng()&65535,rng()&65535,rng()&65535,rng()&65535);
 std::cout<<"PASS randomized all ALU/relative/stack lanes: "<<alu_count-before<<" vectors\n";
 for(unsigned a=0;a<65536;a++)for(unsigned hi=0;hi<2;hi++)test_addr(a,65535,hi,a&255);
 for(unsigned a=0;a<65536;a++)for(unsigned hi=0;hi<2;hi++)test_addr(65535,a,hi,a&255);
 for(unsigned v=0;v<256;v++)test_addr(65535,65535,1,v);
 before=addr_count;
 std::cout<<"PASS full PC, word address increment and interrupt-vector domains: "<<before<<" vectors\n";
 for(unsigned i=0;i<2000000;i++)test_addr(rng()&65535,rng()&65535,rng()&1,rng()&255);
 std::cout<<"PASS randomized address lanes: "<<addr_count-before<<" vectors\n";
 std::cout<<"TOTAL "<<alu_count<<" ALU/relative/stack vectors; "<<addr_count<<" address vectors; "
          <<6*alu_count+3*addr_count<<" individual result comparisons\n";
}
