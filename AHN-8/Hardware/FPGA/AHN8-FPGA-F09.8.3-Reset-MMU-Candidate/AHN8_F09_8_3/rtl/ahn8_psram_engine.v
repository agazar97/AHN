// F.0.3.1 PSRAM user-side controller for dual-channel HS IP, burst length 16.
// 4 MiB/channel; each IP address counts 16-bit words. 4 x 32-bit beats per line.
// This is NOT a PHY. Uses documented cmd_en, wr_data/data_mask and rd_data_valid.
// Older IP with no cmd_rdy: tie ready to 1; newer IP: wire actual ready.
module ahn8_psram_engine #(
 parameter [18:0] LAST_LINE=19'h7FFFF, // full 8 MiB, simulation may reduce
 parameter integer GAP=20, // >= 14 user-clock periods for burst 16
 parameter integer READ_TIMEOUT=2048,
 // The integrated mailbox zeros non-read responses at its capture edge.
 // Standalone users retain the fully masked response port by default.
 parameter RAW_LINE=0
)(
 input wire clk,rst,lock_ok,
 input wire [1:0] ip_calib,ip_ready,ip_rd_valid,
 input wire [31:0] ip_rd0,ip_rd1,
 output wire [1:0] ip_cmd_en,
 output wire ip_write,
 output wire [20:0] ip_addr,
 output wire [31:0] ip_wdata,
 output reg [3:0] ip_mask,
 input wire req_valid,req_write,req_line,
 input wire [22:0] req_addr,
 input wire [7:0] req_wdata,
 output wire req_ready,
 output reg rsp_valid,
 output wire [127:0] rsp_data,
 output reg rsp_error,
 output reg initialized,
 output reg fault,
 output reg [3:0] fault_code,
 output reg [22:0] fault_addr,
 output reg [2:0] phase
);
 localparam [2:0] CALIB=0,FILL=1,CHECK_PATTERN=2,CLEAR=3,CHECK_ZERO=4,RUN=5;
 localparam [3:0] IDLE=0,ISSUE=1,WRITE_BEATS=2,WRITE_GAP=3,READ_BEATS=4,READ_GAP=5,FINISH=6,FAILED=7;
 reg [3:0] state;
 reg [18:0] line_index,op_line;
 reg [3:0] byte_offset;
 reg [7:0] byte_value;
 reg write_op;
 reg [1:0] beat;
 // Preserve legacy width for unusual parameter configurations.
 localparam integer AGE_WIDTH=(READ_TIMEOUT>=4 && READ_TIMEOUT<65536)
  ? $clog2(READ_TIMEOUT+1) : 16;
 reg [AGE_WIDTH-1:0] age;
 wire [31:0] age_compare={{(32-AGE_WIDTH){1'b0}},age};
 // One operation in flight. A miss invalidates the old tag before filling.
 // Only a completed read can publish the line. Writes preserve unrelated hits.
 (* keep="true" *) reg [127:0] line_data;
 reg publish_line;
 assign rsp_data = RAW_LINE ? line_data : (publish_line ? line_data : 128'b0);
 reg cache_valid;
 reg [18:0] cache_tag;
 wire channel=op_line[18];
 // Register the selected PHY return beat (data and both valid indicators
 // together). The PHY can return a beat each cycle; this is a full-throughput
 // pipeline, not a stall. Separate the PHY FIFO from the BIST compare/control.
 reg [31:0] rd_word;
 reg rd_valid,other_valid;
 always @(posedge clk)begin
  if(rst)begin rd_word<=0;rd_valid<=0;other_valid<=0;end
  else begin
   rd_word<=channel?ip_rd1:ip_rd0;
   rd_valid<=ip_rd_valid[channel];
   other_valid<=ip_rd_valid[!channel];
  end
 end
 wire device_ok=lock_ok && (&ip_calib);
 wire running=(phase==RUN);
 wire is_write_beat=(state==ISSUE||state==WRITE_BEATS)&&write_op;
 // address in 16-bit units, 16-byte alignment (8 halfwords).
 assign ip_addr={op_line[17:0],3'b000};
 assign ip_write=write_op;
 assign ip_cmd_en=(state==ISSUE&&device_ok&&ip_ready[channel]&&!fault)?(channel?2'b10:2'b01):2'b00;
 function [31:0] pattern;
  input [18:0] l;input [1:0] b;
  begin pattern=32'hA53C69D2 ^ {9'b000000000,l,b,2'b00};end
 endfunction
 assign ip_wdata=running?{4{byte_value}}:phase==FILL?pattern(op_line,beat):32'h00000000;
 always @* begin
  ip_mask=4'hF;
  if(is_write_beat)begin
   if(!running)ip_mask=0;
   else if(beat==byte_offset[3:2])ip_mask=~(4'b0001<<byte_offset[1:0]);
  end
 end
 assign req_ready=(state==IDLE&&running&&initialized&&device_ok&&!fault);
 task fail;
  input [3:0] code;
  begin
   fault<=1;fault_code<=code;fault_addr<={op_line,beat,2'b00};state<=FAILED;
   initialized<=0;cache_valid<=0;
   // If a guest request was accepted, notify it exactly once.
   if(running && state!=IDLE)begin rsp_valid<=1;rsp_error<=1;publish_line<=0;end
  end
 endtask
 always @(posedge clk)begin
  if(rst)begin
   state<=IDLE;phase<=CALIB;line_index<=0;op_line<=0;byte_offset<=0;byte_value<=0;
   write_op<=0;beat<=0;age<=0;
   cache_valid<=0;cache_tag<=0;initialized<=0;fault<=0;fault_code<=0;fault_addr<=0;
   rsp_valid<=0;rsp_error<=0;publish_line<=0;
  end else begin
   rsp_valid<=0;rsp_error<=0;publish_line<=0;
   if(state!=FAILED && phase!=CALIB && !device_ok)fail(4'd1);
   else if(state!=FAILED && phase!=CALIB && (other_valid || (rd_valid&&state!=READ_BEATS)))fail(4'd2);
   else case(state)
    IDLE:begin
     age<=0;beat<=0;
     if(phase==CALIB)begin
      if(device_ok)begin phase<=FILL;line_index<=0;end
     end else if(!running)begin
      op_line<=line_index;write_op<=phase==FILL||phase==CLEAR;state<=ISSUE;
     end else if(req_valid&&req_ready)begin
      op_line<=req_addr[22:4];byte_offset<=req_addr[3:0];byte_value<=req_wdata;write_op<=req_write;
      if(req_line&&(req_write||req_addr[3:0]!=0))begin
       // Malformed command, no physical request.
       rsp_error<=1;rsp_valid<=1;publish_line<=0;
      end else if(!req_write&&cache_valid&&cache_tag==req_addr[22:4])begin
       publish_line<=1;rsp_valid<=1;
      end else begin
       if(!req_write || cache_tag==req_addr[22:4])cache_valid<=0;
       state<=ISSUE;
      end
     end
    end
    ISSUE:begin
     if(ip_cmd_en!=0)begin
      age<=0;
      if(write_op)begin beat<=1;state<=WRITE_BEATS;end
      else begin beat<=0;state<=READ_BEATS;end
     end else if(age_compare>=READ_TIMEOUT-1)fail(4'd3);
     else age<=age+1'b1;
    end
    WRITE_BEATS:begin
     age<=age+1'b1;
     if(beat==3)state<=WRITE_GAP;else beat<=beat+1'b1;
    end
    WRITE_GAP:begin
     if(age_compare>=GAP-1&&ip_ready[channel])state<=FINISH;
     else if(age_compare>=READ_TIMEOUT-1)fail(4'd3);
     else age<=age+1'b1;
    end
    READ_BEATS:begin
     age<=age+1'b1;
     if(age_compare>=READ_TIMEOUT-1)fail(4'd4);
     else if(rd_valid)begin
      // Guest capture is independent of the BIST comparator. Do not feed
      // the 32-bit comparison tree into 128 line-buffer clock enables.
      if(running)case(beat)
       0:line_data[31:0]<=rd_word;
       1:line_data[63:32]<=rd_word;
       2:line_data[95:64]<=rd_word;
       3:line_data[127:96]<=rd_word;
      endcase
      if(phase==CHECK_PATTERN&&rd_word!=pattern(op_line,beat))fail(4'd5);
      else if(phase==CHECK_ZERO&&rd_word!=0)fail(4'd6);
      else begin
       if(beat==3)state<=READ_GAP;else beat<=beat+1'b1;
      end
     end
    end
    READ_GAP:begin
     if(age_compare>=GAP-1&&ip_ready[channel])state<=FINISH;
     else if(age_compare>=READ_TIMEOUT-1)fail(4'd3);
     else age<=age+1'b1;
    end
    FINISH:begin
     state<=IDLE;
     if(running)begin
      if(!write_op)begin cache_valid<=1;cache_tag<=op_line;end
      publish_line<=!write_op;rsp_valid<=1;
     end else if(line_index==LAST_LINE)begin
      line_index<=0;
      if(phase==CHECK_ZERO)begin phase<=RUN;initialized<=1;end
      else phase<=phase+1'b1;
     end else line_index<=line_index+1'b1;
    end
    FAILED:begin initialized<=0;end
    default:fail(4'd7);
   endcase
  end
 end
endmodule
