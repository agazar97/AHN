// F06.1.4: parallel expiration and deferred single-port timer writeback.
// Studio 2.3.2 F300-F3FF timer and interrupt register contract.
// The 27 MHz fabric provides an exact 1 MHz timer timebase. CPU stalls do not
// stop peripherals; all four sources are level requests until STATUS W1C.
module timer_pic_reference_f0976(
 input wire clk,rst,
 input wire [7:0] addr,
 input wire [7:0] wdata,
 input wire read_capture,write_commit,write_window,
 input wire vdp_irq,sd_irq,input_irq,
 output wire ms_tick,
 output wire irq,
 output reg [7:0] rdata
);
 reg [4:0] us_div;
 wire us_tick=(us_div==5'd26);
 reg [9:0] ms_phase;
 assign ms_tick=us_tick && (ms_phase==10'd999);
 reg [31:0] millis;
 reg [23:0] ms_snapshot;
 reg ms_latched;
 reg [2:0] ctrl[0:3],prescale[0:3];
 reg [7:0] staged_low[0:3],snapshot_high[0:3];
 reg [15:0] reload[0:3];
 // Live words are initialized on first start. The valid mask makes a
 // synchronous reset independent of the contents of distributed RAM.
 reg [15:0] live_count[0:3];
 reg [13:0] live_phase[0:3];
 reg [2:0] live_scale[0:3];
 reg [3:0] valid_word,phase_zero,count_zero,pending,auto_load;
 reg latched[0:3],expired[0:3];
 reg [7:0] mask;
 // Source 6 is storage. Input (5) and GPIO (7) remain unconnected.
 wire [7:0] raw={1'b0,sd_irq,input_irq,(expired[3]&&ctrl[3][2]),
  (expired[2]&&ctrl[2][2]),(expired[1]&&ctrl[1][2]),
  (expired[0]&&ctrl[0][2]),vdp_irq};
 wire [7:0] active=raw&mask;
 assign irq=|active;
 // Reload value for the prescale downcounter, in microseconds minus one.
 function [13:0] period_minus_one(input [2:0] n);
  case(n)
   3'd1:period_minus_one=14'd9;
   3'd2:period_minus_one=14'd99;
   3'd3:period_minus_one=14'd999;
   3'd4:period_minus_one=14'd9999;
   default:period_minus_one=14'd0;
  endcase
 endfunction
 wire [1:0] selected=addr[5:4];
 wire [3:0] regno=addr[3:0];
 wire timer_write=write_commit && (addr[7:6]==0);
 wire restart=timer_write && ((regno==0 && !ctrl[selected][0] && wdata[0]) ||
                              (regno==7 && wdata[1:0]==2'b01));
 wire [3:0] running={ctrl[3][0],ctrl[2][0],ctrl[1][0],ctrl[0][0]};
 wire [3:0] periodic={ctrl[3][1],ctrl[2][1],ctrl[1][1],ctrl[0][1]};
 wire [3:0] expires=running & phase_zero & count_zero;
 // The MMU reserves the addressed row on a potential write slot.
 // Neither APU readiness nor CPU commit drives the RAM read address.
 // At a tick the selected row always advances first. Between ticks an
 // unused reservation can defer background work by one cycle. Slots
 // are 6/7 clocks apart, so three pending rows drain within four clocks.
 // Every write_commit must coincide with write_window.
 wire [1:0] head=pending[0]?2'd0:pending[1]?2'd1:pending[2]?2'd2:2'd3;
 wire [1:0] slot=(us_tick || write_window) ? selected : head;
 wire service=restart || (us_tick ? running[slot] : pending[slot]);
 wire [3:0] slot_mask=4'b0001 << slot;
 wire load_word=restart || (us_tick ? (expires[slot] && periodic[slot]) : auto_load[slot]);
 wire [2:0] next_scale=load_word ? prescale[slot] : live_scale[slot];
 wire [13:0] next_phase=(load_word || phase_zero[slot]) ?
                        period_minus_one(next_scale) : live_phase[slot]-14'd1;
 wire [15:0] next_count=load_word ? reload[slot] :
             live_count[slot] - {15'b0,phase_zero[slot] && !count_zero[slot]};
 // Compute flags alongside the decrementers. Valid scale codes 0..4
 // give a zero reload only for code 0. A nonzero phase reaches zero
 // exactly when its pre-decrement value was one.
 wire next_phase_zero=(load_word || phase_zero[slot]) ?
                      (next_scale==0) : (live_phase[slot]==14'd1);
 wire next_count_zero=load_word ? (reload[slot]==0) :
                      (count_zero[slot] || (phase_zero[slot] && live_count[slot]==16'd1));
 always @(posedge clk)begin
  if(service && !rst)begin
   live_count[slot]<=next_count;
   live_phase[slot]<=next_phase;
   live_scale[slot]<=next_scale;
  end
 end
 // Pending rows logically advanced on the tick. Bypass before writeback
 // for both live reads and low-byte snapshot capture. A periodic reload
 // uses the old reload value until the row is committed.
 wire [15:0] visible_count=!valid_word[selected] ? 16'd0 :
   (pending[selected] && auto_load[selected]) ? reload[selected] :
   live_count[selected]-{15'b0,pending[selected] && phase_zero[selected] && !count_zero[selected]};
 wire [7:0] read_high=latched[selected]?snapshot_high[selected]:visible_count[15:8];
 wire [23:0] read_ms_high=ms_latched?ms_snapshot:millis[31:8];
 always @* begin
  rdata=8'hff;
  if(!addr[7]&&!addr[6])begin
   case(regno)
    0:rdata={5'b0,ctrl[selected]};
    1:rdata={5'b0,prescale[selected]};
    2:rdata=staged_low[selected];
    3:rdata=reload[selected][15:8];
    4:rdata=visible_count[7:0];
    5:rdata=read_high;
    6:rdata={6'b0,ctrl[selected][0],expired[selected]};
    default:rdata=8'hff;
   endcase
  end else if(!addr[7]&&addr[7:2]==6'b010000)begin
   case(addr[1:0])
    0:rdata=millis[7:0];
    1:rdata=read_ms_high[7:0];
    2:rdata=read_ms_high[15:8];
    3:rdata=read_ms_high[23:16];
   endcase
  end else if(addr[7])begin
   case(addr)
    8'h80:rdata=raw;
    8'h81:rdata=8'h00;
    8'h82:rdata=mask;
    8'h83:rdata=0;
    8'h84:rdata=active;
    8'h85:rdata=8'h00;
    8'h86:begin
     rdata=8'hff;
     if(active[6])rdata=6;
     if(active[5])rdata=5;
     if(active[4])rdata=4;
     if(active[3])rdata=3;
     if(active[2])rdata=2;
     if(active[1])rdata=1;
     if(active[0])rdata=0;
    end
   endcase
  end
 end
 integer i;
 always @(posedge clk)begin
  if(rst)begin
   us_div<=0;ms_phase<=0;millis<=0;ms_snapshot<=0;ms_latched<=0;
   mask<=0;pending<=0;auto_load<=0;valid_word<=0;phase_zero<=4'hf;count_zero<=4'hf;
   for(i=0;i<4;i=i+1)begin
    ctrl[i]<=0;prescale[i]<=0;staged_low[i]<=0;reload[i]<=0;
    snapshot_high[i]<=0;latched[i]<=0;expired[i]<=0;

   end
  end else begin
   if(us_tick)begin
    us_div<=0;
    if(ms_phase==10'd999)begin ms_phase<=0;millis<=millis+1'b1;end
    else ms_phase<=ms_phase+1'b1;
   end else us_div<=us_div+1'b1;
   if(service)begin
    valid_word[slot]<=1;
    phase_zero[slot]<=next_phase_zero;
    count_zero[slot]<=next_count_zero;
   end
   if(us_tick)begin
    pending<=running & ~slot_mask;
    auto_load<=expires & periodic;
    for(i=0;i<4;i=i+1)begin
     if(expires[i])begin
      expired[i]<=1;
      if(!ctrl[i][1])ctrl[i][0]<=0;
     end
    end
   end else if(service)pending<=pending & ~slot_mask;
   if(read_capture)begin
    if(!addr[7]&&!addr[6])begin
     if(regno==4)begin snapshot_high[selected]<=visible_count[15:8];latched[selected]<=1;end
     if(regno==5)latched[selected]<=0;
    end else if(addr==8'h40)begin ms_snapshot<=millis[31:8];ms_latched<=1;end
    else if(addr==8'h43)ms_latched<=0;
   end
   if(write_commit)begin
    if(!addr[7]&&!addr[6])begin
     case(regno)
      0:ctrl[selected]<=wdata[2:0];
      1:begin
       if (wdata <= 8'd4) prescale[selected] <= wdata[2:0];
       else prescale[selected] <= 3'd0;
      end
      2:staged_low[selected]<=wdata;
      3:reload[selected]<={wdata,staged_low[selected]};
      6:if(wdata[0])expired[selected]<=0;
      7:if(wdata[1])ctrl[selected][0]<=0;
       else if(wdata[0])ctrl[selected][0]<=1;
     endcase
    end else begin
     if(addr==8'h82)mask<=wdata;
    end
   end
  end
 end
endmodule
