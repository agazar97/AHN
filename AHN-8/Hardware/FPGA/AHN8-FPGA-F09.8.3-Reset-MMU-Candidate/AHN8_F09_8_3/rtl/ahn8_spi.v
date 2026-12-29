// F09.7.0 independent, polling-only expansion SPI master.
// All logic is clocked at sys_clk; SCK is a data output, not a fabric clock.
module ahn8_spi(
 input wire clk,rst,
 input wire [2:0] addr,input wire [7:0] wdata,input wire write_commit,
 output reg [7:0] rdata,
 input wire miso,output wire sck,output reg mosi=1,output wire cs_n
);
 reg [4:0] ctrl=0;
 reg [15:0] divisor=16'd135;
 reg [7:0] divisor_low=8'd135;
 reg [15:0] count=0;
 reg [2:0] bit_no=0;
 reg [7:0] shift=0,rx=0;
 reg active=0,done=0;
 // Error code 0=none, 1=disabled TX, 2=busy write.
 reg [1:0] error=0;
 reg phase=0,sample_bit=0;
 wire incoming=ctrl[2]?miso:sample_bit;
 wire [7:0] shifted=ctrl[3]?{incoming,shift[7:1]}:{shift[6:0],incoming};
 assign sck=ctrl[0] && (ctrl[1]^phase);
 assign cs_n=!(ctrl[0]&&ctrl[4]);
 always @* begin
  case(addr)
   0:rdata={3'b0,ctrl};
   1:rdata={5'b0,(error!=0),done,active};
   2:rdata=divisor_low;
   3:rdata=divisor[15:8];
   5:rdata=rx;
   6:rdata={6'b0,error};
   default:rdata=8'hff;
  endcase
 end
 always @(posedge clk)begin
  if(rst)begin
   ctrl<=0;divisor<=135;divisor_low<=135;rx<=0;active<=0;done<=0;error<=0;phase<=0;mosi<=1;
  end else begin
   if(write_commit)begin
    if(addr==1)begin
     if(wdata[1])done<=0;
     if(wdata[2])error<=0;
    end else if(addr==0||addr==2||addr==3||addr==4)begin
     if(active)error<=2;
     else case(addr)
      0:begin ctrl<=wdata[4:0];if(!wdata[0])mosi<=1;end
      2:divisor_low<=wdata;
      3:divisor<=(wdata==0 && divisor_low[7:1]==0)?16'd2:{wdata,divisor_low};
      4:if(!ctrl[0])error<=1;
       else begin
        shift<=wdata;count<=divisor;bit_no<=0;phase<=0;active<=1;done<=0;
        // CPHA=0 requires first data bit valid before the leading edge.
        if(!ctrl[2])mosi<=ctrl[3]?wdata[0]:wdata[7];
       end
      default:;
     endcase
    end
   end
   if(active)begin
    if(count!=16'd1)count<=count-1'b1;
    else begin
     count<=divisor;phase<=~phase;
     if(!phase)begin
      // Leading edge: launch CPHA=1, sample CPHA=0.
      if(ctrl[2])mosi<=ctrl[3]?shift[0]:shift[7];
      else sample_bit<=miso;
     end else begin
      // Trailing edge: advance once per bit. CPHA=1 samples here.
      shift<=shifted;bit_no<=bit_no+1'b1;
      if(&bit_no)begin active<=0;done<=1;rx<=shifted;end
      else if(!ctrl[2])mosi<=ctrl[3]?shift[1]:shift[6];
     end
    end
   end
  end
 end
endmodule
