#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <cassert>
#include "cpu_dsp0977a.h"
Old old_alu;
New dut;
OldAddr old_addr;
NewAddr addr;
uint64_t tests=0;
void test(unsigned op,unsigned x,unsigned y,unsigned f,
          unsigned rel,unsigned delta,unsigned sp,unsigned step,
          unsigned pc,unsigned a,unsigned hi,unsigned lo) {
 old_alu.op=dut.op=op;old_alu.x=dut.x=x;old_alu.y=dut.y=y;
 old_alu.flags_in=dut.flags_in=f;
 old_alu.relative_base=dut.relative_base=rel;old_alu.delta=dut.delta=delta;
 old_alu.sp=addr.sp=sp;old_alu.stack_delta=addr.stack_delta=step;
 old_addr.pc=addr.pc=pc;old_addr.address=addr.address=a;old_addr.mem_hi=addr.mem_hi=hi;
 old_addr.lo=dut.lo=lo;
 old_alu.eval();dut.eval();old_addr.eval();addr.eval();
 assert(old_alu.result==dut.result && old_alu.flags_out==dut.flags_out);
 assert(old_alu.word_op==dut.word_op && old_alu.write_result==dut.write_result);
 assert(old_alu.relative_address==dut.relative_address && dut.relative_address==((rel+delta)&65535));
 assert(old_alu.stack_step==addr.stack_step && addr.stack_step==((sp+step)&65535));
 assert(old_addr.next_pc==addr.next_pc && addr.next_pc==((pc+1)&65535));
 assert(old_addr.bus_address==addr.bus_address && addr.bus_address==((a+hi)&65535));
 assert(old_addr.int_vector==dut.int_vector && dut.int_vector==6+2*lo);
 ++tests;
}
int main(){
 std::mt19937 rng(0x0977a);
 for(unsigned op=0;op<256;op++)for(unsigned x=0;x<256;x++)for(unsigned y=0;y<256;y++)
  for(unsigned f:{0u,2u,16u,18u})test(op,x|0xa500,y|0x5a00,f,65535,65535,65535,65535,65535,65535,1,y);
 std::cout<<"PASS exhaustive opcode/byte pairs with C and I and max outer lane carry: "<<tests<<" vectors\n";
 uint64_t before=tests;
 for(unsigned op=0x40;op<=0x46;op++)for(unsigned x=0;x<65536;x++)
  for(unsigned y:{0u,1u,0x7fu,0x80u,0xffu,0x100u,0x7fffu,0x8000u,0xfffeu,0xffffu})
   for(unsigned f:{0u,2u,16u,18u})test(op,x,y,f,65535,65535,65535,65535,65535,65535,1,x&255);
 std::cout<<"PASS word arithmetic boundary patterns: "<<tests-before<<" vectors\n";
 before=tests;
 for(unsigned rel=0;rel<65536;rel++)for(unsigned lo=0;lo<256;lo++){
  unsigned delta=lo|((lo&128)?0xff00u:0);
  test(0x41,65535,65535,2,rel,delta,rel,(lo&1)?65535:1,rel,rel,lo&1,lo);
 }
 std::cout<<"PASS every signed displacement, both stack directions, all PC/address values and INT vectors: "<<tests-before<<" vectors\n";
 before=tests;
 for(unsigned i=0;i<2000000;i++)test(rng()&255,rng()&65535,rng()&65535,rng()&31,rng()&65535,rng()&65535,rng()&65535,rng()&65535,rng()&65535,rng()&65535,rng()&1,rng()&255);
 std::cout<<"PASS randomized all lanes: "<<tests-before<<" vectors\n";
 std::cout<<"TOTAL "<<tests<<" vectors; "<<9*tests<<" old/new result comparisons; "<<5*tests<<" arithmetic oracle comparisons\n";
}
