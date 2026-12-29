// F09.0.0: read-only, half duplex BL702 UART monitor at 27 MHz / 115200 baud.
// One outstanding request. No CPU, RAM or peripheral write/control signals.
// Shared RX/TX bit timer, byte shifter and CRC datapath; no packet RAM.
module ahn8_debug_uart(
 input wire clk, rst, rx,
 output reg tx,
 input wire [5:0] live_status
);
 localparam [7:0] BIT_LAST=233, HALF_LAST=116;
 localparam [13:0] GAP_LAST=14'd11538; // 100 ms of idle bit periods
 (* ASYNC_REG="TRUE" *) reg rx_meta,rx_sync;
 reg [7:0] divider,shift;
 reg [3:0] bit_phase;
 reg [4:0] pos;
 reg [13:0] age;
 reg [7:0] command,sequence_id;
 reg [5:0] status_snapshot;
 reg reply;
 reg [15:0] crc;
 wire info=command==8'h01;
 wire status=command==8'h0B;
 wire [4:0] payload_len=info?5'd10:status?5'd2:5'd1;
 reg [7:0] outbyte;
 always @* begin
  case(pos)
   0:outbyte=8'h55;
   1:outbyte=8'haa;
   2:outbyte=8'h01;
   3:outbyte=command|8'h80;
   4:outbyte=sequence_id;
   5:outbyte={3'b0,payload_len};
   6:outbyte=0;
   7:outbyte=(info||status)?8'd0:8'd6;
   8:outbyte=info?8'h41:{2'b0,status_snapshot};
   9:outbyte=8'h48;
   10:outbyte=8'h4e;
   11:outbyte=8'h38;
   12:outbyte=8'd9;
   13,14:outbyte=0;
   15:outbyte=8'h03; // INFO and STATUS capability bits only
   16:outbyte=8'd128;
   17:outbyte=crc[7:0];
   18:outbyte=crc[15:8];
   default:outbyte=0;
  endcase
 end
 function [15:0] crc16;
  input [15:0] c;
  input [7:0] d;
  integer i; reg [15:0] x;
  begin
   x=c^{d,8'b0};
   for(i=0;i<8;i=i+1)x={x[14:0],1'b0}^(x[15]?16'h1021:16'h0000);
   crc16=x;
  end
 endfunction
 wire [15:0] crc_next=crc16(crc,reply?outbyte:shift);
 wire rx_stop=!reply&&bit_phase==10&&divider==0;
 always @(posedge clk)begin
  rx_meta<=rx;rx_sync<=rx_meta;
  if(rst)begin
   rx_meta<=1;rx_sync<=1;tx<=1;divider<=0;shift<=0;
   bit_phase<=0;pos<=0;age<=0;
   command<=0;sequence_id<=0;status_snapshot<=0;reply<=0;crc<=16'hffff;
  end else if(reply)begin
   // Idle RX during reply. The host must wait for the full response.
   if(bit_phase==0)begin
    shift<=outbyte;tx<=0;divider<=BIT_LAST;bit_phase<=1;
    if(pos>=2&&pos<=16)crc<=crc_next;
   end else if(divider!=0)divider<=divider-1'b1;
   else begin
    divider<=BIT_LAST;
    if(bit_phase<=8)begin
     tx<=shift[0];shift<={1'b0,shift[7:1]};bit_phase<=bit_phase+1'b1;
    end else if(bit_phase==9)begin tx<=1;bit_phase<=10;end
    else begin
     bit_phase<=0;
     if(pos==18)begin reply<=0;pos<=0;end
     else if((pos==7&&!info&&!status)||(pos==8&&status))pos<=17;
     else pos<=pos+1'b1;
    end
   end
  end else begin
   tx<=1;
   // Inter-byte timeout is independent of CPU and guest warm reset.
   // Unsupported nonzero request lengths are discarded until a quiet gap.
   if(pos==0||rx_stop)age<=0;
   if(bit_phase==0)begin
    if(!rx_sync)begin bit_phase<=1;divider<=HALF_LAST;end
    else if(pos!=0)begin
     if(divider!=0)divider<=divider-1'b1;
     else begin
      divider<=BIT_LAST;
      if(age==GAP_LAST)begin age<=0;pos<=0;end
      else age<=age+1'b1;
     end
    end
   end else if(bit_phase==11)begin
    if(rx_sync)bit_phase<=0; // recover from break/framing error
   end else if(divider!=0)divider<=divider-1'b1;
   else begin
    divider<=BIT_LAST;
    if(bit_phase==1)begin
     if(rx_sync)bit_phase<=0;
     else bit_phase<=2;
    end else if(bit_phase<10)begin
     shift<={rx_sync,shift[7:1]};bit_phase<=bit_phase+1'b1;
    end else begin
     bit_phase<=rx_sync?4'd0:4'd11;
     if(!rx_sync)begin if(pos!=9)pos<=0;end
     else case(pos)
      0:if(shift==8'h55)pos<=1;
      1:if(shift==8'haa)begin pos<=2;crc<=16'hffff;end
        else if(shift!=8'h55)pos<=0;
      2:if(shift==1)begin crc<=crc_next;pos<=3;end else pos<=9;
      3:begin command<=shift;crc<=crc_next;pos<=4;end
      4:begin sequence_id<=shift;crc<=crc_next;pos<=5;end
      5,6:if(shift==0)begin crc<=crc_next;pos<=pos+1'b1;end else pos<=9;
      7:if(shift==crc[7:0])pos<=8;else pos<=0;
      8:begin
       pos<=0;
       if(shift==crc[15:8]&&!command[7])begin
        status_snapshot<=live_status;reply<=1;crc<=16'hffff;
       end
      end
      default:pos<=9;
     endcase
    end
   end
  end
 end
endmodule
