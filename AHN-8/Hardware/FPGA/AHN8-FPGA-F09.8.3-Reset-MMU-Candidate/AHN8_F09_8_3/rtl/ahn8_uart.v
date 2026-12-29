// F09.8.0 independent 8N1 expansion UART, system-clocked, polled.
// No FIFO RAM or fabric clocks. One receive holding byte; no TX queue.
// Staged divisor: baud = clk/(16*divisor), range 1..65535.
module ahn8_uart(
 input wire clk,rst,
 input wire [2:0] addr,
 input wire [7:0] wdata,
 input wire write,commit,read_capture,
 output reg [7:0] rdata,
 input wire rx,
 output wire tx
);
 reg enabled;
 reg [15:0] divisor;
 reg [7:0] staged_low;
 // Independent synchronized receiver; wait for high after break/enable.
 (* ASYNC_REG="TRUE" *) reg rx_meta,rx_sync;
 reg [3:0] rx_state,tx_bits;
 reg [19:0] rx_count,tx_count;
 reg [9:0] tx_shift;
 reg [7:0] rx_shift,rx_data;
 reg rx_full,pop_capture;
 reg [2:0] error;
 wire tx_busy=tx_bits!=0;
 wire rx_start=enabled&&rx_state==1&&!rx_sync;
 wire config_busy=tx_busy||rx_state>=2||rx_start;
 wire wr=commit&&write;
 wire pop=commit&&!write&&addr==5&&pop_capture;
 wire rx_done=rx_state==11&&rx_count==1;
 wire rx_good=rx_done&&rx_sync;
 wire rx_overrun=rx_good&&rx_full&&!pop;
 wire rx_frame=rx_done&&!rx_sync;
 wire reject=wr&&(((addr==0||addr==2||addr==3)&&config_busy)||
                  (addr==4&&(!enabled||tx_busy)));
 wire send=wr&&addr==4&&enabled&&!tx_busy;
 wire [19:0] period={divisor,4'b0};
 wire [19:0] half_period={1'b0,divisor,3'b0};
 // Two independent 20-bit decrement lanes in a single ALU54D.
 // Guard bits consume carry; low lane cannot carry into upper lane.
 wire [53:0] dsp_a={13'b0,rx_count,1'b0,tx_count};
 wire [53:0] dsp_b={13'b0,20'hfffff,1'b0,20'hfffff};
 wire [53:0] dsp_y;
 ahn8_timer_dsp_add54 baud_math(.a(dsp_a),.b(dsp_b),.y(dsp_y));
 wire [19:0] tx_next=dsp_y[19:0];
 wire [19:0] rx_next=dsp_y[40:21];
 assign tx=tx_shift[0];
 always @* begin
  case(addr)
   0:rdata={7'b0,enabled};
   1:rdata={4'b0,(enabled&&!tx_busy),(error!=0),rx_full,tx_busy};
   2:rdata=staged_low;
   3:rdata=divisor[15:8];
   5:rdata=rx_full?rx_data:8'b0;
   6:rdata={7'b0,rx_full};
   7:rdata={5'b0,error};
   default:rdata=8'hff;
  endcase
 end
 always @(posedge clk)begin
  if(rst)begin
   enabled<=0;divisor<=16'd176;staged_low<=8'd176;
   rx_meta<=1;rx_sync<=1;rx_state<=0;rx_count<=0;
   tx_bits<=0;tx_count<=0;tx_shift<=10'h3ff;
   rx_shift<=0;rx_data<=0;rx_full<=0;pop_capture<=0;error<=0;
  end else begin
   rx_meta<=rx;rx_sync<=rx_meta;
   if(wr&&!config_busy)begin
    case(addr)
     0:enabled<=wdata[0];
     2:staged_low<=wdata;
     3:divisor<=((wdata==0)&&(staged_low==0))?16'd1:{wdata,staged_low};
     default:;
    endcase
   end
   // W1C sticky error bit; error events beat simultaneous clear.
   error<=((wr&&addr==1&&wdata[2])?3'b0:error)|
          {reject,rx_frame,rx_overrun};
   // Side effects only at architectural commit. An empty captured read
   // cannot consume a byte that arrives while its response is stalled.
   if(read_capture&&addr==5)pop_capture<=rx_full;
   if(pop)rx_full<=0;
   if(rx_good&&(!rx_full||pop))begin rx_full<=1;rx_data<=rx_shift;end
   if(send)begin
    tx_shift<={1'b1,wdata,1'b0};tx_bits<=10;tx_count<=period;
   end else if(tx_busy)begin
    if(tx_count==1)begin
     tx_shift<={1'b1,tx_shift[9:1]};
     tx_bits<=tx_bits-1'b1;tx_count<=period;
    end else tx_count<=tx_next;
   end
   if(!enabled)rx_state<=0;
   else if(rx_state==0)begin
    if(rx_sync)rx_state<=1;
   end else if(rx_state==1)begin
    if(!rx_sync)begin rx_state<=2;rx_count<=half_period;end
   end else if(rx_count==1)begin
    rx_count<=period;
    if(rx_state==2)begin
     if(rx_sync)rx_state<=1; // false start
     else rx_state<=3;
    end else if(rx_state==11)begin
     rx_state<=rx_sync?4'd1:4'd0; // break recovery
    end else begin
     rx_shift<={rx_sync,rx_shift[7:1]};
     rx_state<=rx_state+1'b1;
    end
   end else rx_count<=rx_next;
  end
 end
endmodule
