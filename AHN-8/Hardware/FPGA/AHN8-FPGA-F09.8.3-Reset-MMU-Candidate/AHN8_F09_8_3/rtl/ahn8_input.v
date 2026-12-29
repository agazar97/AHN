// AHN-8 F08.0.0. 27 MHz domain. UART0 1 Mbaud, 8N1.
// MMIO follows Studio 2.3.2 InputDevice. Only CRC-verified reports are visible.
module ahn8_input(
 input wire clk,rst,ms_tick,rx,
 output wire tx,irq,
 input wire [7:0] addr,wdata,
 input wire write,commit,read_capture,
 output reg [7:0] rdata
);
 function [7:0] crc8;
  input [7:0] c,d;
  integer i; reg [7:0] x;
  begin
   x=c^d;
   for(i=0;i<8;i=i+1)x={x[6:0],1'b0}^(x[7]?8'h07:8'h00);
   crc8=x;
  end
 endfunction

 // Check the middle of the start bit. Require an idle high after a break.
 (* ASYNC_REG="TRUE" *) reg rx_meta,rx_sync;
 reg [4:0] rx_div;
 reg [3:0] rx_bit;
 reg [7:0] data;
 wire stop_sample=(rx_bit==10)&&(rx_div==0);
 wire got=stop_sample&&rx_sync;
 always @(posedge clk)begin
  rx_meta<=rx;rx_sync<=rx_meta;
  if(rst)begin rx_bit<=0;rx_div<=0;rx_meta<=1;rx_sync<=1;end
  else if(rx_bit==0)begin
   if(!rx_sync)begin rx_div<=12;rx_bit<=1;end
  end else if(rx_bit==11)begin
   if(rx_sync)rx_bit<=0;
  end else if(rx_div!=0)rx_div<=rx_div-1'b1;
  else begin
   rx_div<=26;
   if(rx_bit==10)rx_bit<=rx_sync ? 0 : 11;
   else if(rx_bit==1&&rx_sync)rx_bit<=0;
   else begin rx_bit<=rx_bit+1'b1;data<={rx_sync,data[7:1]};end
  end
 end

 wire wr=commit&&write;
 wire send=wr&&addr==4;
 reg [2:0] ctl;
 reg connected,overflow,error;
 reg [1:0] pad_enable,changed;
 reg [1:0] poll;
 reg [12:0] latest0,latest1,pad0,pad1;
 reg [3:0] high0,high1;
 reg [1:0] held;
 reg [3:0] high_capture;
 reg pop_capture;
 reg [5:0] head,tail;
 wire [5:0] count=tail-head;
 wire pop=commit&&!write&&addr==0&&pop_capture;
 // Compute free capacity and deficit independently of the CPU pop:
 // 32 - (tail-head) = (head-tail) XOR 32, modulo the 64-byte ring.
 // A pop can avoid overflow only when the deficit is exactly one.
 wire [5:0] neg_count=head-tail;
 wire [5:0] room_base={~neg_count[5],neg_count[4:0]};
 wire [6:0] deficit={1'b0,length}-{1'b0,room_base};
 wire overflow_now=!deficit[6] && ((|deficit[5:1]) || (deficit[0]&&!pop));
 wire [5:0] head_next=head+1'b1;
 // A saturated FIFO's tail is head+32, including a same-edge pop.
 // Reuse the head increment; do not add a pop-dependent room to tail.
 wire [5:0] full_tail=pop ? {~head_next[5],head_next[4:0]} : {~head[5],head[4:0]};
 assign irq=(ctl[0]&&count!=0)||(ctl[1]&&(overflow||error))||(|(changed&pad_enable));

 // A single ring holds the 32 visible bytes plus a frame of up to 32
 // speculative bytes. The CRC advances tail, never the incoming bytes.
 localparam [2:0] SYNC=0,LENGTH=1,KIND=2,BODY=3,CHECK=4;
 reg [2:0] phase;
 reg [5:0] length;
 reg [4:0] index,age;
 reg [7:0] check_byte,kind,argument;
 reg pad_index,bad_index;
 reg [11:0] buttons;
 reg [7:0] fifo[0:63];
 reg [7:0] first;
 always @(posedge clk)begin
  if(got&&phase==BODY&&kind==1)fifo[tail+{1'b0,index}]<=data;
  first<=fifo[head];
 end
 wire [12:0] report=argument[0] ? {1'b1,buttons} : 13'b0;
 wire gap=ms_tick&&age==19&&phase!=SYNC;

 // Outbound command A5 01 10 command CRC. Hold busy through the reply.
 reg [7:0] command;
 reg [6:0] wait_ms;
 reg busy;
 reg [2:0] octet;
 reg [3:0] tx_bit;
 reg [4:0] tx_div;
 reg [7:0] tx_byte;
 always @* begin
  case(octet)
   0:tx_byte=8'ha5;
   1:tx_byte=1;
   2:tx_byte=8'h10;
   3:tx_byte=command;
   default:tx_byte=crc8(crc8(crc8(0,1),8'h10),command);
  endcase
 end
 // Register the output so the byte mux cannot glitch the line.
 reg tx_line;
 assign tx=tx_line;
 always @(posedge clk)begin
  if(rst)begin octet<=5;tx_line<=1;tx_div<=0;tx_bit<=0;end
  else if(send&&!busy)begin
   command<=wdata;octet<=0;tx_div<=0;tx_bit<=0;
  end else if(octet!=5)begin
   if(tx_div!=0)tx_div<=tx_div-1'b1;
   else begin
    tx_div<=26;
    if(tx_bit==9)begin tx_line<=1;octet<=octet+1'b1;tx_bit<=0;end
    else begin
     tx_line<=(tx_bit!=0)&&tx_byte[tx_bit[2:0]-3'd1];
     tx_bit<=tx_bit+1'b1;
    end
   end
  end
 end

 always @* begin
  case(addr)
   0:rdata=count==0 ? 8'b0 : first;
   1:rdata={2'b0,connected,!busy,error,overflow,count==32,count!=0};
   2:rdata={2'b0,count};
   3:rdata={5'b0,ctl};
   8'h10:rdata=pad0[7:0];
   8'h11:rdata={4'b0,held[0] ? high0 : pad0[11:8]};
   8'h12:rdata=pad1[7:0];
   8'h13:rdata={4'b0,held[1] ? high1 : pad1[11:8]};
   8'h14:rdata={2'b0,pad1[12],pad0[12],2'b0,changed};
   8'h15:rdata={6'b0,pad_enable};
   default:rdata=8'hff;
  endcase
 end
 always @(posedge clk)begin
  if(rst)begin
   head<=0;tail<=0;ctl<=4;connected<=0;overflow<=0;error<=0;
   pad_enable<=0;changed<=0;held<=0;poll<=0;pop_capture<=0;
   pad0<=0;pad1<=0;latest0<=0;latest1<=0;
   busy<=0;wait_ms<=0;age<=0;phase<=SYNC;
  end else begin
   // Return data is frozen by the MMU at capture. Side effects wait for
   // commit even if a report arrives while the CPU is stalled.
   if(read_capture)begin
    pop_capture<=count!=0;
    high_capture<=addr[1] ? pad1[11:8] : pad0[11:8];
   end
   if(pop)head<=head_next;
   if(commit&&!write)case(addr)
    8'h10:begin high0<=high_capture;held[0]<=1;end
    8'h11:held[0]<=0;
    8'h12:begin high1<=high_capture;held[1]<=1;end
    8'h13:held[1]<=0;
    default:begin end
   endcase
   if(wr)case(addr)
    1:begin if(wdata[2])overflow<=0;if(wdata[3])error<=0;end
    3:ctl<=wdata[2:0];
    4:if(busy)error<=1;else begin busy<=1;wait_ms<=0;end
    8'h14:changed<=changed&~wdata[1:0];
    8'h15:pad_enable<=wdata[1:0];
    default:begin end
   endcase
   if(ms_tick)begin
    poll<=poll+1'b1;
    if(poll==3)begin
     if(pad0!=latest0)changed[0]<=1;
     if(pad1!=latest1)changed[1]<=1;
     pad0<=latest0;pad1<=latest1;
    end
    if(busy)begin
     if(wait_ms==99)begin busy<=0;error<=1;end
     else wait_ms<=wait_ms+1'b1;
    end
    if(phase!=SYNC)age<=age+1'b1;
   end
   if(gap||(stop_sample&&!rx_sync))begin
    phase<=SYNC;error<=1;
    if(got&&data==8'ha5)begin phase<=LENGTH;age<=0;end
   end else if(got)begin
    age<=0;
    check_byte<=crc8(check_byte,data);
    case(phase)
     SYNC:if(data==8'ha5)phase<=LENGTH;
     LENGTH:begin
      check_byte<=crc8(0,data);length<=data[5:0];
      if(data>32)begin phase<=SYNC;error<=1;end
      else phase<=KIND;
     end
     KIND:begin
      kind<=data;index<=0;
      phase<=length==0 ? CHECK : BODY;
     end
     BODY:begin
      argument<=data;
      case(index)
       0:begin pad_index<=data[0];bad_index<=|data[7:1];end
       1:buttons[7:0]<=data;
       2:buttons[11:8]<=data[3:0];
       default:begin end
      endcase
      index<=index+1'b1;
      if({1'b0,index}+6'd1==length)phase<=CHECK;
     end
     CHECK:begin
      phase<=SYNC;
      if(data!=check_byte)error<=1;
      else if(kind==1&&length!=0)begin
       if(ctl[2])begin
        if(overflow_now)begin tail<=full_tail;overflow<=1;end
        else tail<=tail+length;
       end
      end else if(kind==2&&length==4&&!bad_index&&argument<=1)begin
       if(pad_index)latest1<=report;else latest0<=report;
      end else if(kind==3&&length==1&&argument<=1)begin
       if(connected&&!argument[0])error<=1;
       connected<=argument[0];
      end else if(kind==8'h11&&length==1&&busy&&octet==5)begin
       busy<=0;if(argument!=0)error<=1;
      end else error<=1; // Includes bridge error 04 and unsolicited replies.
     end
     default:phase<=SYNC;
    endcase
   end
  end
 end
endmodule
