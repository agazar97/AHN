// One byte per start. Mode 0, MSB first. SCLK is a registered output only.
// MISO has 35 system clocks to settle before the sample at the slow rate.
module ahn8_sd_spi #(
 parameter [5:0] HALF_LAST=6'd34
)(
 input wire clk,rst,start,input wire [7:0] tx,
 input wire miso,output reg sclk=0,output wire mosi,
 output reg active=0,output reg done=0,output wire [7:0] rx,
 output reg sampled=0,output reg sample_bit
);
 (* async_reg="true" *) reg [1:0] miso_pipe=2'b11;
 reg [5:0] divider;
 reg [2:0] bit_no;
 reg [7:0] shift;
 assign mosi=active ? shift[7] : 1'b1;
 assign rx=shift;
 always @(posedge clk)begin
  miso_pipe<={miso_pipe[0],miso};
  done<=0;sampled<=0;
  if(rst)begin
   active<=0;sclk<=0;divider<=0;bit_no<=0;shift<=8'hff;sample_bit<=1;
  end else if(!active)begin
   if(start)begin
    shift<=tx;bit_no<=0;divider<=HALF_LAST;active<=1;
   end
  end else if(divider!=0)divider<=divider-1'b1;
  else begin
   divider<=HALF_LAST;sclk<=~sclk;
   if(!sclk)begin sample_bit<=miso_pipe[1];sampled<=1;end
   else begin
    shift<={shift[6:0],sample_bit};
    bit_no<=bit_no+1'b1;
    if(&bit_no)begin active<=0;done<=1;end
   end
  end
 end
endmodule
