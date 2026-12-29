// F06.1.0: compact timer state and down-counting prescale phase.
// Studio 2.3.2 F300-F3FF timer and interrupt register contract.
// The 27 MHz fabric provides an exact 1 MHz timer timebase. CPU stalls do not
// stop peripherals; all four sources are level requests until STATUS W1C.
module timer_pic_reference_f0613(
 input wire clk,rst,
 input wire [7:0] addr,
 input wire [7:0] wdata,
 input wire read_capture,write_commit,
 input wire vdp_irq,
 output wire irq,
 output reg [7:0] rdata
);
 reg [4:0] us_div;
 wire us_tick=(us_div==5'd26);
 reg [9:0] ms_phase;
 reg [31:0] millis;
 reg [23:0] ms_snapshot;
 reg ms_latched;
 reg [2:0] ctrl[0:3],prescale[0:3];
 reg [7:0] staged_low[0:3],snapshot_high[0:3];
 reg [15:0] reload[0:3],count[0:3];
 // phase_left = active period - 1 - old elapsed phase.
 reg [13:0] phase_left[0:3];
 reg [2:0] active_prescale[0:3];
 reg latched[0:3],expired[0:3];
 reg [7:0] mask;
 wire [7:0] raw={3'b0,(expired[3]&&ctrl[3][2]),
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
 wire [13:0] start_phase=period_minus_one(prescale[selected]);
 wire [7:0] read_high=latched[selected]?snapshot_high[selected]:count[selected][15:8];
 wire [23:0] read_ms_high=ms_latched?ms_snapshot:millis[31:8];
 always @* begin
  rdata=8'hff;
  if(!addr[7]&&!addr[6])begin
   case(regno)
    0:rdata={5'b0,ctrl[selected]};
    1:rdata={5'b0,prescale[selected]};
    2:rdata=staged_low[selected];
    3:rdata=reload[selected][15:8];
    4:rdata=count[selected][7:0];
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
   mask<=0;
   for(i=0;i<4;i=i+1)begin
    ctrl[i]<=0;prescale[i]<=0;staged_low[i]<=0;reload[i]<=0;
    count[i]<=0;snapshot_high[i]<=0;latched[i]<=0;expired[i]<=0;
    phase_left[i]<=0;active_prescale[i]<=0;
   end
  end else begin
   if(us_tick)begin
    us_div<=0;
    if(ms_phase==10'd999)begin ms_phase<=0;millis<=millis+1'b1;end
    else ms_phase<=ms_phase+1'b1;
   end else us_div<=us_div+1'b1;
   for(i=0;i<4;i=i+1)begin
    if(us_tick&&ctrl[i][0])begin
     if(phase_left[i]==14'd0)begin
      // Select the reload code before decoding the constant period.
      phase_left[i]<=period_minus_one((count[i]==0 && ctrl[i][1])?prescale[i]:active_prescale[i]);
      if(count[i]==0)begin
       expired[i]<=1;
       if(ctrl[i][1])begin
        count[i]<=reload[i];active_prescale[i]<=prescale[i];
       end
       else ctrl[i][0]<=0;
      end else count[i]<=count[i]-1'b1;
     end else phase_left[i]<=phase_left[i]-1'b1;
    end
   end
   if(read_capture)begin
    if(!addr[7]&&!addr[6])begin
     if(regno==4)begin snapshot_high[selected]<=count[selected][15:8];latched[selected]<=1;end
     if(regno==5)latched[selected]<=0;
    end else if(addr==8'h40)begin ms_snapshot<=millis[31:8];ms_latched<=1;end
    else if(addr==8'h43)ms_latched<=0;
   end
   if(write_commit)begin
    if(!addr[7]&&!addr[6])begin
     case(regno)
      0:begin
       ctrl[selected]<=wdata[2:0];
       if(!ctrl[selected][0]&&wdata[0])begin
        count[selected]<=reload[selected];active_prescale[selected]<=prescale[selected];phase_left[selected]<=start_phase;
       end
      end
      1:begin
       if (wdata <= 8'd4) prescale[selected] <= wdata[2:0];
       else prescale[selected] <= 3'd0;
      end
      2:staged_low[selected]<=wdata;
      3:reload[selected]<={wdata,staged_low[selected]};
      6:if(wdata[0])expired[selected]<=0;
      7:if(wdata[1])ctrl[selected][0]<=0;
       else if(wdata[0])begin
        ctrl[selected][0]<=1;count[selected]<=reload[selected];
        active_prescale[selected]<=prescale[selected];phase_left[selected]<=start_phase;
       end
     endcase
    end else begin
     if(addr==8'h82)mask<=wdata;
    end
   end
  end
 end
endmodule
