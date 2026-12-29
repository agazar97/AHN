// Studio 2.3.2 F300-F3FF timer and interrupt register contract.
// The 27 MHz fabric provides an exact 1 MHz timer timebase. CPU stalls do not
// stop peripherals; all four sources are level requests until STATUS W1C.
module timer_pic_reference_f060(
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
 reg [31:0] millis,ms_snapshot;
 reg ms_latched;
 reg [7:0] ctrl[0:3],prescale[0:3];
 reg [15:0] staged[0:3],reload[0:3],count[0:3],snapshot[0:3];
 reg [13:0] phase[0:3];
 reg [13:0] active_div[0:3];
 reg latched[0:3],expired[0:3];
 reg [7:0] mask;
 wire [7:0] raw={3'b0,(expired[3]&&ctrl[3][2]),
  (expired[2]&&ctrl[2][2]),(expired[1]&&ctrl[1][2]),
  (expired[0]&&ctrl[0][2]),vdp_irq};
 wire [7:0] active=raw&mask;
 reg [7:0] raw_snapshot,active_snapshot;
 reg raw_latched,active_latched;
 assign irq=|active;
 function [13:0] divisor(input [7:0] n);
  case(n)
   1:divisor=14'd10;2:divisor=14'd100;
   3:divisor=14'd1000;4:divisor=14'd10000;
   default:divisor=14'd1;
  endcase
 endfunction
 wire [1:0] selected=addr[5:4];
 wire [3:0] regno=addr[3:0];
 wire [15:0] read_count=latched[selected]?snapshot[selected]:count[selected];
 always @* begin
  rdata=8'hff;
  if(!addr[7]&&!addr[6])begin
   case(regno)
    0:rdata=ctrl[selected];
    1:rdata=prescale[selected];
    2:rdata=staged[selected][7:0];
    3:rdata=staged[selected][15:8];
    4:rdata=count[selected][7:0];
    5:rdata=read_count[15:8];
    6:rdata={6'b0,ctrl[selected][0],expired[selected]};
    default:rdata=8'hff;
   endcase
  end else if(!addr[7]&&addr[7:2]==6'b010000)begin
   case(addr[1:0])
    0:rdata=millis[7:0];
    1:rdata=(ms_latched?ms_snapshot:millis)>>8;
    2:rdata=(ms_latched?ms_snapshot:millis)>>16;
    3:rdata=(ms_latched?ms_snapshot:millis)>>24;
   endcase
  end else if(addr[7])begin
   case(addr)
    8'h80:rdata=raw;
    8'h81:rdata=raw_latched?raw_snapshot>>8:8'h00;
    8'h82:rdata=mask;
    8'h83:rdata=0;
    8'h84:rdata=active;
    8'h85:rdata=active_latched?active_snapshot>>8:8'h00;
    8'h86:begin
     rdata=8'hff;
     if(active[7])rdata=7;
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
   mask<=0;raw_snapshot<=0;active_snapshot<=0;
   raw_latched<=0;active_latched<=0;
   for(i=0;i<4;i=i+1)begin
    ctrl[i]<=0;prescale[i]<=0;staged[i]<=0;reload[i]<=0;
    count[i]<=0;snapshot[i]<=0;latched[i]<=0;expired[i]<=0;
    phase[i]<=0;active_div[i]<=1;
   end
  end else begin
   if(us_tick)begin
    us_div<=0;
    if(ms_phase==10'd999)begin ms_phase<=0;millis<=millis+1'b1;end
    else ms_phase<=ms_phase+1'b1;
   end else us_div<=us_div+1'b1;
   for(i=0;i<4;i=i+1)begin
    if(us_tick&&ctrl[i][0])begin
     if(phase[i]==active_div[i]-1'b1)begin
      phase[i]<=0;
      if(count[i]==0)begin
       expired[i]<=1;
       if(ctrl[i][1])begin count[i]<=reload[i];active_div[i]<=divisor(prescale[i]);end
       else ctrl[i][0]<=0;
      end else count[i]<=count[i]-1'b1;
     end else phase[i]<=phase[i]+1'b1;
    end
   end
   if(read_capture)begin
    if(!addr[7]&&!addr[6])begin
     if(regno==4)begin snapshot[selected]<=count[selected];latched[selected]<=1;end
     if(regno==5)latched[selected]<=0;
    end else if(addr==8'h40)begin ms_snapshot<=millis;ms_latched<=1;end
    else if(addr==8'h43)ms_latched<=0;
    else if(addr==8'h80)begin raw_snapshot<=raw;raw_latched<=1;end
    else if(addr==8'h81)raw_latched<=0;
    else if(addr==8'h84)begin active_snapshot<=active;active_latched<=1;end
    else if(addr==8'h85)active_latched<=0;
   end
   if(write_commit)begin
    if(!addr[7]&&!addr[6])begin
     case(regno)
      0:begin
       ctrl[selected]<=wdata&8'h07;
       if(!ctrl[selected][0]&&wdata[0])begin
        count[selected]<=reload[selected];active_div[selected]<=divisor(prescale[selected]);phase[selected]<=0;
       end
      end
      1:prescale[selected]<=wdata<=4?wdata:0;
      2:staged[selected][7:0]<=wdata;
      3:begin staged[selected][15:8]<=wdata;reload[selected]<={wdata,staged[selected][7:0]};end
      6:if(wdata[0])expired[selected]<=0;
      7:if(wdata[1])ctrl[selected][0]<=0;
       else if(wdata[0])begin
        ctrl[selected][0]<=1;count[selected]<=reload[selected];
        active_div[selected]<=divisor(prescale[selected]);phase[selected]<=0;
       end
     endcase
    end else begin
     if(addr==8'h82)mask<=wdata;
    end
   end
  end
 end
endmodule
