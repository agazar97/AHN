// AHN-8 F.0.2: hardwired ISA v1.0, single outstanding byte bus.
// Every accepted transfer and internal completion occurs on cpu_slot.
// nmi_edge, irq, debug_hold are synchronous to clk. req_valid fields held until commit.
module ahn8_cpu(
 input wire clk, rst, cpu_slot, nmi_edge, irq, debug_hold,
 output reg req_valid, req_write, req_fetch,
 output reg [15:0] req_addr,
 output reg [7:0] req_wdata,
 input wire rsp_ready, input wire [7:0] rsp_rdata,
 output wire commit,
 output reg event_valid,
 output reg [2:0] event_kind, // 0 retire,1 reset,2 NMI,3 IRQ,4 wait,5 fault,6 stopped
 output reg [15:0] event_start,
 output reg [31:0] event_raw,
 output reg [2:0] event_length,
 output reg [1:0] event_error, // 0 none,1 reserved,2 selector
 output reg [15:0] pc, sp,
 output reg [4:0] flags,
 output reg [1:0] mode, // 0 run,1 guest halt,2 illegal
 output wire [63:0] registers,
 output reg nmi_pending, nmi_active,
 output reg [31:0] nested_depth,
 output reg nested_overflow,
 output reg [63:0] retired,
 output wire boundary,
 input wire dbg_reg_prepare,dbg_reg_write, input wire [3:0] dbg_reg_index, input wire [15:0] dbg_reg_value
);
 // BEGIN GENERATED FORMATS
// Generated from frozen Studio v2.3.1 Opcode.cs and Decoder.Describe. Do not edit.
localparam [7:0] OP_NOP = 8'h00;
localparam [7:0] OP_HALT = 8'h01;
localparam [7:0] OP_EI = 8'h02;
localparam [7:0] OP_DI = 8'h03;
localparam [7:0] OP_RET = 8'h04;
localparam [7:0] OP_RETI = 8'h05;
localparam [7:0] OP_INT = 8'h06;
localparam [7:0] OP_MOV = 8'h10;
localparam [7:0] OP_LDI = 8'h11;
localparam [7:0] OP_MOV16 = 8'h12;
localparam [7:0] OP_LDI16 = 8'h13;
localparam [7:0] OP_XCHG = 8'h14;
localparam [7:0] OP_XCHG16 = 8'h15;
localparam [7:0] OP_LD = 8'h20;
localparam [7:0] OP_ST = 8'h21;
localparam [7:0] OP_LDX = 8'h22;
localparam [7:0] OP_STX = 8'h23;
localparam [7:0] OP_LD16 = 8'h24;
localparam [7:0] OP_ST16 = 8'h25;
localparam [7:0] OP_LDX16 = 8'h26;
localparam [7:0] OP_STX16 = 8'h27;
localparam [7:0] OP_LDXI = 8'h28;
localparam [7:0] OP_STXI = 8'h29;
localparam [7:0] OP_LDXI16 = 8'h2A;
localparam [7:0] OP_STXI16 = 8'h2B;
localparam [7:0] OP_ADD = 8'h30;
localparam [7:0] OP_ADC = 8'h31;
localparam [7:0] OP_SUB = 8'h32;
localparam [7:0] OP_SBC = 8'h33;
localparam [7:0] OP_INC = 8'h34;
localparam [7:0] OP_DEC = 8'h35;
localparam [7:0] OP_CMP = 8'h36;
localparam [7:0] OP_ADDI = 8'h37;
localparam [7:0] OP_SUBI = 8'h38;
localparam [7:0] OP_ADD16 = 8'h40;
localparam [7:0] OP_ADC16 = 8'h41;
localparam [7:0] OP_SUB16 = 8'h42;
localparam [7:0] OP_SBC16 = 8'h43;
localparam [7:0] OP_INC16 = 8'h44;
localparam [7:0] OP_DEC16 = 8'h45;
localparam [7:0] OP_CMP16 = 8'h46;
localparam [7:0] OP_AND = 8'h50;
localparam [7:0] OP_OR = 8'h51;
localparam [7:0] OP_XOR = 8'h52;
localparam [7:0] OP_NOT = 8'h53;
localparam [7:0] OP_ANDI = 8'h54;
localparam [7:0] OP_ORI = 8'h55;
localparam [7:0] OP_XORI = 8'h56;
localparam [7:0] OP_TEST = 8'h57;
localparam [7:0] OP_SHL = 8'h60;
localparam [7:0] OP_SHR = 8'h61;
localparam [7:0] OP_SAR = 8'h62;
localparam [7:0] OP_ROL = 8'h63;
localparam [7:0] OP_ROR = 8'h64;
localparam [7:0] OP_RCL = 8'h65;
localparam [7:0] OP_RCR = 8'h66;
localparam [7:0] OP_JMP = 8'h70;
localparam [7:0] OP_JR = 8'h71;
localparam [7:0] OP_BEQ = 8'h72;
localparam [7:0] OP_BNE = 8'h73;
localparam [7:0] OP_BCS = 8'h74;
localparam [7:0] OP_BCC = 8'h75;
localparam [7:0] OP_BMI = 8'h76;
localparam [7:0] OP_BPL = 8'h77;
localparam [7:0] OP_BVS = 8'h78;
localparam [7:0] OP_BVC = 8'h79;
localparam [7:0] OP_BGT = 8'h7A;
localparam [7:0] OP_BLT = 8'h7B;
localparam [7:0] OP_BGE = 8'h7C;
localparam [7:0] OP_BLE = 8'h7D;
localparam [7:0] OP_BHI = 8'h7E;
localparam [7:0] OP_BLS = 8'h7F;
localparam [7:0] OP_BHS = 8'h80;
localparam [7:0] OP_BLO = 8'h81;
localparam [7:0] OP_CALL = 8'h90;
localparam [7:0] OP_CALLR = 8'h91;
localparam [7:0] OP_PUSH = 8'h92;
localparam [7:0] OP_POP = 8'h93;
localparam [7:0] OP_PUSH16 = 8'h94;
localparam [7:0] OP_POP16 = 8'h95;
localparam [7:0] OP_SETSP = 8'hA0;
localparam [7:0] OP_ADJSP = 8'hA1;
localparam [7:0] OP_LDS = 8'hA2;
localparam [7:0] OP_STS = 8'hA3;
localparam [7:0] OP_LDS16 = 8'hA4;
localparam [7:0] OP_STS16 = 8'hA5;
function [11:0] opcode_format;
 input [7:0] code;
 begin
 case (code)
 OP_NOP: opcode_format = 12'h800;
 OP_HALT: opcode_format = 12'h800;
 OP_EI: opcode_format = 12'h800;
 OP_DI: opcode_format = 12'h800;
 OP_RET: opcode_format = 12'h800;
 OP_RETI: opcode_format = 12'h800;
 OP_INT: opcode_format = 12'h900;
 OP_MOV: opcode_format = 12'hC03;
 OP_LDI: opcode_format = 12'hD1F;
 OP_MOV16: opcode_format = 12'hC0F;
 OP_LDI16: opcode_format = 12'hE3F;
 OP_XCHG: opcode_format = 12'hC03;
 OP_XCHG16: opcode_format = 12'hC0F;
 OP_LD: opcode_format = 12'hE1F;
 OP_ST: opcode_format = 12'hE1F;
 OP_LDX: opcode_format = 12'hC07;
 OP_STX: opcode_format = 12'hC07;
 OP_LD16: opcode_format = 12'hE3F;
 OP_ST16: opcode_format = 12'hE3F;
 OP_LDX16: opcode_format = 12'hC0F;
 OP_STX16: opcode_format = 12'hC0F;
 OP_LDXI: opcode_format = 12'hD07;
 OP_STXI: opcode_format = 12'hD07;
 OP_LDXI16: opcode_format = 12'hD0F;
 OP_STXI16: opcode_format = 12'hD0F;
 OP_ADD: opcode_format = 12'hC03;
 OP_ADC: opcode_format = 12'hC03;
 OP_SUB: opcode_format = 12'hC03;
 OP_SBC: opcode_format = 12'hC03;
 OP_INC: opcode_format = 12'hC1F;
 OP_DEC: opcode_format = 12'hC1F;
 OP_CMP: opcode_format = 12'hC03;
 OP_ADDI: opcode_format = 12'hD1F;
 OP_SUBI: opcode_format = 12'hD1F;
 OP_ADD16: opcode_format = 12'hC0F;
 OP_ADC16: opcode_format = 12'hC0F;
 OP_SUB16: opcode_format = 12'hC0F;
 OP_SBC16: opcode_format = 12'hC0F;
 OP_INC16: opcode_format = 12'hC3F;
 OP_DEC16: opcode_format = 12'hC3F;
 OP_CMP16: opcode_format = 12'hC0F;
 OP_AND: opcode_format = 12'hC03;
 OP_OR: opcode_format = 12'hC03;
 OP_XOR: opcode_format = 12'hC03;
 OP_NOT: opcode_format = 12'hC1F;
 OP_ANDI: opcode_format = 12'hD1F;
 OP_ORI: opcode_format = 12'hD1F;
 OP_XORI: opcode_format = 12'hD1F;
 OP_TEST: opcode_format = 12'hC03;
 OP_SHL: opcode_format = 12'hC1F;
 OP_SHR: opcode_format = 12'hC1F;
 OP_SAR: opcode_format = 12'hC1F;
 OP_ROL: opcode_format = 12'hC1F;
 OP_ROR: opcode_format = 12'hC1F;
 OP_RCL: opcode_format = 12'hC1F;
 OP_RCR: opcode_format = 12'hC1F;
 OP_JMP: opcode_format = 12'hA00;
 OP_JR: opcode_format = 12'h900;
 OP_BEQ: opcode_format = 12'h900;
 OP_BNE: opcode_format = 12'h900;
 OP_BCS: opcode_format = 12'h900;
 OP_BCC: opcode_format = 12'h900;
 OP_BMI: opcode_format = 12'h900;
 OP_BPL: opcode_format = 12'h900;
 OP_BVS: opcode_format = 12'h900;
 OP_BVC: opcode_format = 12'h900;
 OP_BGT: opcode_format = 12'h900;
 OP_BLT: opcode_format = 12'h900;
 OP_BGE: opcode_format = 12'h900;
 OP_BLE: opcode_format = 12'h900;
 OP_BHI: opcode_format = 12'h900;
 OP_BLS: opcode_format = 12'h900;
 OP_BHS: opcode_format = 12'h900;
 OP_BLO: opcode_format = 12'h900;
 OP_CALL: opcode_format = 12'hA00;
 OP_CALLR: opcode_format = 12'h900;
 OP_PUSH: opcode_format = 12'hC1F;
 OP_POP: opcode_format = 12'hC1F;
 OP_PUSH16: opcode_format = 12'hC3F;
 OP_POP16: opcode_format = 12'hC3F;
 OP_SETSP: opcode_format = 12'hA00;
 OP_ADJSP: opcode_format = 12'h900;
 OP_LDS: opcode_format = 12'hD1F;
 OP_STS: opcode_format = 12'hD1F;
 OP_LDS16: opcode_format = 12'hD3F;
 OP_STS16: opcode_format = 12'hD3F;
 default: opcode_format = 12'h000;
 endcase
 end
endfunction
 // END GENERATED FORMATS
 localparam [4:0] BOUND=0,FETCH_OP=1,FETCH_SEL=2,FETCH_LO=3,FETCH_HI=4,
 EXEC=5,MEM_LO=6,MEM_HI=7,PUSH_SEQ=8,POP_SEQ=9,VEC_LO=10,VEC_HI=11,FINISH=12;
 localparam [2:0] F_PUSH8=0,F_PUSH16=1,F_CALL=2,F_ENTER=3,F_POP8=4,F_POP16=5,F_RET=6,F_RETI=7;
 (* fsm_encoding = "none" *) reg [4:0] state;
 reg [7:0] rf [0:7];
 reg [7:0] op, sel, lo, hi, tmp_lo, saved_status;
 reg [1:0] imm_count, seq;
 reg [7:0] sel_mask;
 // One outstanding operation. A call saves its target through PUSH_SEQ,
 // an interrupt saves its vector through PUSH_SEQ and VEC_HI, and a
 // memory operation holds its base through MEM_HI. These never overlap.
 reg [15:0] address, data16;
 reg [2:0] flow;
 reg mem_word, mem_write;
 wire [2:0] r=sel[7:5], s=sel[4:2];
 wire [1:0] p=sel[7:6], q=sel[5:4];
 wire [15:0] literal={hi,lo}, delta={{8{lo[7]}},lo};
 wire [11:0] fmt=opcode_format(rsp_rdata);
 wire z=flags[0], c=flags[1], n=flags[2], v=flags[3], intr=flags[4];
 assign registers={rf[7],rf[6],rf[5],rf[4],rf[3],rf[2],rf[1],rf[0]};
 assign commit=req_valid && rsp_ready && cpu_slot && !rst;
 assign boundary=(state==BOUND);
 // F05.2.2: shared pair-wide register read ports.
 // Destination byte and pair selectors overlap by construction (r[2:1] == p).
 wire [15:0] rd_dst_pair = {rf[{p,1'b1}],rf[{p,1'b0}]};
 wire [7:0] rd_dst_byte = r[0] ? rd_dst_pair[15:8] : rd_dst_pair[7:0];
 // The second read port selects the source pair, or the indexed address pair.
 // Byte indexing uses sel[4:3], identical to s[2:1]. Only word
 // operations need the alternate pair selector. Invalid opcodes never
 // reach EXEC because FETCH_OP checks the generated format table.
 wire rd_source_word=(op==OP_MOV16 || op==OP_XCHG16 || op[7:4]==4'h4 ||
                      op==OP_LDX16 || op==OP_STX16 || op==OP_LDXI16 || op==OP_STXI16);
 wire [1:0] rd_src_id=rd_source_word ? q : s[2:1];
 wire [15:0] rd_src_pair = {rf[{rd_src_id,1'b1}],rf[{rd_src_id,1'b0}]};
 wire [7:0] rd_src_byte = s[0] ? rd_src_pair[15:8] : rd_src_pair[7:0];
 task complete;
  begin
   event_valid<=1'b1;
   if(event_kind==0)retired<=retired+1'b1;
   state<=BOUND;
  end
 endtask
 task enter_interrupt;
  input [15:0] vec;
  input is_nmi;
  begin
   flow<=F_ENTER;seq<=0;data16<=pc;address<=vec;state<=PUSH_SEQ;
   if(is_nmi)begin nmi_active<=1;nmi_pending<=0;nested_depth<=0;end
   else if(nmi_active)begin
    if(&nested_depth)nested_overflow<=1;
    else nested_depth<=nested_depth+1'b1;
   end
  end
 endtask
 function branch_taken;
  input [7:0] code;
  input [4:0] f;
  reg zz,cc,nn,vv;
  begin
   zz=f[0];cc=f[1];nn=f[2];vv=f[3];
   case(code)
    OP_JR:branch_taken=1;
    OP_BEQ:branch_taken=zz;OP_BNE:branch_taken=!zz;
    OP_BCS,OP_BLO:branch_taken=cc;OP_BCC,OP_BHS:branch_taken=!cc;
    OP_BMI:branch_taken=nn;OP_BPL:branch_taken=!nn;
    OP_BVS:branch_taken=vv;OP_BVC:branch_taken=!vv;
    OP_BGT:branch_taken=!zz && nn==vv;OP_BLT:branch_taken=nn!=vv;
    OP_BGE:branch_taken=nn==vv;OP_BLE:branch_taken=zz || nn!=vv;
    OP_BHI:branch_taken=!cc && !zz;OP_BLS:branch_taken=cc || zz;
    default:branch_taken=0;
   endcase
  end
 endfunction

 // Shared ALU. The data bus will provide registered read responses in the SoC.
 wire alu_word=(op>=OP_ADD16 && op<=OP_CMP16);
 wire alu_immediate=(op==OP_ADDI || op==OP_SUBI || op==OP_ANDI || op==OP_ORI || op==OP_XORI);
 wire [15:0] alu_x=alu_word ? rd_dst_pair : {8'b0,rd_dst_byte};
 wire [15:0] alu_y=alu_word ? rd_src_pair : {8'b0,(alu_immediate ? lo : rd_src_byte)};
 wire [15:0] alu_result;
 wire [4:0] alu_flags;
 wire alu_write,alu_word_out;
 wire memory_op=((op>=OP_LD && op<=OP_STXI16)||(op>=OP_LDS && op<=OP_STS16));
 wire word_op=(op==OP_LD16 || op==OP_ST16 || op==OP_LDX16 || op==OP_STX16 ||
               op==OP_LDXI16 || op==OP_STXI16 || op==OP_LDS16 || op==OP_STS16);
 // Share signed displacement arithmetic across branches, CALLR,
 // ADJSP, stack-relative operations and indexed memory accesses.
 wire direct_mem=(op==OP_LD || op==OP_ST || op==OP_LD16 || op==OP_ST16);
 wire [15:0] relative_base=(op[7:4]==4'h2) ? rd_src_pair :
                          (op[7:4]==4'ha) ? sp : pc;
 wire [15:0] relative_address;
 wire [15:0] effective_address=direct_mem ? literal : relative_address;
 // Indexed forms without displacement use lo=0 from BOUND.
 wire [15:0] stack_delta={{15{state==PUSH_SEQ}},1'b1};
 wire [15:0] stack_step,int_vector;
 // F09.7.7a: exchange the independent INT-vector and stack-step lanes.
 // Keep the complex ALU/reg-file decode out of the request-address DSP.
 ahn8_alu_packed alu(.op(op),.x(alu_x),.y(alu_y),.flags_in(flags),
              .relative_base(relative_base),.delta(delta),.lo(lo),
              .relative_address(relative_address),.int_vector(int_vector),
              .result(alu_result),.flags_out(alu_flags),.word_op(alu_word_out),.write_result(alu_write));
 wire [15:0] next_pc,bus_address;
 ahn8_cpu_address_dsp addr_math(.pc(pc),.address(address),.mem_hi(state==MEM_HI),
              .sp(sp),.stack_delta(stack_delta),
              .next_pc(next_pc),.bus_address(bus_address),.stack_step(stack_step));

 // F06.1.6: select the two byte lanes once, then distribute the same
 // values across all four pairs. Keep an independent exchange return
 // port so cross-lane and same-pair swaps finish on the original edge.
 // Prepare a private micro-op in the existing operand registers, then
 // share the normal EXEC writeback without bus access or retirement.
 localparam [7:0] DEBUG_FLAGS=8'hff; // invalid guest opcode (format table)
 reg dbg_prepared;
 wire dbg_accept=dbg_reg_write&&dbg_prepared&&debug_hold&&state==BOUND;
 wire dbg_valid_index=!dbg_reg_index[3] ? !(|dbg_reg_value[15:8]) :
                      !dbg_reg_index[2]&&(!dbg_reg_index[1]||(!dbg_reg_index[0]&&!(|dbg_reg_value[15:5])));
 wire prepare=dbg_reg_prepare&&debug_hold&&state==BOUND&&dbg_valid_index;
 wire executing=state==EXEC||dbg_accept;
 wire exec_slot=(state==EXEC&&cpu_slot)||dbg_accept;
 wire is_alu=(op[7:4]>=4'h3 && op[7:4]<=4'h6);
 wire exchange_word=(op==OP_XCHG16);
 wire exchange=exec_slot && (op==OP_XCHG || exchange_word);
 wire move_group=(op[7:4]==4'h1);
 wire immediate_move=(op==OP_LDI || op==OP_LDI16);
 wire read_byte=commit && ((state==MEM_LO && !mem_word && !mem_write) ||
                          (state==POP_SEQ && flow==F_POP8));
 wire read_word=commit && ((state==MEM_HI && !mem_write) ||
                          (state==POP_SEQ && flow==F_POP16 && seq!=0));
 wire dest_write=read_byte || read_word || (exec_slot && (move_group || (is_alu && alu_write)));
 wire dest_word=read_word || (executing && (op==OP_MOV16 || op==OP_LDI16 ||
                                             exchange_word || alu_word_out));
 wire [7:0] move_low=immediate_move ? lo : (dest_word ? rd_src_pair[7:0] : rd_src_byte);
 wire [7:0] low_data=(!executing) ? (read_word ? tmp_lo : rsp_rdata) :
                     move_group ? move_low : alu_result[7:0];
 wire [7:0] high_data=(!executing) ? rsp_rdata :
                      move_group ? (immediate_move ? hi : rd_src_pair[15:8]) : alu_result[15:8];
 wire [7:0] odd_data=dest_word ? high_data : low_data;
 wire [7:0] swap_even=exchange_word ? rd_dst_pair[7:0] : rd_dst_byte;
 wire [7:0] swap_odd=exchange_word ? rd_dst_pair[15:8] : rd_dst_byte;
 wire [1:0] swap_pair=exchange_word ? q : s[2:1];
 always @* begin
  req_valid=0;req_write=0;req_addr=0;req_wdata=0;req_fetch=0;
  if(!rst)case(state)
   FETCH_OP,FETCH_SEL,FETCH_LO,FETCH_HI:begin req_valid=1;req_fetch=1;req_addr=pc;end
   MEM_LO,MEM_HI:begin
    req_valid=1;req_write=mem_write;req_addr=bus_address;
    req_wdata=state==MEM_HI ? data16[15:8]:data16[7:0];
   end
   PUSH_SEQ:begin
    req_valid=1;req_write=1;req_addr=stack_step;
    if(flow==F_PUSH8)req_wdata=data16[7:0];
    else if(seq==0)req_wdata=data16[15:8];
    else if(seq==1)req_wdata=data16[7:0];
    else req_wdata={3'b0,flags};
   end
   POP_SEQ:begin req_valid=1;req_addr=sp;end
   VEC_LO,VEC_HI:begin req_valid=1;req_addr={address[15:1],(state==VEC_HI)};end
   default:begin end
  endcase
 end
 integer i;
 always @(posedge clk) begin
  if(rst)begin
   dbg_prepared<=0;state<=VEC_LO;pc<=0;sp<=16'hE000;flags<=0;mode<=0;
   nmi_pending<=0;nmi_active<=0;nested_depth<=0;nested_overflow<=0;retired<=0;
   event_valid<=0;event_kind<=1;event_start<=0;event_raw<=0;event_length<=0;event_error<=0;
   op<=0;sel<=0;lo<=0;hi<=0;tmp_lo<=0;saved_status<=0;imm_count<=0;sel_mask<=0;
   seq<=0;address<=0;data16<=0;flow<=0;mem_word<=0;mem_write<=0;
   for(i=0;i<8;i=i+1)rf[i]<=0;
  end else begin
   for(i=0;i<4;i=i+1)begin
    if(exchange && swap_pair==i[1:0] && (exchange_word || !s[0]))rf[2*i]<=swap_even;
    else if(dest_write && p==i[1:0] && (dest_word || !r[0]))rf[2*i]<=low_data;
    if(exchange && swap_pair==i[1:0] && (exchange_word || s[0]))rf[2*i+1]<=swap_odd;
    else if(dest_write && p==i[1:0] && (dest_word || r[0]))rf[2*i+1]<=odd_data;
   end
   dbg_prepared<=prepare;
   if(prepare)begin
    op<=!dbg_reg_index[3]?OP_LDI:!dbg_reg_index[1]?(dbg_reg_index[0]?OP_SETSP:OP_JMP):DEBUG_FLAGS;
    sel[7:5]<=dbg_reg_index[2:0];
    lo<=dbg_reg_value[7:0];hi<=dbg_reg_value[15:8];
   end
   event_valid<=0;
   if(nmi_edge && mode!=2)nmi_pending<=1;
   case(dbg_accept?EXEC:state)
    BOUND:if(!debug_hold)begin
     if(mode==2)begin
      if(cpu_slot)begin event_kind<=6;event_start<=pc;event_raw<=0;event_length<=0;event_error<=0;event_valid<=1;end
     end else if((nmi_pending || nmi_edge) && !nmi_active)begin
      event_kind<=2;event_start<=pc;event_raw<=0;event_length<=0;event_error<=0;enter_interrupt(16'd2,1'b1);
     end else if(irq && intr)begin
      event_kind<=3;event_start<=pc;event_raw<=0;event_length<=0;event_error<=0;enter_interrupt(16'd4,1'b0);
     end else if(mode==1)begin
      if(cpu_slot)begin event_kind<=4;event_start<=pc;event_raw<=0;event_length<=0;event_error<=0;event_valid<=1;end
     end else begin
      event_kind<=0;event_start<=pc;event_raw<=0;event_length<=0;event_error<=0;
      sel<=0;lo<=0;hi<=0;state<=FETCH_OP;
     end
    end
    FETCH_OP:if(commit)begin
     pc<=next_pc;op<=rsp_rdata;event_raw<={24'b0,rsp_rdata};event_length<=1;
     imm_count<=fmt[9:8];sel_mask<=fmt[7:0];
     if(!fmt[11])begin mode<=2;event_kind<=5;event_error<=1;state<=FINISH;end
     else if(fmt[10])state<=FETCH_SEL;
     else if(fmt[9:8]!=0)state<=FETCH_LO;
     else state<=EXEC;
    end
    FETCH_SEL:if(commit)begin
     pc<=next_pc;sel<=rsp_rdata;event_raw[15:8]<=rsp_rdata;event_length<=2;
     if((rsp_rdata&sel_mask)!=0)begin mode<=2;event_kind<=5;event_error<=2;state<=FINISH;end
     else if(imm_count!=0)state<=FETCH_LO;
     else state<=EXEC;
    end
    FETCH_LO:if(commit)begin
     pc<=next_pc;lo<=rsp_rdata;
     if(event_length==1)event_raw[15:8]<=rsp_rdata;else event_raw[23:16]<=rsp_rdata;
     event_length<=event_length+1'b1;
     if(imm_count==2)state<=FETCH_HI;else state<=EXEC;
    end
    FETCH_HI:if(commit)begin
     pc<=next_pc;hi<=rsp_rdata;
     if(event_length==2)event_raw[23:16]<=rsp_rdata;else event_raw[31:24]<=rsp_rdata;
     event_length<=event_length+1'b1;state<=EXEC;
    end
    EXEC:begin
     // Bus-operation setup executes in fabric cycles between CPU commit slots.
     if(memory_op)begin
      address<=effective_address;mem_word<=word_op;mem_write<=op[0];
      data16<=word_op ? rd_dst_pair:{8'b0,rd_dst_byte};state<=MEM_LO;
     end else case(op)
      OP_CALL,OP_CALLR:begin flow<=F_CALL;seq<=0;data16<=pc;address<=op==OP_CALL ? literal : relative_address;state<=PUSH_SEQ;end
      OP_PUSH,OP_PUSH16:begin flow<=op==OP_PUSH ? F_PUSH8:F_PUSH16;seq<=0;data16<=op==OP_PUSH ? {8'b0,rd_dst_byte}:rd_dst_pair;state<=PUSH_SEQ;end
      OP_INT:enter_interrupt(int_vector,1'b0);
      OP_RET,OP_RETI,OP_POP,OP_POP16:begin
       case(op)
        OP_RET:flow<=F_RET;OP_RETI:flow<=F_RETI;OP_POP:flow<=F_POP8;default:flow<=F_POP16;
       endcase
       seq<=0;state<=POP_SEQ;
      end
      default:if(cpu_slot||dbg_accept)begin
       case(op)
        OP_HALT:mode<=1;OP_EI:flags[4]<=1;OP_DI:flags[4]<=0;
        OP_MOV,OP_LDI,OP_MOV16,OP_LDI16,OP_XCHG,OP_XCHG16:begin end
        DEBUG_FLAGS:if(dbg_accept)flags<=lo[4:0];
        OP_JMP:pc<=literal;OP_SETSP:sp<=literal;OP_ADJSP:sp<=relative_address;
        OP_ADD,OP_ADC,OP_SUB,OP_SBC,OP_INC,OP_DEC,OP_CMP,OP_ADDI,OP_SUBI,
        OP_ADD16,OP_ADC16,OP_SUB16,OP_SBC16,OP_INC16,OP_DEC16,OP_CMP16,
        OP_AND,OP_OR,OP_XOR,OP_NOT,OP_ANDI,OP_ORI,OP_XORI,OP_TEST,
        OP_SHL,OP_SHR,OP_SAR,OP_ROL,OP_ROR,OP_RCL,OP_RCR:begin
         flags<=alu_flags;
        end
        default:if(op>=OP_JR && op<=OP_BLO && branch_taken(op,flags))pc<=relative_address;
       endcase
       if(!dbg_accept)complete;
      end
     endcase
    end
    MEM_LO:if(commit)begin
     if(mem_word)begin tmp_lo<=rsp_rdata;state<=MEM_HI;end
     else begin state<=FINISH;end
    end
    MEM_HI:if(commit)begin state<=FINISH;end
    PUSH_SEQ:if(commit)begin
     sp<=stack_step;
     if(flow==F_PUSH8)state<=FINISH;
     else if(seq==0)seq<=1;
     else if(seq==1 && flow==F_ENTER)seq<=2;
     else if(flow==F_ENTER)begin flags[4]<=0;state<=VEC_LO;end
     else begin if(flow==F_CALL)pc<=address;state<=FINISH;end
    end
    POP_SEQ:if(commit)begin
     sp<=stack_step;
     if(flow==F_POP8)begin state<=FINISH;end
     else if(flow==F_RETI && seq==0)begin saved_status<=rsp_rdata;seq<=1;end
     else if((flow==F_RETI && seq==1)||(flow!=F_RETI && seq==0))begin tmp_lo<=rsp_rdata;seq<=seq+1'b1;end
     else begin
      if(flow!=F_POP16)pc<={rsp_rdata,tmp_lo};
      if(flow==F_RETI)begin flags<=saved_status[4:0];if(nested_depth!=0)nested_depth<=nested_depth-1'b1;else nmi_active<=0;end
      state<=FINISH;
     end
    end
    VEC_LO:if(commit)begin tmp_lo<=rsp_rdata;state<=VEC_HI;end
    VEC_HI:if(commit)begin pc<={rsp_rdata,tmp_lo};mode<=0;state<=FINISH;end
    FINISH:if(cpu_slot)complete;
    default:state<=BOUND;
   endcase
  end
 end
endmodule
